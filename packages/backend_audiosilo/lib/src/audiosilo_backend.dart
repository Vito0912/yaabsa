import 'package:backend_audiosilo/src/audiosilo_account_security_service.dart';
import 'package:backend_audiosilo/src/audiosilo_admin_service.dart';
import 'package:backend_audiosilo/src/audiosilo_annotations_engagement_service.dart';
import 'package:backend_audiosilo/src/audiosilo_auth_service.dart';
import 'package:backend_audiosilo/src/audiosilo_author_detail_service.dart';
import 'package:backend_audiosilo/src/audiosilo_bookmarks_service.dart';
import 'package:backend_audiosilo/src/audiosilo_capabilities.dart';
import 'package:backend_audiosilo/src/audiosilo_cast_token_service.dart';
import 'package:backend_audiosilo/src/audiosilo_catalog_entities_service.dart';
import 'package:backend_audiosilo/src/audiosilo_collections_service.dart';
import 'package:backend_audiosilo/src/audiosilo_connected_devices_service.dart';
import 'package:backend_audiosilo/src/audiosilo_device_pairing_service.dart';
import 'package:backend_audiosilo/src/audiosilo_downloads_service.dart';
import 'package:backend_audiosilo/src/audiosilo_ebook_service.dart';
import 'package:backend_audiosilo/src/audiosilo_filesystem_service.dart';
import 'package:backend_audiosilo/src/audiosilo_household_service.dart';
import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/audiosilo_library_service.dart';
import 'package:backend_audiosilo/src/audiosilo_listening_sync_service.dart';
import 'package:backend_audiosilo/src/audiosilo_meta_service.dart';
import 'package:backend_audiosilo/src/audiosilo_personalized_shelves_service.dart';
import 'package:backend_audiosilo/src/audiosilo_playback_service.dart';
import 'package:backend_audiosilo/src/audiosilo_podcasts_service.dart';
import 'package:backend_audiosilo/src/audiosilo_progress_edit_service.dart';
import 'package:backend_audiosilo/src/audiosilo_progress_sync_service.dart';
import 'package:backend_audiosilo/src/audiosilo_queue_upcoming_service.dart';
import 'package:backend_audiosilo/src/audiosilo_readalong_service.dart';
import 'package:backend_audiosilo/src/audiosilo_renditions_service.dart';
import 'package:backend_audiosilo/src/audiosilo_stats_service.dart';
import 'package:backend_audiosilo/src/audiosilo_user_tokens_service.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:dio/dio.dart';

class AudioSiloBackend with MediaBackendDefaults implements MediaBackend, BackendCapabilityDiscovery {
  AudioSiloBackend({
    required this._dio,
    required String baseUrl,
    this._authToken,
    this._serverVersion,
    this._capabilities = audioSiloMvpCapabilities,
    Map<String, String>? customHeaders,
    String? clientName,
    String? clientVersion,
    String? deviceName,
  }) : _baseUrl = normalizeServerUrl(baseUrl) ?? baseUrl,
       _customHeaders = Map<String, String>.from(customHeaders ?? const <String, String>{}) {
    _dio.options.baseUrl = _baseUrl;
    _applyAuthHeader();
    _applyClientHeaders(clientName: clientName, clientVersion: clientVersion, deviceName: deviceName);
    _attachUnauthorizedMarkerInterceptor();

    final resolvedDeviceName = (deviceName != null && deviceName.trim().isNotEmpty) ? deviceName.trim() : 'yaabsa';
    final client = BackendDioClient(_dio);
    _auth = AudioSiloAuthService(
      client: client,
      baseUrlProvider: () => _baseUrl,
      onServerInfoUpdated: ({required serverVersion, required capabilities, serverCapabilities, renditions}) {
        _serverVersion = serverVersion ?? _serverVersion;
        _capabilities = capabilities;
        _serverCapabilities = serverCapabilities ?? _serverCapabilities;
        if (renditions != null) {
          _renditions = renditions;
        }
      },
      clientName: clientName,
      clientVersion: clientVersion,
      defaultDeviceName: resolvedDeviceName,
    );
    _admin = AudioSiloAdminService(client: client, serverCapabilitiesProvider: () => _serverCapabilities);
    _libraries = AudioSiloLibraryService(
      admin: _admin,
      client: client,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
      serverCapabilitiesProvider: () => _serverCapabilities,
    );
    _playback = AudioSiloPlaybackService(
      libraries: _libraries,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
      coverResolver: resolveItemCover,
    );
    _progress = AudioSiloProgressSyncService(client: client);
    _progressEdit = AudioSiloProgressEditService(client: client);
    _bookmarks = AudioSiloBookmarksService(client: client, serverCapabilitiesProvider: () => _serverCapabilities);
    _filesystem = AudioSiloFilesystemService(client: client);
    _collections = AudioSiloCollectionsService(
      client: client,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _catalogEntities = AudioSiloCatalogEntitiesService(
      client: client,
      libraries: _libraries,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
      serverCapabilitiesProvider: () => _serverCapabilities,
    );
    _authorDetails = AudioSiloAuthorDetailService(
      catalogEntities: _catalogEntities,
      client: client,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
      serverCapabilitiesProvider: () => _serverCapabilities,
    );
    _downloads = AudioSiloDownloadsService(
      libraries: _libraries,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _stats = AudioSiloStatsService(client: client);
    _personalizedShelves = AudioSiloPersonalizedShelvesService(
      client: client,
      libraries: _libraries,
      progress: _progress,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _podcasts = AudioSiloPodcastsService(
      client: client,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      serverCapabilitiesProvider: () => _serverCapabilities,
    );
    _ebooks = AudioSiloEbookService(
      client: client,
      libraries: _libraries,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _readAlong = AudioSiloReadAlongService(client: client);
    _renditionsService = AudioSiloRenditionsService(
      client: client,
      baseUrlProvider: () => _baseUrl,
      serverCapabilitiesProvider: () => _serverCapabilities,
    );
    _listeningSync = AudioSiloListeningSyncService(
      client: client,
      serverCapabilitiesProvider: () => _serverCapabilities,
    );
    _workCompanion = AudioSiloWorkCompanionService(
      client: client,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
      serverCapabilitiesProvider: () => _serverCapabilities,
    );
    _castTokens = AudioSiloCastTokenService(client: client);
    _devicePairing = AudioSiloDevicePairingService(
      client: client,
      capabilitiesProvider: _probeCapabilities,
      serverVersionProvider: () => _serverVersion,
      auth: _auth,
    );
    _accountSecurity = AudioSiloAccountSecurityService(client: client);
    _userTokens = AudioSiloUserTokensService(client: client);
    _connectedDevices = AudioSiloConnectedDevicesService(client: client);
    _household = AudioSiloHouseholdService(client: client, coverResolver: resolveItemCover);
    _ratings = AudioSiloRatingsService(
      client: client,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _favourites = AudioSiloFavouritesService(client: client, coverResolver: resolveItemCover);
    _playQueue = AudioSiloPlayQueueService(
      client: client,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _nextItem = AudioSiloNextItemService(
      client: client,
      coverResolver: resolveItemCover,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _upcomingReleases = AudioSiloUpcomingReleasesService(
      client: client,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
      serverCapabilitiesProvider: () => _serverCapabilities,
    );
    _serverBackups = AudioSiloServerBackupsService(client: client, baseUrlProvider: () => _baseUrl);
  }

  final Dio _dio;
  final Map<String, String> _customHeaders;

  String _baseUrl;
  String? _authToken;
  String? _serverVersion;
  BackendCapabilities _capabilities;
  AudioSiloServerCapabilitiesDto? _serverCapabilities;
  List<String> _renditions = const <String>[];

  List<String> get availableRenditions => _renditions;

  late final AudioSiloAuthService _auth;
  late final AudioSiloLibraryService _libraries;
  late final AudioSiloPlaybackService _playback;
  late final AudioSiloProgressSyncService _progress;
  late final AudioSiloProgressEditService _progressEdit;
  late final AudioSiloBookmarksService _bookmarks;
  late final AudioSiloFilesystemService _filesystem;
  late final AudioSiloCollectionsService _collections;
  late final AudioSiloCatalogEntitiesService _catalogEntities;
  late final AudioSiloAuthorDetailService _authorDetails;
  late final AudioSiloDownloadsService _downloads;
  late final AudioSiloStatsService _stats;
  late final AudioSiloPersonalizedShelvesService _personalizedShelves;
  late final AudioSiloPodcastsService _podcasts;
  late final AudioSiloEbookService _ebooks;
  late final AudioSiloReadAlongService _readAlong;
  late final AudioSiloRenditionsService _renditionsService;
  late final AudioSiloListeningSyncService _listeningSync;
  late final AudioSiloWorkCompanionService _workCompanion;
  late final AudioSiloCastTokenService _castTokens;
  late final AudioSiloDevicePairingService _devicePairing;
  late final AudioSiloAccountSecurityService _accountSecurity;
  late final AudioSiloUserTokensService _userTokens;
  late final AudioSiloConnectedDevicesService _connectedDevices;
  late final AudioSiloHouseholdService _household;
  late final AudioSiloRatingsService _ratings;
  late final AudioSiloFavouritesService _favourites;
  late final AudioSiloPlayQueueService _playQueue;
  late final AudioSiloNextItemService _nextItem;
  late final AudioSiloUpcomingReleasesService _upcomingReleases;
  late final AudioSiloServerBackupsService _serverBackups;
  late final AudioSiloAdminService _admin;

  @override
  BackendTypeId get typeId => BackendTypeId.audiosilo;

  @override
  String get displayName => 'AudioSilo';

  @override
  String get baseUrl => _baseUrl;

  @override
  String? get serverVersion => _serverVersion;

  @override
  BackendCapabilities get capabilities => _capabilities;

  @override
  BackendAuthService get auth => _auth;

  @override
  BackendLibraryService get libraries => _libraries;

  @override
  BackendPlaybackService get playback => _playback;

  @override
  BackendProgressSyncService get progress => _progress;

  @override
  BackendProgressEditService? get progressEdit => _progressEdit;

  @override
  BackendBookmarksService? get bookmarks => _bookmarks;

  @override
  BackendFilesystemService? get filesystem => _filesystem;

  @override
  BackendCollectionsService? get collections => _collections;

  @override
  BackendCollectionManagementService? get collectionManagement => _collections;

  @override
  BackendCollectionSharingService? get collectionSharing => _collections;

  @override
  BackendCatalogEntitiesService? get catalogEntities => _catalogEntities;

  @override
  BackendAuthorDetailService? get authorDetails => _authorDetails;

  @override
  BackendDownloadsService? get downloads => _downloads;

  @override
  BackendStatsService? get stats => _stats;

  @override
  BackendListeningHistoryService? get listeningHistory => _stats;

  @override
  BackendDailyListeningService? get dailyListening => _stats;

  @override
  BackendPersonalizedShelvesService? get shelves => _personalizedShelves;

  @override
  BackendPodcastsService? get podcasts => _podcasts;

  @override
  BackendPodcastDirectoryService? get podcastDirectory => _podcasts;

  @override
  BackendEbookService? get ebooks => _ebooks;

  @override
  BackendReadAlongService? get readAlong => _readAlong;

  AudioSiloRenditionsService get renditions => _renditionsService;

  @override
  BackendListeningSyncService? get listeningSync => _listeningSync;

  @override
  BackendWorkCompanionService? get workCompanion => _workCompanion;

  @override
  BackendCastTokenService? get castTokens => _castTokens;

  @override
  BackendDevicePairingService? get devicePairing => _devicePairing;

  @override
  BackendAccountSecurityService? get accountSecurity => _accountSecurity;

  @override
  BackendUserTokensService? get userTokens => _userTokens;

  @override
  BackendConnectedDevicesService? get connectedDevices => _connectedDevices;

  @override
  BackendHouseholdService? get household => _household;

  @override
  BackendRatingsService? get ratings => _ratings;

  @override
  BackendFavouritesService? get favourites => _favourites;

  @override
  BackendPlayQueueService? get playQueue => _playQueue;

  @override
  BackendNextItemService? get nextItem => _nextItem;

  @override
  BackendUpcomingReleasesService? get upcomingReleases => _upcomingReleases;

  @override
  BackendServerBackupsService? get serverBackups => _serverBackups;

  AudioSiloAdminService get admin => _admin;

  Future<void>? _capabilityRequest;

  @override
  Future<void> ensureCapabilities() {
    if (_serverCapabilities != null) {
      return Future.value();
    }
    return _capabilityRequest ??= _discoverCapabilities().whenComplete(() {
      _capabilityRequest = null;
    });
  }

  Future<void> _discoverCapabilities() async {
    await _probeCapabilities();
  }

  Future<BackendCapabilities> _probeCapabilities() async {
    try {
      final probe = await _auth.probeServer();
      return probe.capabilities;
    } on BackendException {
      return _capabilities;
    }
  }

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

  void _applyClientHeaders({String? clientName, String? clientVersion, String? deviceName}) {
    final app = clientName?.trim();
    if (app == null || app.isEmpty) {
      return;
    }

    final hasCustomUserAgent = _customHeaders.keys.any((key) => key.toLowerCase() == 'user-agent');
    if (hasCustomUserAgent) {
      return;
    }

    final version = clientVersion?.trim();
    final device = deviceName?.trim();
    final buffer = StringBuffer(app);
    if (version != null && version.isNotEmpty) {
      buffer.write('/$version');
    }
    if (device != null && device.isNotEmpty) {
      buffer.write(' ($device)');
    }

    _dio.options.headers['User-Agent'] = buffer.toString();
  }

  void _attachUnauthorizedMarkerInterceptor() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          final response = error.response;
          final expectsMarker = _serverCapabilities?.unauthorizedMark == true;
          if (response?.statusCode == 401 && expectsMarker) {
            final marker = response?.headers.value('X-AudioSilo-Unauthorized')?.trim();
            final isServerVerified = marker != null && marker.isNotEmpty;
            final mapped = BackendUnauthorizedException(
              error.message ?? 'Unauthorized',
              statusCode: 401,
              isServerVerified: isServerVerified,
              serverAuthCode: isServerVerified ? marker : null,
              cause: error,
              stackTrace: error.stackTrace,
            );
            handler.reject(error.copyWith(error: mapped));
            return;
          }

          handler.next(error);
        },
      ),
    );
  }

  @override
  CoverAsset? resolveItemCover(String itemId, {String? coverToken, int? width, int? height, bool raw = false}) {
    final ref = AudioSiloIdCodec.tryDecode(itemId);
    if (ref == null) {
      return null;
    }

    final supportsCoverSizes = _serverCapabilities?.coverSizes != false;
    final requestedSize = supportsCoverSizes ? _snapCoverSize(width, height) : null;
    final queryParameters = <String, String>{
      'path': ref.relPath,
      if (!raw && requestedSize != null) 'size': '$requestedSize',
      if (coverToken != null && coverToken.isNotEmpty) 'v': coverToken,
    };

    final uri = Uri.parse(joinUrlPath(_baseUrl, '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/cover'))
        .replace(queryParameters: queryParameters);

    return CoverAsset(
      uri: uri.toString(),
      headers: _currentAuthHeaders(),
      resizeStrategy: CoverResizeStrategy.none,
      cacheKey: 'audiosilo:$itemId:${coverToken ?? ''}:${requestedSize ?? 'full'}',
    );
  }

  static int? _snapCoverSize(int? width, int? height) {
    final maxDim = (width ?? 0) > (height ?? 0) ? (width ?? 0) : (height ?? 0);
    if (maxDim <= 0) {
      return null;
    }

    if (maxDim <= 96) {
      return 96;
    }

    if (maxDim <= 160) {
      return 160;
    }

    if (maxDim <= 320) {
      return 320;
    }

    if (maxDim <= 640) {
      return 640;
    }

    return null;
  }

  @override
  void updateBaseUrl(String nextBaseUrl) {
    _baseUrl = normalizeServerUrl(nextBaseUrl) ?? nextBaseUrl;
    _dio.options.baseUrl = _baseUrl;
    _libraries.clearCache();
  }

  @override
  void updateAuthToken(String? nextToken) {
    _authToken = nextToken;
    _applyAuthHeader();
    _libraries.clearCache();
  }

  @override
  Future<void> dispose() async {
    _libraries.markDisposed();
    _dio.close(force: true);
  }
}
