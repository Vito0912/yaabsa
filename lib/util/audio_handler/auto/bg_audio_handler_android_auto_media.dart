part of '../bg_audio_handler.dart';

extension _BGAudioHandlerAndroidAutoMedia on BGAudioHandler {
  List<MediaItem> _androidAutoContinueMediaItems(Iterable<LibraryItem> items) {
    return mapAndroidAutoContinueItems<MediaItem>(
      items,
      mapAudiobook: (item) {
        if (_androidAutoIsPodcastLibraryItem(item) || !_androidAutoIsPlayableAudioItem(item)) {
          return null;
        }

        return _androidAutoPlayableFromLibraryItem(item, mediaId: _androidAutoItemPlaybackId(item.id));
      },
      mapPodcastEpisode: (item, episode) {
        if (episode.audioFile == null && episode.audioTrack == null) {
          return null;
        }

        return _androidAutoPlayableFromEpisode(item: item, episode: episode);
      },
      idOf: (source, episode, item) => episode == null ? item.id : '${source.id}:${episode.id}',
    );
  }

  List<MediaItem> _androidAutoMediaItemsFromLibraryItems(List<LibraryItem> items, {required String subtitlePrefix}) {
    final mediaItems = <MediaItem>[];
    final seen = <String>{};

    for (final item in items) {
      final mediaItem = _androidAutoMediaEntryFromLibraryItem(item, subtitlePrefix: subtitlePrefix);
      if (mediaItem == null) {
        continue;
      }

      if (!seen.add(mediaItem.id)) {
        continue;
      }

      mediaItems.add(mediaItem);
    }

    return mediaItems;
  }

  MediaItem? _androidAutoMediaEntryFromLibraryItem(LibraryItem item, {String? subtitlePrefix, Uri? artUriOverride}) {
    if (!_androidAutoIsSupportedAudioItem(item)) {
      return null;
    }

    if (_androidAutoIsPodcastLibraryItem(item)) {
      return _androidAutoPodcastBrowsableFromLibraryItem(
        item,
        subtitlePrefix: subtitlePrefix,
        artUriOverride: artUriOverride,
      );
    }

    if (!_androidAutoIsPlayableAudioItem(item)) {
      return null;
    }

    return _androidAutoPlayableFromLibraryItem(
      item,
      mediaId: _androidAutoItemPlaybackId(item.id),
      subtitlePrefix: subtitlePrefix,
      artUriOverride: artUriOverride,
    );
  }

  bool _androidAutoIsPodcastLibraryItem(LibraryItem item) => isPodcastItem(item);

  bool _androidAutoIsSupportedAudioItem(LibraryItem item) => isSupportedAudioItem(item);

  bool _androidAutoHasAvailableAudio(LibraryItem item) {
    if (!_androidAutoIsPodcastLibraryItem(item)) {
      return _androidAutoIsPlayableAudioItem(item);
    }

    final podcast = item.media?.podcastMedia;

    return (podcast?.numEpisodes ?? 0) > 0 ||
        (podcast?.episodes?.any((episode) => episode.audioFile != null || episode.audioTrack != null) ?? false);
  }

  bool _androidAutoIsPlayableAudioItem(LibraryItem item) {
    final media = item.media;
    if (media == null) {
      return false;
    }

    if (_androidAutoIsPodcastLibraryItem(item)) {
      return false;
    }

    return media.hasAudio;
  }

  List<Episode> _androidAutoPlayablePodcastEpisodes(LibraryItem item) {
    final episodes = item.media?.podcastMedia?.episodes ?? const <Episode>[];
    return episodes.where((episode) => episode.audioFile != null).toList(growable: false);
  }

  Future<List<Episode>> _androidAutoOrderedPlayablePodcastEpisodes(LibraryItem item) async {
    final episodes = _androidAutoPlayablePodcastEpisodes(item).toList(growable: true);
    if (episodes.isEmpty) {
      return const <Episode>[];
    }

    episodes.sort(_androidAutoPodcastEpisodeNewestFirstComparator);

    final descending = await _androidAutoPodcastSortDescending();
    if (!descending) {
      return episodes.reversed.toList(growable: false);
    }

    return episodes;
  }

  int _androidAutoPodcastEpisodeNewestFirstComparator(Episode left, Episode right) {
    final byTimestamp = _androidAutoPodcastEpisodeSortTimestamp(right)
        .compareTo(_androidAutoPodcastEpisodeSortTimestamp(left));
    if (byTimestamp != 0) {
      return byTimestamp;
    }

    final byIndex = (right.index ?? -1).compareTo(left.index ?? -1);
    if (byIndex != 0) {
      return byIndex;
    }

    final leftTitle = (left.title ?? '').trim().toLowerCase();
    final rightTitle = (right.title ?? '').trim().toLowerCase();
    return rightTitle.compareTo(leftTitle);
  }

  int _androidAutoPodcastEpisodeSortTimestamp(Episode episode) {
    return episode.publishedAt ?? episode.addedAt ?? episode.updatedAt ?? 0;
  }

  Episode? _androidAutoEpisodeForItem(LibraryItem item, String episodeId) {
    final episodes = item.media?.podcastMedia?.episodes ?? const <Episode>[];
    for (final episode in episodes) {
      if (episode.id == episodeId) {
        return episode;
      }
    }
    return null;
  }

  String _androidAutoDownloadTitle(InternalDownload download) {
    final episodeTitle = download.episode?.title?.trim();
    if (episodeTitle != null && episodeTitle.isNotEmpty) {
      return episodeTitle;
    }

    final itemTitle = download.item?.title.trim();
    if (itemTitle != null && itemTitle.isNotEmpty) {
      return itemTitle;
    }

    return currentAppLocalizations().downloadedMedia;
  }

  Future<Uri?> _androidAutoDownloadCoverUri(InternalDownload download, {String? userId}) async {
    final rawCoverPath = download.coverPath?.trim();
    if (rawCoverPath == null || rawCoverPath.isEmpty) {
      return null;
    }

    final itemId = download.item?.id ?? 'unknown';
    final episodeKey = download.episode?.id ?? 'item';
    final cachePrefix = userId != null && userId.isNotEmpty ? userId : 'car';
    final resolvedCoverPath = await resolveDisplayCoverPath(rawCoverPath, cacheKey: '$cachePrefix:$itemId:$episodeKey');
    final candidateUri = _androidAutoUriFromPathOrUri(resolvedCoverPath ?? rawCoverPath);

    if (candidateUri == null) {
      return null;
    }

    if (candidateUri.scheme == 'file') {
      try {
        final stat = await File.fromUri(candidateUri).stat();
        if (stat.type != FileSystemEntityType.file || stat.size <= 0) {
          return null;
        }
      } catch (_) {
        return null;
      }
    }

    if (candidateUri.scheme == 'content' && candidateUri.host != '${_androidAutoDrawablePackageName()}.covers') {
      return null;
    }

    return candidateUri;
  }

  Future<MediaItem?> _androidAutoPlayableFromDownload(InternalDownload download, {String? userId}) async {
    final item = download.item;
    if (item == null) {
      return null;
    }

    final artUri = await _androidAutoDownloadCoverUri(download, userId: userId);

    if (download.episode != null) {
      final episode = download.episode!;
      if (episode.audioFile == null) {
        return null;
      }

      return _androidAutoPlayableFromEpisode(
        item: item,
        episode: episode,
        subtitlePrefix: currentAppLocalizations().statusDownloaded,
        artUriOverride: artUri,
      );
    }

    return _androidAutoMediaEntryFromLibraryItem(
      item,
      subtitlePrefix: currentAppLocalizations().statusDownloaded,
      artUriOverride: artUri,
    );
  }

  MediaItem _androidAutoBrowsableItem({
    required String id,
    required String title,
    String? subtitle,
    Uri? artUri,
    bool categoryStyle = false,
    Map<String, dynamic>? extras,
  }) {
    return MediaItem(
      id: id,
      title: title,
      displayTitle: title,
      displaySubtitle: subtitle,
      artUri: artUri,
      playable: false,
      extras: <String, dynamic>{
        AndroidContentStyle.browsableHintKey: categoryStyle
            ? AndroidContentStyle.categoryListItemHintValue
            : AndroidContentStyle.listItemHintValue,
        ...?extras,
      },
    );
  }

  MediaItem _androidAutoPlayableItem({
    required String id,
    required String title,
    String? subtitle,
    String? artist,
    Uri? artUri,
    Duration? duration,
    Map<String, dynamic>? extras,
  }) {
    return MediaItem(
      id: id,
      title: title,
      displayTitle: title,
      displaySubtitle: subtitle,
      artist: artist,
      artUri: artUri,
      duration: duration,
      playable: true,
      extras: <String, dynamic>{AndroidContentStyle.playableHintKey: AndroidContentStyle.listItemHintValue, ...?extras},
    );
  }

  MediaItem _androidAutoPlayableFromLibraryItem(
    LibraryItem item, {
    required String mediaId,
    String? subtitlePrefix,
    Uri? artUriOverride,
  }) {
    final subtitleParts = <String>[
      if (subtitlePrefix != null && subtitlePrefix.trim().isNotEmpty) subtitlePrefix.trim(),
      if (item.authorString != null && item.authorString!.trim().isNotEmpty) item.authorString!.trim(),
    ];

    final subtitle = subtitleParts.isEmpty ? item.subtitle : subtitleParts.join(' - ');
    final completionExtras = _androidAutoIsPodcastLibraryItem(item)
        ? const <String, dynamic>{}
        : _androidAutoCompletionExtras(itemId: item.id);

    return _androidAutoPlayableItem(
      id: mediaId,
      title: item.title,
      subtitle: subtitle,
      artist: item.authorString,
      artUri: artUriOverride ?? _androidAutoCoverUri(item),
      duration: _androidAutoDurationFromSeconds(item.media?.duration()),
      extras: <String, dynamic>{
        ...completionExtras,
        'itemId': item.id,
        if (item.libraryId != null) 'libraryId': item.libraryId,
      },
    );
  }

  MediaItem _androidAutoPodcastBrowsableFromLibraryItem(
    LibraryItem item, {
    String? subtitlePrefix,
    Uri? artUriOverride,
  }) {
    final subtitleParts = <String>[
      if (subtitlePrefix != null && subtitlePrefix.trim().isNotEmpty) subtitlePrefix.trim(),
      if (item.authorString != null && item.authorString!.trim().isNotEmpty) item.authorString!.trim(),
    ];

    final subtitle = subtitleParts.isEmpty ? item.subtitle : subtitleParts.join(' - ');

    return _androidAutoBrowsableItem(
      id: _androidAutoPodcastNodeId(item.id),
      title: item.title,
      subtitle: subtitle,
      artUri: artUriOverride ?? _androidAutoCoverUri(item),
      extras: <String, dynamic>{'itemId': item.id, if (item.libraryId != null) 'libraryId': item.libraryId},
    );
  }

  MediaItem _androidAutoPlayableFromEpisode({
    required LibraryItem item,
    required Episode episode,
    String? mediaIdOverride,
    String? subtitlePrefix,
    Uri? artUriOverride,
  }) {
    final episodeTitle = (episode.title != null && episode.title!.trim().isNotEmpty)
        ? episode.title!.trim()
        : item.title;

    final hasPrefix = subtitlePrefix != null && subtitlePrefix.trim().isNotEmpty;
    final subtitle = (episode.subtitle != null && episode.subtitle!.trim().isNotEmpty)
        ? episode.subtitle!.trim()
        : hasPrefix
        ? '${subtitlePrefix.trim()} - ${item.title}'
        : _androidAutoIsPodcastLibraryItem(item)
        ? null
        : item.title;
    final completionExtras = _androidAutoCompletionExtras(itemId: item.id, episodeId: episode.id);

    return _androidAutoPlayableItem(
      id: mediaIdOverride ?? _androidAutoEpisodePlaybackId(item.id, episode.id),
      title: episodeTitle,
      subtitle: subtitle,
      artist: item.authorString,
      artUri: artUriOverride ?? _androidAutoCoverUri(item),
      duration: _androidAutoDurationFromSeconds(
        episode.audioFile?.duration ?? episode.audioTrack?.duration ?? episode.duration,
      ),
      extras: <String, dynamic>{
        ...completionExtras,
        'itemId': item.id,
        'episodeId': episode.id,
        if (item.libraryId != null) 'libraryId': item.libraryId,
      },
    );
  }

  MediaItem? _androidAutoPlayableFromRecentEpisode(Episode episode) {
    if (episode.libraryItemId.trim().isEmpty ||
        episode.id.trim().isEmpty ||
        (episode.audioFile == null && episode.audioTrack == null)) {
      return null;
    }

    final podcastMetadata = episode.podcast?.metadata;
    final podcastTitle = podcastMetadata?.title?.trim();
    final podcastAuthor = podcastMetadata?.author?.trim();
    final episodeTitle = episode.title?.trim();
    final coverPath = episode.podcast?.coverPath?.trim();
    final imageUrl = podcastMetadata?.imageUrl?.trim();

    final Uri? artUri;
    if (coverPath != null && coverPath.isNotEmpty) {
      artUri = _androidAutoCoverUriForItemId(episode.libraryItemId);
    } else if (imageUrl != null && imageUrl.isNotEmpty) {
      artUri = _androidAutoUriFromPathOrUri(imageUrl);
    } else {
      artUri = null;
    }

    return _androidAutoPlayableItem(
      id: _androidAutoEpisodePlaybackId(episode.libraryItemId, episode.id),
      title: episodeTitle == null || episodeTitle.isEmpty ? currentAppLocalizations().untitledEpisode : episodeTitle,
      subtitle: podcastTitle == null || podcastTitle.isEmpty ? episode.subtitle?.trim() : podcastTitle,
      artist: podcastAuthor == null || podcastAuthor.isEmpty ? null : podcastAuthor,
      artUri: artUri,
      duration: _androidAutoDurationFromSeconds(
        episode.audioFile?.duration ?? episode.audioTrack?.duration ?? episode.duration,
      ),
      extras: <String, dynamic>{
        ..._androidAutoCompletionExtras(itemId: episode.libraryItemId, episodeId: episode.id),
        'itemId': episode.libraryItemId,
        'episodeId': episode.id,
      },
    );
  }

  Map<String, dynamic> _androidAutoCompletionExtras({required String itemId, String? episodeId}) {
    final progress = _ref.read(mediaProgressProvider.notifier).progressForKey(mediaProgressKey(itemId, episodeId));
    if (progress == null) {
      return <String, dynamic>{
        _androidAutoCompletionStatusExtrasKey: _androidAutoCompletionStatusNotPlayed,
        _androidAutoCompletionPercentageExtrasKey: 0.0,
      };
    }

    final normalizedProgress = progress.progress.clamp(0.0, 1.0).toDouble();
    if (progress.isFinished || normalizedProgress >= 0.999) {
      return <String, dynamic>{
        _androidAutoCompletionStatusExtrasKey: _androidAutoCompletionStatusFullyPlayed,
        _androidAutoCompletionPercentageExtrasKey: 1.0,
      };
    }

    if (normalizedProgress <= 0) {
      return <String, dynamic>{
        _androidAutoCompletionStatusExtrasKey: _androidAutoCompletionStatusNotPlayed,
        _androidAutoCompletionPercentageExtrasKey: 0.0,
      };
    }

    return <String, dynamic>{
      _androidAutoCompletionStatusExtrasKey: _androidAutoCompletionStatusPartiallyPlayed,
      _androidAutoCompletionPercentageExtrasKey: normalizedProgress,
    };
  }

  Uri? _androidAutoCoverUri(LibraryItem item) {
    if (!item.hasCover) {
      return null;
    }

    return _androidAutoCoverUriForItemId(item.id, item: item);
  }

  Uri? _androidAutoCoverUriForItemId(String itemId, {LibraryItem? item}) {
    if (itemId.trim().isEmpty) {
      return null;
    }

    final api = _ref.read(absApiProvider);
    if (api == null) {
      return null;
    }

    final coverUri = api.getLibraryItemApi().getResolvedCoverUri(itemId, item: item);
    final scheme = coverUri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      return _wrapContentUri(coverUri);
    }

    final token = _ref.read(currentUserProvider).value?.preferredAuthToken?.trim();
    if (token == null || token.isEmpty) {
      return _wrapContentUri(coverUri);
    }

    final nextQuery = <String, String>{...coverUri.queryParameters};
    nextQuery.putIfAbsent('token', () => token);
    return _wrapContentUri(coverUri.replace(queryParameters: nextQuery));
  }

  Uri? _androidAutoUriFromPathOrUri(String? pathOrUri) {
    if (pathOrUri == null) {
      return null;
    }

    final trimmed = pathOrUri.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    final parsed = Uri.tryParse(trimmed);
    if (parsed != null && parsed.scheme.isNotEmpty) {
      return _wrapContentUri(parsed);
    }

    return _wrapContentUri(Uri.file(trimmed));
  }

  Uri? _wrapContentUri(Uri? originalUri) {
    if (originalUri == null) {
      return null;
    }
    final scheme = originalUri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      return originalUri;
    }

    final packageName = packageInfo.packageName.trim();
    final authority = packageName.isNotEmpty ? '$packageName.covers' : 'de.vito0912.yaabsa.covers';

    final uriStr = originalUri.toString();
    final bytes = utf8.encode(uriStr);
    final base64Str = base64Url.encode(bytes).replaceAll('=', '');
    return Uri.parse('content://$authority/$base64Str');
  }

  Duration? _androidAutoDurationFromSeconds(double? seconds) {
    if (seconds == null || seconds.isNaN || seconds.isInfinite || seconds <= 0) {
      return null;
    }

    return Duration(microseconds: (seconds * Duration.microsecondsPerSecond).round());
  }
}
