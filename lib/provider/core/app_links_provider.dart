import 'dart:async';

import 'package:yaabsa/backend/backend_providers.dart';
import 'package:app_links/app_links.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/ui/components/dialogs/dialog_actions.dart';
import 'package:yaabsa/util/aaos_service.dart';
import 'package:yaabsa/util/library_shortcuts.dart';
import 'package:yaabsa/util/app_deep_link.dart';
import 'package:yaabsa/util/app_link_resolver.dart';
import 'package:yaabsa/util/app_link_readiness.dart';
import 'package:yaabsa/util/external_library_selection.dart';
import 'package:yaabsa/util/globals.dart' show audioHandler, isAudioHandlerInitialized;
import 'package:yaabsa/util/handler/desktop_window_state.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/router.dart';

part 'app_links_provider.g.dart';

@Riverpod(keepAlive: true)
class AppDeepLinks extends _$AppDeepLinks {
  AppDeepLink? _pending;
  CancelToken? _request;
  DialogRoute<bool>? _confirmation;
  int _revision = 0;
  bool _ready = false;
  bool _busy = false;
  bool _hasPlaybackRequest = false;

  bool get hasPlaybackRequest => _hasPlaybackRequest;

  @override
  void build() {
    final subscription = AppLinks().uriLinkStream.listen(
      receive,
      onError: (Object error) {
        logger('App link unavailable: ${error.runtimeType}', tag: 'AppLinks');
      },
    );
    ref.listen(activeUserIdProvider, (previous, next) {
      if (previous?.hasValue == true && (next.isLoading || previous?.value != next.value)) {
        _cancel();
      }
    });
    ref.listen(currentUserProvider, (previous, next) {
      final before = previous?.value;
      final after = next.value;
      if (before != null &&
          (after == null || after.isLocked == true || shortcutLibraryScope(before) != shortcutLibraryScope(after))) {
        _cancel();
      }
    });
    ref.listen(librarySelectionIntentProvider, (_, _) => _cancel());
    ref.onDispose(() {
      unawaited(subscription.cancel());
      _cancel();
    });
  }

  void receive(Uri uri) {
    final link = AppDeepLink.parse(uri);
    if (link == null) {
      return;
    }

    _cancel();
    libraryShortcuts.cancelPendingActivation();
    _pending = link;
    _hasPlaybackRequest = _hasPlaybackRequest || link.play;
    unawaited(_drain());
  }

  void routerReady() {
    _ready = true;
    unawaited(_drain());
  }

  void _cancel() {
    _revision++;
    _pending = null;
    _request?.cancel();
    final confirmation = _confirmation;
    _confirmation = null;
    if (confirmation != null) {
      scheduleMicrotask(() {
        if (confirmation.isActive) {
          confirmation.navigator?.removeRoute(confirmation);
        }
      });
    }
  }

  Future<void> _drain() async {
    if (!_ready || _busy || !ref.mounted) {
      return;
    }

    _busy = true;
    try {
      while (_pending != null && ref.mounted) {
        final link = _pending!;
        _pending = null;
        final revision = _revision;
        final request = CancelToken();
        _request = request;
        try {
          await _open(link, revision: revision, request: request);
        } catch (error) {
          if (ref.mounted && revision == _revision && !request.isCancelled) {
            logger('App link could not be opened: ${error.runtimeType}', tag: 'AppLinks');
            _showUnavailable();
          }
        } finally {
          request.cancel();
          if (identical(_request, request)) {
            _request = null;
          }
        }
      }
    } finally {
      _busy = false;
    }
  }

  Future<void> _open(AppDeepLink link, {required int revision, required CancelToken request}) async {
    if (AaosService.instance.currentState.isAutomotiveDevice || !libraryShortcuts.canOpenExternalLink) {
      return;
    }

    DesktopWindowState.show();

    await ref.read(activeUserIdProvider.future).timeout(const Duration(seconds: 10));
    final user = await ref.read(currentUserProvider.future).timeout(const Duration(seconds: 10));
    if (!ref.mounted || revision != _revision || request.isCancelled) {
      return;
    }
    if (user == null) {
      globalRouter.go('/add-user');
      return;
    }

    await waitForAppLinkRouter(router: globalRouter, cancellation: request.whenCancel.then<void>((_) {}));
    if (!ref.mounted || revision != _revision || request.isCancelled) {
      return;
    }

    final account = await ref.read(activeAccountProvider.future).timeout(const Duration(seconds: 10));
    if (!ref.mounted || account?.localAccountId != user.id || request.isCancelled) {
      return;
    }
    final backend = ref.read(activeBackendProvider);
    if (backend == null) {
      return;
    }
    final scope = shortcutLibraryScope(user);
    final intent = ref.read(librarySelectionIntentProvider);
    final origin = globalRouter.routerDelegate.currentConfiguration.uri;
    bool isCurrent() {
      if (!ref.mounted || revision != _revision || request.isCancelled) {
        return false;
      }

      final current = ref.read(launcherCatalogUserProvider);
      return identical(ref.read(activeBackendProvider), backend) &&
          scope != null &&
          current != null &&
          current.isLocked != true &&
          current.id == user.id &&
          shortcutLibraryScope(current) == scope &&
          identical(ref.read(librarySelectionIntentProvider), intent) &&
          libraryShortcuts.canOpenExternalLink;
    }

    if (!isCurrent()) {
      return;
    }
    final resolver = AppLinkResolver(backend);
    final resolved = await resolver
        .resolve(
          link,
          cancelled: request.whenCancel.then<void>((_) {}),
          selectedLibraryId: ref.read(selectedLibraryProvider)?.id,
        )
        .timeout(const Duration(seconds: 15));
    if (!isCurrent() || globalRouter.routerDelegate.currentConfiguration.uri != origin) {
      return;
    }

    if (link.play) {
      final accepted = await _confirmPlayback(resolved);
      if (!accepted || !isCurrent() || globalRouter.routerDelegate.currentConfiguration.uri != origin) {
        return;
      }
    }

    final library = resolved.library;
    if (library != null) {
      await ref.read(cachedUserLibrariesProvider.future).timeout(const Duration(seconds: 10));
      if (!isCurrent()) {
        return;
      }

      final accepted = ref
          .read(cachedUserLibrariesProvider.notifier)
          .acceptVerified(userId: user.id, libraries: resolved.libraries!);
      if (!accepted) {
        return;
      }
      final selected = await selectLibraryForExternalNavigation(
        container: ref.container,
        userId: user.id,
        library: library,
        isCurrent: isCurrent,
        cancellation: request.whenCancel.then<void>((_) {}),
      );
      if (!selected || !isCurrent() || globalRouter.routerDelegate.currentConfiguration.uri != origin) {
        return;
      }
    }

    libraryShortcuts.resetForExternalLink();
    globalRouter.go(resolved.location);
    if (link.play && isCurrent() && isAudioHandlerInitialized) {
      await audioHandler.playMediaItemFromLink(resolved.item!, episode: resolved.episode);
    }
  }

  Future<bool> _confirmPlayback(ResolvedAppLink resolved) async {
    final navigator = globalRouter.routerDelegate.navigatorKey.currentState;
    final context = navigator?.context;
    if (navigator == null || context == null || !context.mounted) {
      return false;
    }

    final item = resolved.item!;
    final episodeTitle = resolved.episode?.title;
    final title = episodeTitle == null ? item.title : '${item.title}: $episodeTitle';
    final route = DialogRoute<bool>(
      context: context,
      builder: (context) {
        final l10n = context.l10n;
        return AlertDialog(
          title: Text(l10n.headingExternalPlayback),
          content: SingleChildScrollView(child: Text(l10n.confirmExternalPlayback(title))),
          actions: [
            YaabsaDialogActions(
              actionLabel: l10n.playbackPlay,
              actionIcon: Icons.play_arrow_rounded,
              cancelLabel: l10n.actionCancel,
              onAction: () => Navigator.of(context).pop(true),
              onCancel: () => Navigator.of(context).pop(false),
            ),
          ],
        );
      },
    );
    _confirmation = route;
    try {
      final accepted = await navigator.push(route);
      return accepted ?? false;
    } finally {
      if (identical(_confirmation, route)) {
        _confirmation = null;
      }
    }
  }

  void _showUnavailable() {
    final context = globalRouter.routerDelegate.navigatorKey.currentContext;
    if (context != null && context.mounted) {
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(context.l10n.errorAppLinkUnavailable)));
    }
  }
}
