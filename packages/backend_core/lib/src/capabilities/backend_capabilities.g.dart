// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backend_capabilities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaCapabilities _$MediaCapabilitiesFromJson(Map<String, dynamic> json) => _MediaCapabilities(
  supportedKinds:
      (json['supportedKinds'] as List<dynamic>?)?.map((e) => $enumDecode(_$MediaKindEnumMap, e)).toSet() ??
      const <MediaKind>{},
  supportsHybridItems: json['supportsHybridItems'] as bool? ?? false,
  supportsSubtitles: json['supportsSubtitles'] as bool? ?? false,
  supportsReadAlong: json['supportsReadAlong'] as bool? ?? false,
);

Map<String, dynamic> _$MediaCapabilitiesToJson(_MediaCapabilities instance) => <String, dynamic>{
  'supportedKinds': instance.supportedKinds.map((e) => _$MediaKindEnumMap[e]!).toList(),
  'supportsHybridItems': instance.supportsHybridItems,
  'supportsSubtitles': instance.supportsSubtitles,
  'supportsReadAlong': instance.supportsReadAlong,
};

const _$MediaKindEnumMap = {
  MediaKind.audiobook: 'audiobook',
  MediaKind.ebook: 'ebook',
  MediaKind.podcast: 'podcast',
  MediaKind.music: 'music',
  MediaKind.video: 'video',
  MediaKind.unknown: 'unknown',
};

_AuthCapabilities _$AuthCapabilitiesFromJson(Map<String, dynamic> json) => _AuthCapabilities(
  methods:
      (json['methods'] as List<dynamic>?)?.map((e) => $enumDecode(_$BackendAuthMethodEnumMap, e)).toSet() ??
      const <BackendAuthMethod>{BackendAuthMethod.password},
  supportsSessionRefresh: json['supportsSessionRefresh'] as bool? ?? false,
  supportsMagicConfig: json['supportsMagicConfig'] as bool? ?? false,
  supportsPasswordChange: json['supportsPasswordChange'] as bool? ?? false,
  supportsLogoutEndpoint: json['supportsLogoutEndpoint'] as bool? ?? false,
  supportsDemoSession: json['supportsDemoSession'] as bool? ?? false,
  supportsRecoveryCodes: json['supportsRecoveryCodes'] as bool? ?? false,
  supportsPersonalApiTokens: json['supportsPersonalApiTokens'] as bool? ?? false,
  supportsReaderSyncTokens: json['supportsReaderSyncTokens'] as bool? ?? false,
  supportsServerAddresses: json['supportsServerAddresses'] as bool? ?? false,
  supportsDevicePairingGeneration: json['supportsDevicePairingGeneration'] as bool? ?? false,
);

Map<String, dynamic> _$AuthCapabilitiesToJson(_AuthCapabilities instance) => <String, dynamic>{
  'methods': instance.methods.map((e) => _$BackendAuthMethodEnumMap[e]!).toList(),
  'supportsSessionRefresh': instance.supportsSessionRefresh,
  'supportsMagicConfig': instance.supportsMagicConfig,
  'supportsPasswordChange': instance.supportsPasswordChange,
  'supportsLogoutEndpoint': instance.supportsLogoutEndpoint,
  'supportsDemoSession': instance.supportsDemoSession,
  'supportsRecoveryCodes': instance.supportsRecoveryCodes,
  'supportsPersonalApiTokens': instance.supportsPersonalApiTokens,
  'supportsReaderSyncTokens': instance.supportsReaderSyncTokens,
  'supportsServerAddresses': instance.supportsServerAddresses,
  'supportsDevicePairingGeneration': instance.supportsDevicePairingGeneration,
};

const _$BackendAuthMethodEnumMap = {
  BackendAuthMethod.password: 'password',
  BackendAuthMethod.apiKey: 'apiKey',
  BackendAuthMethod.oidc: 'oidc',
  BackendAuthMethod.qrPairing: 'qrPairing',
};

_BrowseCapabilities _$BrowseCapabilitiesFromJson(Map<String, dynamic> json) => _BrowseCapabilities(
  supportedItemSorts:
      (json['supportedItemSorts'] as List<dynamic>?)?.map((e) => $enumDecode(_$LibrarySortFieldEnumMap, e)).toSet() ??
      const <LibrarySortField>{},
  ruleFields:
      (json['ruleFields'] as List<dynamic>?)?.map((e) => $enumDecode(_$RuleFieldEnumMap, e)).toSet() ??
      const <RuleField>{},
  supportedFacets:
      (json['supportedFacets'] as List<dynamic>?)?.map((e) => $enumDecode(_$LibraryFacetEnumMap, e)).toSet() ??
      const <LibraryFacet>{},
  supportedFilterGroups:
      (json['supportedFilterGroups'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$LibraryFilterGroupEnumMap, e))
          .toSet() ??
      const <LibraryFilterGroup>{},
  supportedAuthorSorts:
      (json['supportedAuthorSorts'] as List<dynamic>?)?.map((e) => $enumDecode(_$AuthorSortFieldEnumMap, e)).toSet() ??
      const <AuthorSortField>{},
  supportedSeriesSorts:
      (json['supportedSeriesSorts'] as List<dynamic>?)?.map((e) => $enumDecode(_$SeriesSortFieldEnumMap, e)).toSet() ??
      const <SeriesSortField>{},
  supportsSortDirectionToggle: json['supportsSortDirectionToggle'] as bool? ?? true,
  supportsIssuesFilter: json['supportsIssuesFilter'] as bool? ?? false,
  supportsFeedOpenFilter: json['supportsFeedOpenFilter'] as bool? ?? false,
  supportsCollectionCovers: json['supportsCollectionCovers'] as bool? ?? false,
  supportsAuthorImages: json['supportsAuthorImages'] as bool? ?? false,
  supportsCollectionManagement: json['supportsCollectionManagement'] as bool? ?? false,
  supportsPlaylistManagement: json['supportsPlaylistManagement'] as bool? ?? false,
  supportsSeriesRename: json['supportsSeriesRename'] as bool? ?? false,
  supportsAuthorCleanup: json['supportsAuthorCleanup'] as bool? ?? false,
  supportsPersonalizedShelves: json['supportsPersonalizedShelves'] as bool? ?? false,
  supportsSearch: json['supportsSearch'] as bool? ?? false,
  supportsServerFiltering: json['supportsServerFiltering'] as bool? ?? false,
  supportsServerSorting: json['supportsServerSorting'] as bool? ?? false,
  supportsCollapseSeries: json['supportsCollapseSeries'] as bool? ?? false,
  supportsAuthors: json['supportsAuthors'] as bool? ?? false,
  supportsSeries: json['supportsSeries'] as bool? ?? false,
  supportsNarrators: json['supportsNarrators'] as bool? ?? false,
  supportsCollections: json['supportsCollections'] as bool? ?? false,
  supportsPlaylists: json['supportsPlaylists'] as bool? ?? false,
  supportsLatestEpisodes: json['supportsLatestEpisodes'] as bool? ?? false,
  supportsFilesystemBrowse: json['supportsFilesystemBrowse'] as bool? ?? false,
  supportsFavourites: json['supportsFavourites'] as bool? ?? false,
  supportsNextItemRecommendation: json['supportsNextItemRecommendation'] as bool? ?? false,
  supportsUpcomingReleases: json['supportsUpcomingReleases'] as bool? ?? false,
  supportsWorkCompanionMetadata: json['supportsWorkCompanionMetadata'] as bool? ?? false,
  supportsAlternateRecordings: json['supportsAlternateRecordings'] as bool? ?? false,
  supportsMultipleLibraries: json['supportsMultipleLibraries'] as bool? ?? true,
  supportsDynamicShelves: json['supportsDynamicShelves'] as bool? ?? false,
  paginationMode: $enumDecodeNullable(_$PaginationModeEnumMap, json['paginationMode']) ?? PaginationMode.offsetPage,
);

Map<String, dynamic> _$BrowseCapabilitiesToJson(_BrowseCapabilities instance) => <String, dynamic>{
  'supportedItemSorts': instance.supportedItemSorts.map((e) => _$LibrarySortFieldEnumMap[e]!).toList(),
  'ruleFields': instance.ruleFields.map((e) => _$RuleFieldEnumMap[e]!).toList(),
  'supportedFacets': instance.supportedFacets.map((e) => _$LibraryFacetEnumMap[e]!).toList(),
  'supportedFilterGroups': instance.supportedFilterGroups.map((e) => _$LibraryFilterGroupEnumMap[e]!).toList(),
  'supportedAuthorSorts': instance.supportedAuthorSorts.map((e) => _$AuthorSortFieldEnumMap[e]!).toList(),
  'supportedSeriesSorts': instance.supportedSeriesSorts.map((e) => _$SeriesSortFieldEnumMap[e]!).toList(),
  'supportsSortDirectionToggle': instance.supportsSortDirectionToggle,
  'supportsIssuesFilter': instance.supportsIssuesFilter,
  'supportsFeedOpenFilter': instance.supportsFeedOpenFilter,
  'supportsCollectionCovers': instance.supportsCollectionCovers,
  'supportsAuthorImages': instance.supportsAuthorImages,
  'supportsCollectionManagement': instance.supportsCollectionManagement,
  'supportsPlaylistManagement': instance.supportsPlaylistManagement,
  'supportsSeriesRename': instance.supportsSeriesRename,
  'supportsAuthorCleanup': instance.supportsAuthorCleanup,
  'supportsPersonalizedShelves': instance.supportsPersonalizedShelves,
  'supportsSearch': instance.supportsSearch,
  'supportsServerFiltering': instance.supportsServerFiltering,
  'supportsServerSorting': instance.supportsServerSorting,
  'supportsCollapseSeries': instance.supportsCollapseSeries,
  'supportsAuthors': instance.supportsAuthors,
  'supportsSeries': instance.supportsSeries,
  'supportsNarrators': instance.supportsNarrators,
  'supportsCollections': instance.supportsCollections,
  'supportsPlaylists': instance.supportsPlaylists,
  'supportsLatestEpisodes': instance.supportsLatestEpisodes,
  'supportsFilesystemBrowse': instance.supportsFilesystemBrowse,
  'supportsFavourites': instance.supportsFavourites,
  'supportsNextItemRecommendation': instance.supportsNextItemRecommendation,
  'supportsUpcomingReleases': instance.supportsUpcomingReleases,
  'supportsWorkCompanionMetadata': instance.supportsWorkCompanionMetadata,
  'supportsAlternateRecordings': instance.supportsAlternateRecordings,
  'supportsMultipleLibraries': instance.supportsMultipleLibraries,
  'supportsDynamicShelves': instance.supportsDynamicShelves,
  'paginationMode': _$PaginationModeEnumMap[instance.paginationMode]!,
};

const _$LibrarySortFieldEnumMap = {
  LibrarySortField.title: 'title',
  LibrarySortField.author: 'author',
  LibrarySortField.authorFirstLast: 'authorFirstLast',
  LibrarySortField.authorLastFirst: 'authorLastFirst',
  LibrarySortField.publishedYear: 'publishedYear',
  LibrarySortField.addedAt: 'addedAt',
  LibrarySortField.size: 'size',
  LibrarySortField.duration: 'duration',
  LibrarySortField.tracks: 'tracks',
  LibrarySortField.birthtime: 'birthtime',
  LibrarySortField.modified: 'modified',
  LibrarySortField.progressUpdated: 'progressUpdated',
  LibrarySortField.progressStarted: 'progressStarted',
  LibrarySortField.progressFinished: 'progressFinished',
  LibrarySortField.random: 'random',
  LibrarySortField.sequence: 'sequence',
  LibrarySortField.recent: 'recent',
};

const _$RuleFieldEnumMap = {
  RuleField.title: 'title',
  RuleField.subtitle: 'subtitle',
  RuleField.description: 'description',
  RuleField.language: 'language',
  RuleField.review: 'review',
  RuleField.pageCount: 'pageCount',
  RuleField.duration: 'duration',
  RuleField.publicationDate: 'publicationDate',
  RuleField.releaseDate: 'releaseDate',
  RuleField.added: 'added',
  RuleField.modified: 'modified',
  RuleField.fileSize: 'fileSize',
  RuleField.format: 'format',
  RuleField.tags: 'tags',
  RuleField.collections: 'collections',
  RuleField.series: 'series',
  RuleField.seriesPosition: 'seriesPosition',
  RuleField.author: 'author',
  RuleField.narrator: 'narrator',
  RuleField.translator: 'translator',
  RuleField.identifiers: 'identifiers',
  RuleField.status: 'status',
  RuleField.rating: 'rating',
  RuleField.progress: 'progress',
  RuleField.lastRead: 'lastRead',
  RuleField.alignmentGrade: 'alignmentGrade',
  RuleField.confidence: 'confidence',
  RuleField.sentenceCoverage: 'sentenceCoverage',
  RuleField.audioCoverage: 'audioCoverage',
  RuleField.alignedAt: 'alignedAt',
};

const _$LibraryFacetEnumMap = {
  LibraryFacet.shelves: 'shelves',
  LibraryFacet.authors: 'authors',
  LibraryFacet.narrators: 'narrators',
  LibraryFacet.translators: 'translators',
  LibraryFacet.series: 'series',
  LibraryFacet.tags: 'tags',
  LibraryFacet.collections: 'collections',
  LibraryFacet.statuses: 'statuses',
  LibraryFacet.publicationYears: 'publicationYears',
  LibraryFacet.ratings: 'ratings',
  LibraryFacet.formats: 'formats',
  LibraryFacet.identifiers: 'identifiers',
  LibraryFacet.alignmentGrades: 'alignmentGrades',
};

const _$LibraryFilterGroupEnumMap = {
  LibraryFilterGroup.genres: 'genres',
  LibraryFilterGroup.tags: 'tags',
  LibraryFilterGroup.series: 'series',
  LibraryFilterGroup.authors: 'authors',
  LibraryFilterGroup.progress: 'progress',
  LibraryFilterGroup.narrators: 'narrators',
  LibraryFilterGroup.missing: 'missing',
  LibraryFilterGroup.languages: 'languages',
  LibraryFilterGroup.tracks: 'tracks',
};

const _$AuthorSortFieldEnumMap = {
  AuthorSortField.nameFirstLast: 'nameFirstLast',
  AuthorSortField.nameLastFirst: 'nameLastFirst',
  AuthorSortField.itemCount: 'itemCount',
  AuthorSortField.addedAt: 'addedAt',
  AuthorSortField.updatedAt: 'updatedAt',
};

const _$SeriesSortFieldEnumMap = {
  SeriesSortField.name: 'name',
  SeriesSortField.itemCount: 'itemCount',
  SeriesSortField.totalDuration: 'totalDuration',
  SeriesSortField.addedAt: 'addedAt',
};

const _$PaginationModeEnumMap = {
  PaginationMode.offsetPage: 'offsetPage',
  PaginationMode.cursor: 'cursor',
  PaginationMode.unpaged: 'unpaged',
};

_PlaybackCapabilities _$PlaybackCapabilitiesFromJson(Map<String, dynamic> json) => _PlaybackCapabilities(
  supportsStreaming: json['supportsStreaming'] as bool? ?? true,
  supportsDirectPlay: json['supportsDirectPlay'] as bool? ?? true,
  supportsTranscoding: json['supportsTranscoding'] as bool? ?? false,
  supportsServerPlaybackSessions: json['supportsServerPlaybackSessions'] as bool? ?? false,
  supportsChapters: json['supportsChapters'] as bool? ?? false,
  supportsProgressSync: json['supportsProgressSync'] as bool? ?? false,
  supportsBulkProgressSync: json['supportsBulkProgressSync'] as bool? ?? true,
  progressSyncMode:
      $enumDecodeNullable(_$ProgressSyncModeEnumMap, json['progressSyncMode']) ?? ProgressSyncMode.readOnly,
  supportsBookmarks: json['supportsBookmarks'] as bool? ?? false,
  supportsBookmarkLabels: json['supportsBookmarkLabels'] as bool? ?? false,
  supportsReaderAnnotationsSync: json['supportsReaderAnnotationsSync'] as bool? ?? false,
  supportsListeningStats: json['supportsListeningStats'] as bool? ?? false,
  supportsListeningSessionsHistory: json['supportsListeningSessionsHistory'] as bool? ?? false,
  supportsDownloads: json['supportsDownloads'] as bool? ?? false,
  supportsRatingDimensions: json['supportsRatingDimensions'] as bool? ?? false,
  supportsItemRatings: json['supportsItemRatings'] as bool? ?? false,
  supportsServerPlayQueue: json['supportsServerPlayQueue'] as bool? ?? false,
  supportsListeningGoals: json['supportsListeningGoals'] as bool? ?? false,
  supportsYearInReview: json['supportsYearInReview'] as bool? ?? false,
  supportsDeleteListeningSession: json['supportsDeleteListeningSession'] as bool? ?? false,
  supportsProgressEdit: json['supportsProgressEdit'] as bool? ?? false,
  supportsCastTokens: json['supportsCastTokens'] as bool? ?? false,
  supportsPodcastDiscovery: json['supportsPodcastDiscovery'] as bool? ?? false,
  supportsPodcastSubscription: json['supportsPodcastSubscription'] as bool? ?? false,
  supportsEreaderDelivery: json['supportsEreaderDelivery'] as bool? ?? false,
);

Map<String, dynamic> _$PlaybackCapabilitiesToJson(_PlaybackCapabilities instance) => <String, dynamic>{
  'supportsStreaming': instance.supportsStreaming,
  'supportsDirectPlay': instance.supportsDirectPlay,
  'supportsTranscoding': instance.supportsTranscoding,
  'supportsServerPlaybackSessions': instance.supportsServerPlaybackSessions,
  'supportsChapters': instance.supportsChapters,
  'supportsProgressSync': instance.supportsProgressSync,
  'supportsBulkProgressSync': instance.supportsBulkProgressSync,
  'progressSyncMode': _$ProgressSyncModeEnumMap[instance.progressSyncMode]!,
  'supportsBookmarks': instance.supportsBookmarks,
  'supportsBookmarkLabels': instance.supportsBookmarkLabels,
  'supportsReaderAnnotationsSync': instance.supportsReaderAnnotationsSync,
  'supportsListeningStats': instance.supportsListeningStats,
  'supportsListeningSessionsHistory': instance.supportsListeningSessionsHistory,
  'supportsDownloads': instance.supportsDownloads,
  'supportsRatingDimensions': instance.supportsRatingDimensions,
  'supportsItemRatings': instance.supportsItemRatings,
  'supportsServerPlayQueue': instance.supportsServerPlayQueue,
  'supportsListeningGoals': instance.supportsListeningGoals,
  'supportsYearInReview': instance.supportsYearInReview,
  'supportsDeleteListeningSession': instance.supportsDeleteListeningSession,
  'supportsProgressEdit': instance.supportsProgressEdit,
  'supportsCastTokens': instance.supportsCastTokens,
  'supportsPodcastDiscovery': instance.supportsPodcastDiscovery,
  'supportsPodcastSubscription': instance.supportsPodcastSubscription,
  'supportsEreaderDelivery': instance.supportsEreaderDelivery,
};

const _$ProgressSyncModeEnumMap = {
  ProgressSyncMode.statefulSession: 'statefulSession',
  ProgressSyncMode.directProgressPut: 'directProgressPut',
  ProgressSyncMode.listeningOutbox: 'listeningOutbox',
  ProgressSyncMode.readOnly: 'readOnly',
};

_RealtimeCapabilities _$RealtimeCapabilitiesFromJson(Map<String, dynamic> json) => _RealtimeCapabilities(
  transport: $enumDecodeNullable(_$RealtimeTransportEnumMap, json['transport']) ?? RealtimeTransport.none,
  supportedTransports:
      (json['supportedTransports'] as List<dynamic>?)?.map((e) => $enumDecode(_$RealtimeTransportEnumMap, e)).toSet() ??
      const <RealtimeTransport>{},
  supportsProgressPush: json['supportsProgressPush'] as bool? ?? false,
  supportsLibraryPush: json['supportsLibraryPush'] as bool? ?? false,
  supportsListPush: json['supportsListPush'] as bool? ?? false,
  supportsTasksPush: json['supportsTasksPush'] as bool? ?? false,
  supportsLogsPush: json['supportsLogsPush'] as bool? ?? false,
);

Map<String, dynamic> _$RealtimeCapabilitiesToJson(_RealtimeCapabilities instance) => <String, dynamic>{
  'transport': _$RealtimeTransportEnumMap[instance.transport]!,
  'supportedTransports': instance.supportedTransports.map((e) => _$RealtimeTransportEnumMap[e]!).toList(),
  'supportsProgressPush': instance.supportsProgressPush,
  'supportsLibraryPush': instance.supportsLibraryPush,
  'supportsListPush': instance.supportsListPush,
  'supportsTasksPush': instance.supportsTasksPush,
  'supportsLogsPush': instance.supportsLogsPush,
};

const _$RealtimeTransportEnumMap = {
  RealtimeTransport.none: 'none',
  RealtimeTransport.socketIo: 'socketIo',
  RealtimeTransport.webSocket: 'webSocket',
  RealtimeTransport.sse: 'sse',
};

_ManagementCapabilities _$ManagementCapabilitiesFromJson(Map<String, dynamic> json) => _ManagementCapabilities(
  supportsItemMetadataEdit: json['supportsItemMetadataEdit'] as bool? ?? false,
  supportsChapterEdit: json['supportsChapterEdit'] as bool? ?? false,
  supportsMetadataMatch: json['supportsMetadataMatch'] as bool? ?? false,
  supportsItemDelete: json['supportsItemDelete'] as bool? ?? false,
  supportsBookFields: json['supportsBookFields'] as bool? ?? false,
  supportsBookFiles: json['supportsBookFiles'] as bool? ?? false,
  supportsAlignmentDecisions: json['supportsAlignmentDecisions'] as bool? ?? false,
  supportsServerFolderBrowse: json['supportsServerFolderBrowse'] as bool? ?? false,
  supportsServerImports: json['supportsServerImports'] as bool? ?? false,
  supportsImportRules: json['supportsImportRules'] as bool? ?? false,
  supportsAlignmentReports: json['supportsAlignmentReports'] as bool? ?? false,
  supportsProcessingJobs: json['supportsProcessingJobs'] as bool? ?? false,
  supportsLibraryScan: json['supportsLibraryScan'] as bool? ?? false,
  supportsServerLogs: json['supportsServerLogs'] as bool? ?? false,
  supportsLogLevel: json['supportsLogLevel'] as bool? ?? false,
  supportsUploads: json['supportsUploads'] as bool? ?? false,
  supportsPodcastAdd: json['supportsPodcastAdd'] as bool? ?? false,
  supportsLibraryManagement: json['supportsLibraryManagement'] as bool? ?? false,
  supportsServerAdmin: json['supportsServerAdmin'] as bool? ?? false,
  supportsServerBackups: json['supportsServerBackups'] as bool? ?? false,
  supportsCustomItemStatuses: json['supportsCustomItemStatuses'] as bool? ?? false,
  supportsLibraryStats: json['supportsLibraryStats'] as bool? ?? false,
  supportsMediaProcessing: json['supportsMediaProcessing'] as bool? ?? false,
  supportsMergeItems: json['supportsMergeItems'] as bool? ?? false,
  supportsServerInvites: json['supportsServerInvites'] as bool? ?? false,
  supportsServerMaintenance: json['supportsServerMaintenance'] as bool? ?? false,
);

Map<String, dynamic> _$ManagementCapabilitiesToJson(_ManagementCapabilities instance) => <String, dynamic>{
  'supportsItemMetadataEdit': instance.supportsItemMetadataEdit,
  'supportsChapterEdit': instance.supportsChapterEdit,
  'supportsMetadataMatch': instance.supportsMetadataMatch,
  'supportsItemDelete': instance.supportsItemDelete,
  'supportsBookFields': instance.supportsBookFields,
  'supportsBookFiles': instance.supportsBookFiles,
  'supportsAlignmentDecisions': instance.supportsAlignmentDecisions,
  'supportsServerFolderBrowse': instance.supportsServerFolderBrowse,
  'supportsServerImports': instance.supportsServerImports,
  'supportsImportRules': instance.supportsImportRules,
  'supportsAlignmentReports': instance.supportsAlignmentReports,
  'supportsProcessingJobs': instance.supportsProcessingJobs,
  'supportsLibraryScan': instance.supportsLibraryScan,
  'supportsServerLogs': instance.supportsServerLogs,
  'supportsLogLevel': instance.supportsLogLevel,
  'supportsUploads': instance.supportsUploads,
  'supportsPodcastAdd': instance.supportsPodcastAdd,
  'supportsLibraryManagement': instance.supportsLibraryManagement,
  'supportsServerAdmin': instance.supportsServerAdmin,
  'supportsServerBackups': instance.supportsServerBackups,
  'supportsCustomItemStatuses': instance.supportsCustomItemStatuses,
  'supportsLibraryStats': instance.supportsLibraryStats,
  'supportsMediaProcessing': instance.supportsMediaProcessing,
  'supportsMergeItems': instance.supportsMergeItems,
  'supportsServerInvites': instance.supportsServerInvites,
  'supportsServerMaintenance': instance.supportsServerMaintenance,
};

_AccountCapabilities _$AccountCapabilitiesFromJson(Map<String, dynamic> json) => _AccountCapabilities(
  supportsConnectedDevices: json['supportsConnectedDevices'] as bool? ?? false,
  supportsHouseholdSharing: json['supportsHouseholdSharing'] as bool? ?? false,
  supportsHouseholdMembers: json['supportsHouseholdMembers'] as bool? ?? false,
);

Map<String, dynamic> _$AccountCapabilitiesToJson(_AccountCapabilities instance) => <String, dynamic>{
  'supportsConnectedDevices': instance.supportsConnectedDevices,
  'supportsHouseholdSharing': instance.supportsHouseholdSharing,
  'supportsHouseholdMembers': instance.supportsHouseholdMembers,
};

_BackendCapabilities _$BackendCapabilitiesFromJson(Map<String, dynamic> json) => _BackendCapabilities(
  media: json['media'] == null
      ? const MediaCapabilities()
      : MediaCapabilities.fromJson(json['media'] as Map<String, dynamic>),
  auth: json['auth'] == null
      ? const AuthCapabilities()
      : AuthCapabilities.fromJson(json['auth'] as Map<String, dynamic>),
  browse: json['browse'] == null
      ? const BrowseCapabilities()
      : BrowseCapabilities.fromJson(json['browse'] as Map<String, dynamic>),
  playback: json['playback'] == null
      ? const PlaybackCapabilities()
      : PlaybackCapabilities.fromJson(json['playback'] as Map<String, dynamic>),
  realtime: json['realtime'] == null
      ? const RealtimeCapabilities()
      : RealtimeCapabilities.fromJson(json['realtime'] as Map<String, dynamic>),
  management: json['management'] == null
      ? const ManagementCapabilities()
      : ManagementCapabilities.fromJson(json['management'] as Map<String, dynamic>),
  account: json['account'] == null
      ? const AccountCapabilities()
      : AccountCapabilities.fromJson(json['account'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BackendCapabilitiesToJson(_BackendCapabilities instance) => <String, dynamic>{
  'media': instance.media,
  'auth': instance.auth,
  'browse': instance.browse,
  'playback': instance.playback,
  'realtime': instance.realtime,
  'management': instance.management,
  'account': instance.account,
};
