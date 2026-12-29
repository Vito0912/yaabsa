import 'dart:async';

import 'package:backend_core/backend_core.dart'
    show
        BackendRealtimeEvent,
        BackendRealtimeService,
        BatchOperationCompletedEvent,
        ProgressUpdatedEvent,
        ItemAddedEvent,
        ItemUpdatedEvent,
        ItemRemovedEvent,
        RawRealtimeEvent,
        ListChangedEvent,
        LibraryChangedEvent,
        ServerJobStatus,
        ServerJobUpdatedEvent;
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/core/socket_work_policy.dart';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:backend_abs/api/me/media_progress.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/socket/abs_socket_client.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/collection_provider.dart';
import 'package:yaabsa/provider/common/library_item_sync.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/common/playlist_provider.dart';
import 'package:yaabsa/provider/core/server_tasks_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/library/personalized_shelf_refresh.dart';
import 'package:yaabsa/provider/library/smart_download_provider.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/interceptors/cache_interceptor.dart';
import 'package:yaabsa/util/aaos_service.dart';
import 'package:yaabsa/util/globals.dart' show audioHandler, isAudioHandlerInitialized;
import 'package:yaabsa/util/setting_key.dart';

part 'socket_provider.g.dart';

bool _isBackgroundLifecycleState(AppLifecycleState state) {
  switch (state) {
    case AppLifecycleState.resumed:
      return false;
    case AppLifecycleState.inactive:
    case AppLifecycleState.hidden:
    case AppLifecycleState.paused:
    case AppLifecycleState.detached:
      return true;
  }
}

bool _isKeepSocketConnectedInBackground(String? settingValue) {
  final defaultEnabled = defaultSettings[SettingKeys.keepWebsocketConnectionInBackground] as bool? ?? false;
  return SettingsParser.decodeValue<bool>(settingValue, defaultEnabled);
}

bool _isRefreshProgressOnAppResumeEnabled(String? settingValue) {
  final defaultEnabled = defaultSettings[SettingKeys.refreshProgressOnAppResume] as bool? ?? false;
  return SettingsParser.decodeValue<bool>(settingValue, defaultEnabled);
}

class SocketBatchQuickMatchComplete {
  const SocketBatchQuickMatchComplete({
    required this.success,
    required this.updates,
    required this.unmatched,
    required this.timestamp,
  });

  final bool success;
  final int updates;
  final int unmatched;
  final DateTime timestamp;
}

final socketBatchQuickMatchCompleteProvider =
    NotifierProvider<SocketBatchQuickMatchCompleteNotifier, SocketBatchQuickMatchComplete?>(
      SocketBatchQuickMatchCompleteNotifier.new,
    );

class SocketBatchQuickMatchCompleteNotifier extends Notifier<SocketBatchQuickMatchComplete?> {
  @override
  SocketBatchQuickMatchComplete? build() => null;

  void setEvent({required bool success, required int updates, required int unmatched}) {
    state = SocketBatchQuickMatchComplete(
      success: success,
      updates: updates,
      unmatched: unmatched,
      timestamp: DateTime.now(),
    );
  }
}

/// Latest media progress pushed by the server for this user (i.e. another
/// client synced). Driven by the `user_item_progress_updated` socket event.
final remoteMediaProgressUpdateProvider = NotifierProvider<RemoteMediaProgressUpdateNotifier, MediaProgress?>(
  RemoteMediaProgressUpdateNotifier.new,
);

class RemoteMediaProgressUpdateNotifier extends Notifier<MediaProgress?> {
  @override
  MediaProgress? build() => null;

  void setProgress(MediaProgress progress) {
    state = progress;
  }
}

@Riverpod(keepAlive: true)
ABSSocketClient absSocketClient(Ref ref) {
  final serverTasksNotifier = ref.read(serverTasksProvider.notifier);
  final policy = ref.watch(socketPolicyProvider);

  void reconcileSmartDownloads({required String reason, bool refreshSources = true}) {
    if (policy.reconcileSmartDownloads) {
      ref.read(smartDownloadManagerProvider.notifier).requestReconcile(reason: reason, refreshSources: refreshSources);
    }
  }

  final container = ref.container;

  void refreshAutomotiveBrowse() {
    if (isAudioHandlerInitialized && AaosService.instance.currentState.isAutomotiveDevice) {
      audioHandler.invalidateAndroidAutoBrowseState();
    }
  }

  void refreshCollections(String libraryId, String id) {
    ref.invalidate(collectionByIdProvider(libraryId, id));
    final index = collectionsProvider(libraryId);
    if (!ref.read(index.exists)) {
      return;
    }

    unawaited(ref.read(index.notifier).synchronizeCollection(id));
  }

  void applyRemoteProgress(MediaProgress progress) {
    final key = mediaProgressKey(progress.libraryItemId, progress.episodeId);
    final existingProgress = ref.read(mediaProgressProvider.notifier).progressForKey(key);
    final becameFinished = progress.isFinished && existingProgress?.isFinished != true;

    final accepted = ref.read(mediaProgressProvider.notifier).applyRemoteProgressUpdate(progress);
    if (!accepted) {
      return;
    }

    ref.read(remoteMediaProgressUpdateProvider.notifier).setProgress(progress);

    if (becameFinished) {
      reconcileSmartDownloads(reason: 'remote progress completed', refreshSources: false);
      unawaited(
        refreshPersonalizedShelfForCompletedItem(
          container: container,
          itemId: progress.libraryItemId,
          sourceTag: 'SocketProvider',
          reason: 'remote finished progress update',
        ),
      );
    }
  }

  final socketClient = ABSSocketClient(
    listenForCoreEvents: false,
    onLog: (message, {level}) {
      logger(message, tag: 'ABSSocketClient', level: InfoLevel.fromSettingValue(level));
    },
    onUserItemProgressUpdated: (event) => applyRemoteProgress(event.data),
    onItemUpdated: (item) {
      reconcileSmartDownloads(reason: 'library item updated');
      unawaited(processLibraryItemUpdate(container: ref.container, item: item, source: 'socket.item_updated'));
    },
    onItemAdded: (item) {
      reconcileSmartDownloads(reason: 'library item added');
      unawaited(processLibraryItemAdded(container: ref.container, item: item, source: 'socket.item_added'));
    },
    onItemRemoved: ({required itemId, libraryId, item}) {
      reconcileSmartDownloads(reason: 'library item removed');
      unawaited(
        processLibraryItemRemovedById(
          container: ref.container,
          itemId: itemId,
          libraryId: libraryId,
          item: item,
          source: 'socket.item_removed',
        ),
      );
    },
    onItemsAdded: (items) {
      reconcileSmartDownloads(reason: 'library items added');
      unawaited(processLibraryItemsAdded(container: ref.container, items: items, source: 'socket.items_added'));
    },
    onItemsUpdated: (items) {
      reconcileSmartDownloads(reason: 'library items updated');
      unawaited(processLibraryItemsUpdated(container: ref.container, items: items, source: 'socket.items_updated'));
    },
    onBatchQuickMatchComplete: ({required success, required updates, required unmatched}) {
      ref
          .read(socketBatchQuickMatchCompleteProvider.notifier)
          .setEvent(success: success, updates: updates, unmatched: unmatched);
    },
    onTaskStarted: (task) {
      serverTasksNotifier.addOrUpdateTask(task);
    },
    onTaskFinished: (task) {
      serverTasksNotifier.addOrUpdateTask(task);
    },
    onTaskUpdated: (task) {
      serverTasksNotifier.addOrUpdateTask(task);
    },
    onMetadataEmbedQueueUpdate: ({required libraryItemId, required queued}) {
      serverTasksNotifier.setEmbedMetadataQueued(libraryItemId: libraryItemId, queued: queued);
    },
    onTrackStarted: ({required libraryItemId, required ino}) {
      serverTasksNotifier.updateTrackStarted(libraryItemId: libraryItemId, ino: ino);
    },
    onTrackProgress: ({required libraryItemId, required ino, required progress}) {
      serverTasksNotifier.updateTrackProgress(libraryItemId: libraryItemId, ino: ino, progress: progress);
    },
    onTrackFinished: ({required libraryItemId, required ino}) {
      serverTasksNotifier.updateTrackFinished(libraryItemId: libraryItemId, ino: ino);
    },
    onTaskProgress: ({required libraryItemId, required progress}) {
      serverTasksNotifier.updateTaskProgress(libraryItemId: libraryItemId, progress: progress);
    },
    onCollectionAdded: (collection) {
      refreshAutomotiveBrowse();
      reconcileSmartDownloads(reason: 'collection added');
      refreshCollections(collection.libraryId, collection.id);
    },
    onCollectionUpdated: (collection) {
      refreshAutomotiveBrowse();
      reconcileSmartDownloads(reason: 'collection updated');
      refreshCollections(collection.libraryId, collection.id);
    },
    onCollectionRemoved: (collection) {
      refreshAutomotiveBrowse();
      reconcileSmartDownloads(reason: 'collection removed');
      ref.invalidate(collectionByIdProvider(collection.libraryId, collection.id));
      final index = collectionsProvider(collection.libraryId);
      if (ref.read(index.exists)) {
        ref.read(index.notifier).applyServerRemoval(collection.id);
      }
    },
    onPlaylistAdded: (playlist) {
      refreshAutomotiveBrowse();
      reconcileSmartDownloads(reason: 'playlist added');
      ref.invalidate(playlistByIdProvider(playlist.libraryId, playlist.id));
      final index = playlistsProvider(playlist.libraryId);
      if (ref.read(index.exists)) {
        ref.read(index.notifier).applyServerUpdate(playlist);
      }
    },
    onPlaylistUpdated: (playlist) {
      refreshAutomotiveBrowse();
      reconcileSmartDownloads(reason: 'playlist updated');
      ref.invalidate(playlistByIdProvider(playlist.libraryId, playlist.id));
      final index = playlistsProvider(playlist.libraryId);
      if (ref.read(index.exists)) {
        ref.read(index.notifier).applyServerUpdate(playlist);
      }
    },
    onPlaylistRemoved: (playlist) {
      refreshAutomotiveBrowse();
      reconcileSmartDownloads(reason: 'playlist removed');
      ref.invalidate(playlistByIdProvider(playlist.libraryId, playlist.id));
      final index = playlistsProvider(playlist.libraryId);
      if (ref.read(index.exists)) {
        ref.read(index.notifier).applyServerRemoval(playlist.id);
      }
    },
  );

  User? currentUser = ref.read(currentUserProvider).value;
  bool canReachServer = ref.read(serverStatusProvider).value ?? false;
  final initialKeepSocketSetting = ref
      .read(globalSettingByKeyProvider(SettingKeys.keepWebsocketConnectionInBackground))
      .value;
  bool keepSocketConnectedInBackground = _isKeepSocketConnectedInBackground(initialKeepSocketSetting);
  final initialRefreshProgressSetting = ref
      .read(globalSettingByKeyProvider(SettingKeys.refreshProgressOnAppResume))
      .value;
  bool refreshProgressOnAppResume = _isRefreshProgressOnAppResumeEnabled(initialRefreshProgressSetting);
  bool isRefreshingProgressOnResume = false;
  bool socketSuppressedForBackground = false;
  BackendRealtimeService? connectedRealtime;
  AppLifecycleState appLifecycleState = WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed;

  Future<void> hydrateServerTasksForUser(User? user, {required bool serverReachable}) async {
    if (!policy.hydrateAdminTasks) {
      return;
    }

    if (user == null) {
      serverTasksNotifier.reset();
      return;
    }

    if (!serverReachable) {
      return;
    }

    final api = ref.read(absApiProvider);
    if (api == null) {
      return;
    }

    try {
      final tasksResponse = await api.getAdminApi().getTasks(includeQueue: true);
      final payload = tasksResponse.data;
      if (payload == null) {
        return;
      }

      if (!ref.mounted) {
        return;
      }
      final activeUserId = ref.read(currentUserProvider).value?.id;
      if (activeUserId != user.id) {
        return;
      }

      serverTasksNotifier.hydrateFromResponse(payload);
    } catch (error, stackTrace) {
      if (!ref.mounted || ref.read(currentUserProvider).value?.id != user.id) {
        return;
      }
      if (error is DioException && error.response?.statusCode == 403) {
        serverTasksNotifier.reset();
        logger(
          'Skipping server task hydration for user ${user.username}: missing permissions.',
          tag: 'SocketProvider',
          level: InfoLevel.debug,
        );
        return;
      }

      logger('Failed to hydrate server tasks: $error\n$stackTrace', tag: 'SocketProvider', level: InfoLevel.warning);
    }
  }

  void disconnectBackendRealtime() {
    final realtime = connectedRealtime;
    connectedRealtime = null;
    unawaited(realtime?.disconnect());
  }

  void updateSocketForUser(User? user, {required bool serverReachable}) {
    final realtime = ref.read(activeBackendProvider)?.realtime;
    final capabilities = ref.read(effectiveCapabilitiesProvider).backend.realtime;
    if (realtime == null ||
        !capabilities.isSupported ||
        !serverReachable ||
        user == null ||
        ref.read(activeAccountProvider).value?.localAccountId != user.id) {
      disconnectBackendRealtime();
      socketClient.disconnect();
      return;
    }

    if (!identical(connectedRealtime, realtime)) {
      disconnectBackendRealtime();
      connectedRealtime = realtime;
      unawaited(realtime.connect());
    }

    socketClient.disconnect();
  }

  void syncSocketConnection() {
    final shouldSuppressForBackground =
        !ref.read(socketInteractionActiveProvider) ||
        (!AaosService.instance.currentState.isAutomotiveDevice &&
            (!policy.allowBackground || !keepSocketConnectedInBackground) &&
            _isBackgroundLifecycleState(appLifecycleState));

    if (shouldSuppressForBackground) {
      if (!socketSuppressedForBackground) {
        disconnectBackendRealtime();
        socketClient.disconnect();
        logger(
          'Disconnecting socket due to app lifecycle state $appLifecycleState',
          tag: 'SocketProvider',
          level: InfoLevel.debug,
        );
        socketSuppressedForBackground = true;
      }
      return;
    }

    socketSuppressedForBackground = false;
    updateSocketForUser(currentUser, serverReachable: canReachServer);
  }

  ref.listen<bool>(socketInteractionActiveProvider, (_, _) {
    syncSocketConnection();
  });

  ref.listen<AsyncValue<User?>>(currentUserProvider, (previous, next) {
    if (previous?.value?.id != next.value?.id) {
      serverTasksNotifier.reset();
    }

    currentUser = next.value;
    syncSocketConnection();
    reconcileSmartDownloads(reason: 'user changed');
    unawaited(hydrateServerTasksForUser(currentUser, serverReachable: canReachServer));
  });

  ref.listen<AsyncValue<bool>>(serverStatusProvider, (previous, next) {
    canReachServer = next.value ?? false;
    syncSocketConnection();
    if (canReachServer) {
      reconcileSmartDownloads(reason: 'server reconnected');
    }
    unawaited(hydrateServerTasksForUser(currentUser, serverReachable: canReachServer));
  });

  ref.listen<AsyncValue<String?>>(globalSettingByKeyProvider(SettingKeys.keepWebsocketConnectionInBackground), (
    previous,
    next,
  ) {
    keepSocketConnectedInBackground = _isKeepSocketConnectedInBackground(next.value);
    syncSocketConnection();
  });

  ref.listen<AsyncValue<String?>>(globalSettingByKeyProvider(SettingKeys.refreshProgressOnAppResume), (previous, next) {
    refreshProgressOnAppResume = _isRefreshProgressOnAppResumeEnabled(next.value);
  });

  Future<void> refreshProgressAfterResume() async {
    final realtimeSupported = ref.read(effectiveCapabilitiesProvider).backend.realtime.isSupported;
    final shouldRefresh = refreshProgressOnAppResume || !realtimeSupported;
    if (!shouldRefresh || isRefreshingProgressOnResume || currentUser == null || !canReachServer) {
      return;
    }

    isRefreshingProgressOnResume = true;
    try {
      await ref.read(mediaProgressProvider.notifier).refreshAllProgress(clearBefore: false);
    } finally {
      isRefreshingProgressOnResume = false;
    }
  }

  final lifecycleListener = AppLifecycleListener(
    onStateChange: (state) {
      appLifecycleState = state;
      syncSocketConnection();
      if (state == AppLifecycleState.resumed) {
        reconcileSmartDownloads(reason: 'app foreground');
        unawaited(refreshProgressAfterResume());
      }
    },
  );

  final automotiveStateSubscription = AaosService.instance.stream.listen((_) {
    syncSocketConnection();
  });

  StreamSubscription<BackendRealtimeEvent>? backendRealtimeSubscription;
  void attachBackendRealtime() {
    unawaited(backendRealtimeSubscription?.cancel());
    backendRealtimeSubscription = null;
    final realtime = ref.read(activeBackendProvider)?.realtime;
    if (realtime == null) {
      return;
    }

    backendRealtimeSubscription = realtime.events.listen((event) {
      if (!identical(connectedRealtime, realtime)) {
        return;
      }

      final activeUserId = currentUser?.id;
      if (activeUserId == null || ref.read(activeAccountProvider).value?.localAccountId != activeUserId) {
        return;
      }
      final hasLegacyAbsApi = ref.read(absApiProvider) != null;
      if (event is ProgressUpdatedEvent) {
        applyRemoteProgress(mediaProgressFromRecord(event.progress, userId: activeUserId));
      } else if (event is RawRealtimeEvent && hasLegacyAbsApi) {
        socketClient.acceptCoreEvent(event.eventName, event.payload);
      } else if (event is ItemAddedEvent && !hasLegacyAbsApi) {
        unawaited(
          invalidateCachedLibraryItemEntries(container: container, itemId: event.itemId, libraryId: event.libraryId),
        );
        refreshAutomotiveBrowse();
      } else if (event is ItemRemovedEvent) {
        reconcileSmartDownloads(reason: 'library item removed');
        unawaited(
          processLibraryItemRemovedById(
            container: container,
            itemId: event.itemId,
            libraryId: event.libraryId,
            source: 'backend realtime',
          ),
        );
        refreshAutomotiveBrowse();
      } else if (event is ItemUpdatedEvent && !hasLegacyAbsApi) {
        unawaited(
          invalidateCachedLibraryItemEntries(container: container, itemId: event.itemId, libraryId: event.libraryId),
        );
        refreshAutomotiveBrowse();
      } else if (event is LibraryChangedEvent) {
        ref.invalidate(cachedUserLibrariesProvider);
        refreshAutomotiveBrowse();
      } else if (event is ListChangedEvent && !hasLegacyAbsApi) {
        refreshAutomotiveBrowse();
      } else if (event is BatchOperationCompletedEvent && event.operation == 'batch_quickmatch') {
        ref
            .read(socketBatchQuickMatchCompleteProvider.notifier)
            .setEvent(success: event.success, updates: event.updatedCount, unmatched: event.unmatchedCount);
      } else if (event is ServerJobUpdatedEvent) {
        if (event.kind == 'metadata_embed' && event.itemId != null) {
          serverTasksNotifier.setEmbedMetadataQueued(
            libraryItemId: event.itemId!,
            queued: event.status == ServerJobStatus.queued,
          );
        } else if (event.kind == 'track_encode' && event.itemId != null && event.subItemId != null) {
          if (event.status == ServerJobStatus.completed) {
            serverTasksNotifier.updateTrackFinished(libraryItemId: event.itemId!, ino: event.subItemId!);
          } else if (event.progress != null && event.progress! > 0) {
            serverTasksNotifier.updateTrackProgress(
              libraryItemId: event.itemId!,
              ino: event.subItemId!,
              progress: event.progress!,
            );
          } else {
            serverTasksNotifier.updateTrackStarted(libraryItemId: event.itemId!, ino: event.subItemId!);
          }
        } else if (event.itemId != null && event.progress != null) {
          serverTasksNotifier.updateTaskProgress(libraryItemId: event.itemId!, progress: event.progress!);
        }
      }
    });
  }

  attachBackendRealtime();
  ref.listen(activeBackendProvider, (previous, next) {
    attachBackendRealtime();
    syncSocketConnection();
  });

  syncSocketConnection();
  unawaited(Future<void>(() => hydrateServerTasksForUser(currentUser, serverReachable: canReachServer)));

  ref.onDispose(() {
    unawaited(backendRealtimeSubscription?.cancel());
    disconnectBackendRealtime();
  });
  ref.onDispose(lifecycleListener.dispose);
  ref.onDispose(() {
    unawaited(automotiveStateSubscription.cancel());
  });
  ref.onDispose(socketClient.dispose);

  return socketClient;
}
