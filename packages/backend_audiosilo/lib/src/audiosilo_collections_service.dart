import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_collection_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

typedef _Collection = ({MediaCollection summary, List<MediaItem> items});

class AudioSiloCollectionsService
    implements BackendCollectionsService, BackendCollectionManagementService, BackendCollectionSharingService {
  AudioSiloCollectionsService({
    required this._client,
    required this._coverResolver,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final AudioSiloCoverResolver _coverResolver;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;
  final _summaries = <String, MediaCollection>{};
  final _requests = <String, Future<_Collection>>{};

  @override
  Future<PagedResult<MediaCollection>> listCollections(
    String libraryId, {
    int page = 0,
    int limit = 50,
    bool forceRefresh = false,
  }) async {
    final dto = await _client.requestObject<AudioSiloCollectionsResponseDto>(
      '/api/v1/me/collections',
      method: 'GET',
      fromJson: AudioSiloCollectionsResponseDto.fromJson,
      cacheBucket: CacheBucket.collections,
      noCache: forceRefresh,
    );

    final collections = dto.collections
        .where((collection) => collection.name?.trim().isNotEmpty ?? false)
        .map((collection) => _mapSummary(collection, libraryId: libraryId))
        .toList(growable: false);

    _summaries
      ..clear()
      ..addEntries(collections.map((collection) => MapEntry(collection.id, collection)));

    return PagedResult.fromSlice(collections, page: page, limit: limit);
  }

  @override
  Future<MediaCollection?> getCollection(
    String collectionId, {
    bool forceRefresh = false,
    Future<void>? cancelled,
  }) async {
    final cached = _summaries[collectionId];
    if (!forceRefresh && cached != null) {
      return cached;
    }

    try {
      final result = await _loadCollection(collectionId, forceRefresh: forceRefresh, cancelled: cancelled);
      return result.summary;
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<List<MediaItem>> getCollectionItems(String collectionId, {bool forceRefresh = false}) async {
    final result = await _loadCollection(collectionId, forceRefresh: forceRefresh);
    return result.items;
  }

  @override
  void invalidateCollection(String collectionId) {
    _summaries.remove(collectionId);
    _requests.remove(collectionId);
  }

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
    final response = await _client.requestObject<AudioSiloCollectionDetailDto>(
      '/api/v1/me/collections',
      method: 'POST',
      fromJson: AudioSiloCollectionDetailDto.fromJson,
      data: <String, dynamic>{'name': name.trim(), 'description': ?description},
      cacheBucket: CacheBucket.collections,
      noCache: true,
    );

    final summary = _mapSummary(response.collection, libraryId: libraryId.isEmpty ? null : libraryId);
    _summaries[summary.id] = summary;

    if (itemIds.isEmpty) {
      return summary;
    }

    return replaceCollectionItems(summary.id, itemIds);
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
    final response = await _client.requestObject<AudioSiloCollectionDetailDto>(
      '/api/v1/me/collections/${Uri.encodeComponent(collectionId)}',
      method: 'PATCH',
      fromJson: AudioSiloCollectionDetailDto.fromJson,
      data: <String, dynamic>{if (name != null) 'name': name.trim(), 'description': ?description},
      cacheBucket: CacheBucket.collections,
      noCache: true,
    );

    final summary = _mapSummary(response.collection, libraryId: _summaries[collectionId]?.libraryId);
    _summaries[summary.id] = summary;
    _requests.remove(collectionId);
    return summary;
  }

  @override
  Future<void> deleteCollection(String collectionId) async {
    await _client.request<dynamic>(
      '/api/v1/me/collections/${Uri.encodeComponent(collectionId)}',
      method: 'DELETE',
      cacheBucket: CacheBucket.collections,
      noCache: true,
    );
    invalidateCollection(collectionId);
  }

  @override
  Future<MediaCollection> addCollectionItems(String collectionId, List<String> itemIds) async {
    if (itemIds.isEmpty) {
      final existing = await getCollection(collectionId);
      if (existing != null) {
        return existing;
      }

      throw BackendNotFoundException('Collection not found: $collectionId');
    }

    AudioSiloCollectionDetailDto? lastDto;
    for (final itemId in itemIds) {
      final ref = requireAudioSiloRef(itemId);
      lastDto = await _client.requestObject<AudioSiloCollectionDetailDto>(
        '/api/v1/me/collections/${Uri.encodeComponent(collectionId)}/items',
        method: 'POST',
        fromJson: AudioSiloCollectionDetailDto.fromJson,
        data: <String, dynamic>{'library_id': libraryIdForBody(ref.libraryId), 'path': ref.relPath},
        cacheBucket: CacheBucket.collections,
        noCache: true,
      );
    }

    invalidateCollection(collectionId);
    final summary = _mapSummary(lastDto!.collection, libraryId: _summaries[collectionId]?.libraryId);
    _summaries[summary.id] = summary;
    return summary;
  }

  @override
  Future<MediaCollection> removeCollectionItems(String collectionId, List<String> itemIds) async {
    for (final itemId in itemIds) {
      final ref = requireAudioSiloRef(itemId);
      await _client.request<dynamic>(
        '/api/v1/me/collections/${Uri.encodeComponent(collectionId)}/items',
        method: 'DELETE',
        queryParameters: <String, dynamic>{'library_id': ref.libraryId, 'path': ref.relPath},
        cacheBucket: CacheBucket.collections,
        noCache: true,
      );
    }

    invalidateCollection(collectionId);
    final refreshed = await _fetchCollection(collectionId, forceRefresh: true);
    _summaries[refreshed.summary.id] = refreshed.summary;
    return refreshed.summary;
  }

  @override
  Future<MediaCollection> replaceCollectionItems(String collectionId, List<String> itemIds) async {
    final payloadItems = <Map<String, dynamic>>[];
    for (final itemId in itemIds) {
      final ref = requireAudioSiloRef(itemId);
      payloadItems.add(<String, dynamic>{'library_id': libraryIdForBody(ref.libraryId), 'path': ref.relPath});
    }

    final dto = await _client.requestObject<AudioSiloCollectionDetailDto>(
      '/api/v1/me/collections/${Uri.encodeComponent(collectionId)}/items',
      method: 'PUT',
      fromJson: AudioSiloCollectionDetailDto.fromJson,
      data: <String, dynamic>{'items': payloadItems},
      cacheBucket: CacheBucket.collections,
      noCache: true,
    );

    invalidateCollection(collectionId);
    final summary = _mapSummary(dto.collection, libraryId: _summaries[collectionId]?.libraryId);
    _summaries[summary.id] = summary;
    return summary;
  }

  @override
  Future<List<ShareTargetUser>> listShareTargets() async {
    final dto = await _client.requestObject<AudioSiloShareTargetsResponseDto>(
      '/api/v1/me/share-targets',
      method: 'GET',
      fromJson: AudioSiloShareTargetsResponseDto.fromJson,
      noCache: true,
    );

    final targets = <ShareTargetUser>[];
    for (final user in dto.users) {
      targets.add(_mapShareUser(user));
    }

    return List<ShareTargetUser>.unmodifiable(targets);
  }

  @override
  Future<MediaCollection> setCollectionShares(String collectionId, List<String> userIds) async {
    final dto = await _client.requestObject<AudioSiloCollectionDetailDto>(
      '/api/v1/me/collections/${Uri.encodeComponent(collectionId)}/shares',
      method: 'PUT',
      fromJson: AudioSiloCollectionDetailDto.fromJson,
      data: <String, dynamic>{'user_ids': parseIntIdList(userIds)},
      cacheBucket: CacheBucket.collections,
      noCache: true,
    );

    invalidateCollection(collectionId);
    final summary = _mapSummary(dto.collection, libraryId: _summaries[collectionId]?.libraryId);
    _summaries[summary.id] = summary;
    return summary;
  }

  Future<_Collection> _loadCollection(String id, {required bool forceRefresh, Future<void>? cancelled}) async {
    final request = _requests.putIfAbsent(
      id,
      () => _fetchCollection(id, forceRefresh: forceRefresh, cancelled: cancelled),
    );
    try {
      return await request;
    } finally {
      if (identical(_requests[id], request)) {
        _requests.remove(id);
      }
    }
  }

  Future<_Collection> _fetchCollection(String id, {required bool forceRefresh, Future<void>? cancelled}) async {
    final dto = await _client.requestObject<AudioSiloCollectionDetailDto>(
      '/api/v1/me/collections/${Uri.encodeComponent(id)}',
      method: 'GET',
      fromJson: AudioSiloCollectionDetailDto.fromJson,
      cacheBucket: CacheBucket.collections,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      extra: forceRefresh ? const {'skipCacheOnError': true} : null,
      noCache: forceRefresh,
    );

    final items = <MediaItem>[];
    for (final entry in dto.items) {
      final book = entry.book;
      if (book == null || entry.path == null) {
        continue;
      }

      final identified = book.copyWith(libraryId: entry.libraryId ?? book.libraryId, relPath: entry.path);
      items.add(
        mapAudioSiloBookDto(
          identified,
          coverResolver: _coverResolver,
          baseUrlProvider: _baseUrlProvider,
          authHeadersProvider: _authHeadersProvider,
        ),
      );
    }

    final summary = _mapSummary(dto.collection, libraryId: _summaries[id]?.libraryId);
    return (summary: summary, items: List<MediaItem>.unmodifiable(items));
  }

  MediaCollection _mapSummary(AudioSiloCollectionDto dto, {required String? libraryId}) {
    final previewCovers = <CoverAsset>[];
    final previewItemIds = <String>[];

    for (final book in dto.preview) {
      final mapped = mapAudioSiloBookDto(
        book,
        coverResolver: _coverResolver,
        baseUrlProvider: _baseUrlProvider,
        authHeadersProvider: _authHeadersProvider,
      );
      previewItemIds.add(mapped.id);

      final cover = mapped.cover;
      if (cover != null) {
        previewCovers.add(cover);
      }
    }

    final sharedWith = <ShareTargetUser>[];
    for (final user in dto.sharedWith) {
      sharedWith.add(_mapShareUser(user));
    }

    final ownerDto = dto.owner;

    return MediaCollection(
      id: dto.id.toString(),
      name: dto.name?.trim() ?? '',
      libraryId: libraryId,
      description: dto.description,
      itemCount: dto.itemCount,
      previewCovers: previewCovers,
      previewItemIds: previewItemIds,
      isOwned: dto.owned,
      owner: ownerDto == null ? null : _mapShareUser(ownerDto),
      sharedWith: List<ShareTargetUser>.unmodifiable(sharedWith),
      createdAtEpochMs: parseIsoEpochMs(dto.createdAt),
      updatedAtEpochMs: parseIsoEpochMs(dto.updatedAt),
    );
  }

  ShareTargetUser _mapShareUser(AudioSiloShareUserDto dto) {
    return ShareTargetUser(id: dto.id.toString(), username: dto.username?.trim() ?? '');
  }
}
