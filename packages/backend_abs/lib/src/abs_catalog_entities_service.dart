import 'package:backend_abs/api/library/author_details.dart';
import 'package:backend_abs/src/abs_catalog_cache.dart';
import 'package:backend_abs/src/abs_library_service.dart';
import 'package:backend_abs/src/mappers/abs_item_mapper.dart';
import 'package:backend_abs/src/wire/abs_media_item_dto.dart' show AbsLibraryItemDto;
import 'package:backend_abs/src/wire/abs_optional_dtos.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsCatalogEntitiesService
    implements BackendCatalogEntitiesService, BackendAuthorDetailService, BackendAuthorLibraryService {
  AbsCatalogEntitiesService({
    required this._client,
    required this._libraries,
    required this._coverResolver,
    required this._authorImageResolver,
  });

  final BackendDioClient _client;
  final BackendLibraryService _libraries;
  final AbsCoverResolver _coverResolver;
  final CoverAsset? Function(String authorId) _authorImageResolver;
  final _series = AbsCatalogCache<(String, String), List<MediaItem>>();
  final _authors = AbsCatalogCache<(String, String), List<MediaItem>>();

  void clear() {
    _series.clear();
    _authors.clear();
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
    final sortKey = switch (sort) {
      AuthorSortField.nameFirstLast => 'name',
      AuthorSortField.nameLastFirst => 'lastFirst',
      AuthorSortField.itemCount => 'numBooks',
      AuthorSortField.addedAt => 'addedAt',
      AuthorSortField.updatedAt => 'updatedAt',
      null => null,
    };
    final dto = await _client.requestObject<AbsAuthorsResponseDto>(
      '/api/libraries/${Uri.encodeComponent(libraryId)}/authors',
      method: 'GET',
      fromJson: AbsAuthorsResponseDto.fromJson,
      queryParameters: {'page': page, 'limit': limit, 'sort': ?sortKey, 'desc': descending ? 1 : 0},
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );
    final rows = dto.results.isEmpty ? dto.authors : dto.results;
    final items = rows.where((row) => row.id != null && row.name != null).map(_authorSummary).toList(growable: false);
    final total = dto.total ?? items.length;
    return PagedResult(items: items, page: page, totalCount: total, hasMore: limit > 0 && (page + 1) * limit < total);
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
    final sortKey = switch (sort) {
      SeriesSortField.name => 'name',
      SeriesSortField.itemCount => 'numBooks',
      SeriesSortField.totalDuration => 'totalDuration',
      SeriesSortField.addedAt => 'addedAt',
      null => null,
    };
    final filterQuery = encodeAbsLibraryFilter(filter);
    final dto = await _client.requestObject<AbsSeriesResponseDto>(
      '/api/libraries/${Uri.encodeComponent(libraryId)}/series',
      method: 'GET',
      fromJson: AbsSeriesResponseDto.fromJson,
      queryParameters: {
        'page': page,
        'limit': limit,
        'sort': ?sortKey,
        'desc': descending ? 1 : 0,
        'filter': ?filterQuery,
      },
      cacheBucket: CacheBucket.librarySeries,
      noCache: forceRefresh,
    );
    final summaries = <CatalogEntitySummary>[];
    for (final row in dto.results) {
      final id = row.id;
      final name = row.name;
      if (id == null || name == null) {
        continue;
      }

      final items = _mapItems(row.books);
      final count = row.numBooks ?? items.length;
      if (items.length == count) {
        _series.put((libraryId, id), items);
      }

      final preview = items.take(5);
      summaries.add(
        CatalogEntitySummary(
          id: id,
          name: name,
          kind: CatalogEntityKind.series,
          description: row.description,
          itemCount: count,
          totalDurationSeconds: row.totalDuration,
          addedAtEpochMs: row.addedAt,
          updatedAtEpochMs: row.updatedAt,
          previewCovers: preview.map((item) => item.cover).whereType<CoverAsset>().toList(growable: false),
          previewItemIds: preview.map((item) => item.id).toList(growable: false),
        ),
      );
    }

    final pageSize = dto.limit ?? limit;
    return PagedResult(
      items: summaries,
      page: page,
      totalCount: dto.total,
      hasMore: pageSize > 0 && (page + 1) * pageSize < dto.total,
    );
  }

  @override
  Future<CatalogEntitySummary?> getSeriesById(String libraryId, String seriesId, {bool forceRefresh = false}) async {
    try {
      final row = await _client.requestObject<AbsSeriesSummaryDto>(
        '/api/series/${Uri.encodeComponent(seriesId)}',
        method: 'GET',
        fromJson: AbsSeriesSummaryDto.fromJson,
        cacheBucket: CacheBucket.librarySeries,
        noCache: forceRefresh,
      );
      final id = row.id;
      final name = row.name;
      if (id == null || name == null) {
        return null;
      }

      final items = _mapItems(row.books);
      final count = row.numBooks ?? items.length;
      final preview = items.take(5);
      return CatalogEntitySummary(
        id: id,
        name: name,
        kind: CatalogEntityKind.series,
        description: row.description,
        itemCount: count,
        totalDurationSeconds: row.totalDuration,
        addedAtEpochMs: row.addedAt,
        updatedAtEpochMs: row.updatedAt,
        previewCovers: preview.map((item) => item.cover).whereType<CoverAsset>().toList(growable: false),
        previewItemIds: preview.map((item) => item.id).toList(growable: false),
      );
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<List<MediaItem>> getSeriesItems(String libraryId, String seriesId, {bool forceRefresh = false}) {
    return _series.load((libraryId, seriesId), () async {
      final result = await _libraries.listItems(
        LibraryItemsQuery(
          libraryId: libraryId,
          limit: 0,
          sort: LibrarySortField.sequence,
          filter: LibraryFilter.bySeries(seriesId),
        ),
        forceRefresh: forceRefresh,
      );
      return List.unmodifiable(result.items);
    }, forceRefresh: forceRefresh);
  }

  @override
  Future<List<MediaItem>> getAuthorItems(String libraryId, String authorId, {bool forceRefresh = false}) {
    return _authors.load((libraryId, authorId), () async {
      return _client.requestObject<List<MediaItem>>(
        '/api/authors/${Uri.encodeComponent(authorId)}',
        method: 'GET',
        fromJson: (json) {
          final rows = json['libraryItems'];
          if (rows is! List) {
            return const [];
          }

          return _mapItems(rows.whereType<Map<String, dynamic>>().map(AbsLibraryItemDto.fromJson));
        },
        queryParameters: const {'include': 'items'},
        cacheBucket: CacheBucket.libraryItems,
        noCache: forceRefresh,
      );
    }, forceRefresh: forceRefresh);
  }

  @override
  Future<String> resolveAuthorLibrary(String authorId, {Future<void>? cancelled}) async {
    final author = await _client.requestObject<AuthorDetails>(
      '/api/authors/${Uri.encodeComponent(authorId)}',
      method: 'GET',
      fromJson: AuthorDetails.fromJson,
      noCache: true,
      extra: const {'skipCacheOnError': true},
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
    );
    if (author.id != authorId || author.libraryId.isEmpty) {
      throw const BackendNotFoundException('Author unavailable');
    }
    return author.libraryId;
  }

  @override
  Future<CatalogEntityDetail> getAuthorDetail(String libraryId, String authorId, {bool forceRefresh = false}) async {
    final response = await _client.request<dynamic>(
      '/api/authors/${Uri.encodeComponent(authorId)}',
      method: 'GET',
      queryParameters: const <String, dynamic>{'include': 'items,series'},
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );

    final raw = response.data;
    if (raw is! Map) {
      throw BackendNotFoundException('Author $authorId not found');
    }

    final map = Map<String, dynamic>.from(raw);
    final rawItems = map['libraryItems'];
    final items = rawItems is List
        ? _mapItems(
            rawItems.whereType<Map>().map((entry) => AbsLibraryItemDto.fromJson(Map<String, dynamic>.from(entry))),
          )
        : const <MediaItem>[];

    final resolvedId = jsonStringFromDynamic(map['id']) ?? authorId;
    _authors.put((libraryId, resolvedId), items);

    final seriesGroups = <CatalogSeriesGroup>[];
    final rawSeries = map['series'];
    if (rawSeries is List) {
      for (final rawGroup in rawSeries) {
        if (rawGroup is! Map) {
          continue;
        }

        final groupMap = Map<String, dynamic>.from(rawGroup);
        final groupId = jsonStringFromDynamic(groupMap['id']);
        final groupName = jsonStringFromDynamic(groupMap['name']);
        if (groupId == null || groupName == null) {
          continue;
        }

        final rawGroupItems = groupMap['items'];
        final groupItems = rawGroupItems is List
            ? _mapItems(
                rawGroupItems.whereType<Map>().map(
                  (entry) => AbsLibraryItemDto.fromJson(Map<String, dynamic>.from(entry)),
                ),
              )
            : const <MediaItem>[];

        seriesGroups.add(CatalogSeriesGroup(id: groupId, name: groupName, items: groupItems));
      }
    }

    double totalDuration = 0;
    var hasDuration = false;
    for (final item in items) {
      final duration = item.durationSeconds;
      if (duration != null) {
        totalDuration += duration;
        hasDuration = true;
      }
    }

    final imagePath = jsonStringFromDynamic(map['imagePath']);
    final summary = CatalogEntitySummary(
      id: resolvedId,
      name: jsonStringFromDynamic(map['name']) ?? '',
      kind: CatalogEntityKind.author,
      description: jsonStringFromDynamic(map['description']),
      itemCount: items.length,
      totalDurationSeconds: hasDuration ? totalDuration : null,
      addedAtEpochMs: jsonIntFromDynamic(map['addedAt']),
      updatedAtEpochMs: jsonIntFromDynamic(map['updatedAt']),
      image: imagePath != null && imagePath.trim().isNotEmpty ? _authorImageResolver(resolvedId) : null,
    );

    return CatalogEntityDetail(summary: summary, items: items, seriesGroups: seriesGroups);
  }

  @override
  Future<List<CatalogEntitySummary>> listNarrators(String libraryId, {bool forceRefresh = false}) async {
    final data = await fetchFilterData(libraryId, forceRefresh: forceRefresh);
    return data.narrators
        .map((name) => CatalogEntitySummary(id: name, name: name, kind: CatalogEntityKind.narrator))
        .toList(growable: false);
  }

  @override
  Future<LibraryFilterMetadata> fetchFilterData(String libraryId, {bool forceRefresh = false}) async {
    final data = await _client.requestObject<AbsFilterDataDto>(
      '/api/libraries/${Uri.encodeComponent(libraryId)}/filterdata',
      method: 'GET',
      fromJson: AbsFilterDataDto.fromJson,
      cacheBucket: CacheBucket.libraryFilterData,
      noCache: forceRefresh,
    );
    return LibraryFilterMetadata(
      authors: data.authors.where((row) => row.id != null && row.name != null).map(_authorSummary).toList(),
      series: [
        for (final row in data.series)
          if (row.id != null && row.name != null)
            CatalogEntitySummary(id: row.id!, name: row.name!, kind: CatalogEntityKind.series),
      ],
      genres: data.genres,
      tags: data.tags,
      narrators: data.narrators,
      languages: data.languages,
      publishers: data.publishers,
      publishedDecades: data.publishedDecades,
      bookCount: data.bookCount,
      authorCount: data.authorCount,
      seriesCount: data.seriesCount,
      podcastCount: data.podcastCount,
      numIssues: data.numIssues,
    );
  }

  List<MediaItem> _mapItems(Iterable<AbsLibraryItemDto> rows) {
    return List.unmodifiable(rows.map((item) => mapAbsLibraryItemDto(item, coverResolver: _coverResolver)));
  }

  CatalogEntitySummary _authorSummary(AbsAuthorSummaryDto author) {
    return CatalogEntitySummary(
      id: author.id!,
      name: author.name!,
      description: author.description,
      itemCount: author.numBooks,
      addedAtEpochMs: author.addedAt,
      updatedAtEpochMs: author.updatedAt,
      image: author.imagePath?.trim().isNotEmpty == true ? _authorImageResolver(author.id!) : null,
    );
  }
}
