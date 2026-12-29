import 'package:backend_core/backend_core.dart';

bool serverVersionAtLeast(String? version, {required int major, required int minor, int patch = 0}) {
  final match = RegExp(r'^\s*v?(\d+)\.(\d+)(?:\.(\d+))?').firstMatch(version ?? '');
  if (match == null) {
    return false;
  }

  final currentMajor = int.parse(match.group(1)!);
  final currentMinor = int.parse(match.group(2)!);
  final currentPatch = int.tryParse(match.group(3) ?? '') ?? 0;

  if (currentMajor != major) {
    return currentMajor > major;
  }

  if (currentMinor != minor) {
    return currentMinor > minor;
  }

  return currentPatch >= patch;
}

bool supportsPodcastEpisodeBatchGet(String? version) {
  return serverVersionAtLeast(version, major: 2, minor: 39);
}

bool supportsMediaProgressAndBookmarkRoutes(String? version) {
  return serverVersionAtLeast(version, major: 2, minor: 36);
}

BackendCapabilities buildAbsCapabilities({String? serverVersion, List<String>? authMethods}) {
  final methods = _mapAuthMethods(authMethods);

  return BackendCapabilities(
    media: const MediaCapabilities(
      supportedKinds: <MediaKind>{MediaKind.audiobook, MediaKind.ebook, MediaKind.podcast},
      supportsHybridItems: true,
      supportsSubtitles: true,
      supportsReadAlong: true,
    ),
    auth: AuthCapabilities(
      methods: methods,
      supportsSessionRefresh: true,
      supportsMagicConfig: true,
      supportsPasswordChange: true,
      supportsLogoutEndpoint: true,
    ),
    browse: const BrowseCapabilities(
      supportedItemSorts: {
        LibrarySortField.title,
        LibrarySortField.author,
        LibrarySortField.authorFirstLast,
        LibrarySortField.authorLastFirst,
        LibrarySortField.publishedYear,
        LibrarySortField.addedAt,
        LibrarySortField.size,
        LibrarySortField.duration,
        LibrarySortField.tracks,
        LibrarySortField.birthtime,
        LibrarySortField.modified,
        LibrarySortField.progressUpdated,
        LibrarySortField.progressStarted,
        LibrarySortField.progressFinished,
        LibrarySortField.random,
        LibrarySortField.sequence,
      },
      supportedFilterGroups: {
        LibraryFilterGroup.genres,
        LibraryFilterGroup.tags,
        LibraryFilterGroup.series,
        LibraryFilterGroup.authors,
        LibraryFilterGroup.progress,
        LibraryFilterGroup.narrators,
        LibraryFilterGroup.missing,
        LibraryFilterGroup.languages,
        LibraryFilterGroup.tracks,
      },
      supportedAuthorSorts: {
        AuthorSortField.nameFirstLast,
        AuthorSortField.nameLastFirst,
        AuthorSortField.itemCount,
        AuthorSortField.addedAt,
        AuthorSortField.updatedAt,
      },
      supportedSeriesSorts: {
        SeriesSortField.name,
        SeriesSortField.itemCount,
        SeriesSortField.totalDuration,
        SeriesSortField.addedAt,
      },
      supportsIssuesFilter: true,
      supportsFeedOpenFilter: true,
      supportsCollectionCovers: true,
      supportsAuthorImages: true,
      supportsCollectionManagement: true,
      supportsPlaylistManagement: true,
      supportsSeriesRename: true,
      supportsAuthorCleanup: true,
      supportsPersonalizedShelves: true,
      supportsSearch: true,
      supportsServerFiltering: true,
      supportsServerSorting: true,
      supportsCollapseSeries: true,
      supportsAuthors: true,
      supportsSeries: true,
      supportsNarrators: true,
      supportsCollections: true,
      supportsPlaylists: true,
      supportsLatestEpisodes: true,
      supportsFilesystemBrowse: false,
      paginationMode: PaginationMode.offsetPage,
    ),
    playback: const PlaybackCapabilities(
      supportsStreaming: true,
      supportsDirectPlay: true,
      supportsTranscoding: true,
      supportsServerPlaybackSessions: true,
      supportsChapters: true,
      supportsProgressSync: true,
      progressSyncMode: ProgressSyncMode.statefulSession,
      supportsBookmarks: true,
      supportsReaderAnnotationsSync: true,
      supportsListeningStats: true,
      supportsListeningSessionsHistory: true,
      supportsDownloads: true,
      supportsYearInReview: true,
      supportsDeleteListeningSession: true,
      supportsProgressEdit: true,
      supportsPodcastDiscovery: true,
      supportsPodcastSubscription: false,
      supportsListeningGoals: false,
      supportsEreaderDelivery: true,
    ),
    realtime: const RealtimeCapabilities(
      transport: RealtimeTransport.socketIo,
      supportedTransports: <RealtimeTransport>{RealtimeTransport.socketIo},
      supportsProgressPush: true,
      supportsLibraryPush: true,
      supportsListPush: true,
      supportsTasksPush: true,
      supportsLogsPush: true,
    ),
    management: const ManagementCapabilities(
      supportsItemMetadataEdit: true,
      supportsChapterEdit: true,
      supportsMetadataMatch: true,
      supportsItemDelete: true,
      supportsUploads: true,
      supportsPodcastAdd: true,
      supportsLibraryManagement: true,
      supportsServerFolderBrowse: true,
      supportsServerAdmin: true,
      supportsServerBackups: true,
      supportsLibraryStats: true,
    ),
  );
}

Set<BackendAuthMethod> _mapAuthMethods(List<String>? rawMethods) {
  if (rawMethods == null || rawMethods.isEmpty) {
    return const <BackendAuthMethod>{BackendAuthMethod.password, BackendAuthMethod.apiKey, BackendAuthMethod.oidc};
  }

  final methods = <BackendAuthMethod>{BackendAuthMethod.apiKey};
  for (final raw in rawMethods) {
    final normalized = raw.trim().toLowerCase();
    if (normalized == 'local' || normalized == 'password') {
      methods.add(BackendAuthMethod.password);
    } else if (normalized == 'openid' || normalized == 'oidc') {
      methods.add(BackendAuthMethod.oidc);
    }
  }

  return methods;
}
