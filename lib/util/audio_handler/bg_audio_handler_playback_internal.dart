part of 'bg_audio_handler.dart';

extension _BGAudioHandlerPlaybackInternal on BGAudioHandler {
  Future<void> _playPodcastEpisodeInternal(
    LibraryItem item,
    Episode episode, {
    int? episodeIndex,
    List<Episode>? orderedEpisodes,
    AutoQueueStart autoQueueStart = const AutoQueueStart.none(),
  }) async {
    _activeMusicLibraryId = null;

    final libraryId = item.libraryId;
    var autoQueueContext = libraryId != null && episodeIndex != null
        ? _AutoQueueRequestContext.podcast(
            libraryId: libraryId,
            podcastItemId: item.id,
            podcastItem: item,
            episodeId: episode.id,
            seededPodcastEpisodes: orderedEpisodes,
          )
        : null;

    setQueueFromPodcastEpisode(item, episode);
    await play();

    if (!_isAutoQueueEnabled) {
      return;
    }

    if (autoQueueStart.type != AutoQueueStartType.none) {
      autoQueueContext = await _buildAutoQueueContextFromStart(item, autoQueueStart);
    }

    if (!_queueItemsMatch(
      leftItemId: _currentMediaItem?.itemId ?? '',
      leftEpisodeId: _currentMediaItem?.episodeId,
      rightItemId: item.id,
      rightEpisodeId: episode.id,
    )) {
      return;
    }

    if (autoQueueContext != null) {
      unawaited(_startAutoQueue(autoQueueContext, QueueItem(itemId: item.id, episodeId: episode.id)));
    }
  }

  Future<bool> _playItemFromPositionInternal({
    required String itemId,
    required String? episodeId,
    required Duration position,
    bool preserveQueue = false,
  }) async {
    _activeMusicLibraryId = null;
    PlayerUtils.enableWakelock(_ref);
    _resetStreamRecoveryState(clearWindow: true);

    final isCurrentItem =
        _currentMediaItem != null &&
        _queueItemsMatch(
          leftItemId: _currentMediaItem!.itemId,
          leftEpisodeId: _currentMediaItem!.episodeId,
          rightItemId: itemId,
          rightEpisodeId: episodeId,
        );

    if (!isCurrentItem) {
      final hasPlaybackToReplace =
          _currentMediaItem != null || queueList.isNotEmpty || _player.processingState != ProcessingState.idle;

      if (hasPlaybackToReplace) {
        await stop(clearQueue: !preserveQueue);
      }

      final targetItem = QueueItem(itemId: itemId, episodeId: episodeId);

      _setQueueTransitionTargetItem(targetItem);
      _setQueueTransitionLoading(true);
      await _updatePlaybackState();

      _lastQueueItem = targetItem;

      try {
        _currentMediaItem = await _ref.read(sessionRepositoryProvider).openSession(itemId, episodeId: episodeId);

        if (_currentMediaItem == null) {
          logger('No media item found for ID: $itemId', tag: 'AudioHandler', level: InfoLevel.error);
          PlayerUtils.disableWakelock(_ref);
          _setQueueTransitionLoading(false, emitMediaWhenEmpty: true);

          return false;
        }

        await _setSource(initialPosition: position, ignoreSavedProgress: true);
      } catch (e, s) {
        logger('Failed to prepare item $itemId for playback: $e\n$s', tag: 'AudioHandler', level: InfoLevel.error);
        _currentMediaItem = null;
        PlayerUtils.disableWakelock(_ref);
        _setQueueTransitionLoading(false, emitMediaWhenEmpty: true);

        return false;
      }
    }

    try {
      _clearSmartRewindPauseMarker();
      await _seekInternal(position);

      _setQueueTransitionLoading(false);

      if (isCastControlActive) {
        await play();
      } else {
        await _syncedPlay();
      }

      TrayManager.update();

      if (!isCurrentItem) {
        _markPendingManualQueueSessionPlayed();
        unawaited(_setupAutoQueueOnResume(itemId: itemId, episodeId: episodeId));
      }

      return true;
    } catch (e, s) {
      logger(
        'Failed to start item $itemId from the requested position: $e\n$s',
        tag: 'AudioHandler',
        level: InfoLevel.error,
      );
      PlayerUtils.disableWakelock(_ref);
      _setQueueTransitionLoading(false, emitMediaWhenEmpty: true);

      return false;
    }
  }

  bool _startMusicQueueIfEnabled({
    required String libraryId,
    required String itemId,
    String? sort,
    int? desc,
    String? filter,
  }) {
    final activeUserId = _ref.read(currentUserProvider).value?.id;
    final isMusic = _ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<bool>(activeUserId, 'music_library_$libraryId', defaultValue: false);
    if (!isMusic) {
      return false;
    }

    _clearAutoQueueState();
    _activeMusicLibraryId = libraryId;
    _activeMusicLibraryFilter = filter;
    unawaited(_queueMusicLibraryItems(libraryId, itemId, sort: sort, desc: desc, filter: filter));
    return true;
  }

  Future<void> _playLibraryItemWithContext(
    LibraryItem item, {
    AutoQueueStart autoQueueStart = const AutoQueueStart.none(),
    String? sort,
    int? desc,
    String? filter,
  }) async {
    if (isReaderNarration) {
      await stop();
    }

    logger(
      'Starting library item playback with auto-queue start type=${autoQueueStart.type.name}, '
      'sourceId=${autoQueueStart.sourceId}, globalIndex=${autoQueueStart.globalIndex}.',
      tag: 'AudioHandler',
      level: InfoLevel.debug,
    );

    setQueueFromLibraryItem(item);
    await play();

    final libraryId = item.libraryId ?? await _resolveLibraryId(item);
    if (autoQueueStart.type == AutoQueueStartType.none &&
        libraryId != null &&
        _startMusicQueueIfEnabled(libraryId: libraryId, itemId: item.id, sort: sort, desc: desc, filter: filter)) {
      return;
    }
    _activeMusicLibraryId = null;

    if (!_isAutoQueueEnabled) {
      logger('Auto queue disabled. Skipping auto-queue setup.', tag: 'AudioHandler', level: InfoLevel.debug);
      return;
    }

    if (!_queueItemsMatch(
      leftItemId: _currentMediaItem?.itemId ?? '',
      leftEpisodeId: _currentMediaItem?.episodeId,
      rightItemId: item.id,
      rightEpisodeId: null,
    )) {
      logger(
        'Auto queue setup skipped because active media does not match requested item ${item.id}.',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
      return;
    }

    if (autoQueueStart.type != AutoQueueStartType.none) {
      final scopedContext = await _buildAutoQueueContextFromStart(item, autoQueueStart);

      if (scopedContext == null) {
        logger(
          'Auto queue scope could not be resolved for ${autoQueueStart.type.name} (sourceId=${autoQueueStart.sourceId}).',
          tag: 'AudioHandler',
          level: InfoLevel.warning,
        );
        return;
      }

      logger(
        'Starting scoped auto queue: type=${autoQueueStart.type.name}, sourceId=${autoQueueStart.sourceId}, '
        'globalIndex=${autoQueueStart.globalIndex}.',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
      unawaited(_startAutoQueue(scopedContext, QueueItem(itemId: item.id)));

      return;
    }

    if (!_isSeriesFallbackAutoQueueEnabled) {
      logger(
        'Auto queue start type is none and outside-source fallback is disabled. Skipping auto queue.',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
      return;
    }

    logger('Attempting fallback series auto queue for item ${item.id}.', tag: 'AudioHandler', level: InfoLevel.debug);

    final fallbackContext = await _buildSeriesFallbackAutoQueueContext(item);

    if (fallbackContext != null) {
      unawaited(_startAutoQueue(fallbackContext, QueueItem(itemId: item.id)));
    } else {
      logger(
        'Fallback series auto queue context could not be resolved for item ${item.id}.',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
    }
  }

  Future<void> _prepareForQueuedItemTransition() async {
    final transitionPosition = position;
    final repository = _ref.read(sessionRepositoryProvider);
    final binding = repository.currentSessionBinding;

    if (binding != null) {
      repository.detachSessionBinding(binding);
    }

    _setQueueTransitionTargetItem(null);
    _setQueueTransitionLoading(true);
    _currentMediaItem = null;
    _currentTrackIndex = 0;

    try {
      if (binding != null) {
        await _syncService.flush(
          positionOverride: transitionPosition,
          sessionClosing: true,
          binding: binding,
          forcePositionSync: true,
        );
      }
    } catch (e) {
      logger('Error preparing queued transition: $e', tag: 'AudioHandler', level: InfoLevel.error);
    }

    try {
      await _safePlayerStop();
    } finally {
      if (binding != null) {
        await repository.closeSessionBinding(binding);
      }
    }
  }

  Future<void> _syncedPlay({
    bool restoreProgress = false,
    bool skipResumeProgressReconcile = false,
    bool reloadSource = false,
  }) async {
    if (_chapterNotificationEnabled) {
      _updateMediaItemForChapterNotification();
    } else {
      mediaItem.add(_currentMediaItem?.toMediaItem(artHeaders: _artRequestHeadersInternal));
    }

    if (_currentMediaItem == null) {
      return Future.value();
    }

    final resumeItem = _currentMediaItem!;
    final playbackGeneration = _sleepTimerPlaybackGeneration;
    final navigationGeneration = _sleepTimerNavigationGeneration;
    final recoveryGeneration = _streamRecoveryGeneration;
    final needsSourceReload =
        reloadSource || _player.processingState == ProcessingState.idle || _streamSourceReloadFuture != null;

    bool isCurrentRequest() {
      return !_isDisposing &&
          identical(_currentMediaItem, resumeItem) &&
          _sleepTimerPlaybackGeneration == playbackGeneration &&
          (!needsSourceReload || _sleepTimerNavigationGeneration == navigationGeneration) &&
          _streamRecoveryGeneration == recoveryGeneration &&
          !isCastControlActive;
    }

    final startPosition = needsSourceReload ? (_streamRecoveryResumePosition ?? position) : position;

    if (needsSourceReload) {
      _streamRecoveryResumePosition = startPosition;

      try {
        await _reloadStreamSource(startPosition, isCurrentRequest);
      } on PlayerException catch (error) {
        if (!isCurrentRequest()) {
          return;
        }

        if (!_streamRecoveryInFlight && _classifyPlaybackError(error) == PlaybackFailureAction.retryStream) {
          _scheduleStreamRecoveryRetry(error, resumeAfterReloadFailure: true);
          return;
        }

        rethrow;
      }

      if (!isCurrentRequest()) {
        return;
      }
    }

    logger(
      'Starting playback for item: ${resumeItem.itemId} (${resumeItem.episodeId ?? 'item'}) from position: $startPosition (restoreProgress=$restoreProgress, castControl=$isCastControlActive)',
      tag: 'AudioHandler',
      level: InfoLevel.info,
    );

    if (restoreProgress && !skipResumeProgressReconcile && !needsSourceReload && !isCastControlActive) {
      unawaited(_reconcileResumeProgressInBackground(resumeItem, startPosition));
    } else if (restoreProgress && skipResumeProgressReconcile) {
      logger(
        'Resume progress reconcile skipped because playback position was manually changed while paused.',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
    }

    await _audioSessionConfigurationFuture;

    if (!isCurrentRequest()) {
      return;
    }

    if (needsSourceReload) {
      _streamRecoveryResumePosition = null;
    }

    unawaited(
      _player.play().catchError((error, stackTrace) {
        logger('Failed to start player playback: $error\\n$stackTrace', tag: 'AudioHandler', level: InfoLevel.error);
      }),
    );
  }

  Future<void> _reconcileResumeProgressInBackground(InternalMedia resumeItem, Duration startPosition) async {
    final activeUserId = _ref.read(currentUserProvider).value?.id;
    final isMusic = _ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<bool>(activeUserId, 'music_library_${resumeItem.libraryId}', defaultValue: false);

    if (isMusic) {
      return;
    }

    final canReachServer = _ref.read(serverReachabilityProvider);

    if (!canReachServer) {
      logger(
        'Server is unreachable, skipping background resume progress reconcile.',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
      return;
    }

    final binding = _ref.read(sessionRepositoryProvider).currentSessionBinding;
    final navigationGeneration = sleepTimerNavigationGeneration;
    final playbackGeneration = sleepTimerPlaybackGeneration;

    if (binding == null || binding.playbackSessionId != resumeItem.sessionId) {
      return;
    }

    bool requestIsCurrent() {
      return isSleepTimerOwnerCurrent(
        media: resumeItem,
        binding: binding,
        navigationGeneration: navigationGeneration,
        playbackGeneration: playbackGeneration,
      );
    }

    const driftThreshold = Duration(seconds: 10);

    try {
      final progress = await _ref
          .read(mediaProgressProvider.notifier)
          .fetchOrRefreshIndividualProgress(resumeItem.itemId, episodeId: resumeItem.episodeId);

      if (!requestIsCurrent()) {
        logger(
          'Background resume reconcile aborted because playback ownership changed.',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
        return;
      }

      if (progress == null) {
        logger(
          'Background resume reconcile: no progress found for item ${resumeItem.itemId} (${resumeItem.episodeId ?? 'item'}), skipping reconcile',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
        return;
      }

      final remotePosition = progress.isFinished
          ? Duration.zero
          : Duration(microseconds: (progress.currentTime * Duration.microsecondsPerSecond).round());
      final positionDrift = (remotePosition - startPosition).abs();

      logger(
        'Background resume reconcile for item: ${resumeItem.itemId} (${resumeItem.episodeId ?? 'item'}), '
        'start position: $startPosition, remote position: $remotePosition, drift: $positionDrift',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );

      if (positionDrift < driftThreshold) {
        return;
      }

      if (!requestIsCurrent()) {
        return;
      }

      logger(
        'Background resume reconcile detected position drift of $positionDrift. '
        'Seeking from start position $startPosition to remote position $remotePosition',
        tag: 'AudioHandler',
        level: InfoLevel.info,
      );

      await _seekWithoutPausedManualMarker(
        () => _queueSleepTimerAwareSeek(remotePosition, internal: true, continuationIsCurrent: requestIsCurrent),
      );
    } catch (e) {
      logger('Background resume reconcile failed: $e', tag: 'AudioHandler', level: InfoLevel.warning);
    }
  }

  Future<void> _queueMusicLibraryItems(
    String libraryId,
    String currentItemId, {
    String? sort,
    int? desc,
    String? filter,
  }) async {
    final api = _ref.read(absApiProvider);

    if (api == null) {
      return;
    }

    try {
      final request = LibraryItemsRequest(limit: 1000, page: 0, sort: sort, desc: desc, filter: filter);

      final response = await api.getLibraryApi().getLibraryItems(libraryId, request, extra: const {'noCache': true});

      final data = response.data;

      if (data != null && data.results.isNotEmpty) {
        final total = data.total ?? data.results.length;
        final targetSize = (total / 2).round().clamp(1, 20);

        final otherItems = data.results.where((item) => item.id != currentItemId).toList();

        otherItems.shuffle(); // Randomize!

        final itemsToQueue = otherItems.take(targetSize).toList();

        for (final item in itemsToQueue) {
          addToQueue(QueueItem(itemId: item.id), displayInfo: _displayInfoFromLibraryItem(item), markAsManual: false);
        }
      }
    } catch (e) {
      logger('Failed to queue music library items: $e', tag: 'AudioHandler', level: InfoLevel.warning);
    }
  }
}
