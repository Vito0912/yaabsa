import 'package:backend_abs/src/abs_metadata_search.dart';
import 'package:backend_abs/src/abs_account_security_service.dart';
import 'package:backend_abs/src/abs_catalog_entities_service.dart';
import 'package:backend_abs/src/abs_auth_service.dart';
import 'package:backend_abs/src/abs_bookmarks_service.dart';
import 'package:backend_abs/src/abs_capabilities_builder.dart';
import 'package:backend_abs/src/abs_downloads_service.dart';
import 'package:backend_abs/src/abs_ebook_service.dart';
import 'package:backend_abs/src/abs_ereader_delivery_service.dart';
import 'package:backend_abs/src/abs_library_service.dart';
import 'package:backend_abs/src/abs_library_stats_service.dart';
import 'package:backend_abs/src/abs_list_services.dart';
import 'package:backend_abs/src/abs_optional_services.dart';
import 'package:backend_abs/src/abs_playback_service.dart';
import 'package:backend_abs/src/abs_progress_sync_service.dart';
import 'package:backend_abs/src/abs_reader_annotations_service.dart';
import 'package:backend_abs/src/abs_realtime_service.dart';
import 'package:backend_abs/src/abs_server_backups_service.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:dio/dio.dart';

class AbsBackend with MediaBackendDefaults implements MediaBackend {
  AbsBackend({
    required this._dio,
    required String baseUrl,
    this._authToken,
    String? serverVersion,
    BackendCapabilities? capabilities,
    Map<String, String>? customHeaders,
  }) : _baseUrl = normalizeServerUrl(baseUrl) ?? baseUrl,
       _serverVersion = serverVersion,
       _customHeaders = Map<String, String>.from(customHeaders ?? const <String, String>{}),
       _capabilities = capabilities ?? buildAbsCapabilities(serverVersion: serverVersion) {
    _dio.options.baseUrl = _baseUrl;
    _applyAuthHeader();

    final client = BackendDioClient(_dio);
    _metadataSearch = AbsMetadataSearch(client);
    _auth = AbsAuthService(
      client: client,
      baseUrlProvider: () => _baseUrl,
      onServerVersionUpdated: _handleServerVersionUpdated,
    );
    _libraries = AbsLibraryService(client: client, coverResolver: resolveItemCover);
    _playback = AbsPlaybackService(
      client: client,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
      coverResolver: resolveItemCover,
    );
    _progress = AbsProgressSyncService(client: client, serverVersionProvider: () => _serverVersion);
    _accountSecurity = AbsAccountSecurityService(client: client);
    _ebooks = AbsEbookService(
      client: client,
      libraries: _libraries,
      progress: _progress,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _bookmarks = AbsBookmarksService(client: client, serverVersionProvider: () => _serverVersion);
    _readerAnnotations = AbsReaderAnnotationsService(client: client, serverVersionProvider: () => _serverVersion);
    _downloads = AbsDownloadsService(
      libraries: _libraries,
      baseUrlProvider: () => _baseUrl,
      authHeadersProvider: _currentAuthHeaders,
    );
    _shelves = AbsShelvesService(client: client, coverResolver: resolveItemCover);
    _catalogEntities = AbsCatalogEntitiesService(
      client: client,
      libraries: _libraries,
      coverResolver: resolveItemCover,
      authorImageResolver: resolveAuthorImage,
    );
    _podcasts = AbsPodcastsService(client: client, libraries: _libraries);
    _filesystem = AbsFilesystemService(client: client);
    _collections = AbsCollectionsService(client: client, coverResolver: resolveItemCover);
    _playlists = AbsPlaylistsService(client: client, coverResolver: resolveItemCover);
    _stats = AbsStatsService(client: client);
    _itemManagement = AbsItemManagementService(client: client);
    _ereaderDelivery = AbsEreaderDeliveryService(client: client);
    _serverBackups = AbsServerBackupsService(client: client);
    _libraryStats = AbsLibraryStatsService(client: client);
    _realtime = AbsRealtimeService(
      baseUrl: _baseUrl,
      authToken: _authToken,
      headersProvider: () => _customHeaders,
      onListChange: (kind, id) {
        if (kind == 'collection') {
          if (id == null) {
            _collections.clear();
          } else {
            _collections.invalidateCollection(id);
          }
        } else if (id == null) {
          _playlists.clear();
        } else {
          _playlists.invalidatePlaylist(id);
        }
      },
    );
  }

  final Dio _dio;
  final Map<String, String> _customHeaders;

  String _baseUrl;
  String? _authToken;
  String? _serverVersion;
  BackendCapabilities _capabilities;

  late final AbsAuthService _auth;
  late final AbsMetadataSearch _metadataSearch;
  @override
  BackendMetadataSearch get metadataSearch => _metadataSearch;
  late final AbsLibraryService _libraries;
  late final AbsPlaybackService _playback;
  late final AbsProgressSyncService _progress;
  late final AbsAccountSecurityService _accountSecurity;
  late final AbsEbookService _ebooks;
  late final AbsBookmarksService _bookmarks;
  late final AbsReaderAnnotationsService _readerAnnotations;
  late final AbsDownloadsService _downloads;
  late final AbsShelvesService _shelves;
  late final AbsCatalogEntitiesService _catalogEntities;
  late final AbsPodcastsService _podcasts;
  late final AbsFilesystemService _filesystem;
  late final AbsCollectionsService _collections;
  late final AbsPlaylistsService _playlists;
  late final AbsStatsService _stats;
  late final AbsItemManagementService _itemManagement;
  late final AbsEreaderDeliveryService _ereaderDelivery;
  late final AbsServerBackupsService _serverBackups;
  late final AbsLibraryStatsService _libraryStats;
  late final AbsRealtimeService _realtime;

  @override
  BackendTypeId get typeId => BackendTypeId.abs;

  @override
  String get displayName => 'Audiobookshelf';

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
  BackendProgressEditService? get progressEdit => _progress;

  @override
  BackendAccountSecurityService? get accountSecurity => _accountSecurity;

  @override
  BackendEbookService? get ebooks => _ebooks;

  @override
  BackendBookmarksService? get bookmarks => _bookmarks;

  @override
  BackendReaderAnnotationsService? get readerAnnotations => _readerAnnotations;

  @override
  BackendDownloadsService? get downloads => _downloads;

  @override
  BackendPersonalizedShelvesService? get shelves => _shelves;

  @override
  BackendCatalogEntitiesService? get catalogEntities => _catalogEntities;

  @override
  BackendAuthorDetailService? get authorDetails => _catalogEntities;

  @override
  BackendPodcastsService? get podcasts => _podcasts;

  @override
  BackendPodcastDirectoryService? get podcastDirectory => _podcasts;

  @override
  BackendFilesystemService? get filesystem => _filesystem;

  @override
  BackendCollectionsService? get collections => _collections;

  @override
  BackendCollectionManagementService? get collectionManagement => _collections;

  @override
  BackendPlaylistsService? get playlists => _playlists;

  @override
  BackendStatsService? get stats => _stats;

  @override
  BackendListeningHistoryService? get listeningHistory => _stats;

  @override
  BackendItemManagementService? get itemManagement => _itemManagement;

  @override
  BackendEreaderDeliveryService? get ereaderDelivery => _ereaderDelivery;

  @override
  BackendServerBackupsService? get serverBackups => _serverBackups;

  @override
  BackendLibraryStatsService? get libraryStats => _libraryStats;

  @override
  BackendRealtimeService? get realtime => _realtime;

  void _handleServerVersionUpdated(String? nextVersion) {
    if (nextVersion == null || nextVersion.isEmpty || nextVersion == _serverVersion) {
      return;
    }

    _serverVersion = nextVersion;
    _capabilities = buildAbsCapabilities(serverVersion: nextVersion);
  }

  Map<String, String> _currentAuthHeaders() {
    return buildAuthHeaders(baseHeaders: _dio.options.headers, customHeaders: _customHeaders, bearerToken: _authToken);
  }

  void _applyAuthHeader() {
    final trimmedToken = _authToken?.trim();
    if (trimmedToken != null && trimmedToken.isNotEmpty) {
      _dio.options.headers['Authorization'] = 'Bearer $trimmedToken';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  @override
  CoverAsset? resolveAuthorImage(String authorId) {
    final uri = Uri.tryParse('$_baseUrl/api/authors/${Uri.encodeComponent(authorId)}/image');
    if (uri == null) {
      return null;
    }

    return CoverAsset(
      uri: uri.toString(),
      headers: _currentAuthHeaders(),
      resizeStrategy: CoverResizeStrategy.queryWidthHeight,
    );
  }

  @override
  CoverAsset? restoreItemCover(String itemId, {Uri? savedCover}) {
    if (savedCover != null) {
      return null;
    }
    return resolveItemCover(itemId);
  }

  @override
  CoverAsset? resolveItemCover(String itemId, {String? coverToken, int? width, int? height, bool raw = false}) {
    if (itemId.trim().isEmpty) {
      return null;
    }

    final parsedBase = Uri.tryParse(joinUrlPath(_baseUrl, '/api/items/${Uri.encodeComponent(itemId)}/cover'));
    if (parsedBase == null) {
      return null;
    }

    final params = <String, String>{};
    if (coverToken != null && coverToken.isNotEmpty) {
      params['ts'] = coverToken;
    }

    final baseAsset = CoverAsset(
      uri: (params.isEmpty ? parsedBase : parsedBase.replace(queryParameters: params)).toString(),
      headers: _currentAuthHeaders(),
      resizeStrategy: CoverResizeStrategy.queryWidthHeight,
      cacheKey: 'abs:$itemId:${coverToken ?? ''}',
    );

    if (width == null && height == null && !raw) {
      return baseAsset;
    }

    final resolved = baseAsset.resolvedUri(width: width, height: height, raw: raw);
    if (resolved == null) {
      return baseAsset;
    }

    return baseAsset.copyWith(uri: resolved.toString());
  }

  @override
  void updateBaseUrl(String nextBaseUrl) {
    _baseUrl = normalizeServerUrl(nextBaseUrl) ?? nextBaseUrl;
    _dio.options.baseUrl = _baseUrl;
    _realtime.updateBaseUrl(_baseUrl);
  }

  @override
  void updateAuthToken(String? nextToken) {
    if (_authToken == nextToken) {
      return;
    }

    _collections.clear();
    _playlists.clear();
    _catalogEntities.clear();
    _authToken = nextToken;
    _applyAuthHeader();
    _realtime.updateAuthToken(nextToken);
  }

  @override
  Future<void> dispose() async {
    await _realtime.dispose();
    _dio.close(force: true);
  }
}
