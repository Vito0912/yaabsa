import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';

const BackendCapabilities audioSiloMvpCapabilities = BackendCapabilities(
  media: MediaCapabilities(
    supportedKinds: <MediaKind>{MediaKind.audiobook},
    supportsHybridItems: false,
    supportsSubtitles: false,
    supportsReadAlong: false,
  ),
  auth: AuthCapabilities(
    methods: <BackendAuthMethod>{BackendAuthMethod.password, BackendAuthMethod.apiKey, BackendAuthMethod.qrPairing},
    supportsSessionRefresh: false,
    supportsPasswordChange: true,
    supportsLogoutEndpoint: true,
    supportsDemoSession: false,
    supportsRecoveryCodes: true,
    supportsPersonalApiTokens: true,
    supportsReaderSyncTokens: false,
    supportsServerAddresses: true,
    supportsDevicePairingGeneration: true,
  ),
  browse: BrowseCapabilities(
    supportsPersonalizedShelves: true,
    supportsSearch: true,
    supportsServerFiltering: true,
    supportedFilterGroups: <LibraryFilterGroup>{
      LibraryFilterGroup.authors,
      LibraryFilterGroup.series,
      LibraryFilterGroup.narrators,
      LibraryFilterGroup.genres,
      LibraryFilterGroup.tags,
    },
    supportsServerSorting: true,
    supportedItemSorts: <LibrarySortField>{
      LibrarySortField.title,
      LibrarySortField.author,
      LibrarySortField.recent,
      LibrarySortField.random,
    },
    supportedAuthorSorts: <AuthorSortField>{AuthorSortField.nameFirstLast, AuthorSortField.itemCount},
    supportedSeriesSorts: <SeriesSortField>{
      SeriesSortField.name,
      SeriesSortField.itemCount,
      SeriesSortField.totalDuration,
    },
    supportsSortDirectionToggle: false,
    supportsCollapseSeries: false,
    supportsAuthors: true,
    supportsSeries: true,
    supportsNarrators: true,
    supportsCollections: true,
    supportsCollectionManagement: true,
    supportsPlaylists: false,
    supportsLatestEpisodes: false,
    supportsFilesystemBrowse: true,
    supportsFavourites: true,
    supportsNextItemRecommendation: true,
    supportsUpcomingReleases: false,
    supportsWorkCompanionMetadata: false,
    supportsAlternateRecordings: false,
    paginationMode: PaginationMode.cursor,
  ),
  playback: PlaybackCapabilities(
    supportsStreaming: true,
    supportsDirectPlay: true,
    supportsTranscoding: false,
    supportsServerPlaybackSessions: false,
    supportsChapters: true,
    supportsProgressSync: true,
    progressSyncMode: ProgressSyncMode.directProgressPut,
    supportsBookmarks: true,
    supportsBookmarkLabels: true,
    supportsReaderAnnotationsSync: false,
    supportsListeningStats: true,
    supportsListeningSessionsHistory: true,
    supportsDownloads: true,
    supportsItemRatings: true,
    supportsServerPlayQueue: true,
    supportsListeningGoals: true,
    supportsYearInReview: true,
    supportsDeleteListeningSession: false,
    supportsProgressEdit: true,
    supportsCastTokens: true,
    supportsPodcastDiscovery: false,
    supportsPodcastSubscription: false,
  ),
  realtime: RealtimeCapabilities(transport: RealtimeTransport.none),
  management: ManagementCapabilities(
    supportsItemMetadataEdit: false,
    supportsBookFields: true,
    supportsChapterEdit: false,
    supportsMetadataMatch: false,
    supportsItemDelete: false,
    supportsLibraryScan: false,
    supportsUploads: false,
    supportsPodcastAdd: false,
    supportsLibraryManagement: false,
    supportsServerAdmin: false,
    supportsServerLogs: true,
    supportsServerBackups: true,
    supportsServerInvites: false,
  ),
  account: AccountCapabilities(
    supportsConnectedDevices: true,
    supportsHouseholdSharing: true,
    supportsHouseholdMembers: true,
  ),
);

BackendCapabilities buildAudioSiloCapabilities(AudioSiloServerDto dto) {
  final serverCaps = dto.capabilities;
  final methods = _buildAuthMethods(authMethods: dto.auth?.methods, supportsApiKeys: serverCaps?.apiKeys);

  final supportsEbooks = serverCaps?.ebooks == true;
  final supportsPodcasts = serverCaps?.podcasts == true;
  final supportsReadAlong = serverCaps?.readalong == true;
  final allowPeople = serverCaps?.browsePeople ?? true;
  final allowCollections = serverCaps?.collections ?? true;
  final allowStats = serverCaps?.userStats ?? true;
  final allowApiKeys = serverCaps?.apiKeys ?? true;

  final supportedKinds = <MediaKind>{
    MediaKind.audiobook,
    if (supportsEbooks) MediaKind.ebook,
    if (supportsPodcasts) MediaKind.podcast,
  };

  final syncMode = serverCaps?.listeningSync == true
      ? ProgressSyncMode.listeningOutbox
      : ProgressSyncMode.directProgressPut;

  return audioSiloMvpCapabilities.copyWith(
    media: audioSiloMvpCapabilities.media.copyWith(
      supportedKinds: supportedKinds,
      supportsHybridItems: supportsEbooks,
      supportsReadAlong: supportsReadAlong,
    ),
    auth: audioSiloMvpCapabilities.auth.copyWith(
      methods: methods,
      supportsDemoSession: dto.demo?.enabled == true,
      supportsRecoveryCodes: true,
      supportsPersonalApiTokens: allowApiKeys,
      supportsReaderSyncTokens: serverCaps?.kosync == true || serverCaps?.opds == true,
      supportsServerAddresses: serverCaps?.addresses ?? true,
      supportsDevicePairingGeneration: true,
    ),
    browse: audioSiloMvpCapabilities.browse.copyWith(
      supportsAuthors: allowPeople,
      supportsSeries: allowPeople,
      supportsNarrators: allowPeople,
      supportsAuthorImages: serverCaps?.personPortraits == true,
      supportsCollections: allowCollections,
      supportsCollectionManagement: allowCollections,
      supportsLatestEpisodes: supportsPodcasts,
      supportsFavourites: true,
      supportsNextItemRecommendation: serverCaps?.nextBook ?? true,
      supportsUpcomingReleases: serverCaps?.upcoming == true,
      supportsWorkCompanionMetadata: serverCaps?.metadata == true,
      supportsAlternateRecordings: serverCaps?.otherRecordings == true,
    ),
    playback: audioSiloMvpCapabilities.playback.copyWith(
      progressSyncMode: syncMode,
      supportsTranscoding: serverCaps?.transcode == true,
      supportsListeningStats: allowStats,
      supportsListeningSessionsHistory: true,
      supportsBookmarkLabels: serverCaps?.annotations ?? true,
      supportsItemRatings: serverCaps?.ratings ?? true,
      supportsServerPlayQueue: serverCaps?.queue ?? true,
      supportsListeningGoals: allowStats,
      supportsYearInReview: allowStats,
      supportsDeleteListeningSession: false,
      supportsProgressEdit: serverCaps?.progressEdit ?? true,
      supportsCastTokens: serverCaps?.cast ?? true,
      supportsPodcastDiscovery: serverCaps?.podcastDiscovery == true,
      supportsPodcastSubscription: supportsPodcasts,
    ),
    account: audioSiloMvpCapabilities.account.copyWith(
      supportsConnectedDevices: serverCaps?.myDevices ?? true,
      supportsHouseholdSharing: serverCaps?.household ?? true,
      supportsHouseholdMembers: serverCaps?.householdMembers ?? true,
    ),
  );
}

Set<BackendAuthMethod> _buildAuthMethods({required List<String>? authMethods, required bool? supportsApiKeys}) {
  final methods = <BackendAuthMethod>{};
  final rawMethods = authMethods ?? const <String>[];

  if (rawMethods.isEmpty) {
    methods.add(BackendAuthMethod.password);
    methods.add(BackendAuthMethod.qrPairing);
  } else {
    for (final raw in rawMethods) {
      final normalized = raw.trim().toLowerCase();
      if (normalized == 'password') {
        methods.add(BackendAuthMethod.password);
      } else if (normalized == 'auth_code') {
        methods.add(BackendAuthMethod.qrPairing);
      }
    }
  }

  if (supportsApiKeys != false) {
    methods.add(BackendAuthMethod.apiKey);
  }

  return methods;
}
