import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show appFlavor, PlatformException;
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:yaabsa/api/library/library.dart';
import 'package:yaabsa/api/me/user.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/aaos_service.dart';
import 'package:yaabsa/util/globals.dart' show containerRef;
import 'package:yaabsa/util/logger.dart';

final androidLibraryShortcuts = AndroidLibraryShortcuts(containerRef);

typedef ShortcutHome = ({bool Function() canLeave, VoidCallback reset});
typedef _LibraryLabel = ({String id, String name});
typedef _ShortcutUpdate = ({String? account, String? scope, List<_LibraryLabel>? libraries});

// carry only the account-server digest and library id
String libraryShortcutType(String scope, String id) => jsonEncode([scope, id]);

// authorize a tap against current membership, never the launcher payload alone
Future<bool> activateLibraryShortcut(
  String type, {
  required Future<String?> Function() readScope,
  required Future<List<Library>?> Function() fetchLibraries,
  required Future<bool> Function(Library library, bool Function() isCurrent) selectLibrary,
  required bool Function() canActivate,
}) async {
  Object? payload;
  try {
    payload = jsonDecode(type);
  } on FormatException {
    return false;
  }
  // reject malformed or already blocked activations
  if (payload case [String scope, String id]) {
    // check scope before sending a server request
    if (id.isEmpty || !canActivate() || await readScope() != scope) return false;

    final libraries = await fetchLibraries();
    final library = libraries?.where((library) => library.id == id).firstOrNull;
    // recheck after the asynchronous membership request
    if (library == null || await readScope() != scope || !canActivate()) return false;
    return await selectLibrary(library, canActivate) && canActivate();
  }
  return false;
}

// publish only the live list in the same order as the picker
final _publicationProvider = Provider<_ShortcutUpdate?>((ref) {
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
  return (
    account: id,
    scope: scope,
    libraries: libraries
        // send only valid launcher labels, independent of other metadata
        ?.map((library) => (id: library.id, name: library.name.trim()))
        .where((library) => library.id.isNotEmpty && library.name.isNotEmpty)
        .toList(),
  );
});

class AndroidLibraryShortcuts {
  // bind shortcuts to the app's provider container
  AndroidLibraryShortcuts(this._container);

  static const _quickActions = QuickActions();
  static const _budget = Duration(seconds: 5);
  final ProviderContainer _container;
  final _routerReady = Completer<void>();
  final _homes = <Object, ShortcutHome>{};
  Future<void> _publication = Future.value();
  _ShortcutUpdate? _published;
  int _accountRevision = 0;
  Object? _activation;

  // register the home that owns search and upload state
  void attachHome(Object owner, ShortcutHome home) => _homes[owner] = home;

  // restore any still-mounted home when a detail page goes away
  void detachHome(Object owner) => _homes.remove(owner);

  // drain the cold intent before the normal home is mounted
  Future<void> initialize(VoidCallback openHome) async {
    // publish only from the phone flavor on a handset
    if (kIsWeb ||
        defaultTargetPlatform != TargetPlatform.android ||
        appFlavor != 'auto' ||
        AaosService.instance.currentState.isAutomotiveDevice) {
      return;
    }

    _container.read(launcherCatalogEnabledProvider.notifier).enable();
    _container.listen(activeUserIdProvider, (previous, next) {
      // invalidate even when a request returns after switching away and back
      if (previous?.asData != null && previous?.asData?.value != next.asData?.value) _accountRevision++;
    });

    Future<void>? coldActivation;
    var initializing = true;
    try {
      // capture the launch tap so the first home uses the selected library
      await _quickActions
          .initialize((type) {
            final activation = _handleTap(type, initializing ? null : openHome);
            // later taps route through the mounted app
            if (initializing) {
              coldActivation = activation;
            } else {
              unawaited(activation);
            }
          })
          .timeout(const Duration(seconds: 1));
    } catch (error) {
      logger(
        'Library shortcuts unavailable at startup: ${error.runtimeType}',
        tag: 'LibraryShortcuts',
        level: InfoLevel.warning,
      );
    }
    initializing = false;

    // serialize plugin writes so an older account cannot win a race
    _container.listen(_publicationProvider, (_, next) => _queuePublication(next), fireImmediately: true);
    // retry the live catalog after returning to the app
    AppLifecycleListener(
      onResume: () {
        // retry a failed write even if the provider still has the same value
        _queuePublication(_container.read(_publicationProvider));
        // the tap already owns the membership request
        if (_activation == null) _container.invalidate(launcherLibraryCatalogProvider);
      },
    );

    await coldActivation;
  }

  // release warm routing after the first router frame
  void routerReady() {
    // the root can rebuild without changing readiness
    if (!_routerReady.isCompleted) _routerReady.complete();
  }

  // bound tap verification and retire any superseded activation
  Future<void> _handleTap(String type, VoidCallback? openHome) async {
    final ticket = Object();
    _activation = ticket;
    try {
      await _activate(type, ticket, openHome).timeout(_budget);
    } on TimeoutException {
      // resume ordinary startup; expired tickets cannot commit
    } catch (_) {
      logger('Library shortcut activation unavailable', tag: 'LibraryShortcuts', level: InfoLevel.warning);
    } finally {
      // leave a newer activation in control
      if (identical(_activation, ticket)) _activation = null;
    }
  }

  // queue changes and reconcile a write that reached Android after its timeout
  void _queuePublication(_ShortcutUpdate? update, {bool reset = false}) {
    _publication = _publication.then((_) async {
      // discard the memo if a late write may have changed the launcher
      if (reset) _published = null;
      final desired = reset ? _container.read(_publicationProvider) : update;
      // an undecided account cannot supply a new list
      if (desired != null) await _publish(desired);
    });
  }

  // don't let an unanswered platform call prevent an account retirement
  Future<void> _writeToLauncher(Future<void> request) async {
    try {
      await request.timeout(_budget);
    } on TimeoutException {
      // a timeout doesn't cancel the host write
      unawaited(
        request.then<void>(
          (_) => _queuePublication(null, reset: true),
          onError: (Object _, StackTrace _) {
            // the timeout was already reported to the caller
          },
        ),
      );
      rethrow;
    }
  }

  // replace shortcuts through the plugin without capping the picker list
  Future<void> _publish(_ShortcutUpdate update) async {
    final (account: account, scope: scope, libraries: libraries) = update;
    var previous = _published;
    try {
      // retire unknown or obsolete shortcuts even if the new catalog is unavailable
      if (previous == null ||
          previous.account != account ||
          (scope != null && previous.scope != null && previous.scope != scope)) {
        await _writeToLauncher(_quickActions.clearShortcutItems());
        previous = _published = (account: account, scope: scope, libraries: const []);
      }

      // keep verified shortcuts during a same-account refresh
      if (libraries == null || listEquals(previous.libraries, libraries)) return;
      // clear an empty or forbidden catalog without publishing an empty list
      if (libraries.isEmpty) {
        await _writeToLauncher(_quickActions.clearShortcutItems());
      } else {
        final targetScope = scope!;
        await _writeToLauncher(
          _quickActions.setShortcutItems([
            // follow the library picker's order and labels
            for (final library in libraries)
              ShortcutItem(
                type: libraryShortcutType(targetScope, library.id),
                localizedTitle: library.name,
                icon: 'launcher_icon',
              ),
          ]),
        );
      }
      _published = update;
    } catch (error) {
      final reason = error is PlatformException ? error.code : error.runtimeType;
      logger('Library shortcuts could not be published: $reason', tag: 'LibraryShortcuts', level: InfoLevel.warning);
    }
  }

  // select before cold startup or a warm return to the ordinary home
  Future<void> _activate(String type, Object ticket, VoidCallback? openHome) async {
    final revision = _accountRevision;
    final intent = _container.read(librarySelectionIntentProvider);
    User? owner;
    // keep the tap tied to this account visit, activity and upload state
    bool canActivate() =>
        identical(_activation, ticket) &&
        revision == _accountRevision &&
        identical(_container.read(librarySelectionIntentProvider), intent) &&
        (owner == null || identical(owner, _container.read(launcherCatalogUserProvider))) &&
        _homes.values.every((home) => home.canLeave());

    // wait for startup to load the account without passing retained profile data
    Future<String?> readScope() async {
      await _container.read(activeUserIdProvider.future);
      await _container.read(currentUserProvider.future);
      final user = _container.read(launcherCatalogUserProvider);
      final scope = user == null ? null : shortcutLibraryScope(user);
      // don't admit an obsolete or unconfigured server
      if (user == null || scope == null) return null;
      owner ??= user;
      return scope;
    }

    final accepted = await activateLibraryShortcut(
      type,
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
