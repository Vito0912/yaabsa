import 'package:backend_core/src/capabilities/backend_capabilities.dart';
import 'package:backend_core/src/contracts/account_services.dart';
import 'package:backend_core/src/contracts/auth_service.dart';
import 'package:backend_core/src/contracts/engagement_services.dart';
import 'package:backend_core/src/contracts/extension_services.dart';
import 'package:backend_core/src/contracts/alignment_decisions_service.dart';
import 'package:backend_core/src/contracts/book_files_service.dart';
import 'package:backend_core/src/contracts/catalog_bulk_service.dart';
import 'package:backend_core/src/contracts/layout_sync_service.dart';
import 'package:backend_core/src/contracts/library_service.dart';
import 'package:backend_core/src/contracts/media_feature_services.dart';
import 'package:backend_core/src/contracts/metadata_providers_service.dart';
import 'package:backend_core/src/contracts/optional_services.dart';
import 'package:backend_core/src/contracts/playback_service.dart';
import 'package:backend_core/src/contracts/progress_sync_service.dart';
import 'package:backend_core/src/contracts/realtime_service.dart';
import 'package:backend_core/src/contracts/server_config_service.dart';
import 'package:backend_core/src/identity/backend_type_id.dart';
import 'package:backend_core/src/models/cover_asset.dart';

abstract interface class BackendCapabilityDiscovery {
  Future<void> ensureCapabilities();
}

abstract interface class MediaBackend {
  BackendTypeId get typeId;
  String get displayName;
  String get baseUrl;
  String? get serverVersion;
  BackendCapabilities get capabilities;

  BackendAuthService get auth;
  BackendLibraryService get libraries;
  BackendPlaybackService get playback;
  BackendProgressSyncService get progress;

  BackendPersonalizedShelvesService? get shelves;
  BackendCatalogEntitiesService? get catalogEntities;
  BackendPodcastsService? get podcasts;
  BackendFilesystemService? get filesystem;
  BackendRealtimeService? get realtime;
  BackendBookmarksService? get bookmarks;
  BackendReaderAnnotationsService? get readerAnnotations;
  BackendCollectionsService? get collections;
  BackendPlaylistsService? get playlists;
  BackendStatsService? get stats;
  BackendDownloadsService? get downloads;
  BackendItemManagementService? get itemManagement;

  BackendDevicePairingService? get devicePairing;
  BackendAccountSecurityService? get accountSecurity;
  BackendUserTokensService? get userTokens;
  BackendConnectedDevicesService? get connectedDevices;
  BackendEbookService? get ebooks;
  BackendReadAlongService? get readAlong;
  BackendListeningSyncService? get listeningSync;
  BackendWorkCompanionService? get workCompanion;
  BackendRatingsService? get ratings;
  BackendFavouritesService? get favourites;
  BackendPlayQueueService? get playQueue;
  BackendNextItemService? get nextItem;
  BackendUpcomingReleasesService? get upcomingReleases;
  BackendHouseholdService? get household;
  BackendCastTokenService? get castTokens;
  BackendCollectionManagementService? get collectionManagement;
  BackendCollectionSharingService? get collectionSharing;
  BackendListeningHistoryService? get listeningHistory;
  BackendDailyListeningService? get dailyListening;
  BackendAuthorDetailService? get authorDetails;
  BackendPodcastDirectoryService? get podcastDirectory;
  BackendProgressEditService? get progressEdit;
  BackendEreaderDeliveryService? get ereaderDelivery;
  BackendServerBackupsService? get serverBackups;
  BackendItemStatusService? get itemStatuses;
  BackendLibraryStatsService? get libraryStats;
  BackendServerAdminToolsService? get serverAdminTools;
  BackendMediaProcessingService? get mediaProcessing;
  BackendDynamicShelvesService? get dynamicShelves;
  BackendItemMergeService? get itemMerge;
  BackendServerUsersService? get serverUsers;
  BackendLayoutSyncService? get layoutSync;
  BackendServerConfigService? get serverConfig;
  BackendMetadataSearch? get metadataSearch;
  BackendMetadataProvidersService? get metadataProviders;
  BackendBookFilesService? get bookFiles;
  BackendAlignmentDecisionsService? get alignmentDecisions;
  BackendCatalogBulkService? get catalogBulk;

  CoverAsset? restoreItemCover(String itemId, {Uri? savedCover});

  CoverAsset? resolveItemCover(String itemId, {String? coverToken, int? width, int? height, bool raw = false});

  CoverAsset? resolveAuthorImage(String authorId);

  void updateBaseUrl(String nextBaseUrl);

  void updateAuthToken(String? nextToken);

  Future<void> dispose();
}

mixin MediaBackendDefaults implements MediaBackend {
  @override
  CoverAsset? restoreItemCover(String itemId, {Uri? savedCover}) => resolveItemCover(itemId);

  @override
  CoverAsset? resolveAuthorImage(String authorId) => null;

  @override
  BackendPersonalizedShelvesService? get shelves => null;

  @override
  BackendCatalogEntitiesService? get catalogEntities => null;

  @override
  BackendPodcastsService? get podcasts => null;

  @override
  BackendFilesystemService? get filesystem => null;

  @override
  BackendRealtimeService? get realtime => null;

  @override
  BackendBookmarksService? get bookmarks => null;

  @override
  BackendReaderAnnotationsService? get readerAnnotations => null;

  @override
  BackendCollectionsService? get collections => null;

  @override
  BackendPlaylistsService? get playlists => null;

  @override
  BackendStatsService? get stats => null;

  @override
  BackendDownloadsService? get downloads => null;

  @override
  BackendItemManagementService? get itemManagement => null;

  @override
  BackendDevicePairingService? get devicePairing => null;

  @override
  BackendAccountSecurityService? get accountSecurity => null;

  @override
  BackendUserTokensService? get userTokens => null;

  @override
  BackendConnectedDevicesService? get connectedDevices => null;

  @override
  BackendEbookService? get ebooks => null;

  @override
  BackendReadAlongService? get readAlong => null;

  @override
  BackendListeningSyncService? get listeningSync => null;

  @override
  BackendWorkCompanionService? get workCompanion => null;

  @override
  BackendRatingsService? get ratings => null;

  @override
  BackendFavouritesService? get favourites => null;

  @override
  BackendPlayQueueService? get playQueue => null;

  @override
  BackendNextItemService? get nextItem => null;

  @override
  BackendUpcomingReleasesService? get upcomingReleases => null;

  @override
  BackendHouseholdService? get household => null;

  @override
  BackendCastTokenService? get castTokens => null;

  @override
  BackendCollectionManagementService? get collectionManagement => null;

  @override
  BackendCollectionSharingService? get collectionSharing => null;

  @override
  BackendListeningHistoryService? get listeningHistory => null;

  @override
  BackendDailyListeningService? get dailyListening => null;

  @override
  BackendAuthorDetailService? get authorDetails => null;

  @override
  BackendPodcastDirectoryService? get podcastDirectory => null;

  @override
  BackendProgressEditService? get progressEdit => null;

  @override
  BackendEreaderDeliveryService? get ereaderDelivery => null;

  @override
  BackendServerBackupsService? get serverBackups => null;

  @override
  BackendItemStatusService? get itemStatuses => null;

  @override
  BackendLibraryStatsService? get libraryStats => null;

  @override
  BackendServerAdminToolsService? get serverAdminTools => null;

  @override
  BackendMediaProcessingService? get mediaProcessing => null;

  @override
  BackendDynamicShelvesService? get dynamicShelves => null;

  @override
  BackendItemMergeService? get itemMerge => null;

  @override
  BackendServerUsersService? get serverUsers => null;

  @override
  BackendLayoutSyncService? get layoutSync => null;

  @override
  BackendServerConfigService? get serverConfig => null;

  @override
  BackendMetadataSearch? get metadataSearch => metadataProviders;

  @override
  BackendMetadataProvidersService? get metadataProviders => null;

  @override
  BackendBookFilesService? get bookFiles => null;

  @override
  BackendAlignmentDecisionsService? get alignmentDecisions => null;

  @override
  BackendCatalogBulkService? get catalogBulk => null;
}
