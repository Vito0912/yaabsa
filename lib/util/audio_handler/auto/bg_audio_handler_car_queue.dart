part of '../bg_audio_handler.dart';

const int _androidCarQueueMaxItems = 100;
const int _androidCarChapterWindowSize = 150;
const int _androidCarChapterLeadingWindow = 30;

enum _AndroidCarQueueMode { none, queue, chapters }

extension _BGAudioHandlerCarQueue on BGAudioHandler {
  bool get _supportsCarQueue => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  void _scheduleAndroidCarQueueSync({bool force = false}) {
    if (_isDisposing || !_supportsCarQueue) {
      return;
    }

    final generation = ++_carQueueSyncGeneration;
    unawaited(_syncAndroidCarQueue(generation: generation, force: force));
  }

  Future<void> _syncAndroidCarQueue({required int generation, required bool force}) async {
    final currentMedia = _currentMediaItem;
    if (currentMedia == null) {
      _clearAndroidCarQueue();
      return;
    }

    if (queueList.isNotEmpty) {
      await _publishCarPlaybackQueue(
        currentMedia: currentMedia,
        upcomingEntries: queueList.take(_androidCarQueueMaxItems - 1).toList(growable: false),
        generation: generation,
        force: force,
      );
      return;
    }

    final chapters = currentMedia.chapters ?? const <InternalChapter>[];
    if (chapters.length > 1) {
      await _publishCarChaptersQueue(
        currentMedia: currentMedia,
        chapters: chapters,
        generation: generation,
        force: force,
      );
      return;
    }

    _clearAndroidCarQueue();
  }

  void _clearAndroidCarQueue() {
    if (_carQueueMode == _AndroidCarQueueMode.none && _carQueueActiveIndex == null && _carQueueSignature == null) {
      return;
    }

    _commitCarQueue(
      mode: _AndroidCarQueueMode.none,
      title: '',
      items: const <MediaItem>[],
      activeIndex: null,
      signature: null,
    );
  }

  Future<void> _publishCarPlaybackQueue({
    required InternalMedia currentMedia,
    required List<PlayerQueueEntry> upcomingEntries,
    required int generation,
    required bool force,
  }) async {
    final title = currentAppLocalizations().headingQueue;
    final entryKeys = upcomingEntries.map((entry) => '${entry.id}:${entry.displayInfo.title ?? ''}').join('|');
    final signature = 'queue|$title|${currentMedia.id}|${currentMedia.title}|$entryKeys';

    if (!force && _carQueueMode == _AndroidCarQueueMode.queue && signature == _carQueueSignature) {
      _setCarQueueActiveIndex(0);
      return;
    }

    final rawItems = <MediaItem>[_buildCurrentCarQueueItem(currentMedia)];

    for (final entry in upcomingEntries) {
      final item = await _buildUpcomingCarQueueItem(entry);
      if (_isCarQueueSyncStale(generation)) {
        return;
      }

      rawItems.add(item);
    }

    final preparedItems = await prepareAndroidCarArtwork(rawItems, packageName: packageInfo.packageName);
    if (_isCarQueueSyncStale(generation)) {
      return;
    }

    _commitCarQueue(
      mode: _AndroidCarQueueMode.queue,
      title: title,
      items: preparedItems,
      activeIndex: 0,
      signature: signature,
      entries: upcomingEntries,
    );
  }

  Future<void> _publishCarChaptersQueue({
    required InternalMedia currentMedia,
    required List<InternalChapter> chapters,
    required int generation,
    required bool force,
  }) async {
    final activeChapterIndex = _activeChapterIndex(currentMedia, chapters, position);
    final windowStart = chapters.length <= _androidCarChapterWindowSize
        ? 0
        : (activeChapterIndex - _androidCarChapterLeadingWindow)
              .clamp(0, chapters.length - _androidCarChapterWindowSize)
              .toInt();
    final windowEnd = math.min(chapters.length, windowStart + _androidCarChapterWindowSize);
    final visibleChapters = List<InternalChapter>.unmodifiable(chapters.sublist(windowStart, windowEnd));
    final activeIndex = (activeChapterIndex - windowStart).clamp(0, visibleChapters.length - 1).toInt();

    final title = currentAppLocalizations().navChapters;
    final signature = 'chapters|$title|${currentMedia.id}|$windowStart|${visibleChapters.length}|${chapters.length}';

    if (!force && _carQueueMode == _AndroidCarQueueMode.chapters && signature == _carQueueSignature) {
      _setCarQueueActiveIndex(activeIndex);
      return;
    }

    final artworkUri = await _prepareCurrentCarArtworkUri(currentMedia);
    if (_isCarQueueSyncStale(generation)) {
      return;
    }

    final untitledLabel = currentAppLocalizations().untitledChapter;
    final chapterItems = List<MediaItem>.generate(visibleChapters.length, (offset) {
      final chapter = visibleChapters[offset];
      final trimmedTitle = chapter.title.trim();
      final chapterTitle = trimmedTitle.isNotEmpty ? trimmedTitle : untitledLabel;
      final timeRange = '${chapter.start.toDuration.toHhMmString()} - ${chapter.end.toDuration.toHhMmString()}';

      return MediaItem(
        id: 'aa/queue/chapter/${currentMedia.id}/${windowStart + offset}',
        title: chapterTitle,
        displayTitle: chapterTitle,
        artist: timeRange,
        displaySubtitle: timeRange,
        duration: math.max(0.0, chapter.end - chapter.start).toDuration,
        playable: true,
        artUri: artworkUri,
      );
    }, growable: false);

    _commitCarQueue(
      mode: _AndroidCarQueueMode.chapters,
      title: title,
      items: chapterItems,
      activeIndex: activeIndex,
      signature: signature,
      chapters: visibleChapters,
      chapterWindowStart: windowStart,
    );
  }

  void _commitCarQueue({
    required _AndroidCarQueueMode mode,
    required String title,
    required List<MediaItem> items,
    required int? activeIndex,
    required String? signature,
    List<PlayerQueueEntry> entries = const <PlayerQueueEntry>[],
    List<InternalChapter> chapters = const <InternalChapter>[],
    int chapterWindowStart = 0,
  }) {
    _carQueueMode = mode;
    _carQueueEntries = entries;
    _carQueueChapters = chapters;
    _carQueueChapterWindowStart = chapterWindowStart;
    _carQueueActiveIndex = activeIndex;
    _carQueueSignature = signature;

    if (!_isDisposing && !queueTitle.isClosed) {
      queueTitle.add(title);
    }

    if (!_isDisposing && !queue.isClosed) {
      queue.add(items);
    }

    unawaited(_updatePlaybackState());
  }

  void _setCarQueueActiveIndex(int? nextIndex) {
    if (_carQueueActiveIndex == nextIndex) {
      return;
    }

    _carQueueActiveIndex = nextIndex;
    unawaited(_updatePlaybackState());
  }

  void _handleAndroidCarChapterChanged(InternalChapter? chapter) {
    if (_isDisposing || !_supportsCarQueue || _carQueueMode != _AndroidCarQueueMode.chapters) {
      return;
    }

    final currentMedia = _currentMediaItem;
    final chapters = currentMedia?.chapters;
    if (currentMedia == null || chapters == null || chapters.length <= 1) {
      return;
    }

    final matchedIndex = chapter == null ? -1 : chapters.indexOf(chapter);
    final activeIndex = matchedIndex >= 0 ? matchedIndex : _activeChapterIndex(currentMedia, chapters, position);
    final windowEnd = _carQueueChapterWindowStart + _carQueueChapters.length;

    if (activeIndex < _carQueueChapterWindowStart || activeIndex >= windowEnd) {
      _scheduleAndroidCarQueueSync();
      return;
    }

    _setCarQueueActiveIndex(activeIndex - _carQueueChapterWindowStart);
  }

  Future<void> _handleAndroidCarSkipToQueueItem(int index) async {
    if (_isDisposing || _currentMediaItem == null || index < 0) {
      return;
    }

    if (_carQueueMode == _AndroidCarQueueMode.chapters) {
      await _skipToCarChapterIndex(index);
      return;
    }

    if (_carQueueMode == _AndroidCarQueueMode.queue) {
      await _skipToCarPlaybackQueueIndex(index);
    }
  }

  Future<void> _skipToCarChapterIndex(int index) async {
    if (index >= _carQueueChapters.length) {
      return;
    }

    final chapter = _carQueueChapters[index];
    final targetPosition = chapter.start.toDuration;
    final fromPosition = position;
    final navigationGeneration = ++_sleepTimerNavigationGeneration;

    _carQueueActiveIndex = index;
    await _seekInternal(targetPosition);

    _ref
        .read(sleepTimerHandlerProvider.notifier)
        .handlePlaybackNavigation(targetPosition, navigationGeneration: navigationGeneration);
    unawaited(
      PlayerHistoryHandler.addPlayerHistory(
        PlayerHistoryType.seek,
        position: targetPosition,
        details: <String, Object?>{
          'fromPosition': fromPosition.inSeconds,
          'toPosition': targetPosition.inSeconds,
          'chapterTitle': chapter.title,
        },
      ),
    );

    if (!playerControlState.playing) {
      await play();
    }
  }

  Future<void> _skipToCarPlaybackQueueIndex(int index) async {
    if (index == 0) {
      if (!playerControlState.playing) {
        await play();
      }
      return;
    }

    final entryOffset = index - 1;
    if (entryOffset >= _carQueueEntries.length) {
      return;
    }

    final selectedEntry = _carQueueEntries[entryOffset];
    final liveIndex = queueList.indexWhere((entry) => entry.id == selectedEntry.id);
    if (liveIndex < 0) {
      return;
    }

    if (liveIndex > 0) {
      _reorderQueueInternal(liveIndex, 0);
    }

    final currentMedia = _currentMediaItem;
    final matchesCurrent =
        currentMedia != null &&
        _queueItemsMatch(
          leftItemId: selectedEntry.item.itemId,
          leftEpisodeId: selectedEntry.item.episodeId,
          rightItemId: currentMedia.itemId,
          rightEpisodeId: currentMedia.episodeId,
        );

    _forceQueueSwitchOnNextPlay = true;
    if (matchesCurrent) {
      _ignoreProgressOnNextPlay = true;
    }
    await play();
  }

  MediaItem _buildCurrentCarQueueItem(InternalMedia currentMedia) {
    final subtitle = _firstNonEmptyCarText([currentMedia.subtitle, currentMedia.author]);

    return MediaItem(
      id: 'aa/queue/current/${currentMedia.id}',
      title: currentMedia.title,
      displayTitle: currentMedia.title,
      artist: subtitle,
      displaySubtitle: subtitle,
      duration: currentMedia.totalDuration,
      playable: true,
      artUri: _carArtworkUriForCurrentMedia(currentMedia),
    );
  }

  Future<MediaItem> _buildUpcomingCarQueueItem(PlayerQueueEntry entry) async {
    var title = entry.displayInfo.title?.trim();
    var subtitle = _firstNonEmptyCarText([entry.displayInfo.subtitle, entry.displayInfo.author]);

    if (title == null || title.isEmpty) {
      final item = await resolveQueueLibraryItem(entry.item.itemId);
      if (item != null) {
        final episodeId = entry.item.episodeId;
        final episode = episodeId == null
            ? null
            : item.media?.podcastMedia?.episodes?.where((candidate) => candidate.id == episodeId).firstOrNull;
        title = _firstNonEmptyCarText([episode?.title, item.title]);
        subtitle ??= _firstNonEmptyCarText([episode != null ? item.title : item.subtitle, item.authorString]);
      }
    }

    final displayTitle = (title != null && title.isNotEmpty) ? title : entry.item.itemId;
    final download = await _androidAutoStoredDownload(entry.item.itemId, episodeId: entry.item.episodeId);
    final downloadArtUri = download == null
        ? null
        : await _androidAutoDownloadCoverUri(download, userId: _activeUserId ?? _observedActiveUserId);

    return MediaItem(
      id: 'aa/queue/entry/${entry.id}',
      title: displayTitle,
      displayTitle: displayTitle,
      artist: subtitle,
      displaySubtitle: subtitle,
      playable: true,
      artUri: downloadArtUri ?? _carQueueRemoteCoverUriForItemId(entry.item.itemId),
    );
  }

  Uri? _carArtworkUriForCurrentMedia(InternalMedia currentMedia) {
    final coverUri = currentMedia.cover;
    if (coverUri != null && coverUri.scheme == 'file') {
      return coverUri;
    }

    return _carQueueRemoteCoverUriForItemId(currentMedia.itemId);
  }

  Uri? _carQueueRemoteCoverUriForItemId(String itemId) {
    if (Platform.isAndroid) {
      return _androidAutoCoverUriForItemId(itemId);
    }

    if (itemId.trim().isEmpty) {
      return null;
    }

    final api = _ref.read(absApiProvider);
    if (api == null) {
      return null;
    }

    final rawCoverUri = api.getLibraryItemApi().getCoverUri(itemId);
    final sizedUri = notificationArtworkUri(rawCoverUri) ?? rawCoverUri;
    final token = _ref.read(currentUserProvider).value?.preferredAuthToken?.trim();

    if (token == null || token.isEmpty) {
      return sizedUri;
    }

    final nextQuery = <String, String>{...sizedUri.queryParameters};
    nextQuery.putIfAbsent('token', () => token);
    return sizedUri.replace(queryParameters: nextQuery);
  }

  Future<Uri?> _prepareCurrentCarArtworkUri(InternalMedia currentMedia) async {
    final artworkUri = _carArtworkUriForCurrentMedia(currentMedia);
    if (artworkUri == null || artworkUri.scheme != 'file') {
      return artworkUri;
    }

    final prepared = await prepareAndroidCarArtwork([
      MediaItem(id: 'aa/queue/artwork', title: '', artUri: artworkUri),
    ], packageName: packageInfo.packageName);
    return prepared.single.artUri;
  }

  int _activeChapterIndex(InternalMedia currentMedia, List<InternalChapter> chapters, Duration target) {
    final matchedChapter = currentMedia.getChapterForDuration(target);
    if (matchedChapter != null) {
      final matchedIndex = chapters.indexOf(matchedChapter);
      if (matchedIndex >= 0) {
        return matchedIndex;
      }
    }

    final targetSeconds = target.inMicroseconds / Duration.microsecondsPerSecond;
    final lastStartedIndex = chapters.lastIndexWhere((chapter) => chapter.start <= targetSeconds);
    return lastStartedIndex < 0 ? 0 : lastStartedIndex;
  }

  String? _firstNonEmptyCarText(List<String?> candidates) {
    for (final candidate in candidates) {
      final trimmed = candidate?.trim();
      if (trimmed != null && trimmed.isNotEmpty) {
        return trimmed;
      }
    }

    return null;
  }

  bool _isCarQueueSyncStale(int generation) {
    return _isDisposing || generation != _carQueueSyncGeneration || queue.isClosed || queueTitle.isClosed;
  }
}
