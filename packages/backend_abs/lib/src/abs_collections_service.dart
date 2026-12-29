import 'package:backend_abs/src/abs_catalog_cache.dart';
import 'package:backend_abs/src/mappers/abs_item_mapper.dart';
import 'package:backend_abs/src/wire/abs_optional_dtos.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

typedef _CachedCollection = ({MediaCollection summary, List<MediaItem> items});

class AbsCollectionsService implements BackendCollectionsService, BackendCollectionManagementService {
  AbsCollectionsService({required this._client, required this._coverResolver});

  final BackendDioClient _client;
  final AbsCoverResolver _coverResolver;
  final _collections = AbsCatalogCache<String, _CachedCollection>();

  @override
  Future<PagedResult<MediaCollection>> listCollections(
    String libraryId, {
    int page = 0,
    int limit = 50,
    bool forceRefresh = false,
  }) async {
    final dto = await _client.requestObject<AbsCollectionsResponseDto>(
      '/api/libraries/${Uri.encodeComponent(libraryId)}/collections',
      method: 'GET',
      fromJson: AbsCollectionsResponseDto.fromJson,
      queryParameters: <String, dynamic>{'page': page, 'limit': limit},
      cacheBucket: CacheBucket.collections,
      noCache: forceRefresh,
      fallbackOnNetworkErrorOnly: true,
      extra: forceRefresh ? const <String, dynamic>{'skipCacheOnError': true} : null,
    );

    final summaries = <MediaCollection>[];
    final entries = dto.results.isEmpty ? dto.collections : dto.results;
    for (final entry in entries) {
      final collection = _mapCollection(entry, libraryId: libraryId);
      _collections.put(collection.summary.id, collection);
      summaries.add(collection.summary);
    }

    final pageSize = dto.limit ?? limit;
    final totalCount = dto.total ?? summaries.length;
    return PagedResult<MediaCollection>(
      items: summaries,
      page: page,
      totalCount: totalCount,
      hasMore: pageSize > 0 && (page + 1) * pageSize < totalCount,
    );
  }

  @override
  Future<MediaCollection?> getCollection(
    String collectionId, {
    bool forceRefresh = false,
    Future<void>? cancelled,
  }) async {
    try {
      final collection = await _loadCollection(collectionId, forceRefresh: forceRefresh, cancelled: cancelled);
      return collection.summary;
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<List<MediaItem>> getCollectionItems(String collectionId, {bool forceRefresh = false}) async {
    final collection = await _loadCollection(collectionId, forceRefresh: forceRefresh);
    return collection.items;
  }

  @override
  void invalidateCollection(String collectionId) => _collections.invalidate(collectionId);

  void clear() => _collections.clear();

  @override
  Future<MediaCollection> createCollection({
    required String libraryId,
    required String name,
    String? description,
    List<String> itemIds = const <String>[],
    bool? isPublic,
    String? icon,
    String? color,
  }) async {
    final body = <String, dynamic>{'libraryId': libraryId, 'name': name, 'books': itemIds};
    if (description != null) {
      body['description'] = description;
    }

    final dto = await _client.requestObject<AbsCollectionDto>(
      '/api/collections',
      method: 'POST',
      fromJson: AbsCollectionDto.fromJson,
      data: body,
      noCache: true,
    );

    final collection = _mapCollection(dto, libraryId: libraryId);
    if (collection.summary.id.isNotEmpty) {
      _collections.put(collection.summary.id, collection);
    }

    return collection.summary;
  }

  @override
  Future<MediaCollection> updateCollection(
    String collectionId, {
    String? name,
    String? description,
    bool? isPublic,
    String? icon,
    String? color,
  }) async {
    final body = <String, dynamic>{};
    if (name != null) {
      body['name'] = name;
    }
    if (description != null) {
      body['description'] = description;
    }

    final dto = await _client.requestObject<AbsCollectionDto>(
      '/api/collections/${Uri.encodeComponent(collectionId)}',
      method: 'PATCH',
      fromJson: AbsCollectionDto.fromJson,
      data: body,
      noCache: true,
    );

    return _cacheAndReturn(collectionId, dto);
  }

  @override
  Future<void> deleteCollection(String collectionId) async {
    await _client.request<dynamic>(
      '/api/collections/${Uri.encodeComponent(collectionId)}',
      method: 'DELETE',
      noCache: true,
    );

    _collections.invalidate(collectionId);
  }

  @override
  Future<MediaCollection> addCollectionItems(String collectionId, List<String> itemIds) async {
    final dto = await _client.requestObject<AbsCollectionDto>(
      '/api/collections/${Uri.encodeComponent(collectionId)}/batch/add',
      method: 'POST',
      fromJson: AbsCollectionDto.fromJson,
      data: <String, dynamic>{'books': itemIds},
      noCache: true,
    );

    return _cacheAndReturn(collectionId, dto);
  }

  @override
  Future<MediaCollection> removeCollectionItems(String collectionId, List<String> itemIds) async {
    final dto = await _client.requestObject<AbsCollectionDto>(
      '/api/collections/${Uri.encodeComponent(collectionId)}/batch/remove',
      method: 'POST',
      fromJson: AbsCollectionDto.fromJson,
      data: <String, dynamic>{'books': itemIds},
      noCache: true,
    );

    return _cacheAndReturn(collectionId, dto);
  }

  @override
  Future<MediaCollection> replaceCollectionItems(String collectionId, List<String> itemIds) async {
    final dto = await _client.requestObject<AbsCollectionDto>(
      '/api/collections/${Uri.encodeComponent(collectionId)}',
      method: 'PATCH',
      fromJson: AbsCollectionDto.fromJson,
      data: <String, dynamic>{'books': itemIds},
      noCache: true,
    );

    return _cacheAndReturn(collectionId, dto);
  }

  MediaCollection _cacheAndReturn(String requestedId, AbsCollectionDto dto) {
    final collection = _mapCollection(dto);
    final cacheId = collection.summary.id.isNotEmpty ? collection.summary.id : requestedId;
    if (cacheId.isNotEmpty) {
      _collections.put(cacheId, collection);
    } else {
      _collections.invalidate(requestedId);
    }

    return collection.summary;
  }

  Future<_CachedCollection> _loadCollection(String id, {required bool forceRefresh, Future<void>? cancelled}) {
    return _collections.load(id, () async {
      final dto = await _client.requestObject<AbsCollectionDto>(
        '/api/collections/${Uri.encodeComponent(id)}',
        method: 'GET',
        fromJson: AbsCollectionDto.fromJson,
        cacheBucket: CacheBucket.collections,
        cancelToken: BackendDioClient.cancelTokenFor(cancelled),
        extra: forceRefresh ? const {'skipCacheOnError': true} : null,
        noCache: forceRefresh,
        fallbackOnNetworkErrorOnly: true,
      );

      return _mapCollection(dto);
    }, forceRefresh: forceRefresh);
  }

  _CachedCollection _mapCollection(AbsCollectionDto dto, {String? libraryId}) {
    final items = List<MediaItem>.unmodifiable(
      dto.books.map((book) => mapAbsLibraryItemDto(book, coverResolver: _coverResolver)),
    );
    final preview = items.take(5);

    return (
      summary: MediaCollection(
        id: dto.id ?? '',
        name: dto.name ?? '',
        libraryId: dto.libraryId ?? libraryId,
        description: dto.description,
        itemCount: items.length,
        previewCovers: preview.map((item) => item.cover).whereType<CoverAsset>().toList(growable: false),
        previewItemIds: preview.map((item) => item.id).toList(growable: false),
        createdAtEpochMs: dto.createdAt,
        updatedAtEpochMs: dto.lastUpdate,
      ),
      items: items,
    );
  }
}
