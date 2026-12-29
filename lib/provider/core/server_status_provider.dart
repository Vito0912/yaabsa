import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/player/user_bookmarks_provider.dart';
import 'package:yaabsa/provider/player/session_provider.dart';
import 'package:yaabsa/util/audio_handler/listening_sync_outbox.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'server_status_provider.g.dart';

const Duration _connectedInterval = Duration(minutes: 10);
const Duration _disconnectedInterval = Duration(minutes: 1);
final _replays = <(ProviderContainer, String), _ReplayQueue>{};

class _ReplayQueue {
  final done = Completer<void>();
  bool requested = false;
  bool includeBookmarks = false;
  bool retryCurrentSession = false;
  bool attemptRemoteEvenIfUnreachable = false;
}

@Riverpod(keepAlive: true)
Stream<bool> serverStatus(Ref ref) async* {
  final controller = StreamController<bool>();
  Timer? timer;
  final connectivity = Connectivity();
  final reachability = ref.read(serverReachabilityProvider.notifier);
  late final Future<void> Function() checkStatus;
  Future<void>? activeCheck;
  var checkGeneration = 0;

  void scheduleNextCheck(bool connected) {
    timer?.cancel();
    timer = Timer(connected ? _connectedInterval : _disconnectedInterval, () {
      unawaited(checkStatus());
    });
  }

  void markUnreachable(String reason) {
    final wasReachable = ref.read(serverReachabilityProvider);
    if (wasReachable) {
      logger('Server marked unreachable via $reason', tag: 'ServerStatusProvider', level: InfoLevel.debug);
      ref.read(serverReachabilityProvider.notifier).setUnreachable();
    }
    scheduleNextCheck(false);
  }

  void markReachable(String reason) {
    unawaited(confirmServerReachable(ref.container, reason: reason));
    scheduleNextCheck(true);
  }

  Future<void> runCheck(int generation) async {
    bool isCurrent() {
      return ref.mounted && generation == checkGeneration;
    }

    final connectivityResult = await connectivity.checkConnectivity();
    if (!isCurrent()) {
      return;
    }
    if (connectivityResult.contains(ConnectivityResult.none)) {
      markUnreachable('connectivity.none');
      return;
    }

    final currentUserAsync = ref.read(currentUserProvider);
    if (currentUserAsync.isLoading) {
      return;
    }

    final currentUser = currentUserAsync.value;
    final server = currentUser?.server;
    if (currentUser == null || server == null) {
      markUnreachable('current_user_or_server.null');
      return;
    }

    final db = ref.read(appDatabaseProvider);
    final rawBackendType = await db.getStoredUserBackendType(currentUser.id);
    if (!isCurrent()) {
      return;
    }

    final backendType = BackendTypeId(rawBackendType);
    final registry = ref.read(backendRegistryProvider);

    final responseRevision = reachability.responseRevision;
    final localUrl = server.localUrl;
    if (localUrl != null) {
      final localReachable = await registry.probeReachability(
        backendType: backendType,
        baseUrl: localUrl,
        headers: server.headers,
        bearerToken: currentUser.preferredAuthToken,
      );
      if (!isCurrent()) {
        return;
      }
      if (localReachable) {
        await _setActiveConnection(
          ref: ref,
          currentUser: currentUser,
          nextConnection: ServerConnection.local,
          reason: 'ping.local.success',
        );
        if (isCurrent()) {
          markReachable('ping.local.success');
        }
        return;
      }
    }

    final externalReachable = await registry.probeReachability(
      backendType: backendType,
      baseUrl: server.externalUrl,
      headers: server.headers,
      bearerToken: currentUser.preferredAuthToken,
    );

    if (!isCurrent()) {
      return;
    }
    if (externalReachable) {
      await _setActiveConnection(
        ref: ref,
        currentUser: currentUser,
        nextConnection: ServerConnection.external,
        reason: localUrl == null ? 'ping.external.success' : 'ping.external.fallback_success',
      );
      if (isCurrent()) {
        markReachable(localUrl == null ? 'ping.external.success' : 'ping.external.fallback_success');
      }
      return;
    }

    if (reachability.responseRevision != responseRevision) {
      scheduleNextCheck(true);
      return;
    }

    markUnreachable(localUrl == null ? 'ping.external.failed' : 'ping.local_and_external.failed');
  }

  checkStatus = () {
    final existing = activeCheck;
    if (existing != null) {
      return existing;
    }

    late final Future<void> check;
    check = runCheck(checkGeneration).whenComplete(() {
      if (identical(activeCheck, check)) {
        activeCheck = null;
      }
    });
    activeCheck = check;
    return check;
  };

  Future<void> requestCheck() async {
    final generation = ++checkGeneration;
    final previous = activeCheck;
    if (previous != null) {
      await previous;
    }
    if (ref.mounted && generation == checkGeneration) {
      await checkStatus();
    }
  }

  unawaited(requestCheck());

  final connectivitySubscription = connectivity.onConnectivityChanged.listen((_) {
    timer?.cancel();
    unawaited(requestCheck());
  });

  final connectionFailureSubscription = reachability.connectionFailures.listen((_) {
    unawaited(checkStatus());
  });

  ref.listen(currentUserProvider, (previous, next) {
    timer?.cancel();
    unawaited(requestCheck());
  });

  ref.listen<bool>(serverReachabilityProvider, (previous, next) {
    if (previous == next || controller.isClosed) {
      return;
    }

    scheduleNextCheck(next);
    controller.add(next);
    if (next) {
      unawaited(replayPendingOfflineSyncs(ref.container, reason: 'reconnected'));
    }
  });

  ref.onDispose(() {
    checkGeneration++;
    timer?.cancel();
    unawaited(controller.close());
    unawaited(connectivitySubscription.cancel());
    unawaited(connectionFailureSubscription.cancel());
  });

  yield ref.read(serverReachabilityProvider);
  yield* controller.stream;
}

Future<void> confirmServerReachable(ProviderContainer container, {required String reason}) async {
  if (!container.read(serverReachabilityProvider)) {
    logger('Server marked reachable via $reason', tag: 'ServerStatusProvider', level: InfoLevel.debug);
    container.read(serverReachabilityProvider.notifier).setReachable();
    return;
  }

  await replayPendingOfflineSyncs(container, reason: reason, includeBookmarks: false, retryCurrentSession: true);
}

Future<void> replayPendingOfflineSyncs(
  ProviderContainer container, {
  String reason = 'manual_flush',
  bool includeBookmarks = true,
  bool retryCurrentSession = false,
  bool attemptRemoteEvenIfUnreachable = false,
}) async {
  final account = container.read(activeAccountProvider).value ?? await container.read(activeAccountProvider.future);
  final userId = account?.localAccountId;
  if (userId == null) {
    return;
  }

  final key = (container, userId);
  final running = _replays[key];
  final queue = running ?? _ReplayQueue();
  queue.requested = true;
  queue.retryCurrentSession |= retryCurrentSession;
  queue.includeBookmarks |= includeBookmarks;
  queue.attemptRemoteEvenIfUnreachable |= attemptRemoteEvenIfUnreachable;
  if (running != null) {
    return queue.done.future;
  }

  _replays[key] = queue;
  try {
    while (queue.requested) {
      final syncBookmarks = queue.includeBookmarks;
      final forceRemote = queue.attemptRemoteEvenIfUnreachable;
      final retryCurrent = queue.retryCurrentSession;
      queue.requested = false;
      queue.retryCurrentSession = false;
      queue.includeBookmarks = false;
      queue.attemptRemoteEvenIfUnreachable = false;

      await _replayPass(
        container,
        userId: userId,
        reason: reason,
        includeBookmarks: syncBookmarks,
        retryCurrentSession: retryCurrent,
        attemptRemoteEvenIfUnreachable: forceRemote,
      );
    }
  } finally {
    _replays.remove(key);
    queue.done.complete();
  }
}

Future<void> _replayPass(
  ProviderContainer container, {
  required String userId,
  required String reason,
  required bool includeBookmarks,
  required bool retryCurrentSession,
  required bool attemptRemoteEvenIfUnreachable,
}) async {
  bool canContinue() {
    return container.read(activeAccountProvider).value?.localAccountId == userId &&
        (attemptRemoteEvenIfUnreachable || container.read(serverReachabilityProvider));
  }

  try {
    if (!canContinue()) {
      return;
    }

    final capabilities = container.read(effectiveCapabilitiesProvider).backend;
    final supportsProgressSync = capabilities.playback.supportsProgressSync;
    final supportsBookmarks = capabilities.playback.supportsBookmarks;

    logger('Checking offline sync backlog ($reason)', tag: 'ServerStatusProvider', level: InfoLevel.debug);

    final db = container.read(appDatabaseProvider);
    final sessionRepository = container.read(sessionRepositoryProvider);

    if (supportsProgressSync) {
      final backend = container.read(activeBackendProvider);
      final listeningSync = backend?.listeningSync;
      if (listeningSync != null &&
          backend?.capabilities.playback.progressSyncMode == ProgressSyncMode.listeningOutbox) {
        await ListeningSyncOutbox(db).flush(userId: userId, listeningSync: listeningSync);
        if (!canContinue()) {
          return;
        }
      }

      final offlineSync = await db.getAllSyncsByUser(userId);
      if (offlineSync.isEmpty) {
        logger('No offline syncs found', tag: 'ServerStatusProvider', level: InfoLevel.debug);
      } else {
        final sortedSyncs = [...offlineSync]..sort((left, right) => left.lastUpdated.compareTo(right.lastUpdated));

        for (final sync in sortedSyncs) {
          if (!canContinue()) {
            return;
          }

          final currentOpenSession = !sync.sessionLocal && sessionRepository.currentSession?.id == sync.sessionId;
          if (currentOpenSession && !retryCurrentSession) {
            continue;
          }

          final synced = await sessionRepository.replayStoredSync(sync);
          if (!synced && !container.read(serverReachabilityProvider)) {
            return;
          }
          if (synced) {
            logger('Sync completed successfully for session ID: ${sync.sessionId}', tag: 'ServerStatusProvider');
          }
        }
      }
    }

    if (!includeBookmarks || !supportsBookmarks || !canContinue()) {
      return;
    }

    final bookmarksNotifier = container.read(userBookmarksProvider.notifier);
    final bookmarkSyncCount = await bookmarksNotifier.syncPendingMutations();
    if (bookmarkSyncCount > 0) {
      logger(
        'Synced $bookmarkSyncCount queued bookmark mutations.',
        tag: 'ServerStatusProvider',
        level: InfoLevel.debug,
      );
      if (canContinue()) {
        await bookmarksNotifier.refresh();
      }
    }
  } catch (error, stackTrace) {
    logger('Offline sync replay failed: $error\n$stackTrace', tag: 'ServerStatusProvider', level: InfoLevel.warning);
  }
}

Future<void> _setActiveConnection({
  required Ref ref,
  required User currentUser,
  required ServerConnection nextConnection,
  required String reason,
}) async {
  final server = currentUser.server;
  if (server == null) {
    return;
  }

  final previousConnection = server.activeConnection;
  server.setConnection(nextConnection);

  if (previousConnection == server.activeConnection) {
    return;
  }

  logger(
    'Switching server connection ${previousConnection.name} -> ${server.activeConnection.name} '
    'for user ${currentUser.username} via $reason',
    tag: 'ServerStatusProvider',
    level: InfoLevel.debug,
  );

  try {
    final activeApi = ref.read(absApiProvider);
    if (activeApi != null) {
      activeApi.dio.options.baseUrl = server.url;
    }

    final activeBackend = ref.read(activeBackendProvider);
    if (activeBackend != null) {
      activeBackend.updateBaseUrl(server.url);
    }

    await ref.read(appDatabaseProvider).updateStoredUserMetadata(currentUser);
  } catch (e, s) {
    logger(
      'Failed to persist server connection switch for user ${currentUser.id}: $e\n$s',
      tag: 'ServerStatusProvider',
      level: InfoLevel.warning,
    );
  }
}
