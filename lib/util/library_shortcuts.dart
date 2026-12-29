import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show appFlavor;
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/library_shortcuts_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/aaos_service.dart';
import 'package:yaabsa/util/globals.dart' show containerRef;
import 'package:yaabsa/util/library_shortcut_activation.dart';
import 'package:yaabsa/util/library_shortcut_publisher.dart';
import 'package:yaabsa/util/external_library_selection.dart';
import 'package:yaabsa/util/logger.dart';

export 'library_shortcut_activation.dart';

final libraryShortcuts = LibraryShortcuts(containerRef);

typedef ShortcutHome = ({bool Function() canLeave, VoidCallback reset});

bool get supportsLibraryShortcuts =>
    !kIsWeb &&
    !AaosService.instance.currentState.isAutomotiveDevice &&
    (defaultTargetPlatform == TargetPlatform.iOS ||
        (defaultTargetPlatform == TargetPlatform.android && appFlavor == 'auto'));

class LibraryShortcuts {
  LibraryShortcuts(
    this._container, {
    this.quickActions = const QuickActions(),
    bool Function()? isSupported,
    this.activationBudget = const Duration(seconds: 10),
  }) : _isSupported = isSupported ?? (() => supportsLibraryShortcuts);

  final ProviderContainer _container;
  final QuickActions quickActions;
  final bool Function() _isSupported;
  final Duration activationBudget;
  final _routerReady = Completer<void>();
  final _homes = <Object, ShortcutHome>{};
  final _subscriptions = <ProviderSubscription<dynamic>>[];

  LibraryShortcutPublisher? _publisher;
  AppLifecycleListener? _lifecycle;
  CancelToken? _request;
  int _accountRevision = 0;
  Object? _activation;
  bool _disposed = false;

  void attachHome(Object owner, ShortcutHome home) {
    _homes[owner] = home;
  }

  void detachHome(Object owner) {
    _homes.remove(owner);
  }

  bool get canOpenExternalLink => _homes.values.every((home) => home.canLeave());

  void resetForExternalLink() {
    for (final home in _homes.values) {
      home.reset();
    }
  }

  void cancelPendingActivation() {
    _activation = null;
    _request?.cancel();
    _request = null;
  }

  Future<void> initialize(VoidCallback openHome) async {
    if (!_isSupported() || _publisher != null || _disposed) {
      return;
    }

    try {
      await _initialize(openHome);
    } catch (error) {
      logger('Library shortcuts unavailable: ${error.runtimeType}', tag: 'LibraryShortcuts', level: InfoLevel.warning);
      dispose();
    }
  }

  Future<void> _initialize(VoidCallback openHome) async {
    final db = _container.read(appDatabaseProvider);
    final owner = await db.getGlobalSetting(publishedLibraryShortcutOwnerKey);
    if (_disposed) {
      return;
    }

    _publisher = LibraryShortcutPublisher(
      readLatest: () => _container.read(libraryShortcutPublicationProvider),
      setItems: quickActions.setShortcutItems,
      clearItems: quickActions.clearShortcutItems,
      saveOwner: (value) => db.setGlobalSetting(publishedLibraryShortcutOwnerKey, value),
      savedOwner: owner?.value,
      iconResourceSuffix: defaultTargetPlatform == TargetPlatform.android ? '_shortcut' : '',
    );
    _subscriptions.add(
      _container.listen<AsyncValue<String?>>(activeUserIdProvider, (previous, next) {
        if (previous?.asData != null && previous?.asData?.value != next.asData?.value) {
          _accountRevision++;
        }
      }),
    );

    Future<void>? coldActivation;
    var initializing = true;
    try {
      await quickActions
          .initialize((type) {
            final activation = activate(type, openHome: initializing ? null : openHome);
            if (initializing) {
              coldActivation = activation;
            } else {
              unawaited(activation);
            }
          })
          .timeout(const Duration(seconds: 1));
    } catch (error) {
      logger('Library shortcut listener unavailable: ${error.runtimeType}', tag: 'LibraryShortcuts');
    }
    initializing = false;
    if (_disposed) {
      return;
    }

    _subscriptions.add(
      _container.listen(libraryShortcutPublicationProvider, (_, _) {
        unawaited(_publisher!.queue());
      }, fireImmediately: true),
    );
    _lifecycle = AppLifecycleListener(
      onResume: () {
        unawaited(_publisher!.queue());
        if (_activation == null) {
          _container.invalidate(cachedUserLibrariesProvider);
        }
      },
    );

    await coldActivation;
  }

  void routerReady() {
    if (!_routerReady.isCompleted) {
      _routerReady.complete();
    }
  }

  Future<void> activate(String type, {VoidCallback? openHome}) async {
    if (_disposed) {
      return;
    }

    _container.invalidate(librarySelectionIntentProvider);
    _request?.cancel();
    final request = CancelToken();
    final ticket = Object();
    _request = request;
    _activation = ticket;

    try {
      await _activate(type, ticket, request, openHome).timeout(activationBudget);
    } on TimeoutException {
      request.cancel();
    } catch (error) {
      logger('Library shortcut activation unavailable: ${error.runtimeType}', tag: 'LibraryShortcuts');
    } finally {
      request.cancel();
      if (identical(_activation, ticket)) {
        _activation = null;
        _request = null;
      }
    }
  }

  Future<void> _activate(String type, Object ticket, CancelToken request, VoidCallback? openHome) async {
    final revision = _accountRevision;
    final intent = _container.read(librarySelectionIntentProvider);
    String? ownerScope;
    String? ownerId;

    bool canActivate() {
      final user = _container.read(launcherCatalogUserProvider);
      return !_disposed &&
          identical(_activation, ticket) &&
          revision == _accountRevision &&
          identical(_container.read(librarySelectionIntentProvider), intent) &&
          (ownerScope == null || (user != null && user.isLocked != true && shortcutLibraryScope(user) == ownerScope)) &&
          _homes.values.every((home) => home.canLeave());
    }

    Future<String?> readScope() async {
      await _container.read(activeUserIdProvider.future);
      await _container.read(currentUserProvider.future);
      final user = _container.read(launcherCatalogUserProvider);
      if (user == null || user.isLocked == true) {
        return null;
      }

      ownerId ??= user.id;
      ownerScope ??= shortcutLibraryScope(user);
      return shortcutLibraryScope(user);
    }

    final accepted = await activateLibraryShortcut(
      type,
      readScope: readScope,
      fetchLibraries: () async {
        await _container.read(cachedUserLibrariesProvider.future);
        if (!canActivate()) {
          return null;
        }

        final backend = _container.read(activeBackendProvider);
        if (backend == null) {
          return null;
        }

        List<MediaLibrary> libraries;
        try {
          libraries = await backend.libraries.listLibraries(
            forceRefresh: true,
            cancelled: request.whenCancel.then<void>((_) {}),
          );
        } on BackendException catch (error) {
          if (error.statusCode != 403) {
            rethrow;
          }
          libraries = const [];
        }

        await _container.read(cachedUserLibrariesProvider.future);
        if (!canActivate() || !identical(backend, _container.read(activeBackendProvider))) {
          return null;
        }

        final accepted = _container
            .read(cachedUserLibrariesProvider.notifier)
            .acceptVerified(userId: ownerId!, libraries: libraries);
        return accepted ? libraries : null;
      },
      selectLibrary: (library, isCurrent) => selectLibraryForExternalNavigation(
        container: _container,
        userId: ownerId!,
        library: library,
        isCurrent: isCurrent,
        cancellation: request.whenCancel.then<void>((_) {}),
        budget: activationBudget,
      ),
      canActivate: canActivate,
    );
    if (!accepted || openHome == null) {
      return;
    }

    await _routerReady.future;
    if (!canActivate()) {
      return;
    }

    for (final home in _homes.values) {
      home.reset();
    }
    openHome();
  }

  void dispose() {
    _disposed = true;
    _activation = null;
    _request?.cancel();
    _lifecycle?.dispose();
    _publisher?.dispose();
    for (final subscription in _subscriptions) {
      subscription.close();
    }
    _subscriptions.clear();
    _homes.clear();
  }
}
