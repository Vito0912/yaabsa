import 'dart:convert';
import 'dart:io';

import 'package:backend_core/backend_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:backend_abs/api/library_items/audio_track.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:yaabsa/models/internal_download.dart';
import 'package:backend_abs/api/me/media_progress.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:backend_abs/api/session/request/sync_session_request.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/models/internal_media.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/download_playback_tracks.dart';
import 'package:yaabsa/util/audio_handler/player_history_handler.dart';
import 'package:yaabsa/util/audio_handler/listening_session_clock.dart';
import 'package:yaabsa/util/local_cover_path.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/player_utils.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'session_provider.g.dart';
part 'session_rollover.dart';
part 'session_reader.dart';

enum _StoredSyncReplayAction { synced, retryWithNewSession, keepLocal }

class PlaybackSessionBinding {
  const PlaybackSessionBinding({
    required this.session,
    required this.isLocal,
    this.playbackSessionIdOverride,
    this.handle,
  });

  final PlaybackSession session;
  final bool isLocal;
  final String? playbackSessionIdOverride;
  final PlaybackSessionHandle? handle;

  String get playbackSessionId => playbackSessionIdOverride ?? session.id;
  String get sessionId => session.id;
  String get itemId => session.libraryItemId;
  String? get episodeId => session.episodeId;

  bool get isStatefulServerSession => handle?.isStatefulServerSession ?? !isLocal;

  PlayMethod get playMethod {
    if (handle != null) {
      return handle!.playMethod;
    }

    if (isLocal) {
      return PlayMethod.local;
    }

    switch (session.playMethod) {
      case 0:
        return PlayMethod.directPlay;
      case 1:
        return PlayMethod.directStream;
      case 2:
        return PlayMethod.transcode;
      case 3:
        return PlayMethod.local;
      default:
        return PlayMethod.directPlay;
    }
  }
}

class SessionRepository {
  final Ref ref;
  SessionRepository(this.ref);

  final Map<String, Future<void>> _sessionSyncQueues = {};

  PlaybackSession? _currentSession;
  PlaybackSessionHandle? _currentSessionHandle;
  bool _isLocalSession = true;
  final Map<String, PlaybackSession> _localBoundSessionVersions = <String, PlaybackSession>{};
  String? _streamSessionId;
  String? _playbackSessionId;
  final Map<String, String> _retainedStreamSessions = {};
  final Map<String, PlaybackSessionBinding> _detachedSessionBindings = {};
  DateTime? _recordingStartedAt;

  DateTime? get recordingStartedAt => _recordingStartedAt;
  String? get streamSessionId => _streamSessionId ?? _currentSession?.id;

  PlaybackSession? get currentSession => _currentSession;
  PlaybackSessionBinding? get currentSessionBinding {
    final session = _currentSession;
    if (session == null) {
      return null;
    }
    return PlaybackSessionBinding(
      session: session,
      isLocal: _isLocalSession,
      playbackSessionIdOverride: _playbackSessionId,
      handle: _currentSessionHandle,
    );
  }

  String? get _activeUserId {
    final currentUserId = ref.read(currentUserProvider).value?.id;
    if (currentUserId != null && currentUserId.isNotEmpty) {
      return currentUserId;
    }

    final apiUserId = ref.read(absApiProvider)?.user?.id;
    if (apiUserId != null && apiUserId.isNotEmpty) {
      return apiUserId;
    }

    return null;
  }

  Uri? _localCoverUriFromPath(String? rawPath) {
    if (rawPath == null) {
      return null;
    }

    final trimmed = rawPath.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    final parsed = Uri.tryParse(trimmed);
    if (parsed != null && parsed.scheme.isNotEmpty) {
      if (parsed.scheme == 'file' || parsed.scheme == 'content' || parsed.scheme == 'urlbookmark') {
        return parsed;
      }
      return null;
    }

    return Uri.file(trimmed, windows: !kIsWeb && Platform.isWindows);
  }

  bool isCurrentSessionBinding(PlaybackSessionBinding binding) {
    return _currentSession != null && (_playbackSessionId ?? _currentSession!.id) == binding.playbackSessionId;
  }

  bool detachSessionBinding(PlaybackSessionBinding binding) {
    if (!isCurrentSessionBinding(binding)) {
      return false;
    }
    _detachedSessionBindings[binding.playbackSessionId] = currentSessionBinding!;
    _currentSession = null;
    _currentSessionHandle = null;
    _streamSessionId = null;
    _playbackSessionId = null;
    _recordingStartedAt = null;
    return true;
  }

  Future<void> closeSessionBinding(PlaybackSessionBinding binding, {ABSApi? apiOverride}) async {
    final api = apiOverride ?? ref.read(absApiProvider);
    if (isCurrentSessionBinding(binding)) {
      binding = currentSessionBinding!;
      detachSessionBinding(binding);
    }
    binding = _detachedSessionBindings.remove(binding.playbackSessionId) ?? binding;
    final streamId = _retainedStreamSessions.remove(binding.playbackSessionId);
    final belongsToApiUser = api?.user == null || api?.user?.id == binding.session.userId;
    if (streamId != null && belongsToApiUser) {
      try {
        await api?.getSessionApi().closeOpenSession(streamId);
      } catch (e) {
        logger('Failed to close retained stream session: $e', tag: 'SessionRepository', level: InfoLevel.warning);
      }
    }
    if (binding.isLocal || !binding.isStatefulServerSession) {
      _localBoundSessionVersions.remove(binding.sessionId);
      if (_currentSession?.id == binding.sessionId) {
        logger('Closed bound stateless/local session ${binding.sessionId}', tag: 'SessionRepository');
        _currentSession = null;
        _currentSessionHandle = null;
      }
      return;
    }

    final backend = ref.read(activeBackendProvider);
    if (binding.handle != null && backend != null && apiOverride == null && binding.session.userId == _activeUserId) {
      try {
        await backend.playback.closePlayback(binding.handle!);
      } catch (e) {
        logger(
          'Failed to close backend session ${binding.sessionId}: $e',
          tag: 'SessionRepository',
          level: InfoLevel.warning,
        );
      }

      if (_currentSession?.id == binding.sessionId) {
        _currentSession = null;
        _currentSessionHandle = null;
      }
      return;
    }

    if (api == null || !belongsToApiUser) {
      logger(
        'No matching API available, closing bound session ${binding.sessionId} locally only.',
        tag: 'SessionRepository',
        level: InfoLevel.warning,
      );
      if (_currentSession?.id == binding.sessionId) {
        _currentSession = null;
      }
      return;
    }

    try {
      await api.getSessionApi().closeOpenSession(binding.sessionId);
    } catch (e) {
      logger(
        'Failed to close bound session ${binding.sessionId}: $e',
        tag: 'SessionRepository',
        level: InfoLevel.warning,
      );
    }

    if (_currentSession?.id == binding.sessionId) {
      _currentSession = null;
    }
  }

  Future<void> closeSession() async {
    final binding = currentSessionBinding;
    if (binding == null) {
      return;
    }
    await closeSessionBinding(binding);
  }

  Future<InternalMedia?> openSession(
    String itemId, {
    String? episodeId,
    bool forceDirectPlay = false,
    bool forceTranscode = false,
    bool Function()? isCancelled,
  }) async {
    await ref.read(currentUserProvider.future);
    await ref.read(activeAccountProvider.future);
    if (isCancelled?.call() == true) {
      return null;
    }

    final AppDatabase db = ref.read(appDatabaseProvider);
    final String? userId = _activeUserId;

    if (userId == null) {
      logger('No active user available, cannot open session.', tag: 'SessionRepository', level: InfoLevel.warning);
      return null;
    }

    final storedDownload = forceTranscode
        ? null
        : await db.getStoredDownload(itemId, userId, episodeId: episodeId, allowIncomplete: true);
    final downloaded = storedDownload != null && storedDownload.numberOfDownloadedTracks > 0 ? storedDownload : null;
    final account = ref.read(activeAccountProvider).value;
    final activeBackend = account?.localAccountId == userId ? ref.read(activeBackendProvider) : null;
    final canReachServer = ref.read(serverReachabilityProvider);

    if (_activeUserId != userId || isCancelled?.call() == true) {
      return null;
    }

    final cachedItem = getLiveLibraryItemSnapshot(itemId) ?? downloaded?.item;
    final serverFilesUnavailable = cachedItem?.hasIssue ?? false;
    if (serverFilesUnavailable && downloaded == null) {
      throw StateError('${cachedItem!.issueLabel}: this item’s files are unavailable on the server.');
    }

    final needsStream = downloaded == null || (!downloaded.isComplete && canReachServer && !serverFilesUnavailable);
    if (activeBackend != null && needsStream) {
      try {
        return await _openBackendSession(
          activeBackend,
          itemId,
          episodeId: episodeId,
          downloaded: downloaded,
          forceDirectPlay: forceDirectPlay || downloaded != null,
          forceTranscode: forceTranscode,
          isCancelled: isCancelled,
        );
      } on BackendException catch (error) {
        if (downloaded == null || downloaded.tracks.isEmpty) {
          rethrow;
        }
        logger('Server playback unavailable, using downloaded files: $error', tag: 'SessionRepository');
      }
    }

    if (downloaded == null || _activeUserId != userId || isCancelled?.call() == true) {
      return null;
    }
    if (itemId == _currentSession?.libraryItemId && episodeId == _currentSession?.episodeId) {
      return null;
    }

    final localSession = await createLocalSession(
      const Uuid().v4(),
      itemId,
      userId,
      DateTime.now(),
      episodeId: episodeId,
      localLibraryItem: downloaded.item,
    );
    if (_activeUserId != userId || isCancelled?.call() == true) {
      return null;
    }

    _currentSession = localSession;
    _currentSessionHandle = null;
    _isLocalSession = true;
    _localBoundSessionVersions[localSession.id] = localSession;

    _playbackSessionId = _currentSession?.id;
    _streamSessionId = null;
    _recordingStartedAt = _currentSession?.startedAt == null
        ? DateTime.now()
        : DateTime.fromMillisecondsSinceEpoch(_currentSession!.startedAt!);

    final resolvedLocalCoverPath = await resolveDisplayCoverPath(
      downloaded.coverPath,
      cacheKey: '$userId:$itemId:${episodeId ?? 'item'}',
    );
    final localCoverUri = _localCoverUriFromPath(resolvedLocalCoverPath ?? downloaded.coverPath);
    final remoteCover = localCoverUri == null ? activeBackend?.resolveItemCover(itemId) : null;
    final metadataNarrators = _currentSession!.mediaMetadata?.bookMetadata?.narrators
        ?.map((entry) => entry.trim())
        .where((entry) => entry.isNotEmpty)
        .toList(growable: false);
    final narrator =
        _currentSession!.libraryItem?.narratorString ??
        ((metadataNarrators == null || metadataNarrators.isEmpty) ? null : metadataNarrators.join(', '));

    final InternalMedia internalMedia = InternalMedia(
      libraryId: _currentSession!.libraryId!,
      itemId: _currentSession!.libraryItemId,
      episodeId: _currentSession!.episodeId,
      sessionId: _currentSession!.id,
      title: _currentSession!.displayTitle ?? _currentSession!.libraryItem!.title,
      subtitle: _currentSession!.episodeId == null ? _currentSession!.libraryItem?.subtitle : null,
      series: _currentSession!.libraryItem?.seriesName,
      seriesPosition: _currentSession!.libraryItem?.seriesPosition,
      author: _currentSession!.libraryItem?.authorString,
      narrator: narrator,
      cover: localCoverUri ?? remoteCover?.resolvedUri(),
      coverAsset: remoteCover,
      chapters: _currentSession!.chapters?.map((e) => e.toInternalChapter()).toList(),
      tracks: downloadPlaybackTracks(downloaded, ref.read(currentUserProvider).value?.server?.url),
      local: true,
      saf: downloaded.saf,
    );

    internalMedia.populateFields();

    return internalMedia;
  }

  Future<InternalMedia?> _openBackendSession(
    MediaBackend backend,
    String itemId, {
    InternalDownload? downloaded,
    String? episodeId,
    bool forceDirectPlay = false,
    bool forceTranscode = false,
    bool Function()? isCancelled,
  }) async {
    final userId = _activeUserId;
    if (userId == null) {
      logger(
        'No active user available, cannot open backend session.',
        tag: 'SessionRepository',
        level: InfoLevel.warning,
      );
      return null;
    }

    if (itemId == _currentSession?.libraryItemId && episodeId == _currentSession?.episodeId) {
      return null;
    }

    final deviceInfo = await PlayerUtils.getDeviceInfo();
    final mimeTypes = await PlayerUtils.getSupportedMimeTypes();
    if (_activeUserId != userId ||
        !identical(backend, ref.read(activeBackendProvider)) ||
        isCancelled?.call() == true) {
      return null;
    }

    final handle = await backend.playback.startPlayback(
      PlaybackStartRequest(
        itemId: itemId,
        episodeId: episodeId,
        preferredPlayMode: forceTranscode
            ? PreferredPlayMode.transcode
            : (forceDirectPlay ? PreferredPlayMode.directPlay : PreferredPlayMode.auto),
        supportedMimeTypes: mimeTypes,
        deviceId: deviceInfo.deviceId,
        clientName: deviceInfo.clientName,
        clientVersion: deviceInfo.clientVersion,
        manufacturer: deviceInfo.manufacturer,
        deviceModel: deviceInfo.model,
        sdkVersion: deviceInfo.sdkVersion,
        mediaPlayer: '$appName just_audio',
        deviceDisplayName: deviceInfo.model ?? deviceInfo.clientName ?? appName,
      ),
    );

    if (_activeUserId != userId || isCancelled?.call() == true) {
      if (handle.isStatefulServerSession) {
        await backend.playback.closePlayback(handle);
      }
      return null;
    }

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final playMethodCode = switch (handle.playMethod) {
      PlayMethod.directPlay => 0,
      PlayMethod.directStream => 1,
      PlayMethod.transcode => 2,
      PlayMethod.local => 3,
    };
    final localSessionId = handle.sessionId ?? 'local_${Uuid().v4()}';
    final session = PlaybackSession(
      id: localSessionId,
      userId: userId,
      libraryId: handle.libraryId,
      libraryItemId: handle.itemId,
      episodeId: handle.episodeId,
      displayTitle: handle.title,
      displayAuthor: handle.author,
      duration: handle.durationSeconds,
      playMethod: playMethodCode,
      mediaPlayer: '$appName just_audio',
      startTime: handle.startPositionSeconds,
      currentTime: handle.startPositionSeconds,
      startedAt: nowMs,
      updatedAt: nowMs,
    );

    _currentSession = session;
    _currentSessionHandle = handle;
    _isLocalSession = false;
    _playbackSessionId = localSessionId;
    _streamSessionId = null;
    _recordingStartedAt = DateTime.now();

    final localTracks = downloaded == null || handle.playMethod == PlayMethod.transcode
        ? const <InternalTrack>[]
        : downloadPlaybackTracks(downloaded, null);
    final tracks = handle.tracks
        .map((track) {
          for (final local in localTracks) {
            final url = local.url;
            final sameFile = local.start == null
                ? local.index == track.index
                : (local.start! - track.startOffsetSeconds).abs() < 0.1 &&
                      (local.duration - track.durationSeconds).abs() < 0.1;
            if (url != null && sameFile) {
              final uri = Uri.parse(url);
              return local.copyWith(
                url: uri.hasScheme ? url : Uri.file(url, windows: !kIsWeb && Platform.isWindows).toString(),
                start: track.startOffsetSeconds,
                end: track.startOffsetSeconds + track.durationSeconds,
              );
            }
          }
          return InternalTrack(
            index: track.index,
            duration: track.durationSeconds,
            url: track.streamUri,
            mimeType: track.mimeType ?? 'audio/mpeg',
            start: track.startOffsetSeconds,
            end: track.startOffsetSeconds + track.durationSeconds,
          );
        })
        .toList(growable: false);
    final chapters = handle.chapters
        .map((chapter) => InternalChapter(start: chapter.startSeconds, end: chapter.endSeconds, title: chapter.title))
        .toList(growable: false);

    final internalMedia = InternalMedia(
      libraryId: handle.libraryId ?? '',
      itemId: handle.itemId,
      episodeId: handle.episodeId,
      sessionId: localSessionId,
      title: handle.title ?? handle.itemId,
      author: handle.author,
      coverAsset: handle.cover,
      tracks: tracks,
      chapters: chapters,
      duration: handle.durationSeconds,
      local: false,
      saf: downloaded?.saf ?? false,
    );
    internalMedia.populateFields();

    logger(
      'Backend session opened: ${handle.sessionId} '
      '(backend=${backend.typeId.value}, playMethod=${handle.playMethod.name}, '
      'tracks=${tracks.length}, chapters=${chapters.length})',
      tag: 'SessionRepository',
    );
    return internalMedia;
  }

  Future<InternalMedia?> reopenSessionForStreaming(String itemId, {String? episodeId}) async {
    await closeSession();
    return openSession(itemId, episodeId: episodeId, forceDirectPlay: true);
  }

  Future<InternalMedia?> reopenSessionWithTranscode(String itemId, {String? episodeId}) async {
    await closeSession();

    return openSession(itemId, episodeId: episodeId, forceTranscode: true);
  }

  Future<bool> syncOpenSession(
    double currentTime,
    double timeListened, {
    required bool canReachServer,
    DateTime? recordedAt,
  }) async {
    final binding = currentSessionBinding;
    if (binding == null) {
      logger('No session available', tag: 'SessionRepository', level: InfoLevel.warning);
      return false;
    }
    return syncSessionBinding(
      binding,
      currentTime,
      timeListened,
      canReachServer: canReachServer,
      recordedAt: recordedAt,
    );
  }

  Future<bool> syncSessionBinding(
    PlaybackSessionBinding binding,
    double currentTime,
    double timeListened, {
    required bool canReachServer,
    bool queuedForListeningSync = false,
    DateTime? recordedAt,
  }) async {
    return _serializeSessionSync(
      binding.sessionId,
      () => _syncSessionBinding(
        binding,
        currentTime,
        timeListened,
        canReachServer: canReachServer,
        queuedForListeningSync: queuedForListeningSync,
        recordedAt: recordedAt,
      ),
    );
  }

  Future<bool> _serializeSessionSync(String sessionId, Future<bool> Function() operation) async {
    final previous = _sessionSyncQueues[sessionId] ?? Future<void>.value();
    final result = previous.then((_) => operation());
    final pending = result.then<void>((_) {}, onError: (Object error, StackTrace stackTrace) {});
    _sessionSyncQueues[sessionId] = pending;
    try {
      return await result;
    } finally {
      if (identical(_sessionSyncQueues[sessionId], pending)) _sessionSyncQueues.remove(sessionId);
    }
  }

  Future<bool> _syncSessionBinding(
    PlaybackSessionBinding binding,
    double currentTime,
    double timeListened, {
    required bool canReachServer,
    bool queuedForListeningSync = false,
    DateTime? recordedAt,
  }) async {
    final currentBoundSession = _currentSession?.id == binding.sessionId ? _currentSession : null;
    final session = binding.isLocal
        ? (currentBoundSession ?? _localBoundSessionVersions[binding.sessionId] ?? binding.session)
        : (currentBoundSession ?? binding.session);

    if (binding.isLocal) {
      final double newTimeListening = (session.timeListening ?? 0.0) + timeListened;
      final updatedSession = session.copyWith(
        currentTime: currentTime,
        timeListening: newTimeListening,
        updatedAt: (recordedAt ?? DateTime.now()).millisecondsSinceEpoch,
      );
      _localBoundSessionVersions[binding.sessionId] = updatedSession;
      if (_currentSession?.id == binding.sessionId) {
        _currentSession = updatedSession;
        _isLocalSession = true;
      }

      final MediaProgress? updatedProgress = await ref
          .read(mediaProgressProvider.notifier)
          .updateMediaProgress(updatedSession.libraryItemId, currentTime, updatedSession);

      if (queuedForListeningSync) {
        return true;
      }
      await _addLocal(
        currentTime,
        timeListened,
        updatedProgress,
        session: updatedSession,
        sessionLocal: true,
        recordedAt: recordedAt,
      );

      if (canReachServer) {
        final pending = await ref.read(appDatabaseProvider).getSync(updatedSession.id);
        final syncedRemotely = await _syncLocalSessionProgressDirectly(updatedSession);
        if (syncedRemotely) {
          if (pending != null) {
            await ref.read(appDatabaseProvider).deleteSyncIfUnchanged(pending);
          }

          PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.sync);
          return true;
        }
      }

      PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.syncOffline);
      logger('Session is local; storing bound sync locally', tag: 'SessionRepository', level: InfoLevel.debug);
      return true;
    }

    final updatedProgress = await ref
        .read(mediaProgressProvider.notifier)
        .updateMediaProgress(session.libraryItemId, currentTime, session);
    if (queuedForListeningSync) {
      return true;
    }
    await _addLocal(
      currentTime,
      timeListened,
      updatedProgress,
      session: session,
      sessionLocal: false,
      recordedAt: recordedAt,
    );

    final backend = ref.read(activeBackendProvider);
    if (binding.handle != null) {
      if (!canReachServer ||
          backend == null ||
          _activeUserId != session.userId ||
          ref.read(activeAccountProvider).value?.localAccountId != session.userId ||
          !backend.capabilities.playback.supportsProgressSync) {
        PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.syncOffline);
        return true;
      }

      final db = ref.read(appDatabaseProvider);
      final pending = await db.getSync(binding.sessionId);
      if (pending == null) {
        return true;
      }
      if (pending.userId != session.userId ||
          _activeUserId != session.userId ||
          ref.read(activeAccountProvider).value?.localAccountId != session.userId ||
          !identical(backend, ref.read(activeBackendProvider))) {
        return false;
      }

      try {
        await _pushStoredProgress(backend, pending, stateful: binding.isStatefulServerSession);
        await db.deleteSyncIfUnchanged(pending);
        PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.sync);
        return true;
      } on BackendException catch (error) {
        logger('Failed to sync progress via backend: $error', tag: 'SessionRepository', level: InfoLevel.warning);
        PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.syncOffline);
        return false;
      }
    }

    final api = ref.read(absApiProvider);
    if (!canReachServer || api == null || api.user?.id != session.userId) {
      PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.syncOffline);
      return true;
    }

    final db = ref.read(appDatabaseProvider);
    final pending = await db.getSync(binding.sessionId);
    if (pending == null) return true;
    try {
      final result = await api.getSessionApi().syncOpenSession(
        binding.sessionId,
        request: SyncSessionRequest(
          currentTime: pending.currentTime,
          timeListened: pending.timeListened,
          duration: pending.duration,
        ),
      );
      if (result) {
        await db.deleteSyncIfUnchanged(pending);
        PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.sync);
        return true;
      }
    } catch (e) {
      logger(
        'Failed to sync bound open session ${binding.sessionId}, retaining local sync: $e',
        tag: 'SessionRepository',
        level: InfoLevel.warning,
      );
    }

    PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.syncOffline);
    return true;
  }

  Future<bool> _syncLocalSessionProgressDirectly(PlaybackSession currentSession) async {
    final ABSApi? api = ref.read(absApiProvider);

    if (api == null || api.user?.id != currentSession.userId) {
      return false;
    }

    try {
      await api.getSessionApi().syncLocalSession(currentSession);

      return true;
    } catch (e) {
      logger('Failed direct local session sync: $e', tag: 'SessionRepository', level: InfoLevel.warning);
      return false;
    }
  }

  Future<bool> _addLocal(
    double currentTime,
    double timeListened,
    MediaProgress? progress, {
    required PlaybackSession session,
    required bool sessionLocal,
    DateTime? recordedAt,
  }) async {
    final String userId = session.userId;

    final double duration = session.duration ?? 0;
    final double normalizedProgress = duration > 0 ? (currentTime / duration).clamp(0.0, 1.0).toDouble() : 0.0;
    final MediaProgress effectiveProgress =
        progress ?? session.toMediaProgress(null, userId, normalizedProgress, currentTime);

    StoredSyncsCompanion sync = StoredSyncsCompanion(
      sessionId: Value(session.id),
      itemId: Value(session.libraryItemId),
      episodeId: Value(session.episodeId),
      userId: Value(userId),
      currentTime: Value(currentTime),
      timeListened: Value(sessionLocal ? session.timeListening ?? timeListened : timeListened),
      duration: Value(duration),
      lastUpdated: Value(recordedAt ?? DateTime.now()),
      sessionLocal: Value(sessionLocal),
      mediaProgress: Value(jsonEncode(effectiveProgress)),
    );

    await ref.read(appDatabaseProvider).addOrUpdateSync(sync, replaceTimeListened: sessionLocal);
    logger('Sync stored locally for session ${session.id}', tag: 'SessionRepository', level: InfoLevel.debug);
    return true;
  }

  Future<bool> replayStoredSync(StoredSyncEntry storedSync) {
    return _serializeSessionSync(storedSync.sessionId, () async {
      final db = ref.read(appDatabaseProvider);
      final pending = await db.getSync(storedSync.sessionId);
      if (pending == null) return true;
      final synced = await _replayStoredSync(pending);
      if (synced) await db.deleteSyncIfUnchanged(pending);
      return synced;
    });
  }

  Future<void> _pushStoredProgress(MediaBackend backend, StoredSyncEntry pending, {required bool stateful}) async {
    await backend.progress.pushProgress(
      ProgressUpdateRequest(
        itemId: pending.itemId,
        episodeId: pending.episodeId,
        sessionId: stateful ? pending.sessionId : null,
        timed: TimedProgress(positionSeconds: pending.currentTime, durationSeconds: pending.duration),
        timeListenedDeltaSeconds: pending.timeListened,
        isFinished: pending.duration > 0 && pending.currentTime >= pending.duration,
        updatedAtEpochMs: pending.lastUpdated.millisecondsSinceEpoch,
      ),
    );
  }

  Future<bool> _replayStoredSync(StoredSyncEntry storedSync) async {
    final backend = ref.read(activeBackendProvider);
    if (backend == null ||
        _activeUserId != storedSync.userId ||
        ref.read(activeAccountProvider).value?.localAccountId != storedSync.userId) {
      return false;
    }

    final playback = backend.capabilities.playback;
    if (!playback.supportsProgressSync) {
      return false;
    }
    if (playback.progressSyncMode == ProgressSyncMode.directProgressPut) {
      try {
        final remote = await backend.progress.fetchItemProgress(
          itemId: storedSync.itemId,
          episodeId: storedSync.episodeId,
        );
        if (!identical(backend, ref.read(activeBackendProvider)) || _activeUserId != storedSync.userId) {
          return false;
        }
        final remoteUpdated = remote?.updatedAtEpochMs;
        if (remoteUpdated != null && remoteUpdated >= storedSync.lastUpdated.millisecondsSinceEpoch) {
          return true;
        }

        await _pushStoredProgress(backend, storedSync, stateful: false);
        return true;
      } on BackendException catch (error) {
        logger('Progress replay failed: $error', tag: 'SessionRepository', level: InfoLevel.warning);
        return false;
      }
    }
    if (playback.progressSyncMode != ProgressSyncMode.statefulSession) {
      return false;
    }

    final ABSApi? api = ref.read(absApiProvider);
    if (api == null || api.user?.id != storedSync.userId) {
      logger(
        'No API available, cannot replay stored sync ${storedSync.sessionId}.',
        tag: 'SessionRepository',
        level: InfoLevel.warning,
      );
      return false;
    }

    if (!storedSync.sessionLocal) {
      final replayAction = await _syncStoredOpenSession(api, storedSync);
      if (replayAction == _StoredSyncReplayAction.synced) {
        return true;
      }
      if (replayAction == _StoredSyncReplayAction.keepLocal) {
        return false;
      }
    }

    return _syncStoredAsNewSession(api, storedSync);
  }

  Future<_StoredSyncReplayAction> _syncStoredOpenSession(ABSApi api, StoredSyncEntry storedSync) async {
    MediaProgress? remoteProgress;

    try {
      remoteProgress = (await api.getMeApi().getProgress(
        storedSync.itemId,
        episodeId: storedSync.episodeId,
        extra: const <String, dynamic>{'doNotCache': true},
      )).data;
    } catch (e) {
      final progressIsMissing = e is DioException && e.response?.statusCode == 404;

      if (!progressIsMissing) {
        logger(
          'Failed to check server progress for stored sync ${storedSync.sessionId}, retaining local sync: $e',
          tag: 'SessionRepository',
          level: InfoLevel.warning,
        );
        return _StoredSyncReplayAction.keepLocal;
      }
    }

    final int localUpdatedAt = storedSync.lastUpdated.millisecondsSinceEpoch;
    final int? remoteUpdatedAt = remoteProgress?.lastUpdate;

    final bool useLocalCurrentTime = remoteUpdatedAt == null || localUpdatedAt > remoteUpdatedAt;
    final double syncedCurrentTime = useLocalCurrentTime
        ? storedSync.currentTime
        : (remoteProgress?.currentTime ?? storedSync.currentTime);

    try {
      await api.getSessionApi().syncOpenSession(
        storedSync.sessionId,
        request: SyncSessionRequest(
          currentTime: syncedCurrentTime,
          timeListened: storedSync.timeListened,
          duration: storedSync.duration,
        ),
      );

      logger(
        'Replayed stored sync into open session ${storedSync.sessionId}. '
        'currentTime=$syncedCurrentTime, timeListened=${storedSync.timeListened}, '
        'localUpdatedAt=$localUpdatedAt, remoteProgressUpdatedAt=${remoteUpdatedAt ?? 'null'}.',
        tag: 'SessionRepository',
        level: InfoLevel.debug,
      );
      return _StoredSyncReplayAction.synced;
    } on DioException catch (e) {
      if (_isSessionUnavailableSyncError(e)) {
        logger(
          'Open session ${storedSync.sessionId} not available anymore. Will create a new session.',
          tag: 'SessionRepository',
          level: InfoLevel.debug,
        );
        return _StoredSyncReplayAction.retryWithNewSession;
      }

      logger('Failed to replay open session sync: $e', tag: 'SessionRepository', level: InfoLevel.warning);
      return _StoredSyncReplayAction.keepLocal;
    } catch (e) {
      if (_isSessionUnavailableSyncError(e)) {
        logger(
          'Open session ${storedSync.sessionId} not available anymore. Will create a new session.',
          tag: 'SessionRepository',
          level: InfoLevel.debug,
        );
        return _StoredSyncReplayAction.retryWithNewSession;
      }

      logger('Failed to replay open session sync: $e', tag: 'SessionRepository', level: InfoLevel.warning);
      return _StoredSyncReplayAction.keepLocal;
    }
  }

  Future<bool> _syncStoredAsNewSession(ABSApi api, StoredSyncEntry storedSync) async {
    final String newSessionId = storedSync.sessionLocal ? storedSync.sessionId : const Uuid().v4();

    try {
      final PlaybackSession session = await createLocalSession(
        newSessionId,
        storedSync.itemId,
        storedSync.userId,
        DateTime.fromMillisecondsSinceEpoch(storedSync.lastUpdated.millisecondsSinceEpoch),
        episodeId: storedSync.episodeId,
        initialTimeListening: storedSync.timeListened,
        currentPosition: storedSync.currentTime,
        duration: storedSync.duration,
      );

      await api.getSessionApi().syncLocalSession(session);
      logger(
        'Replayed stored sync ${storedSync.sessionId} as new session $newSessionId.',
        tag: 'SessionRepository',
        level: InfoLevel.debug,
      );

      return true;
    } on DioException catch (e) {
      if (_isMissingLibraryItemSyncError(e)) {
        logger(
          'Keeping stored sync ${storedSync.sessionId} local because item ${storedSync.itemId} was not found on server.',
          tag: 'SessionRepository',
          level: InfoLevel.debug,
        );
        return false;
      }

      logger(
        'Failed to replay stored sync ${storedSync.sessionId} as new session: $e',
        tag: 'SessionRepository',
        level: InfoLevel.warning,
      );
      return false;
    } catch (e) {
      if (_isMissingLibraryItemSyncError(e)) {
        logger(
          'Keeping stored sync ${storedSync.sessionId} local because item ${storedSync.itemId} was not found on server.',
          tag: 'SessionRepository',
          level: InfoLevel.debug,
        );
        return false;
      }

      logger(
        'Failed to replay stored sync ${storedSync.sessionId} as new session: $e',
        tag: 'SessionRepository',
        level: InfoLevel.warning,
      );
      return false;
    }
  }

  bool _isSessionUnavailableSyncError(Object error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      if (statusCode == 404 || statusCode == 409 || statusCode == 410) {
        return true;
      }
    }

    final message = error.toString().toLowerCase();
    return message.contains('session') && (message.contains('not found') || message.contains('404'));
  }

  bool _isMissingLibraryItemSyncError(Object error) {
    if (error is DioException) {
      return error.response?.statusCode == 404;
    }

    final message = error.toString();
    return message.contains('Failed to fetch library item') && message.contains('status code of 404');
  }

  Future<bool> syncClosedSession(StoredSyncEntry storedSync, {String? sessionId}) async {
    final ABSApi? api = ref.read(absApiProvider);
    if (api == null) {
      logger('No API available, cannot sync session.', tag: 'SessionRepository', level: InfoLevel.warning);
      return false;
    }

    final result = await api.getSessionApi().syncLocalSession(
      PlaybackSession(
        id: sessionId ?? storedSync.sessionId,
        userId: storedSync.userId,
        libraryItemId: storedSync.itemId,
        currentTime: storedSync.currentTime,
        timeListening: storedSync.timeListened,
        episodeId: storedSync.episodeId,
        duration: storedSync.duration,
        date: _formatDateString(storedSync.lastUpdated),
        dayOfWeek: _getWeekdayString(storedSync.lastUpdated),
        updatedAt: storedSync.lastUpdated.millisecondsSinceEpoch,
      ),
    );

    logger(
      'Sync closed session ${storedSync.sessionId} with time listened ${storedSync.timeListened}',
      tag: 'SessionRepository',
      level: InfoLevel.debug,
    );

    return result;
  }

  Future<PlaybackSession> createLocalSession(
    String sessionId,
    String itemId,
    String userId,
    DateTime date, {
    String? episodeId,
    double? initialTimeListening,
    double? currentPosition,
    double? duration,
    LibraryItem? localLibraryItem,
  }) async {
    final LibraryItem libraryItem =
        localLibraryItem ?? await ref.read(libraryItemProvider(itemId, episodeId: episodeId).future);
    final selectedEpisode = episodeId == null
        ? null
        : libraryItem.media?.podcastMedia?.episodes?.where((episode) => episode.id == episodeId).firstOrNull;

    final selectedEpisodeTrack = selectedEpisode?.audioFile?.toAudioTrack();
    final selectedEpisodeTitle = selectedEpisode?.title;
    final hasSelectedEpisodeTitle = selectedEpisodeTitle != null && selectedEpisodeTitle.trim().isNotEmpty;
    final double? derivedStartTime = initialTimeListening != null && currentPosition != null
        ? (currentPosition - initialTimeListening).clamp(0.0, double.infinity).toDouble()
        : initialTimeListening;

    final LibraryItem strippedItem = libraryItem.copyWith(
      media: libraryItem.media?.copyWith(
        bookMedia: libraryItem.media?.bookMedia?.copyWith(audioFiles: null, chapters: null),
        podcastMedia: libraryItem.media?.podcastMedia?.copyWith(episodes: null),
      ),
    );

    final calendarDate = ListeningSessionClock(ref.read(currentUserProvider).value?.setting?.timeZone)
        .calendarDate(date);
    PlaybackSession session = PlaybackSession(
      id: sessionId,
      userId: userId,
      libraryId: libraryItem.libraryId!,
      libraryItemId: libraryItem.id,
      libraryItem: strippedItem,
      mediaType: libraryItem.mediaType,
      episodeId: episodeId,
      displayTitle: hasSelectedEpisodeTitle ? selectedEpisodeTitle.trim() : libraryItem.title,
      chapters: episodeId == null ? libraryItem.media?.bookMedia?.chapters : null,
      displayAuthor: libraryItem.authorString,
      coverPath: libraryItem.media?.bookMedia?.coverPath ?? libraryItem.media?.podcastMedia?.coverPath,
      duration: duration ?? libraryItem.media?.duration(episodeId: episodeId),
      playMethod: 0,
      deviceInfo: await PlayerUtils.getDeviceInfo(),
      mediaPlayer: '$appName just_audio',
      date: _formatDateString(calendarDate),
      dayOfWeek: _getWeekdayString(calendarDate),
      timeListening: initialTimeListening,
      startTime: derivedStartTime,
      currentTime: currentPosition,
      startedAt: date
          .subtract(Duration(microseconds: ((initialTimeListening ?? 0) * Duration.microsecondsPerSecond).round()))
          .millisecondsSinceEpoch,
      updatedAt: date.millisecondsSinceEpoch,
      audioTracks:
          libraryItem.media?.bookMedia?.audioFiles?.map((a) => a.toAudioTrack()).whereType<AudioTrack>().toList() ??
          (selectedEpisodeTrack == null ? const <AudioTrack>[] : <AudioTrack>[selectedEpisodeTrack]),
    );

    return session;
  }

  Future<void> updateMediaProgress(String itemId, MediaProgress progress, {String? episodeId}) async {
    final ABSApi? api = ref.read(absApiProvider);
    if (api == null) {
      logger('No API available, cannot update media progress.', tag: 'SessionRepository', level: InfoLevel.warning);
      return Future.value();
    }

    return api.getMeApi().createUpdateMediaProgress(itemId, progress, episodeId: episodeId);
  }
}

String _formatDateString(DateTime date) {
  return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
}

String _getWeekdayString(DateTime date) {
  const List<String> weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
  return weekdays[date.weekday - 1];
}

@Riverpod(keepAlive: true)
SessionRepository sessionRepository(Ref ref) {
  return SessionRepository(ref);
}
