import 'package:backend_core/src/models/query_models.dart';
import 'package:backend_core/src/models/server_admin_models.dart';
import 'package:backend_core/src/models/media_kind.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'backend_capabilities.freezed.dart';
part 'backend_capabilities.g.dart';

enum BackendAuthMethod { password, apiKey, oidc, qrPairing }

enum PaginationMode { offsetPage, cursor, unpaged }

enum ProgressSyncMode { statefulSession, directProgressPut, listeningOutbox, readOnly }

enum RealtimeTransport { none, socketIo, webSocket, sse }

enum BackendFeature {
  mediaAudiobook,
  mediaEbook,
  mediaPodcast,
  mediaMusic,
  mediaVideo,
  hybridMediaItems,

  personalizedShelves,
  search,
  serverFiltering,
  serverSorting,
  collapseSeries,
  authorsBrowse,
  seriesBrowse,
  narratorsBrowse,
  collections,
  playlists,
  latestEpisodes,
  filesystemBrowse,

  streaming,
  transcoding,
  chapters,
  progressSync,
  bookmarks,
  readerAnnotationsSync,
  listeningStats,
  listeningSessionsHistory,
  downloads,

  realtimeProgressPush,
  realtimeLibraryPush,
  realtimeListPush,
  realtimeTasksPush,
  realtimeLogsPush,

  itemMetadataEdit,
  chapterEdit,
  metadataMatch,
  itemDelete,
  uploads,
  podcastAdd,
  libraryManagement,
  serverAdmin,

  favourites,
  nextItemRecommendation,
  upcomingReleases,
  workCompanionMetadata,
  alternateRecordings,
  itemRatings,
  serverPlayQueue,
  listeningGoals,
  yearInReview,
  deleteListeningSession,
  progressEdit,
  castTokens,
  readAlong,
  podcastDiscovery,
  podcastSubscription,
  connectedDevices,
  householdSharing,
  householdMembers,
  personalApiTokens,
  readerSyncTokens,
  recoveryCodes,
  devicePairingGeneration,
  demoSession,
  serverAddresses,
  passwordChange,
  ereaderDelivery,
  serverBackups,
  customItemStatuses,
  libraryStats,
  multipleLibraries,
  mediaProcessing,
  dynamicShelves,
  mergeItems,
  serverInvites,
  serverMaintenance,
}

@freezed
abstract class MediaCapabilities with _$MediaCapabilities {
  const MediaCapabilities._();

  const factory MediaCapabilities({
    @Default(<MediaKind>{}) Set<MediaKind> supportedKinds,
    @Default(false) bool supportsHybridItems,
    @Default(false) bool supportsSubtitles,
    @Default(false) bool supportsReadAlong,
  }) = _MediaCapabilities;

  factory MediaCapabilities.fromJson(Map<String, dynamic> json) => _$MediaCapabilitiesFromJson(json);

  bool supports(MediaKind kind) => supportedKinds.contains(kind);
  bool get supportsAudiobooks => supports(MediaKind.audiobook);
  bool get supportsEbooks => supports(MediaKind.ebook);
  bool get supportsPodcasts => supports(MediaKind.podcast);
  bool get supportsMusic => supports(MediaKind.music);
  bool get supportsVideo => supports(MediaKind.video);
}

@freezed
abstract class AuthCapabilities with _$AuthCapabilities {
  const AuthCapabilities._();

  const factory AuthCapabilities({
    @Default(<BackendAuthMethod>{BackendAuthMethod.password}) Set<BackendAuthMethod> methods,
    @Default(false) bool supportsSessionRefresh,
    @Default(false) bool supportsMagicConfig,
    @Default(false) bool supportsPasswordChange,
    @Default(false) bool supportsLogoutEndpoint,
    @Default(false) bool supportsDemoSession,
    @Default(false) bool supportsRecoveryCodes,
    @Default(false) bool supportsPersonalApiTokens,
    @Default(false) bool supportsReaderSyncTokens,
    @Default(false) bool supportsServerAddresses,
    @Default(false) bool supportsDevicePairingGeneration,
  }) = _AuthCapabilities;

  factory AuthCapabilities.fromJson(Map<String, dynamic> json) => _$AuthCapabilitiesFromJson(json);

  bool supportsMethod(BackendAuthMethod method) => methods.contains(method);
}

@freezed
abstract class BrowseCapabilities with _$BrowseCapabilities {
  const factory BrowseCapabilities({
    @Default(<LibrarySortField>{}) Set<LibrarySortField> supportedItemSorts,
    @Default(<RuleField>{}) Set<RuleField> ruleFields,
    @Default(<LibraryFacet>{}) Set<LibraryFacet> supportedFacets,
    @Default(<LibraryFilterGroup>{}) Set<LibraryFilterGroup> supportedFilterGroups,
    @Default(<AuthorSortField>{}) Set<AuthorSortField> supportedAuthorSorts,
    @Default(<SeriesSortField>{}) Set<SeriesSortField> supportedSeriesSorts,
    @Default(true) bool supportsSortDirectionToggle,
    @Default(false) bool supportsIssuesFilter,
    @Default(false) bool supportsFeedOpenFilter,
    @Default(false) bool supportsCollectionCovers,
    @Default(false) bool supportsAuthorImages,
    @Default(false) bool supportsCollectionManagement,
    @Default(false) bool supportsPlaylistManagement,
    @Default(false) bool supportsSeriesRename,
    @Default(false) bool supportsAuthorCleanup,
    @Default(false) bool supportsPersonalizedShelves,
    @Default(false) bool supportsSearch,
    @Default(false) bool supportsServerFiltering,
    @Default(false) bool supportsServerSorting,
    @Default(false) bool supportsCollapseSeries,
    @Default(false) bool supportsAuthors,
    @Default(false) bool supportsSeries,
    @Default(false) bool supportsNarrators,
    @Default(false) bool supportsCollections,
    @Default(false) bool supportsPlaylists,
    @Default(false) bool supportsLatestEpisodes,
    @Default(false) bool supportsFilesystemBrowse,
    @Default(false) bool supportsFavourites,
    @Default(false) bool supportsNextItemRecommendation,
    @Default(false) bool supportsUpcomingReleases,
    @Default(false) bool supportsWorkCompanionMetadata,
    @Default(false) bool supportsAlternateRecordings,
    @Default(true) bool supportsMultipleLibraries,
    @Default(false) bool supportsDynamicShelves,
    @Default(PaginationMode.offsetPage) PaginationMode paginationMode,
  }) = _BrowseCapabilities;

  factory BrowseCapabilities.fromJson(Map<String, dynamic> json) => _$BrowseCapabilitiesFromJson(json);
}

@freezed
abstract class PlaybackCapabilities with _$PlaybackCapabilities {
  const factory PlaybackCapabilities({
    @Default(true) bool supportsStreaming,
    @Default(true) bool supportsDirectPlay,
    @Default(false) bool supportsTranscoding,
    @Default(false) bool supportsServerPlaybackSessions,
    @Default(false) bool supportsChapters,
    @Default(false) bool supportsProgressSync,
    @Default(true) bool supportsBulkProgressSync,
    @Default(ProgressSyncMode.readOnly) ProgressSyncMode progressSyncMode,
    @Default(false) bool supportsBookmarks,
    @Default(false) bool supportsBookmarkLabels,
    @Default(false) bool supportsReaderAnnotationsSync,
    @Default(false) bool supportsListeningStats,
    @Default(false) bool supportsListeningSessionsHistory,
    @Default(false) bool supportsDownloads,
    @Default(false) bool supportsRatingDimensions,
    @Default(false) bool supportsItemRatings,
    @Default(false) bool supportsServerPlayQueue,
    @Default(false) bool supportsListeningGoals,
    @Default(false) bool supportsYearInReview,
    @Default(false) bool supportsDeleteListeningSession,
    @Default(false) bool supportsProgressEdit,
    @Default(false) bool supportsCastTokens,
    @Default(false) bool supportsPodcastDiscovery,
    @Default(false) bool supportsPodcastSubscription,
    @Default(false) bool supportsEreaderDelivery,
  }) = _PlaybackCapabilities;

  factory PlaybackCapabilities.fromJson(Map<String, dynamic> json) => _$PlaybackCapabilitiesFromJson(json);
}

@freezed
abstract class RealtimeCapabilities with _$RealtimeCapabilities {
  const RealtimeCapabilities._();

  const factory RealtimeCapabilities({
    @Default(RealtimeTransport.none) RealtimeTransport transport,
    @Default(<RealtimeTransport>{}) Set<RealtimeTransport> supportedTransports,
    @Default(false) bool supportsProgressPush,
    @Default(false) bool supportsLibraryPush,
    @Default(false) bool supportsListPush,
    @Default(false) bool supportsTasksPush,
    @Default(false) bool supportsLogsPush,
  }) = _RealtimeCapabilities;

  factory RealtimeCapabilities.fromJson(Map<String, dynamic> json) => _$RealtimeCapabilitiesFromJson(json);

  bool get isSupported => transport != RealtimeTransport.none;
}

@freezed
abstract class ManagementCapabilities with _$ManagementCapabilities {
  const factory ManagementCapabilities({
    @Default(false) bool supportsItemMetadataEdit,
    @Default(false) bool supportsChapterEdit,
    @Default(false) bool supportsMetadataMatch,
    @Default(false) bool supportsItemDelete,
    @Default(false) bool supportsBookFields,
    @Default(false) bool supportsBookFiles,
    @Default(false) bool supportsAlignmentDecisions,
    @Default(false) bool supportsServerFolderBrowse,
    @Default(false) bool supportsServerImports,
    @Default(false) bool supportsImportRules,
    @Default(false) bool supportsAlignmentReports,
    @Default(false) bool supportsProcessingJobs,
    @Default(false) bool supportsLibraryScan,
    @Default(false) bool supportsServerLogs,
    @Default(false) bool supportsLogLevel,
    @Default(false) bool supportsUploads,
    @Default(false) bool supportsPodcastAdd,
    @Default(false) bool supportsLibraryManagement,
    @Default(false) bool supportsServerAdmin,
    @Default(false) bool supportsServerBackups,
    @Default(false) bool supportsCustomItemStatuses,
    @Default(false) bool supportsLibraryStats,
    @Default(false) bool supportsMediaProcessing,
    @Default(false) bool supportsMergeItems,
    @Default(false) bool supportsServerInvites,
    @Default(false) bool supportsServerMaintenance,
  }) = _ManagementCapabilities;

  factory ManagementCapabilities.fromJson(Map<String, dynamic> json) => _$ManagementCapabilitiesFromJson(json);
}

@freezed
abstract class AccountCapabilities with _$AccountCapabilities {
  const factory AccountCapabilities({
    @Default(false) bool supportsConnectedDevices,
    @Default(false) bool supportsHouseholdSharing,
    @Default(false) bool supportsHouseholdMembers,
  }) = _AccountCapabilities;

  factory AccountCapabilities.fromJson(Map<String, dynamic> json) => _$AccountCapabilitiesFromJson(json);
}

@freezed
abstract class BackendCapabilities with _$BackendCapabilities {
  const BackendCapabilities._();

  const factory BackendCapabilities({
    @Default(MediaCapabilities()) MediaCapabilities media,
    @Default(AuthCapabilities()) AuthCapabilities auth,
    @Default(BrowseCapabilities()) BrowseCapabilities browse,
    @Default(PlaybackCapabilities()) PlaybackCapabilities playback,
    @Default(RealtimeCapabilities()) RealtimeCapabilities realtime,
    @Default(ManagementCapabilities()) ManagementCapabilities management,
    @Default(AccountCapabilities()) AccountCapabilities account,
  }) = _BackendCapabilities;

  factory BackendCapabilities.fromJson(Map<String, dynamic> json) => _$BackendCapabilitiesFromJson(json);

  bool supportsMedia(MediaKind kind) => media.supports(kind);

  bool supportsFeature(BackendFeature feature) {
    switch (feature) {
      case BackendFeature.mediaAudiobook:
        return media.supportsAudiobooks;
      case BackendFeature.mediaEbook:
        return media.supportsEbooks;
      case BackendFeature.mediaPodcast:
        return media.supportsPodcasts;
      case BackendFeature.mediaMusic:
        return media.supportsMusic;
      case BackendFeature.mediaVideo:
        return media.supportsVideo;
      case BackendFeature.hybridMediaItems:
        return media.supportsHybridItems;
      case BackendFeature.personalizedShelves:
        return browse.supportsPersonalizedShelves;
      case BackendFeature.search:
        return browse.supportsSearch;
      case BackendFeature.serverFiltering:
        return browse.supportsServerFiltering;
      case BackendFeature.serverSorting:
        return browse.supportsServerSorting;
      case BackendFeature.collapseSeries:
        return browse.supportsCollapseSeries;
      case BackendFeature.authorsBrowse:
        return browse.supportsAuthors;
      case BackendFeature.seriesBrowse:
        return browse.supportsSeries;
      case BackendFeature.narratorsBrowse:
        return browse.supportsNarrators;
      case BackendFeature.collections:
        return browse.supportsCollections;
      case BackendFeature.playlists:
        return browse.supportsPlaylists;
      case BackendFeature.latestEpisodes:
        return browse.supportsLatestEpisodes;
      case BackendFeature.filesystemBrowse:
        return browse.supportsFilesystemBrowse;
      case BackendFeature.streaming:
        return playback.supportsStreaming;
      case BackendFeature.transcoding:
        return playback.supportsTranscoding;
      case BackendFeature.chapters:
        return playback.supportsChapters;
      case BackendFeature.progressSync:
        return playback.supportsProgressSync;
      case BackendFeature.bookmarks:
        return playback.supportsBookmarks;
      case BackendFeature.readerAnnotationsSync:
        return playback.supportsReaderAnnotationsSync;
      case BackendFeature.listeningStats:
        return playback.supportsListeningStats;
      case BackendFeature.listeningSessionsHistory:
        return playback.supportsListeningSessionsHistory;
      case BackendFeature.downloads:
        return playback.supportsDownloads;
      case BackendFeature.realtimeProgressPush:
        return realtime.supportsProgressPush;
      case BackendFeature.realtimeLibraryPush:
        return realtime.supportsLibraryPush;
      case BackendFeature.realtimeListPush:
        return realtime.supportsListPush;
      case BackendFeature.realtimeTasksPush:
        return realtime.supportsTasksPush;
      case BackendFeature.realtimeLogsPush:
        return realtime.supportsLogsPush;
      case BackendFeature.itemMetadataEdit:
        return management.supportsItemMetadataEdit;
      case BackendFeature.chapterEdit:
        return management.supportsChapterEdit;
      case BackendFeature.metadataMatch:
        return management.supportsMetadataMatch;
      case BackendFeature.itemDelete:
        return management.supportsItemDelete;
      case BackendFeature.uploads:
        return management.supportsUploads;
      case BackendFeature.podcastAdd:
        return management.supportsPodcastAdd;
      case BackendFeature.libraryManagement:
        return management.supportsLibraryManagement;
      case BackendFeature.serverAdmin:
        return management.supportsServerAdmin;
      case BackendFeature.favourites:
        return browse.supportsFavourites;
      case BackendFeature.nextItemRecommendation:
        return browse.supportsNextItemRecommendation;
      case BackendFeature.upcomingReleases:
        return browse.supportsUpcomingReleases;
      case BackendFeature.workCompanionMetadata:
        return browse.supportsWorkCompanionMetadata;
      case BackendFeature.alternateRecordings:
        return browse.supportsAlternateRecordings;
      case BackendFeature.itemRatings:
        return playback.supportsItemRatings;
      case BackendFeature.serverPlayQueue:
        return playback.supportsServerPlayQueue;
      case BackendFeature.listeningGoals:
        return playback.supportsListeningGoals;
      case BackendFeature.yearInReview:
        return playback.supportsYearInReview;
      case BackendFeature.deleteListeningSession:
        return playback.supportsDeleteListeningSession;
      case BackendFeature.progressEdit:
        return playback.supportsProgressEdit;
      case BackendFeature.castTokens:
        return playback.supportsCastTokens;
      case BackendFeature.readAlong:
        return media.supportsReadAlong;
      case BackendFeature.podcastDiscovery:
        return playback.supportsPodcastDiscovery;
      case BackendFeature.podcastSubscription:
        return playback.supportsPodcastSubscription;
      case BackendFeature.connectedDevices:
        return account.supportsConnectedDevices;
      case BackendFeature.householdSharing:
        return account.supportsHouseholdSharing;
      case BackendFeature.householdMembers:
        return account.supportsHouseholdMembers;
      case BackendFeature.personalApiTokens:
        return auth.supportsPersonalApiTokens;
      case BackendFeature.readerSyncTokens:
        return auth.supportsReaderSyncTokens;
      case BackendFeature.recoveryCodes:
        return auth.supportsRecoveryCodes;
      case BackendFeature.devicePairingGeneration:
        return auth.supportsDevicePairingGeneration;
      case BackendFeature.demoSession:
        return auth.supportsDemoSession;
      case BackendFeature.serverAddresses:
        return auth.supportsServerAddresses;
      case BackendFeature.passwordChange:
        return auth.supportsPasswordChange;
      case BackendFeature.ereaderDelivery:
        return playback.supportsEreaderDelivery;
      case BackendFeature.serverBackups:
        return management.supportsServerBackups;
      case BackendFeature.customItemStatuses:
        return management.supportsCustomItemStatuses;
      case BackendFeature.libraryStats:
        return management.supportsLibraryStats;
      case BackendFeature.multipleLibraries:
        return browse.supportsMultipleLibraries;
      case BackendFeature.mediaProcessing:
        return management.supportsMediaProcessing;
      case BackendFeature.dynamicShelves:
        return browse.supportsDynamicShelves;
      case BackendFeature.mergeItems:
        return management.supportsMergeItems;
      case BackendFeature.serverInvites:
        return management.supportsServerInvites;
      case BackendFeature.serverMaintenance:
        return management.supportsServerMaintenance;
    }
  }
}
