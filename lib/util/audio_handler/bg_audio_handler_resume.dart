part of 'bg_audio_handler.dart';

extension _BGAudioHandlerResume on BGAudioHandler {
  Future<void> _applySleepTimerAutoRewindNowInternal() async {
    if (_currentMediaItem == null) {
      return;
    }

    final rewindMinutes = _ref
        .read(settingsManagerProvider.notifier)
        .getGlobalSetting<int>(SettingKeys.sleepTimerAutoRewindMinutes);

    if (rewindMinutes <= 0) {
      return;
    }

    final rewindBy = Duration(minutes: rewindMinutes);
    final currentPosition = position;
    final targetPosition = _rewindPosition(currentPosition, rewindBy);
    if (targetPosition >= currentPosition) {
      return;
    }

    await _seekInternal(targetPosition);

    final currentPositionSeconds = targetPosition.inMicroseconds / Duration.microsecondsPerSecond;
    final canReachServer = _ref.read(serverReachabilityProvider);

    try {
      await _ref
          .read(sessionRepositoryProvider)
          .syncOpenSession(currentPositionSeconds, 0.3, canReachServer: canReachServer);
    } catch (e) {
      logger('Failed to sync sleep timer rewind before stop: $e', tag: 'AudioHandler', level: InfoLevel.warning);
    }

    logger(
      'Applied sleep timer auto-rewind (${rewindBy.inMinutes} min) before stop at ${targetPosition.inSeconds}s.',
      tag: 'AudioHandler',
      level: InfoLevel.debug,
    );
  }

  Future<bool> _playLastPlayedInternal({
    required bool requireStartupSettingEnabled,
    required bool resumeCurrentIfPaused,
  }) {
    if (requireStartupSettingEnabled) {
      final autoPlayEnabled = _ref
          .read(settingsManagerProvider.notifier)
          .getGlobalSetting<bool>(SettingKeys.autoPlayLastPlayedOnLaunch);
      if (!autoPlayEnabled) {
        return Future<bool>.value(false);
      }
    }

    final activePlayback = _lastPlayedPlaybackFuture;
    if (activePlayback != null) {
      logger('Joining active last played playback request.', tag: 'AudioHandler', level: InfoLevel.debug);
      return activePlayback;
    }

    late final Future<bool> playback;
    playback = _performPlayLastPlayed(resumeCurrentIfPaused: resumeCurrentIfPaused).whenComplete(() {
      if (identical(_lastPlayedPlaybackFuture, playback)) {
        _lastPlayedPlaybackFuture = null;
      }
    });
    _lastPlayedPlaybackFuture = playback;
    return playback;
  }

  Future<bool> _performPlayLastPlayed({required bool resumeCurrentIfPaused}) async {
    if (_currentMediaItem != null) {
      if (resumeCurrentIfPaused && !playerControlState.playing) {
        await play();
        return true;
      }
      return false;
    }

    final canPreserveRestoredManualQueue = queueList.isNotEmpty && queueList.every((entry) => !entry.autoQueued);
    if (playerControlState.playing ||
        _queueTransitionLoading ||
        (queueList.isNotEmpty && !canPreserveRestoredManualQueue)) {
      return false;
    }

    _setQueueTransitionLoading(true);
    await _updatePlaybackState();

    try {
      final activeUserId = await _readActiveUserId();
      final lastPlayedItem = await _readLastPlayedQueueItemForActiveUser(explicitUserId: activeUserId);
      if (lastPlayedItem == null) {
        _setQueueTransitionLoading(false);
        return false;
      }
      _setQueueTransitionTargetItem(lastPlayedItem);

      try {
        await _ref.read(currentUserProvider.future);
        final account = await _ref.read(activeAccountProvider.future);
        if (account?.localAccountId != activeUserId) {
          _setQueueTransitionLoading(false);
          return false;
        }
      } catch (error) {
        logger(
          'Failed to initialize the active user before last-played progress refresh: $error',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
      }

      final progress = await _ref
          .read(mediaProgressProvider.notifier)
          .fetchOrRefreshIndividualProgress(
            lastPlayedItem.itemId,
            episodeId: lastPlayedItem.episodeId,
            userId: activeUserId,
          );

      if (activeUserId != _activeUserId || _isDisposing) {
        _setQueueTransitionLoading(false);
        return false;
      }
      if (progress?.isFinished ?? false) {
        logger(
          'Last played item ${lastPlayedItem.itemId} is finished. Skipping resume.',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
        _setQueueTransitionLoading(false);
        return false;
      }

      final resumePosition = Duration(
        microseconds: ((progress?.currentTime ?? 0) * Duration.microsecondsPerSecond).round(),
      );

      await playItemFromPosition(
        itemId: lastPlayedItem.itemId,
        episodeId: lastPlayedItem.episodeId,
        position: resumePosition,
        preserveQueue: canPreserveRestoredManualQueue,
      );

      return _currentMediaItem != null;
    } catch (e, s) {
      logger('Failed to resume last played item: $e\n$s', tag: 'AudioHandler', level: InfoLevel.error);
      _setQueueTransitionLoading(false, emitMediaWhenEmpty: true);
      PlayerUtils.disableWakelock(_ref);
      return false;
    }
  }

  Future<bool> _playLastPlayedIfEnabledOnStartupInternal() {
    return _playLastPlayedInternal(requireStartupSettingEnabled: true, resumeCurrentIfPaused: false);
  }

  Future<void> _handleActiveUserIdEmission(String? activeUserId, {required bool stopPlayback}) async {
    if (stopPlayback) {
      _lastPlayedMiniPlayerRestoreGeneration += 1;
      _serverQueueSyncTimer?.cancel();
      _queueIntentPersistenceTimer?.cancel();
      await _persistQueueIntent();
      _queueIntentPersistenceTimer?.cancel();
      _skipQueueIntentPersistence = true;

      try {
        if (_currentMediaItem != null || queueList.isNotEmpty || _queueTransitionLoading) {
          await stop(clearQueue: true);
        }
      } finally {
        _queueIntentPersistenceTimer?.cancel();
        _skipQueueIntentPersistence = false;
      }

      _lastQueueItem = null;
      _restoredMediaItem = null;
      _restoredPosition = Duration.zero;
      _setLastPlayedMiniPlayerSnapshot(null);
      _serverQueueChanges = null;
      _queueItemDetailsCache.clear();
      _queueOwnerId = null;
    }

    if (_isDisposing || _observedActiveUserId != activeUserId) {
      return;
    }

    if (activeUserId == null) {
      unawaited(_androidAutoHandleSignedOutIfAutomotive());
      return;
    }

    await _restoreQueueIntent(activeUserId);
    if (_isDisposing || _observedActiveUserId != activeUserId) {
      _serverQueueChanges = null;
      return;
    }

    _queueOwnerId = activeUserId;
    _scheduleServerQueueSync();
    unawaited(_androidAutoAuthenticationChanged(this, authenticated: true));
    unawaited(
      _restoreLastPlayedMiniPlayerIfEnabledInternal(explicitUserId: activeUserId)
          .catchError((Object error, StackTrace stack) {
            logger('Failed to restore the mini player: $error\n$stack', tag: 'AudioHandler', level: InfoLevel.warning);
          }),
    );
  }

  Future<void> _restoreLastPlayedMiniPlayerIfEnabledInternal({String? explicitUserId}) async {
    final userId = await _readActiveUserId(explicitUserId: explicitUserId);
    if (userId == null || userId.isEmpty || _currentMediaItem != null || _queueTransitionLoading) {
      return;
    }

    final activeRestore = _lastPlayedMiniPlayerRestoreFuture;
    if (activeRestore != null &&
        _lastPlayedMiniPlayerRestoreUserId == userId &&
        _lastPlayedMiniPlayerRestoreActiveGeneration == _lastPlayedMiniPlayerRestoreGeneration) {
      await activeRestore;
      return;
    }

    final generation = ++_lastPlayedMiniPlayerRestoreGeneration;
    final restore = _performLastPlayedMiniPlayerRestore(userId: userId, generation: generation);
    _lastPlayedMiniPlayerRestoreUserId = userId;
    _lastPlayedMiniPlayerRestoreActiveGeneration = generation;
    _lastPlayedMiniPlayerRestoreFuture = restore;

    try {
      await restore;
    } finally {
      if (identical(_lastPlayedMiniPlayerRestoreFuture, restore)) {
        _lastPlayedMiniPlayerRestoreFuture = null;
        _lastPlayedMiniPlayerRestoreUserId = null;
        _lastPlayedMiniPlayerRestoreActiveGeneration = null;
      }
    }
  }

  Future<void> _performLastPlayedMiniPlayerRestore({required String userId, required int generation}) async {
    final lastPlayedItem = await _readLastPlayedQueueItemForActiveUser(explicitUserId: userId);
    if (lastPlayedItem == null) {
      return;
    }

    final rawSnapshot = await _readLastPlayedMiniPlayerSnapshotRawForActiveUser(explicitUserId: userId);
    final snapshot = LastPlayedMiniPlayerSnapshot.fromRawJson(rawSnapshot);
    if (snapshot == null) {
      return;
    }

    final progress = await _ref
        .read(mediaProgressProvider.notifier)
        .fetchOrRefreshIndividualProgress(lastPlayedItem.itemId, episodeId: lastPlayedItem.episodeId, userId: userId);

    if (!_canPublishLastPlayedMiniPlayerRestore(userId: userId, generation: generation)) {
      return;
    }

    final coverAsset = _resolveLastPlayedCover(
      userId: userId,
      itemId: lastPlayedItem.itemId,
      savedCover: snapshot.cover,
    );
    final finalSnapshot = LastPlayedMiniPlayerSnapshot(
      itemId: lastPlayedItem.itemId,
      episodeId: lastPlayedItem.episodeId,
      title: snapshot.title,
      subtitle: snapshot.subtitle,
      author: snapshot.author,
      cover: coverAsset?.resolvedUri() ?? snapshot.cover,
      coverAsset: coverAsset,
    );

    final isEnabled = _ref
        .read(settingsManagerProvider.notifier)
        .getGlobalSetting<bool>(SettingKeys.showLastPlayedMiniPlayerAlways);

    final resumePosition = progress != null
        ? Duration(microseconds: (progress.currentTime * Duration.microsecondsPerSecond).round())
        : Duration.zero;
    final totalDuration = progress != null
        ? Duration(microseconds: (progress.duration * Duration.microsecondsPerSecond).round())
        : Duration.zero;

    _lastQueueItem = lastPlayedItem;
    _restoredPosition = resumePosition;
    final artHeaders = _artRequestHeadersFor(finalSnapshot.coverAsset);
    _restoredMediaItem = MediaItem(
      id: finalSnapshot.episodeId ?? finalSnapshot.itemId,
      album: finalSnapshot.subtitle ?? finalSnapshot.author ?? '',
      title: finalSnapshot.title,
      displayTitle: finalSnapshot.title,
      artist: finalSnapshot.author,
      displaySubtitle: finalSnapshot.subtitle,
      duration: totalDuration > Duration.zero ? totalDuration : null,
      isLive: false,
      artUri: notificationArtworkUri(finalSnapshot.cover),
      artHeaders: artHeaders.isEmpty ? null : artHeaders,
    );
    _setLastPlayedMiniPlayerSnapshot(isEnabled ? finalSnapshot : null);

    mediaItem.add(_restoredMediaItem);
    unawaited(_updatePlaybackState());
  }

  CoverAsset? _resolveLastPlayedCover({required String userId, required String itemId, required Uri? savedCover}) {
    if (savedCover?.scheme == 'file' || _ref.read(activeAccountProvider).value?.localAccountId != userId) {
      return null;
    }

    final backend = _ref.read(activeBackendProvider);
    return backend?.restoreItemCover(itemId, savedCover: savedCover);
  }

  bool _canPublishLastPlayedMiniPlayerRestore({required String userId, required int generation}) {
    final observedUserId = _observedActiveUserId;
    return !_isDisposing &&
        generation == _lastPlayedMiniPlayerRestoreGeneration &&
        (observedUserId == null || observedUserId == userId) &&
        _currentMediaItem == null &&
        queueList.isEmpty &&
        !_queueTransitionLoading;
  }

  Future<QueueItem?> _readLastPlayedQueueItemForActiveUser({String? explicitUserId}) async {
    final userId = await _readActiveUserId(explicitUserId: explicitUserId);
    if (userId == null || userId.isEmpty) {
      return null;
    }

    final db = _ref.read(appDatabaseProvider);
    final rawLastPlayed = (await db.getUserSetting(userId, SettingKeys.lastPlayedQueueItem))?.value;
    return _decodeLastPlayedQueueItem(rawLastPlayed);
  }

  Future<String?> _readActiveUserId({String? explicitUserId}) async {
    final currentUserId = explicitUserId ?? _activeUserId;
    if (currentUserId != null && currentUserId.isNotEmpty) {
      return currentUserId;
    }

    try {
      return (await _ref.read(appDatabaseProvider).getGlobalSetting('activeUserId'))?.value.trim();
    } catch (_) {
      return null;
    }
  }

  Future<String?> _readLastPlayedMiniPlayerSnapshotRawForActiveUser({String? explicitUserId}) async {
    var userId = explicitUserId ?? _activeUserId;
    if (userId == null || userId.isEmpty) {
      try {
        userId = (await _ref.read(appDatabaseProvider).getGlobalSetting('activeUserId'))?.value.trim();
      } catch (_) {}
    }
    if (userId == null || userId.isEmpty) {
      return null;
    }

    final db = _ref.read(appDatabaseProvider);
    return (await db.getUserSetting(userId, SettingKeys.lastPlayedMiniPlayerSnapshot))?.value;
  }

  void _clearSmartRewindPauseMarker() {
    _pausedAt = null;
    _pausedItemId = null;
    _pausedEpisodeId = null;
  }

  void _clearPausedManualSeekMarker() {
    _pausedManualSeekPosition = null;
    _pausedManualSeekItemId = null;
    _pausedManualSeekEpisodeId = null;
  }

  void _markPausedManualSeek(Duration targetPosition) {
    if (_currentMediaItem == null) {
      _clearPausedManualSeekMarker();
      return;
    }

    _pausedManualSeekPosition = targetPosition;
    _pausedManualSeekItemId = _currentMediaItem!.itemId;
    _pausedManualSeekEpisodeId = _currentMediaItem!.episodeId;
  }

  bool _hasPausedManualSeekMarkerForItem({required String itemId, required String? episodeId}) {
    final markedPosition = _pausedManualSeekPosition;
    if (markedPosition == null) {
      return false;
    }

    return _queueItemsMatch(
      leftItemId: _pausedManualSeekItemId ?? '',
      leftEpisodeId: _pausedManualSeekEpisodeId,
      rightItemId: itemId,
      rightEpisodeId: episodeId,
    );
  }

  bool _consumePausedManualSeekMarkerForCurrentItem() {
    final currentMedia = _currentMediaItem;
    if (currentMedia == null) {
      _clearPausedManualSeekMarker();
      return false;
    }

    final markedPosition = _pausedManualSeekPosition;
    final hasMarker = _hasPausedManualSeekMarkerForItem(itemId: currentMedia.itemId, episodeId: currentMedia.episodeId);

    if (hasMarker) {
      logger(
        'Skipping resume progress reconcile after paused manual seek to $markedPosition.',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
    }

    _clearPausedManualSeekMarker();
    return hasMarker;
  }

  Future<void> _seekWithoutPausedManualMarker(Future<void> Function() action) async {
    _internalSeekGuardDepth += 1;
    try {
      await action();
    } finally {
      _internalSeekGuardDepth -= 1;
    }
  }

  void _recordPausedPlaybackMarker() {
    if (_currentMediaItem == null) {
      _clearSmartRewindPauseMarker();
      return;
    }

    _pausedAt = DateTime.now();
    _pausedItemId = _currentMediaItem!.itemId;
    _pausedEpisodeId = _currentMediaItem!.episodeId;
  }

  bool _hasPauseMarkerForCurrentItem() {
    if (_currentMediaItem == null || _pausedAt == null) {
      return false;
    }

    return _queueItemsMatch(
      leftItemId: _currentMediaItem!.itemId,
      leftEpisodeId: _currentMediaItem!.episodeId,
      rightItemId: _pausedItemId ?? '',
      rightEpisodeId: _pausedEpisodeId,
    );
  }

  Duration _smartRewindDurationForPause(Duration pausedFor) {
    final settingManager = _ref.read(settingsManagerProvider.notifier);

    final shortPauseThresholdSeconds = settingManager.getGlobalSetting<int>(
      SettingKeys.smartRewindShortPauseThresholdSeconds,
    );
    final longPauseThresholdSeconds = settingManager.getGlobalSetting<int>(
      SettingKeys.smartRewindLongPauseThresholdSeconds,
    );

    final shortThreshold = shortPauseThresholdSeconds < 1 ? 1 : shortPauseThresholdSeconds;
    final longThresholdSeed = longPauseThresholdSeconds < 1 ? shortThreshold : longPauseThresholdSeconds;
    final longThreshold = longThresholdSeed < shortThreshold ? shortThreshold : longThresholdSeed;

    final shortRewindSeconds = settingManager.getGlobalSetting<int>(SettingKeys.smartRewindShortRewindSeconds);
    final mediumRewindSeconds = settingManager.getGlobalSetting<int>(SettingKeys.smartRewindMediumRewindSeconds);
    final longRewindSeconds = settingManager.getGlobalSetting<int>(SettingKeys.smartRewindLongRewindSeconds);

    final shortRewind = shortRewindSeconds < 1 ? 1 : shortRewindSeconds;
    final mediumRewind = mediumRewindSeconds < 1 ? shortRewind : mediumRewindSeconds;
    final longRewind = longRewindSeconds < 1 ? mediumRewind : longRewindSeconds;

    final pausedSeconds = pausedFor.inSeconds;
    if (pausedSeconds <= shortThreshold) {
      return Duration(seconds: shortRewind);
    }
    if (pausedSeconds <= longThreshold) {
      return Duration(seconds: mediumRewind);
    }
    return Duration(seconds: longRewind);
  }

  Future<void> _applySmartRewindOnResumeIfNeeded() async {
    if (_currentMediaItem == null || playerControlState.playing) {
      return;
    }

    if (!_hasPauseMarkerForCurrentItem()) {
      _clearSmartRewindPauseMarker();
      return;
    }

    final settingManager = _ref.read(settingsManagerProvider.notifier);
    final smartRewindEnabled = settingManager.getGlobalSetting<bool>(SettingKeys.smartRewindEnabled);
    if (!smartRewindEnabled) {
      _clearSmartRewindPauseMarker();
      return;
    }

    final pausedAt = _pausedAt;
    if (pausedAt == null) {
      _clearSmartRewindPauseMarker();
      return;
    }

    final pausedFor = DateTime.now().difference(pausedAt);
    final rewindBy = _smartRewindDurationForPause(pausedFor);
    final currentPosition = position;

    if (rewindBy <= Duration.zero || currentPosition <= Duration.zero) {
      _clearSmartRewindPauseMarker();
      return;
    }

    final targetPosition = _rewindPosition(currentPosition, rewindBy);

    if (targetPosition < currentPosition) {
      await _seekWithoutPausedManualMarker(() => _seekInternal(targetPosition));
      logger(
        'Applied smart rewind (${rewindBy.inSeconds}s) after pause (${pausedFor.inSeconds}s).',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
    }

    _clearSmartRewindPauseMarker();
  }

  Future<void> _persistLastPlayedQueueItem({required String itemId, String? episodeId}) async {
    var userId = _ref.read(currentUserProvider).value?.id;
    if (userId == null || userId.isEmpty) {
      try {
        userId = (await _ref.read(appDatabaseProvider).getGlobalSetting('activeUserId'))?.value.trim();
      } catch (_) {}
    }
    if (userId == null || userId.isEmpty) {
      return;
    }

    final db = _ref.read(appDatabaseProvider);
    final payload = jsonEncode(<String, dynamic>{'itemId': itemId, 'episodeId': episodeId});

    try {
      await db.setUserSetting(userId, SettingKeys.lastPlayedQueueItem, payload);
    } catch (e, s) {
      logger(
        'Failed to persist last played item for user $userId: $e\\n$s',
        tag: 'AudioHandler',
        level: InfoLevel.warning,
      );
    }
  }

  Future<void> _persistLastPlayedMiniPlayerSnapshot(InternalMedia mediaItem) async {
    var userId = _activeUserId;
    if (userId == null || userId.isEmpty) {
      try {
        userId = (await _ref.read(appDatabaseProvider).getGlobalSetting('activeUserId'))?.value.trim();
      } catch (_) {}
    }
    if (userId == null || userId.isEmpty) {
      return;
    }

    final db = _ref.read(appDatabaseProvider);
    final snapshot = LastPlayedMiniPlayerSnapshot.fromMedia(mediaItem);

    try {
      await db.setUserSetting(userId, SettingKeys.lastPlayedMiniPlayerSnapshot, snapshot.toRawJson());
    } catch (e, s) {
      logger(
        'Failed to persist mini player snapshot for user $userId: $e\n$s',
        tag: 'AudioHandler',
        level: InfoLevel.warning,
      );
    }
  }

  QueueItem? _decodeLastPlayedQueueItem(String? rawValue) {
    if (rawValue == null || rawValue.trim().isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(rawValue);
      if (decoded is! Map) {
        return null;
      }

      final itemIdValue = decoded['itemId'];
      if (itemIdValue is! String || itemIdValue.trim().isEmpty) {
        return null;
      }

      final episodeIdValue = decoded['episodeId'];
      final episodeId = episodeIdValue is String && episodeIdValue.trim().isNotEmpty ? episodeIdValue.trim() : null;

      return QueueItem(itemId: itemIdValue.trim(), episodeId: episodeId);
    } catch (e) {
      logger('Failed to decode last played item payload: $e', tag: 'AudioHandler', level: InfoLevel.warning);
      return null;
    }
  }
}
