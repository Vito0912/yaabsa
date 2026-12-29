import 'package:backend_storyteller/src/mappers/storyteller_rules.dart';
import 'package:backend_storyteller/src/storyteller_library_tools.dart';
import 'package:backend_storyteller/src/storyteller_book_upload.dart';

import 'dart:convert';

import 'package:backend_storyteller/src/mappers/storyteller_facets.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/mappers/storyteller_item_mapper.dart';
import 'package:backend_storyteller/src/wire/storyteller_book_dto.dart';

class StorytellerLibraryService
    with StorytellerLibraryTools
    implements BackendLibraryService, BackendBookUploadService {
  StorytellerLibraryService({required this._client, required this._coverResolver});

  final BackendDioClient _client;
  @override
  BackendDioClient get client => _client;
  final StorytellerCoverResolver _coverResolver;

  List<StorytellerBookDto>? _cachedBooks;
  Map<String, StorytellerBookDto>? _cachedBooksById;
  void Function()? onCacheCleared;

  @override
  UploadTransfer get transfer => UploadTransfer.chunked;

  @override
  Set<String> get supportedUploadExtensions => bookUploadExtensions;

  @override
  Future<void> uploadBook(
    BookUploadRequest request, {
    required Future<void> cancelled,
    required void Function(int completed, int total) onProgress,
    UploadCheckpointStore? checkpoints,
  }) async {
    final token = BackendDioClient.cancelTokenFor(cancelled)!;
    final upload = StorytellerBookUpload(_client, token);
    await upload.run(request, checkpoints: checkpoints, onProgress: onProgress);
    clearCache();
  }

  @override
  void clearCache() {
    _cachedBooks = null;
    _cachedBooksById = null;
    onCacheCleared?.call();
  }

  Future<Map<String, MediaItem>> itemsById(Set<String> ids) async {
    if (ids.isEmpty) {
      return const <String, MediaItem>{};
    }

    await fetchAllBookDtos();
    final index = _cachedBooksById;
    if (index == null || index.isEmpty) {
      return const <String, MediaItem>{};
    }

    final result = <String, MediaItem>{};
    for (final id in ids) {
      final dto = index[id];
      if (dto != null) {
        result[id] = mapStorytellerBookDto(dto, coverResolver: _coverResolver);
      }
    }

    return result;
  }

  Future<List<StorytellerBookDto>> fetchAllBookDtos({
    Future<void>? cancelled,
    bool forceRefresh = false,
    Map<String, dynamic>? queryParameters,
  }) async {
    final hasQuery = queryParameters != null && queryParameters.isNotEmpty;
    if (!hasQuery && !forceRefresh && _cachedBooks != null) {
      return _cachedBooks!;
    }

    final books = await _client.requestObjectList<StorytellerBookDto>(
      '/api/v2/books',
      method: 'GET',
      queryParameters: hasQuery ? queryParameters : null,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      fromJson: StorytellerBookDto.fromJson,
      noCache: forceRefresh || hasQuery,
    );

    final unmodifiable = List<StorytellerBookDto>.unmodifiable(books);
    if (!hasQuery) {
      _cachedBooks = unmodifiable;
      _cachedBooksById = <String, StorytellerBookDto>{
        for (final book in unmodifiable)
          if (book.uuid.isNotEmpty) book.uuid: book,
      };
    }

    return unmodifiable;
  }

  Future<StorytellerBookDto> fetchBookDto(String itemId, {bool forceRefresh = false, Future<void>? cancelled}) async {
    if (!forceRefresh) {
      final cached = _cachedBooksById?[itemId];
      if (cached != null) {
        return cached;
      }
    }

    return _client.requestObject<StorytellerBookDto>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}',
      method: 'GET',
      fromJson: StorytellerBookDto.fromJson,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      extra: forceRefresh ? const {'skipCacheOnError': true} : null,
      noCache: forceRefresh,
    );
  }

  @override
  Future<List<MediaLibrary>> listLibraries({bool forceRefresh = false, Future<void>? cancelled}) async {
    return const <MediaLibrary>[
      MediaLibrary(
        id: kStorytellerDefaultLibraryId,
        backendType: 'storyteller',
        name: 'Storyteller',
        primaryKind: MediaKind.audiobook,
        supportedKinds: <MediaKind>{MediaKind.audiobook, MediaKind.ebook},
        displayOrder: 0,
      ),
    ];
  }

  @override
  Future<PagedResult<MediaItem>> listItems(LibraryItemsQuery query, {bool forceRefresh = false}) async {
    final queryParams = <String, dynamic>{
      if (query.limit > 0) 'limit': query.limit,
      if (query.page > 0 && query.limit > 0) 'offset': query.page * query.limit,
      'orderDirection': query.descending ? 'desc' : 'asc',
    };

    final order = switch (query.sort) {
      LibrarySortField.recent || LibrarySortField.addedAt => 'createdAt',
      LibrarySortField.author => 'authors',
      LibrarySortField.duration => 'duration',
      LibrarySortField.publishedYear => 'publicationDate',
      LibrarySortField.size => 'fileSize',
      LibrarySortField.modified => 'updatedAt',
      LibrarySortField.progressUpdated => 'lastRead',
      _ => 'title',
    };
    final filter = query.filter;
    if (filter is SeriesLibraryFilter) {
      queryParams['series'] = filter.seriesIdOrName;
    }

    final scopes = query.facets.where((value) => value.facet == LibraryFacet.shelves);
    final conditions = query.facets.where((value) => value.facet != LibraryFacet.shelves).toList();
    final named = switch (filter) {
      TagLibraryFilter(:final tag) => (LibraryFacet.tags, tag),
      NarratorLibraryFilter(:final narrator) => (LibraryFacet.narrators, narrator),
      CreatorLibraryFilter(:final creatorIdOrName) => (LibraryFacet.authors, creatorIdOrName),
      _ => null,
    };
    if (named != null) {
      final options = await loadStorytellerFacet(_client, named.$1);
      final matches = options.where((option) => option.key == named.$2 || option.name == named.$2).toList();
      if (matches.isEmpty) {
        return PagedResult(items: const [], page: query.page, totalCount: 0, hasMore: false);
      }
      conditions.addAll(matches);
    }
    final rules = query.rules;
    if (rules != null) {
      final advanced = encodeStorytellerRule(rules);
      queryParams['filter'] = jsonEncode(
        conditions.isEmpty
            ? advanced
            : {
                'type': 'and',
                'children': [storytellerFacetFilter(conditions), advanced],
              },
      );
    } else if (conditions.isNotEmpty) {
      queryParams['filter'] = jsonEncode(storytellerFacetFilter(conditions));
    } else if (filter is LanguageLibraryFilter) {
      queryParams['filter'] = jsonEncode({
        'type': 'condition',
        'field': 'language',
        'operator': 'is',
        'value': filter.language,
      });
    }

    final List<StorytellerBookDto> dtos;
    if (scopes.isEmpty) {
      queryParams['orderBy'] = order;
      dtos = await fetchAllBookDtos(forceRefresh: forceRefresh, queryParameters: queryParams);
    } else {
      final shelfId = Uri.encodeComponent(scopes.single.key);
      queryParams['sortField'] = order;
      dtos = await _client.requestObjectList<StorytellerBookDto>(
        '/api/v2/shelves/$shelfId/books',
        method: 'GET',
        queryParameters: queryParams,
        noCache: true,
        fromJson: StorytellerBookDto.fromJson,
      );
    }
    final items = dtos.map((dto) => mapStorytellerBookDto(dto, coverResolver: _coverResolver)).toList(growable: false);

    final hasMore = query.limit > 0 && items.length >= query.limit;
    return PagedResult<MediaItem>.fromOffsetPage(
      items: List<MediaItem>.unmodifiable(items),
      totalCount: hasMore ? null : (query.page * query.limit) + items.length,
      page: query.page,
      limit: query.limit,
    );
  }

  @override
  Future<MediaItem> getItemDetails(String itemId, {bool forceRefresh = false, Future<void>? cancelled}) async {
    final dto = await fetchBookDto(itemId, forceRefresh: forceRefresh, cancelled: cancelled);
    return mapStorytellerBookDto(dto, coverResolver: _coverResolver);
  }

  @override
  Future<LibrarySearchResult> search({required String libraryId, required String query, int limit = 25}) async {
    final needle = query.trim();
    if (needle.isEmpty) {
      return const LibrarySearchResult();
    }

    final dtos = await fetchAllBookDtos(
      queryParameters: <String, dynamic>{'search': needle, if (limit > 0) 'limit': limit},
    );
    final matchedItems = dtos
        .map((dto) => mapStorytellerBookDto(dto, coverResolver: _coverResolver))
        .toList(growable: false);

    return LibrarySearchResult(items: List<MediaItem>.unmodifiable(matchedItems));
  }
}
