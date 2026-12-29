import 'dart:convert';

import 'package:backend_abs/src/mappers/abs_item_mapper.dart';
import 'package:backend_abs/src/mappers/abs_library_mapper.dart';
import 'package:backend_abs/src/wire/abs_library_dto.dart';
import 'package:backend_abs/src/wire/abs_media_item_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsLibraryService implements BackendLibraryService {
  AbsLibraryService({required this._client, required this._coverResolver});

  final BackendDioClient _client;
  final AbsCoverResolver _coverResolver;

  @override
  Future<List<MediaLibrary>> listLibraries({bool forceRefresh = false, Future<void>? cancelled}) async {
    final dto = await _client.requestObject<AbsLibrariesResponseDto>(
      '/api/libraries',
      method: 'GET',
      fromJson: AbsLibrariesResponseDto.fromJson,
      cacheBucket: CacheBucket.libraries,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      extra: forceRefresh ? const {'skipCacheOnError': true} : null,
      fallbackOnNetworkErrorOnly: true,
      noCache: forceRefresh,
    );

    return dto.libraries.map(mapAbsLibraryDto).toList(growable: false);
  }

  @override
  Future<PagedResult<MediaItem>> listItems(LibraryItemsQuery query, {bool forceRefresh = false}) async {
    final queryParams = <String, dynamic>{'limit': query.limit, 'page': query.page, 'desc': query.descending ? 1 : 0};

    final sortParam = _mapSortField(query.sort);
    if (sortParam != null) {
      queryParams['sort'] = sortParam;
    }

    final filterParam = encodeAbsLibraryFilter(query.filter);
    if (filterParam != null) {
      queryParams['filter'] = filterParam;
    }

    if (query.collapseSeries) {
      queryParams['collapseseries'] = 1;
    }

    final dto = await _client.requestObject<AbsLibraryItemsResponseDto>(
      '/api/libraries/${query.libraryId}/items',
      method: 'GET',
      fromJson: AbsLibraryItemsResponseDto.fromJson,
      queryParameters: queryParams,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
      fallbackOnNetworkErrorOnly: true,
    );

    final items = dto.results
        .map((entry) => mapAbsLibraryItemDto(entry, coverResolver: _coverResolver))
        .toList(growable: false);

    final totalCount = dto.total ?? items.length;
    final page = dto.page ?? query.page;
    final limit = dto.limit ?? query.limit;
    final hasMore = limit > 0 && ((page + 1) * limit) < totalCount;

    return PagedResult<MediaItem>(items: items, totalCount: totalCount, page: page, hasMore: hasMore);
  }

  @override
  Future<MediaItem> getItemDetails(String itemId, {bool forceRefresh = false, Future<void>? cancelled}) async {
    final dto = await _client.requestObject<AbsLibraryItemDto>(
      '/api/items/$itemId',
      method: 'GET',
      fromJson: AbsLibraryItemDto.fromJson,
      queryParameters: const <String, dynamic>{'expanded': 1},
      cacheBucket: CacheBucket.itemDetails,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      extra: forceRefresh ? const {'skipCacheOnError': true} : null,
      noCache: forceRefresh,
    );

    return mapAbsLibraryItemDto(dto, coverResolver: _coverResolver);
  }

  @override
  Future<LibrarySearchResult> search({required String libraryId, required String query, int limit = 25}) async {
    final dto = await _client.requestObject<AbsSearchResponseDto>(
      '/api/libraries/$libraryId/search',
      method: 'GET',
      fromJson: AbsSearchResponseDto.fromJson,
      queryParameters: <String, dynamic>{'q': query, 'limit': limit},
      noCache: true,
    );

    return mapAbsSearchResponseDto(dto, coverResolver: _coverResolver);
  }

  String? _mapSortField(LibrarySortField? sort) {
    return switch (sort) {
      LibrarySortField.title => 'media.metadata.title',
      LibrarySortField.author => 'media.metadata.author',
      LibrarySortField.authorFirstLast => 'media.metadata.authorName',
      LibrarySortField.authorLastFirst => 'media.metadata.authorNameLF',
      LibrarySortField.publishedYear => 'media.metadata.publishedYear',
      LibrarySortField.addedAt => 'addedAt',
      LibrarySortField.size => 'size',
      LibrarySortField.duration => 'media.duration',
      LibrarySortField.tracks => 'media.numTracks',
      LibrarySortField.birthtime => 'birthtimeMs',
      LibrarySortField.modified => 'mtimeMs',
      LibrarySortField.progressUpdated => 'progress',
      LibrarySortField.progressStarted => 'progress.createdAt',
      LibrarySortField.progressFinished => 'progress.finishedAt',
      LibrarySortField.random => 'random',
      LibrarySortField.sequence => 'sequence',
      LibrarySortField.recent => 'addedAt',
      null => null,
    };
  }
}

String? encodeAbsLibraryFilter(LibraryFilter? filter) {
  if (filter == null) {
    return null;
  }

  String b64(String raw) => base64Encode(utf8.encode(raw));

  return switch (filter) {
    GenreLibraryFilter(:final genre) => 'genres.${b64(genre)}',
    TagLibraryFilter(:final tag) => 'tags.${b64(tag)}',
    CreatorLibraryFilter(:final creatorIdOrName) => 'authors.${b64(creatorIdOrName)}',
    SeriesLibraryFilter(:final seriesIdOrName) => 'series.${b64(seriesIdOrName)}',
    NarratorLibraryFilter(:final narrator) => 'narrators.${b64(narrator)}',
    LanguageLibraryFilter(:final language) => 'languages.${b64(language)}',
    ProgressLibraryFilter(:final progress) => switch (progress) {
      ProgressFilterValue.inProgress => 'progress.${b64('in-progress')}',
      ProgressFilterValue.finished => 'progress.${b64('finished')}',
      ProgressFilterValue.notStarted => 'progress.${b64('not-started')}',
      ProgressFilterValue.notFinished => 'progress.${b64('not-finished')}',
    },
    MissingLibraryFilter(:final field) => 'missing.${b64(field.name)}',
    TracksLibraryFilter(:final mode) => 'tracks.${b64(mode.name)}',
    IssuesLibraryFilter() => 'issues',
    FeedOpenLibraryFilter() => 'feed-open',
    RawFallbackLibraryFilter(:final rawExpression) => rawExpression,
  };
}
