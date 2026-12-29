import 'dart:convert';

import 'package:backend_storyteller/src/mappers/storyteller_facets.dart';
import 'package:backend_storyteller/src/storyteller_dynamic_shelves_service.dart';
import 'package:backend_storyteller/src/wire/storyteller_catalog_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_layout_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_shelf_dto.dart' hide StorytellerHomeSectionDto;
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/mappers/storyteller_item_mapper.dart';
import 'package:backend_storyteller/src/storyteller_library_service.dart';
import 'package:backend_storyteller/src/wire/storyteller_book_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_json_helpers.dart';

class StorytellerShelvesService implements BackendPersonalizedShelvesService {
  StorytellerShelvesService({
    required this._client,
    required this._libraries,
    required this._dynamicShelves,
    required this._coverResolver,
  });

  final BackendDioClient _client;
  final StorytellerLibraryService _libraries;
  final StorytellerDynamicShelvesService _dynamicShelves;
  final StorytellerCoverResolver _coverResolver;

  @override
  Future<List<ListeningItem>> continueListening({required int limit, Future<void>? cancelled}) async {
    final section = await _loadCurrentlyReading(limit: limit, forceRefresh: true, label: '', cancelled: cancelled);
    return [
      for (final item in section?.items ?? const <MediaItem>[])
        if (item.hasAudio) (item: item, episodeId: null),
    ];
  }

  @override
  Future<List<ShelfSection>> fetchShelves(String libraryId, {int limit = 15, bool forceRefresh = false}) async {
    final safeLimit = limit.clamp(1, 50);

    List<StorytellerHomeSectionDto>? configuredSections;
    try {
      final sections = await _client.requestObjectList<StorytellerHomeSectionDto>(
        '/api/v2/home/sections',
        method: 'GET',
        noCache: true,
        fromJson: StorytellerHomeSectionDto.fromJson,
      );
      configuredSections = List<StorytellerHomeSectionDto>.of(sections)
        ..sort((a, b) => a.position.compareTo(b.position));
    } on BackendException {
      configuredSections = null;
    }

    if (configuredSections == null) {
      final fallback = await Future.wait<ShelfSection?>(<Future<ShelfSection?>>[
        _loadCurrentlyReading(limit: safeLimit, forceRefresh: forceRefresh, label: 'Continue Reading'),
        _loadNextUp(limit: safeLimit, forceRefresh: forceRefresh, label: 'Next Up'),
        _loadRecentlyAdded(limit: safeLimit, forceRefresh: forceRefresh, label: 'Recently Added'),
      ]);
      return fallback.whereType<ShelfSection>().toList(growable: false);
    }

    final enabledSections = configuredSections.where((section) => section.enabled).toList(growable: false);
    final hasCustom = enabledSections.any((section) => section.kind == 'custom' && section.shelfUuid != null);
    final shelfNamesById = <String, String>{};
    if (hasCustom) {
      try {
        final shelves = await _dynamicShelves.listShelves(forceRefresh: forceRefresh);
        for (final shelf in shelves) {
          shelfNamesById[shelf.id] = shelf.name;
        }
      } on BackendException {
        // Proceed with names provided by home/sections.
      }
    }

    final futures = <Future<ShelfSection?>>[];
    for (final section in enabledSections) {
      switch (section.kind) {
        case 'currentlyReading':
          futures.add(
            _loadCurrentlyReading(
              limit: safeLimit,
              forceRefresh: forceRefresh,
              label: section.name ?? 'Continue Reading',
            ),
          );
          break;
        case 'recentlyAdded':
          futures.add(
            _loadRecentlyAdded(limit: safeLimit, forceRefresh: forceRefresh, label: section.name ?? 'Recently Added'),
          );
          break;
        case 'nextUp':
        case 'nextUpInSeries':
          futures.add(_loadNextUp(limit: safeLimit, forceRefresh: forceRefresh, label: section.name ?? 'Next Up'));
          break;
        case 'custom':
          final shelfId = section.shelfUuid;
          final label = section.name ?? (shelfId == null ? null : shelfNamesById[shelfId]);
          if (shelfId != null && label != null && label.trim().isNotEmpty) {
            futures.add(_loadCustomShelf(shelfId: shelfId, label: label, limit: safeLimit, forceRefresh: forceRefresh));
          }
          break;
        default:
          break;
      }
    }

    final resolved = await Future.wait<ShelfSection?>(futures);
    return resolved.whereType<ShelfSection>().toList(growable: false);
  }

  Future<ShelfSection?> _loadCurrentlyReading({
    Future<void>? cancelled,
    required int limit,
    required bool forceRefresh,
    required String label,
  }) async {
    try {
      final dtos = await _libraries.fetchAllBookDtos(
        cancelled: cancelled,
        forceRefresh: forceRefresh,
        queryParameters: <String, dynamic>{
          'limit': limit,
          'orderBy': 'lastRead',
          'orderDirection': 'desc',
          'filter': jsonEncode(<String, dynamic>{
            'type': 'condition',
            'field': 'status',
            'operator': 'is',
            'value': 'Reading',
          }),
        },
      );
      final items = dtos
          .map((dto) => mapStorytellerBookDto(dto, coverResolver: _coverResolver))
          .toList(growable: false);
      if (items.isEmpty) {
        return null;
      }
      return ShelfSection(id: 'continue-reading', label: label, type: 'book', items: items);
    } on BackendException {
      return null;
    }
  }

  Future<ShelfSection?> _loadRecentlyAdded({
    required int limit,
    required bool forceRefresh,
    required String label,
  }) async {
    try {
      final dtos = await _libraries.fetchAllBookDtos(
        forceRefresh: forceRefresh,
        queryParameters: <String, dynamic>{'limit': limit, 'orderBy': 'createdAt', 'orderDirection': 'desc'},
      );
      final items = dtos
          .map((dto) => mapStorytellerBookDto(dto, coverResolver: _coverResolver))
          .toList(growable: false);
      if (items.isEmpty) {
        return null;
      }
      return ShelfSection(id: 'recently-added', label: label, type: 'book', items: items);
    } on BackendException {
      return null;
    }
  }

  Future<ShelfSection?> _loadNextUp({required int limit, required bool forceRefresh, required String label}) async {
    try {
      final books = await _client.requestObjectList<StorytellerBookDto>(
        '/api/v2/books/next-up',
        method: 'GET',
        fromJson: StorytellerBookDto.fromJson,
        noCache: forceRefresh,
      );
      final items = books
          .take(limit)
          .map((book) => mapStorytellerBookDto(book, coverResolver: _coverResolver))
          .toList(growable: false);
      if (items.isEmpty) {
        return null;
      }
      return ShelfSection(id: 'next-up', label: label, type: 'book', items: items);
    } on BackendException {
      return null;
    }
  }

  Future<ShelfSection?> _loadCustomShelf({
    required String shelfId,
    required String label,
    required int limit,
    required bool forceRefresh,
  }) async {
    try {
      final books = await _client.requestObjectList<StorytellerBookDto>(
        '/api/v2/shelves/${Uri.encodeComponent(shelfId)}/books',
        method: 'GET',
        queryParameters: <String, dynamic>{'limit': limit},
        noCache: forceRefresh,
        fromJson: StorytellerBookDto.fromJson,
      );
      final items = books
          .map((book) => mapStorytellerBookDto(book, coverResolver: _coverResolver))
          .toList(growable: false);
      if (items.isEmpty) {
        return null;
      }
      return ShelfSection(id: 'shelf:$shelfId', label: label, type: 'book', items: items);
    } on BackendException {
      return null;
    }
  }
}

class StorytellerCatalogEntitiesService implements BackendCatalogEntitiesService, BackendLibraryFacetsService {
  StorytellerCatalogEntitiesService({required this._client, required this._libraries, required this._coverResolver});

  final BackendDioClient _client;
  final StorytellerLibraryService _libraries;
  final StorytellerCoverResolver _coverResolver;
  List<CatalogEntitySummary>? _cachedSeriesAsc;
  List<CatalogEntitySummary>? _cachedSeriesDesc;
  Map<String, CatalogEntitySummary>? _cachedSeriesById;

  void clearCache() {
    _cachedSeriesAsc = null;
    _cachedSeriesDesc = null;
    _cachedSeriesById = null;
  }

  @override
  Future<PagedResult<CatalogEntitySummary>> listAuthors(
    String libraryId, {
    int page = 0,
    int limit = 50,
    AuthorSortField? sort,
    bool descending = false,
    bool forceRefresh = false,
  }) async {
    final entities = await _fetchCreators(role: 'aut', descending: descending, forceRefresh: forceRefresh);
    return PagedResult<CatalogEntitySummary>.fromSlice(entities, page: page, limit: limit);
  }

  @override
  Future<List<CatalogEntitySummary>> listNarrators(String libraryId, {bool forceRefresh = false}) async {
    return _fetchCreators(role: 'nrt', descending: false, forceRefresh: forceRefresh);
  }

  Future<List<CatalogEntitySummary>> _fetchCreators({
    required String role,
    required bool descending,
    required bool forceRefresh,
  }) async {
    final dtos = await _client.requestObjectList<StorytellerCreatorDto>(
      '/api/v2/creators',
      method: 'GET',
      queryParameters: <String, dynamic>{'role': role},
      noCache: forceRefresh,
      fromJson: StorytellerCreatorDto.fromJson,
    );

    final entities = <CatalogEntitySummary>[];
    for (final dto in dtos) {
      final id = dto.uuid;
      final name = dto.name;
      if (id == null || id.isEmpty || name == null || name.isEmpty) {
        continue;
      }

      entities.add(CatalogEntitySummary(id: id, name: name, itemCount: dto.bookCount));
    }

    entities.sort((left, right) {
      final comparison = left.name.toLowerCase().compareTo(right.name.toLowerCase());
      return descending ? -comparison : comparison;
    });

    return List<CatalogEntitySummary>.unmodifiable(entities);
  }

  Future<List<CatalogEntitySummary>> _loadSeriesList({required bool descending, required bool forceRefresh}) async {
    final cached = descending ? _cachedSeriesDesc : _cachedSeriesAsc;
    if (!forceRefresh && cached != null) {
      return cached;
    }

    final dtos = await _client.requestObjectList<StorytellerSeriesListItemDto>(
      '/api/v2/series',
      method: 'GET',
      queryParameters: <String, dynamic>{'order': descending ? 'desc' : 'asc'},
      noCache: forceRefresh,
      fromJson: StorytellerSeriesListItemDto.fromJson,
    );

    final entities = <CatalogEntitySummary>[];
    for (final dto in dtos) {
      final id = dto.uuid;
      final name = dto.name;
      if (id == null || id.isEmpty || name == null || name.isEmpty) {
        continue;
      }

      final previewCovers = <CoverAsset>[];
      for (final book in dto.books) {
        if (previewCovers.length >= 4) {
          break;
        }

        final bookId = book.uuid;
        if (bookId == null || bookId.isEmpty) {
          continue;
        }

        final cover = _coverResolver(bookId);
        if (cover != null) {
          previewCovers.add(cover);
        }
      }

      entities.add(
        CatalogEntitySummary(
          id: id,
          name: name,
          description: dto.description,
          itemCount: dto.bookCount,
          previewCovers: previewCovers,
        ),
      );
    }

    final unmodifiable = List<CatalogEntitySummary>.unmodifiable(entities);
    if (descending) {
      _cachedSeriesDesc = unmodifiable;
    } else {
      _cachedSeriesAsc = unmodifiable;
    }
    _cachedSeriesById = <String, CatalogEntitySummary>{for (final entity in unmodifiable) entity.id: entity};

    return unmodifiable;
  }

  @override
  Future<PagedResult<CatalogEntitySummary>> listSeries(
    String libraryId, {
    int page = 0,
    int limit = 50,
    SeriesSortField? sort,
    bool descending = false,
    LibraryFilter? filter,
    bool forceRefresh = false,
  }) async {
    final entities = await _loadSeriesList(descending: descending, forceRefresh: forceRefresh);
    return PagedResult<CatalogEntitySummary>.fromSlice(entities, page: page, limit: limit);
  }

  @override
  Future<CatalogEntitySummary?> getSeriesById(String libraryId, String seriesId, {bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = _cachedSeriesById;
      if (cached != null) {
        return cached[seriesId];
      }
    }

    await _loadSeriesList(descending: false, forceRefresh: forceRefresh);
    return _cachedSeriesById?[seriesId];
  }

  @override
  Future<List<MediaItem>> getSeriesItems(String libraryId, String seriesId, {bool forceRefresh = false}) async {
    final result = await _libraries.listItems(
      LibraryItemsQuery(libraryId: libraryId, filter: SeriesLibraryFilter(seriesId)),
      forceRefresh: forceRefresh,
    );
    return result.items;
  }

  @override
  Future<List<MediaItem>> getAuthorItems(String libraryId, String authorId, {bool forceRefresh = false}) async {
    final detail = await _client.requestObject<StorytellerCreatorDetailDto>(
      '/api/v2/creators/${Uri.encodeComponent(authorId)}',
      method: 'GET',
      noCache: forceRefresh,
      fromJson: StorytellerCreatorDetailDto.fromJson,
    );

    final items = <MediaItem>[];
    for (final dto in detail.books) {
      if (dto.uuid.isNotEmpty) {
        items.add(mapStorytellerBookDto(dto, coverResolver: _coverResolver));
      }
    }

    return List<MediaItem>.unmodifiable(items);
  }

  @override
  Future<List<LibraryFacetValue>> listFacetValues(LibraryFacet facet) => loadStorytellerFacet(_client, facet);

  @override
  Future<void> saveFilteredShelf(String name, List<LibraryFacetValue> facets, {String? description}) async {
    if (name.trim().isEmpty || facets.isEmpty) {
      throw ArgumentError('A shelf requires a name and filters');
    }

    await _client.requestObject<StorytellerShelfDto>(
      '/api/v2/shelves',
      method: 'POST',
      data: {'name': name.trim(), 'description': description, 'filter': storytellerFacetFilter(facets)},
      fromJson: StorytellerShelfDto.fromJson,
      noCache: true,
    );
  }

  @override
  Future<LibraryFilterMetadata> fetchFilterData(String libraryId, {bool forceRefresh = false}) async {
    final values = await Future.wait([listFacetValues(LibraryFacet.narrators), listFacetValues(LibraryFacet.tags)]);
    List<String> names(List<LibraryFacetValue> options) {
      return [
        for (final value in options)
          if (!value.missing) value.name,
      ];
    }

    return LibraryFilterMetadata(narrators: names(values.first), tags: names(values.last));
  }
}

class StorytellerCollectionsService implements BackendCollectionsService, BackendCollectionManagementService {
  StorytellerCollectionsService({required this._client, required this._libraries, required this._coverResolver});

  final BackendDioClient _client;
  final StorytellerLibraryService _libraries;
  final StorytellerCoverResolver _coverResolver;

  @override
  Future<PagedResult<MediaCollection>> listCollections(
    String libraryId, {
    int page = 0,
    int limit = 50,
    bool forceRefresh = false,
  }) async {
    final response = await _client.request<dynamic>('/api/v2/collections', method: 'GET', noCache: forceRefresh);
    final raw = response.data;
    if (raw is! List) {
      return PagedResult<MediaCollection>(items: const <MediaCollection>[], page: page, hasMore: false);
    }

    final collections = <MediaCollection>[];
    for (final entry in raw) {
      if (entry is! Map) {
        continue;
      }

      final mapped = _mapCollection(StorytellerCollectionDto.fromJson(jsonMapFromDynamic(entry)), libraryId: libraryId);
      if (mapped != null) {
        collections.add(mapped);
      }
    }

    return PagedResult<MediaCollection>.fromSlice(collections, page: page, limit: limit);
  }

  @override
  Future<MediaCollection?> getCollection(
    String collectionId, {
    bool forceRefresh = false,
    Future<void>? cancelled,
  }) async {
    try {
      final json = await _client.requestObject<StorytellerCollectionDto>(
        '/api/v2/collections/${Uri.encodeComponent(collectionId)}',
        method: 'GET',
        fromJson: StorytellerCollectionDto.fromJson,
        cancelToken: BackendDioClient.cancelTokenFor(cancelled),
        extra: forceRefresh ? const {'skipCacheOnError': true} : null,
        noCache: forceRefresh,
      );
      return _mapCollection(json, libraryId: kStorytellerDefaultLibraryId);
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<List<MediaItem>> getCollectionItems(String collectionId, {bool forceRefresh = false}) async {
    final dtos = await _libraries.fetchAllBookDtos(
      forceRefresh: forceRefresh,
      queryParameters: <String, dynamic>{'collection': collectionId},
    );
    return dtos.map((dto) => mapStorytellerBookDto(dto, coverResolver: _coverResolver)).toList(growable: false);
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
    final json = await _client.requestObject<StorytellerCollectionDto>(
      '/api/v2/collections',
      method: 'POST',
      data: <String, dynamic>{
        'name': name,
        'description': description ?? '',
        'public': ?isPublic,
        'icon': ?icon,
        'color': ?color,
      },
      fromJson: StorytellerCollectionDto.fromJson,
      noCache: true,
    );

    final created = _mapCollection(json, libraryId: libraryId);
    if (created == null) {
      throw const BackendServerException('Storyteller create collection response missing uuid');
    }

    if (itemIds.isNotEmpty) {
      return addCollectionItems(created.id, itemIds);
    }

    return created;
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
    final body = <String, dynamic>{
      'name': ?name,
      'description': ?description,
      'public': ?isPublic,
      'icon': ?icon,
      'color': ?color,
    };
    final json = await _client.requestObject<StorytellerCollectionDto>(
      '/api/v2/collections/${Uri.encodeComponent(collectionId)}',
      method: 'PUT',
      data: body,
      fromJson: StorytellerCollectionDto.fromJson,
      noCache: true,
    );

    final updated = _mapCollection(json, libraryId: kStorytellerDefaultLibraryId);
    if (updated == null) {
      throw const BackendServerException('Storyteller update collection response missing uuid');
    }

    return updated;
  }

  @override
  Future<void> deleteCollection(String collectionId) async {
    await _client.request<dynamic>(
      '/api/v2/collections/${Uri.encodeComponent(collectionId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<MediaCollection> addCollectionItems(String collectionId, List<String> itemIds) async {
    if (itemIds.isNotEmpty) {
      await _client.request<dynamic>(
        '/api/v2/collections/books',
        method: 'POST',
        data: <String, dynamic>{
          'collections': <String>[collectionId],
          'books': itemIds,
        },
        noCache: true,
      );
    }

    final refreshed = await getCollection(collectionId, forceRefresh: true);
    if (refreshed == null) {
      throw BackendNotFoundException('Collection not found: $collectionId');
    }

    return refreshed;
  }

  @override
  Future<MediaCollection> removeCollectionItems(String collectionId, List<String> itemIds) async {
    if (itemIds.isNotEmpty) {
      await _client.request<dynamic>(
        '/api/v2/collections/books',
        method: 'DELETE',
        data: <String, dynamic>{
          'collections': <String>[collectionId],
          'books': itemIds,
        },
        noCache: true,
      );
    }

    final refreshed = await getCollection(collectionId, forceRefresh: true);
    if (refreshed == null) {
      throw BackendNotFoundException('Collection not found: $collectionId');
    }

    return refreshed;
  }

  @override
  Future<MediaCollection> replaceCollectionItems(String collectionId, List<String> itemIds) async {
    final existing = await getCollectionItems(collectionId, forceRefresh: true);
    final existingIds = existing.map((item) => item.id).toSet();
    final targetIds = itemIds.toSet();

    final toRemove = existingIds.difference(targetIds).toList(growable: false);
    final toAdd = targetIds.difference(existingIds).toList(growable: false);

    if (toRemove.isNotEmpty) {
      await removeCollectionItems(collectionId, toRemove);
    }

    if (toAdd.isNotEmpty) {
      await addCollectionItems(collectionId, toAdd);
    }

    final refreshed = await getCollection(collectionId, forceRefresh: true);
    if (refreshed == null) {
      throw BackendNotFoundException('Collection not found: $collectionId');
    }

    return refreshed;
  }

  @override
  void invalidateCollection(String collectionId) {}

  MediaCollection? _mapCollection(StorytellerCollectionDto dto, {required String libraryId}) {
    if (dto.id.isEmpty) {
      return null;
    }

    return MediaCollection(id: dto.id, libraryId: libraryId, name: dto.name, description: dto.description);
  }
}

class StorytellerDownloadsService implements BackendDownloadsService {
  StorytellerDownloadsService({
    required this._libraries,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final StorytellerLibraryService _libraries;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<List<DownloadFileDescriptor>> resolveDownloadFiles({required String itemId, String? episodeId}) async {
    final dto = await _libraries.fetchBookDto(itemId);
    final baseUrl = _baseUrlProvider();
    final headers = _authHeadersProvider();
    final files = <DownloadFileDescriptor>[];

    if (dto.hasReadaloud && dto.isReadaloudReady) {
      final uri = storytellerBookFileUri(baseUrl: baseUrl, bookUuid: dto.uuid, format: 'readaloud');
      files.add(
        DownloadFileDescriptor(
          fileId: '${dto.uuid}:readaloud',
          fileName: '${dto.title}.readaloud.epub',
          downloadUri: uri.toString(),
          headers: headers,
          mimeType: 'application/epub+zip',
        ),
      );
    } else if (dto.hasEbook) {
      final uri = storytellerBookFileUri(baseUrl: baseUrl, bookUuid: dto.uuid, format: 'ebook');
      files.add(
        DownloadFileDescriptor(
          fileId: '${dto.uuid}:ebook',
          fileName: '${dto.title}.epub',
          downloadUri: uri.toString(),
          headers: headers,
          mimeType: 'application/epub+zip',
        ),
      );
    }

    if (dto.hasAudiobook) {
      final uri = storytellerBookFileUri(baseUrl: baseUrl, bookUuid: dto.uuid, format: 'audiobook');
      files.add(
        DownloadFileDescriptor(
          fileId: '${dto.uuid}:audiobook',
          fileName: '${dto.title}.m4b',
          downloadUri: uri.toString(),
          headers: headers,
          mimeType: 'audio/mp4',
        ),
      );
    }

    return files;
  }
}
