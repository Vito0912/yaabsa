import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/api/library/library.dart';
import 'package:yaabsa/api/me/user.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/globals.dart' show containerRef;
import 'package:yaabsa/util/logger.dart';

final androidLibraryShortcuts = AndroidLibraryShortcuts(containerRef);

typedef ShortcutScope = ({String account, String scope});
typedef ShortcutHome = ({bool Function() canLeave, VoidCallback reset});

// authorize a tap against current membership, never the launcher payload alone
Future<bool> activateLibraryShortcut(
  Object? payload, {
  required Future<ShortcutScope?> Function() readScope,
  required Future<List<Library>?> Function() fetchLibraries,
  required Future<bool> Function(Library library, bool Function() isCurrent) selectLibrary,
  required bool Function() canActivate,
}) async {
  // reject malformed or already blocked activations
  if (payload case {'account': String account, 'scope': String scope, 'libraryId': String id}) {
    final expected = (account: account, scope: scope);
    // check scope before sending a server request
    if (id.isEmpty || !canActivate() || await readScope() != expected) return false;

    final libraries = await fetchLibraries();
    final library = libraries?.where((library) => library.id == id).firstOrNull;
    // recheck after the asynchronous membership request
    if (library == null || await readScope() != expected || !canActivate()) return false;
    return await selectLibrary(library, canActivate) && canActivate();
  }
  return false;
}

// publish only the live list in the same order as the picker
final _publicationProvider = Provider<Map<String, Object?>?>((ref) {
  final active = ref.watch(activeUserIdProvider).asData;
  // an unknown account is not a sign-out
  if (active == null) return null;

  final id = active.value;
  final user = ref.watch(launcherCatalogUserProvider);
  final scope = user == null ? null : shortcutLibraryScope(user);
  final catalog = ref.watch(launcherLibraryCatalogProvider);
  final error = catalog.error;
  final denied = !catalog.isLoading && error is DioException && error.response?.statusCode == 403;
  final verified = catalog.asData?.value;
  final libraries = id != null && scope != null && !catalog.isLoading && verified?.scope == scope
      ? orderUserLibraries(verified!.libraries, ref.watch(userLibrariesOrderProvider(id)).value)
      : denied && scope != null
      ? const <Library>[]
      : null;
  return {
    'account': id == null ? null : shortcutLibraryHash(id),
    'scope': scope,
    'libraries': libraries?.map((library) => {'id': library.id, 'name': library.name}).toList(),
  };
});

class AndroidLibraryShortcuts {
  // bind shortcuts to the app's provider container
  AndroidLibraryShortcuts(this._container);

  static const _channel = MethodChannel('de.vito0912.yaabsa/library_shortcuts');
  static const _budget = Duration(seconds: 5);
  final ProviderContainer _container;
  final _routerReady = Completer<void>();
  final _homes = <Object, ShortcutHome>{};
  bool _enabled = false;
  int _accountRevision = 0;
  Object? _activation;

  // register the home that owns search and upload state
  void attachHome(Object owner, ShortcutHome home) => _homes[owner] = home;

  // restore any still-mounted home when a detail page goes away
  void detachHome(Object owner) => _homes.remove(owner);

  // drain the cold intent before the normal home is mounted
  Future<void> initialize(VoidCallback openHome) async {
    // unsupported builds have no shortcut channel
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    final startup = _sync();
    _channel.setMethodCallHandler((call) async {
      // a native signal prompts a consume-once take
      if (call.method != 'changed') return;
      await startup;
      await _sync(openHome: openHome);
    });
    await startup;
  }

  // release warm routing after the first router frame
  void routerReady() {
    // the root can rebuild without changing readiness
    if (!_routerReady.isCompleted) _routerReady.complete();
  }

  // read the native mailbox and refresh on foreground
  Future<void> _sync({VoidCallback? openHome}) async {
    try {
      final reply = await _channel.invokeMapMethod<String, Object?>('take').timeout(const Duration(seconds: 1));
      // unsupported builds don't observe or fetch the launcher catalog
      if (reply == null) return;
      final alreadyEnabled = _enabled;
      // bind one app-lifetime observer
      if (!_enabled) _enable();
      final launch = reply['launch'];
      // an ordinary foreground visit retries the last catalog
      if (launch == null) {
        // don't replace the membership request for a tap in progress
        if (alreadyEnabled && _activation == null) {
          _container.invalidate(launcherLibraryCatalogProvider);
        }
        return;
      }

      final ticket = Object();
      _activation = ticket;
      try {
        await _activate(launch, ticket, openHome).timeout(_budget);
      } finally {
        // leave a newer activation in control
        if (identical(_activation, ticket)) _activation = null;
      }
    } on MissingPluginException {
      // a service-owned engine can attach to its activity later
    } on TimeoutException {
      // resume ordinary startup; expired tickets cannot commit
    } catch (_) {
      logger('Library shortcut activation unavailable', tag: 'LibraryShortcuts', level: InfoLevel.warning);
    }
  }

  // observe persisted account changes independently of the user profile
  void _enable() {
    _enabled = true;
    _container.read(launcherCatalogEnabledProvider.notifier).enable();
    _container.listen(activeUserIdProvider, (previous, next) {
      // invalidate even when a request returns after switching away and back
      if (previous?.asData != null && previous?.asData?.value != next.asData?.value) _accountRevision++;
    });
    _container.listen(_publicationProvider, (_, next) {
      // never send undecided startup state
      if (next != null) unawaited(_publish(next));
    }, fireImmediately: true);
  }

  // let native serialize and deduplicate launcher writes
  Future<void> _publish(Map<String, Object?> update) async {
    try {
      await _channel.invokeMethod<bool>('update', update);
    } on PlatformException {
      // a rejected update can be retried when the app resumes
    } on MissingPluginException {
      // the activity can be temporarily detached
    }
  }

  // select before cold startup or a warm return to the ordinary home
  Future<void> _activate(Object? launch, Object ticket, VoidCallback? openHome) async {
    final revision = _accountRevision;
    User? owner;
    // keep the tap tied to this account visit, activity and upload state
    bool canActivate() =>
        identical(_activation, ticket) &&
        revision == _accountRevision &&
        (owner == null || identical(owner, _container.read(launcherCatalogUserProvider))) &&
        _homes.values.every((home) => home.canLeave());

    // wait for startup to load the account without passing retained profile data
    Future<ShortcutScope?> readScope() async {
      await _container.read(activeUserIdProvider.future);
      await _container.read(currentUserProvider.future);
      final user = _container.read(launcherCatalogUserProvider);
      final scope = user == null ? null : shortcutLibraryScope(user);
      // don't admit an obsolete or unconfigured server
      if (user == null || scope == null) return null;
      owner ??= user;
      return (account: shortcutLibraryHash(user.id), scope: scope);
    }

    final accepted = await activateLibraryShortcut(
      launch,
      readScope: readScope,
      fetchLibraries: () async {
        final catalog = _container.read(launcherLibraryCatalogProvider);
        // share a live request already running for this account
        final request = catalog.isLoading
            ? _container.read(launcherLibraryCatalogProvider.future)
            : _container.refresh(launcherLibraryCatalogProvider.future);
        return (await request)?.libraries;
      },
      selectLibrary: (library, isCurrent) => _select(owner!.id, library, isCurrent),
      canActivate: canActivate,
    );
    // cold startup already opens the ordinary home after selection
    if (!accepted || openHome == null) return;
    await _routerReady.future;
    // don't navigate after another launch, account switch or upload
    if (!canActivate()) return;
    // reset retained home state as well as the visible page
    for (final home in _homes.values) {
      home.reset();
    }
    openHome();
  }

  // wait for the picker projection to observe the committed selection
  Future<bool> _select(String userId, Library library, bool Function() isCurrent) async {
    final selected = Completer<void>();
    final subscription = _container.listen(selectedLibraryProvider, (_, value) {
      // use the actual selected projection before resolving the default tab
      if (!selected.isCompleted && value == library) selected.complete();
    }, fireImmediately: true);
    try {
      final committed = await _container
          .read(selectedLibraryIdProvider.notifier)
          .selectFromShortcut(userId, library, isCurrent);
      // rejected commits do not get to hold startup open
      if (!committed) return false;
      await selected.future.timeout(_budget);
      return isCurrent();
    } finally {
      subscription.close();
    }
  }
}
