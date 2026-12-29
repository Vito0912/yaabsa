import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/storyteller_account_service.dart';
import 'package:backend_storyteller/src/storyteller_admin_tools_service.dart';
import 'package:backend_storyteller/src/storyteller_alignment_decisions_service.dart';
import 'package:backend_storyteller/src/storyteller_auth_service.dart';
import 'package:backend_storyteller/src/storyteller_backups_service.dart';
import 'package:backend_storyteller/src/storyteller_book_files_service.dart';
import 'package:backend_storyteller/src/storyteller_capabilities.dart';
import 'package:backend_storyteller/src/storyteller_catalog_bulk_service.dart';
import 'package:backend_storyteller/src/storyteller_device_pairing_service.dart';
import 'package:backend_storyteller/src/storyteller_dynamic_shelves_service.dart';
import 'package:backend_storyteller/src/storyteller_ebook_service.dart';
import 'package:backend_storyteller/src/storyteller_ereader_delivery_service.dart';
import 'package:backend_storyteller/src/storyteller_home_stats_service.dart';
import 'package:backend_storyteller/src/storyteller_item_merge_service.dart';
import 'package:backend_storyteller/src/storyteller_layout_sync_service.dart';
import 'package:backend_storyteller/src/storyteller_library_service.dart';
import 'package:backend_storyteller/src/storyteller_media_processing_service.dart';
import 'package:backend_storyteller/src/storyteller_metadata_providers_service.dart';
import 'package:backend_storyteller/src/storyteller_optional_services.dart';
import 'package:backend_storyteller/src/storyteller_playback_service.dart';
import 'package:backend_storyteller/src/storyteller_progress_sync_service.dart';
import 'package:backend_storyteller/src/storyteller_ratings_service.dart';
import 'package:backend_storyteller/src/storyteller_realtime_service.dart';
import 'package:backend_storyteller/src/storyteller_server_config_service.dart';
import 'package:backend_storyteller/src/storyteller_statuses_service.dart';
import 'package:backend_storyteller/src/storyteller_users_service.dart';
import 'package:dio/dio.dart';

class StorytellerBackend with MediaBackendDefaults implements MediaBackend {
  StorytellerBackend({
    required this._dio,
    required String baseUrl,
    this._authToken,
    this._serverVersion,
    this._capabilities = storytellerMvpCapabilities,
    Map<String, String>? customHeaders,
  }) : _baseUrl = normalizeServerUrl(baseUrl) ?? baseUrl,
       _customHeaders = Map<String, String>.from(customHeaders ?? const <String, String>{}) {
    _dio.options.baseUrl = _baseUrl;
    _applyAuthHeader();

    final client = BackendDioClient(_dio);
    _auth = StorytellerAuthService(client: client, baseUrlProvider: () => _baseUrl);
    _accountSecurity = StorytellerAccountSecurityService(client: client);
    _userTokens = StorytellerUserTokensService(client: client);
    _libraries = StorytellerLibraryService(client: client, coverResolver: resolveItemCover);
    _playback = StorytellerPlaybackService(
      client: client,
      libraries: _libraries,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
      coverResolver: resolveItemCover,
    );
    _ebooks = StorytellerEbookService(
      client: client,
      libraries: _libraries,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _itemStatuses = StorytellerItemStatusService(client: client);
    _progress = StorytellerProgressSyncService(
      playback: _playback,
      statuses: _itemStatuses,
      libraries: _libraries,
      ebooks: _ebooks,
    );
    _dynamicShelves = StorytellerDynamicShelvesService(
      client: client,
      libraries: _libraries,
      coverResolver: resolveItemCover,
    );
    _shelves = StorytellerShelvesService(
      client: client,
      libraries: _libraries,
      dynamicShelves: _dynamicShelves,
      coverResolver: resolveItemCover,
    );
    _catalogEntities = StorytellerCatalogEntitiesService(
      client: client,
      libraries: _libraries,
      coverResolver: resolveItemCover,
    );
    _libraries.onCacheCleared = _catalogEntities.clearCache;
    _collections = StorytellerCollectionsService(
      client: client,
      libraries: _libraries,
      coverResolver: resolveItemCover,
    );
    _downloads = StorytellerDownloadsService(
      libraries: _libraries,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _ratings = StorytellerRatingsService(client: client, itemsById: _libraries.itemsById);
    _itemManagement = StorytellerItemManagementService(client: client, onItemDeleted: () => _libraries.clearCache());
    _devicePairing = StorytellerDevicePairingService(client: client);
    _ereaderDelivery = StorytellerEreaderDeliveryService(client: client);
    _serverBackups = StorytellerServerBackupsService(client: client);
    _libraryStats = StorytellerLibraryStatsService(client: client);
    _serverAdminTools = StorytellerServerAdminToolsService(client: client);
    _mediaProcessing = StorytellerMediaProcessingService(client: client);
    _itemMerge = StorytellerItemMergeService(client: client, onMerged: () => _libraries.clearCache());
    _serverUsers = StorytellerServerUsersService(client: client);
    _layoutSync = StorytellerLayoutSyncService(client: client);
    _serverConfig = StorytellerServerConfigService(client: client);
    _metadataProviders = StorytellerMetadataProvidersService(client: client, onUpdated: _libraries.clearCache);
    _bookFiles = StorytellerBookFilesService(client: client);
    _alignmentDecisions = StorytellerAlignmentDecisionsService(client: client);
    _catalogBulk = StorytellerCatalogBulkService(
      client: client,
      baseUrlProvider: () => _baseUrl,
      onMutated: () => _libraries.clearCache(),
    );
    _realtime = StorytellerRealtimeService(
      dio: _dio,
      headersProvider: _currentAuthHeaders,
      onBookMutated: () => _libraries.clearCache(),
    );
  }

  final Dio _dio;
  final Map<String, String> _customHeaders;

  String _baseUrl;
  String? _authToken;
  final String? _serverVersion;
  final BackendCapabilities _capabilities;

  late final StorytellerAuthService _auth;
  late final StorytellerAccountSecurityService _accountSecurity;
  late final StorytellerUserTokensService _userTokens;
  late final StorytellerLibraryService _libraries;
  late final StorytellerPlaybackService _playback;
  late final StorytellerProgressSyncService _progress;
  late final StorytellerEbookService _ebooks;
  late final StorytellerShelvesService _shelves;
  late final StorytellerCatalogEntitiesService _catalogEntities;
  late final StorytellerCollectionsService _collections;
  late final StorytellerDownloadsService _downloads;
  late final StorytellerRatingsService _ratings;
  late final StorytellerItemManagementService _itemManagement;
  late final StorytellerDevicePairingService _devicePairing;
  late final StorytellerEreaderDeliveryService _ereaderDelivery;
  late final StorytellerServerBackupsService _serverBackups;
  late final StorytellerItemStatusService _itemStatuses;
  late final StorytellerLibraryStatsService _libraryStats;
  late final StorytellerServerAdminToolsService _serverAdminTools;
  late final StorytellerMediaProcessingService _mediaProcessing;
  late final StorytellerDynamicShelvesService _dynamicShelves;
  late final StorytellerItemMergeService _itemMerge;
  late final StorytellerServerUsersService _serverUsers;
  late final StorytellerLayoutSyncService _layoutSync;
  late final StorytellerServerConfigService _serverConfig;
  late final StorytellerMetadataProvidersService _metadataProviders;
  late final StorytellerBookFilesService _bookFiles;
  late final StorytellerAlignmentDecisionsService _alignmentDecisions;
  late final StorytellerCatalogBulkService _catalogBulk;
  late final StorytellerRealtimeService _realtime;

  @override
  BackendTypeId get typeId => BackendTypeId.storyteller;

  @override
  String get displayName => 'Storyteller';

  @override
  String get baseUrl => _baseUrl;

  @override
  String? get serverVersion => _serverVersion;

  @override
  BackendCapabilities get capabilities => _capabilities;

  @override
  BackendAuthService get auth => _auth;

  @override
  BackendAccountSecurityService? get accountSecurity => _accountSecurity;

  @override
  BackendUserTokensService? get userTokens => _userTokens;

  @override
  BackendLibraryService get libraries => _libraries;

  @override
  BackendPlaybackService get playback => _playback;

  @override
  BackendProgressSyncService get progress => _progress;

  @override
  BackendEbookService? get ebooks => _ebooks;

  @override
  BackendPersonalizedShelvesService? get shelves => _shelves;

  @override
  BackendCatalogEntitiesService? get catalogEntities => _catalogEntities;

  @override
  BackendCollectionsService? get collections => _collections;

  @override
  BackendCollectionManagementService? get collectionManagement => _collections;

  @override
  BackendDownloadsService? get downloads => _downloads;

  @override
  BackendRatingsService? get ratings => _ratings;

  @override
  BackendItemManagementService? get itemManagement => _itemManagement;

  @override
  BackendDevicePairingService? get devicePairing => _devicePairing;

  @override
  BackendEreaderDeliveryService? get ereaderDelivery => _ereaderDelivery;

  @override
  BackendServerBackupsService? get serverBackups => _serverBackups;

  @override
  BackendItemStatusService? get itemStatuses => _itemStatuses;

  @override
  BackendLibraryStatsService? get libraryStats => _libraryStats;

  @override
  BackendServerAdminToolsService? get serverAdminTools => _serverAdminTools;

  @override
  BackendMediaProcessingService? get mediaProcessing => _mediaProcessing;

  @override
  BackendDynamicShelvesService? get dynamicShelves => _dynamicShelves;

  @override
  BackendItemMergeService? get itemMerge => _itemMerge;

  @override
  BackendServerUsersService? get serverUsers => _serverUsers;

  @override
  BackendLayoutSyncService? get layoutSync => _layoutSync;

  @override
  BackendServerConfigService? get serverConfig => _serverConfig;

  @override
  BackendMetadataProvidersService? get metadataProviders => _metadataProviders;

  @override
  BackendBookFilesService? get bookFiles => _bookFiles;

  @override
  BackendAlignmentDecisionsService? get alignmentDecisions => _alignmentDecisions;

  @override
  BackendCatalogBulkService? get catalogBulk => _catalogBulk;

  @override
  BackendRealtimeService? get realtime => _realtime;

  Map<String, String> _currentAuthHeaders() {
    return buildAuthHeaders(baseHeaders: _dio.options.headers, customHeaders: _customHeaders, bearerToken: _authToken);
  }

  void _applyAuthHeader() {
    final trimmed = _authToken?.trim();
    if (trimmed != null && trimmed.isNotEmpty) {
      _dio.options.headers['Authorization'] = 'Bearer $trimmed';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  @override
  CoverAsset? resolveItemCover(String itemId, {String? coverToken, int? width, int? height, bool raw = false}) {
    if (itemId.trim().isEmpty) {
      return null;
    }

    final queryParameters = <String, String>{
      if (!raw && height != null && height > 0) 'h': '$height',
      if (!raw && width != null && width > 0) 'w': '$width',
      if (coverToken != null && coverToken.isNotEmpty) 'v': coverToken,
    };

    final baseUri = Uri.parse(joinUrlPath(_baseUrl, '/api/v2/books/${Uri.encodeComponent(itemId)}/cover'));
    final uri = queryParameters.isEmpty ? baseUri : baseUri.replace(queryParameters: queryParameters);

    return CoverAsset(
      uri: uri.toString(),
      headers: _currentAuthHeaders(),
      resizeStrategy: CoverResizeStrategy.none,
      cacheKey: 'storyteller:$itemId:${coverToken ?? ''}',
    );
  }

  @override
  void updateBaseUrl(String nextBaseUrl) {
    _baseUrl = normalizeServerUrl(nextBaseUrl) ?? nextBaseUrl;
    _dio.options.baseUrl = _baseUrl;
    _libraries.clearCache();
    _realtime.updateBaseUrl(_baseUrl);
  }

  @override
  void updateAuthToken(String? nextToken) {
    _authToken = nextToken;
    _applyAuthHeader();
    _libraries.clearCache();
    _realtime.updateAuthToken(nextToken);
  }

  @override
  Future<void> dispose() async {
    await _realtime.dispose();
    _libraries.clearCache();
    _dio.close(force: true);
  }
}
