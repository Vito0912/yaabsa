import 'dart:math' as math;

import 'package:backend_audiosilo/src/audiosilo_admin_service.dart';
import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_library_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_library_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloLibraryService implements BackendLibraryService, BackendBookFields, BackendServerLogsReader {
  AudioSiloLibraryService({
    required this._client,
    required this._admin,
    required this._coverResolver,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
    this._serverCapabilitiesProvider,
  });

  final BackendDioClient _client;
  final AudioSiloAdminService _admin;
  final AudioSiloCoverResolver _coverResolver;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;
  final Map<String, List<MediaItem>> _wholeLibraryCache = <String, List<MediaItem>>{};
  final Map<String, List<MediaItem>> _randomOrderCache = <String, List<MediaItem>>{};
  bool _disposed = false;

  List<MediaItem>? cachedLibraryItems(String libraryId) => _wholeLibraryCache[libraryId];

  void clearCache() {
    _wholeLibraryCache.clear();
    _randomOrderCache.clear();
  }

  void markDisposed() {
    _disposed = true;
    _wholeLibraryCache.clear();
    _randomOrderCache.clear();
  }

  @override
  Future<ServerLogsPage> fetchLogs({String? date}) async {
    if (date != null) {
      throw const BackendUnsupportedException('Dated logs are unavailable');
    }

    final response = await _admin.fetchLogs();
    final lines = <String>[];
    for (final entry in response.entries) {
      final line = StringBuffer('${entry.time} [${entry.level}] ${entry.message}');
      for (final attribute in entry.attrs) {
        line.write(' ${attribute.key}=${attribute.value}');
      }
      lines.add(line.toString());
    }

    return (lines: List<String>.unmodifiable(lines), date: null, availableDates: const <String>[], totalBytes: null);
  }

  @override
  Future<List<MediaLibrary>> listLibraries({bool forceRefresh = false, Future<void>? cancelled}) async {
    final dto = await _client.requestObject<AudioSiloLibrariesResponseDto>(
      '/api/v1/libraries',
      method: 'GET',
      fromJson: AudioSiloLibrariesResponseDto.fromJson,
      cacheBucket: CacheBucket.libraries,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      extra: forceRefresh ? const {'skipCacheOnError': true} : null,
      noCache: forceRefresh,
    );

    return dto.libraries.map(mapAudioSiloLibraryDto).toList(growable: false);
  }

  @override
  Future<PagedResult<MediaItem>> listItems(LibraryItemsQuery query, {bool forceRefresh = false}) async {
    if (query.sort == LibrarySortField.random) {
      return _listRandomItems(query, forceRefresh: forceRefresh);
    }

    final queryParams = <String, dynamic>{'limit': query.limit.clamp(1, 200)};

    if (query.cursor != null && query.cursor!.isNotEmpty) {
      queryParams['cursor'] = query.cursor;
    }

    switch (query.filter) {
      case CreatorLibraryFilter(:final creatorIdOrName):
        queryParams['author'] = creatorIdOrName;
      case SeriesLibraryFilter(:final seriesIdOrName):
        queryParams['series'] = seriesIdOrName;
        if (_serverCapabilitiesProvider?.call()?.seriesMemberships != false) {
          queryParams['memberships'] = '1';
        }
      case NarratorLibraryFilter(:final narrator):
        queryParams['narrator'] = narrator;
      case GenreLibraryFilter(:final genre):
        queryParams['genre'] = genre;
      case TagLibraryFilter(:final tag):
        queryParams['tag'] = tag;
      default:
        break;
    }

    switch (query.sort) {
      case LibrarySortField.author:
        queryParams['sort'] = 'author';
      case LibrarySortField.title:
        queryParams['sort'] = 'title';
      case LibrarySortField.recent:
      case LibrarySortField.addedAt:
        queryParams['sort'] = 'recent';
      default:
        break;
    }

    final dto = await _client.requestObject<AudioSiloBooksResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(query.libraryId)}/books',
      method: 'GET',
      fromJson: AudioSiloBooksResponseDto.fromJson,
      queryParameters: queryParams,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );

    final items = dto.books
        .map(
          (book) => mapAudioSiloBookDto(
            book,
            coverResolver: _coverResolver,
            baseUrlProvider: _baseUrlProvider,
            authHeadersProvider: _authHeadersProvider,
          ),
        )
        .toList(growable: false);

    final nextCursor = dto.nextCursor;
    final hasMore = nextCursor != null && nextCursor.isNotEmpty;

    return PagedResult<MediaItem>(
      items: items,
      totalCount: (!hasMore && query.page == 0) ? items.length : null,
      page: query.page,
      nextCursor: hasMore ? nextCursor : null,
      hasMore: hasMore,
    );
  }

  Future<List<MediaItem>> loadAllItemsForLibrary(String libraryId, {bool forceRefresh = false}) async {
    final cached = _wholeLibraryCache[libraryId];
    if (!forceRefresh && cached != null) {
      return cached;
    }

    final collected = <MediaItem>[];
    final seenCursors = <String>{};
    String? cursor;
    do {
      if (_disposed) {
        return List<MediaItem>.unmodifiable(collected);
      }

      final queryParams = <String, dynamic>{
        'limit': 200,
        'sort': 'recent',
        if (cursor != null && cursor.isNotEmpty) 'cursor': cursor,
      };
      final dto = await _client.requestObject<AudioSiloBooksResponseDto>(
        '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/books',
        method: 'GET',
        fromJson: AudioSiloBooksResponseDto.fromJson,
        queryParameters: queryParams,
        cacheBucket: CacheBucket.libraryItems,
        noCache: forceRefresh,
      );

      for (final book in dto.books) {
        collected.add(
          mapAudioSiloBookDto(
            book,
            coverResolver: _coverResolver,
            baseUrlProvider: _baseUrlProvider,
            authHeadersProvider: _authHeadersProvider,
          ),
        );
      }

      final nextCursor = dto.nextCursor;
      cursor = nextCursor != null && nextCursor.isNotEmpty ? nextCursor : null;
    } while (cursor != null && seenCursors.add(cursor));

    final unmodifiable = List<MediaItem>.unmodifiable(collected);
    _wholeLibraryCache[libraryId] = unmodifiable;
    return unmodifiable;
  }

  Future<PagedResult<MediaItem>> _listRandomItems(LibraryItemsQuery query, {required bool forceRefresh}) async {
    final cacheKey = '${query.libraryId}|${query.filter?.runtimeType}:${_filterCacheToken(query.filter)}';
    final cachedOrder = _randomOrderCache[cacheKey];
    if (!forceRefresh && query.page > 0 && cachedOrder != null) {
      return PagedResult<MediaItem>.fromSlice(cachedOrder, page: query.page, limit: query.limit);
    }

    final all = await loadAllItemsForLibrary(query.libraryId, forceRefresh: forceRefresh);
    final shuffled = List<MediaItem>.unmodifiable(
      all.where((item) => _matchesFilter(item, query.filter)).toList()..shuffle(math.Random()),
    );
    if (!_disposed) {
      _randomOrderCache[cacheKey] = shuffled;
    }

    return PagedResult<MediaItem>.fromSlice(shuffled, page: query.page, limit: query.limit);
  }

  String _filterCacheToken(LibraryFilter? filter) {
    return switch (filter) {
      CreatorLibraryFilter(:final creatorIdOrName) => creatorIdOrName.trim().toLowerCase(),
      SeriesLibraryFilter(:final seriesIdOrName) => seriesIdOrName.trim().toLowerCase(),
      NarratorLibraryFilter(:final narrator) => narrator.trim().toLowerCase(),
      GenreLibraryFilter(:final genre) => genre.trim().toLowerCase(),
      TagLibraryFilter(:final tag) => tag.trim().toLowerCase(),
      _ => '',
    };
  }

  bool _matchesFilter(MediaItem item, LibraryFilter? filter) {
    if (filter == null) {
      return true;
    }

    switch (filter) {
      case CreatorLibraryFilter(:final creatorIdOrName):
        final needle = creatorIdOrName.trim().toLowerCase();
        return item.creators.any((creator) => creator.name.trim().toLowerCase() == needle);
      case SeriesLibraryFilter(:final seriesIdOrName):
        final needle = seriesIdOrName.trim().toLowerCase();
        return item.series.any((series) => series.name.trim().toLowerCase() == needle);
      case NarratorLibraryFilter(:final narrator):
        final needle = narrator.trim().toLowerCase();
        return item.narrators.any((entry) => entry.name.trim().toLowerCase() == needle);
      case GenreLibraryFilter(:final genre):
        final needle = genre.trim().toLowerCase();
        return item.genres.any((entry) => entry.trim().toLowerCase() == needle);
      case TagLibraryFilter(:final tag):
        final needle = tag.trim().toLowerCase();
        return item.tags.any((entry) => entry.trim().toLowerCase() == needle);
      default:
        return true;
    }
  }

  @override
  Future<MediaItem> getItemDetails(String itemId, {bool forceRefresh = false, Future<void>? cancelled}) async {
    final dto = await _loadBook(itemId, forceRefresh: forceRefresh, cancelled: cancelled);
    return mapAudioSiloBookDto(
      dto,
      coverResolver: _coverResolver,
      baseUrlProvider: _baseUrlProvider,
      authHeadersProvider: _authHeadersProvider,
    );
  }

  Future<AudioSiloBookDto> _loadBook(String itemId, {required bool forceRefresh, Future<void>? cancelled}) {
    final ref = requireAudioSiloRef(itemId);
    return _client.requestObject<AudioSiloBookDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/item',
      method: 'GET',
      fromJson: AudioSiloBookDto.fromJson,
      queryParameters: <String, dynamic>{'path': ref.relPath},
      cacheBucket: CacheBucket.itemDetails,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      extra: forceRefresh ? const {'skipCacheOnError': true} : null,
      noCache: forceRefresh,
    );
  }

  @override
  Future<Map<BookField, String>> bookFields(String id) async {
    final book = await _loadBook(id, forceRefresh: true);
    return Map.unmodifiable({
      BookField.title: book.title ?? '',
      BookField.subtitle: book.subtitle ?? '',
      BookField.description: book.description ?? '',
      BookField.language: book.language ?? '',
    });
  }

  @override
  Future<void> patchBook(String id, Map<BookField, String> changes) async {
    if (changes.isEmpty) {
      return;
    }
    const keys = {
      BookField.title: 'title',
      BookField.subtitle: 'subtitle',
      BookField.description: 'description',
      BookField.language: 'language',
    };
    final values = <String, String>{};
    for (final entry in changes.entries) {
      final field = keys[entry.key];
      if (field == null) {
        throw const BackendValidationException('Unsupported book field');
      }
      values[field] = entry.value.trim();
    }
    await _admin.editBook(itemId: id, set: values);
    clearCache();
  }

  Future<AudioSiloChaptersResponseDto> fetchChapters(AudioSiloItemRef ref) {
    return _client.requestObject<AudioSiloChaptersResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/chapters',
      method: 'GET',
      fromJson: AudioSiloChaptersResponseDto.fromJson,
      queryParameters: <String, dynamic>{'path': ref.relPath},
      cacheBucket: CacheBucket.itemDetails,
    );
  }

  @override
  Future<LibrarySearchResult> search({required String libraryId, required String query, int limit = 25}) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      return const LibrarySearchResult();
    }

    final dto = await _client.requestObject<AudioSiloBooksResponseDto>(
      '/api/v1/search',
      method: 'GET',
      fromJson: AudioSiloBooksResponseDto.fromJson,
      queryParameters: <String, dynamic>{'q': trimmedQuery, 'limit': limit.clamp(1, 200)},
      noCache: true,
    );

    final items = dto.books
        .map(
          (book) => mapAudioSiloBookDto(
            book,
            coverResolver: _coverResolver,
            baseUrlProvider: _baseUrlProvider,
            authHeadersProvider: _authHeadersProvider,
          ),
        )
        .toList(growable: false);

    return LibrarySearchResult(items: items);
  }
}
