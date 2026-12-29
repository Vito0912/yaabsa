import 'package:backend_audiosilo/src/audiosilo_library_service.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_catalog_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_people_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

CoverAsset? buildAudioSiloPortraitCoverAsset({
  required String? personId,
  required AudioSiloPortraitVariantsDto? portraits,
  required String baseUrl,
  required Map<String, String> headers,
  int size = 320,
}) {
  final trimmedId = personId?.trim();
  if (trimmedId == null || trimmedId.isEmpty || portraits == null) {
    return null;
  }

  String? style;
  String? version;
  if (portraits.painted != null) {
    style = 'painted';
    version = portraits.painted;
  } else if (portraits.flat != null) {
    style = 'flat';
    version = portraits.flat;
  } else if (portraits.engraved != null) {
    style = 'engraved';
    version = portraits.engraved;
  }

  if (style == null || version == null) {
    return null;
  }

  final uri = Uri.parse(joinUrlPath(baseUrl, '/api/v1/meta/portrait'))
      .replace(queryParameters: <String, String>{'person': trimmedId, 'style': style, 'size': '$size', 'v': version});

  return CoverAsset(
    uri: uri.toString(),
    headers: headers,
    resizeStrategy: CoverResizeStrategy.none,
    cacheKey: 'audiosilo:portrait:$trimmedId:$style:$size:$version',
  );
}

class AudioSiloCatalogEntitiesService implements BackendCatalogEntitiesService {
  AudioSiloCatalogEntitiesService({
    required this._client,
    required this._libraries,
    required this._coverResolver,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
    this._serverCapabilitiesProvider,
  });

  final BackendDioClient _client;
  final AudioSiloLibraryService _libraries;
  final AudioSiloCoverResolver _coverResolver;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;
  Map<String, AudioSiloPersonPortraitDto>? _portraitIndex;

  @override
  Future<PagedResult<CatalogEntitySummary>> listAuthors(
    String libraryId, {
    int page = 0,
    int limit = 50,
    AuthorSortField? sort,
    bool descending = false,
    bool forceRefresh = false,
  }) async {
    final dtoFuture = _client.requestObject<AudioSiloAuthorsResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/authors',
      method: 'GET',
      fromJson: AudioSiloAuthorsResponseDto.fromJson,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );
    final portraitIndexFuture = _loadPortraitIndex(forceRefresh: forceRefresh);

    final dto = await dtoFuture;
    final portraitIndex = await portraitIndexFuture;

    final all = dto.authors
        .where((author) => author.name != null && author.name!.trim().isNotEmpty)
        .map(
          (author) => CatalogEntitySummary(
            id: author.name!,
            name: author.name!,
            itemCount: author.books,
            totalDurationSeconds: author.duration,
          ),
        )
        .toList();

    _sortAuthors(all, sort: sort, descending: descending);

    final paged = PagedResult<CatalogEntitySummary>.fromSlice(all, page: page, limit: limit);
    if (portraitIndex.isEmpty) {
      return paged;
    }

    final enriched = paged.items
        .map(
          (author) => author.copyWith(
            image: _resolvePortraitCover(portraitIndex, role: 'author', name: author.name),
          ),
        )
        .toList(growable: false);

    return PagedResult<CatalogEntitySummary>(
      items: enriched,
      totalCount: paged.totalCount,
      page: paged.page,
      hasMore: paged.hasMore,
    );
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
    final dto = await _client.requestObject<AudioSiloSeriesResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/series',
      method: 'GET',
      fromJson: AudioSiloSeriesResponseDto.fromJson,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );

    final all = dto.series
        .where((series) => series.name != null && series.name!.trim().isNotEmpty)
        .map(
          (series) => CatalogEntitySummary(
            id: series.name!,
            name: series.name!,
            kind: CatalogEntityKind.series,
            description: series.author,
            itemCount: series.books,
            totalDurationSeconds: series.duration,
          ),
        )
        .toList();

    _sortSeries(all, sort: sort, descending: descending);

    final paged = PagedResult<CatalogEntitySummary>.fromSlice(all, page: page, limit: limit);
    final enriched = await _attachSeriesPreviews(libraryId, paged.items, forceRefresh: forceRefresh);

    return PagedResult<CatalogEntitySummary>(
      items: enriched,
      totalCount: paged.totalCount,
      page: paged.page,
      hasMore: paged.hasMore,
    );
  }

  @override
  Future<CatalogEntitySummary?> getSeriesById(String libraryId, String seriesId, {bool forceRefresh = false}) async {
    final dto = await _client.requestObject<AudioSiloSeriesResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/series',
      method: 'GET',
      fromJson: AudioSiloSeriesResponseDto.fromJson,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );

    final needle = seriesId.trim().toLowerCase();
    for (final series in dto.series) {
      final name = series.name;
      if (name == null || name.trim().isEmpty) {
        continue;
      }

      if (name.trim().toLowerCase() == needle) {
        return CatalogEntitySummary(
          id: name,
          name: name,
          kind: CatalogEntityKind.series,
          description: series.author,
          itemCount: series.books,
          totalDurationSeconds: series.duration,
        );
      }
    }

    return null;
  }

  @override
  Future<List<CatalogEntitySummary>> listNarrators(String libraryId, {bool forceRefresh = false}) async {
    final dtoFuture = _client.requestObject<AudioSiloNarratorsResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/narrators',
      method: 'GET',
      fromJson: AudioSiloNarratorsResponseDto.fromJson,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );
    final portraitIndexFuture = _loadPortraitIndex(forceRefresh: forceRefresh);

    final dto = await dtoFuture;
    final portraitIndex = await portraitIndexFuture;

    return dto.narrators
        .where((narrator) => narrator.name != null && narrator.name!.trim().isNotEmpty)
        .map(
          (narrator) => CatalogEntitySummary(
            id: narrator.name!,
            name: narrator.name!,
            kind: CatalogEntityKind.narrator,
            itemCount: narrator.books,
            totalDurationSeconds: narrator.duration,
            image: _resolvePortraitCover(portraitIndex, role: 'narrator', name: narrator.name!),
          ),
        )
        .toList(growable: false);
  }

  Future<Map<String, AudioSiloPersonPortraitDto>> _loadPortraitIndex({required bool forceRefresh}) async {
    if (_serverCapabilitiesProvider?.call()?.personPortraits != true) {
      return const <String, AudioSiloPersonPortraitDto>{};
    }

    if (!forceRefresh && _portraitIndex != null) {
      return _portraitIndex!;
    }

    try {
      final response = await _client.requestObject<AudioSiloPeoplePortraitsResponseDto>(
        '/api/v1/people/portraits',
        method: 'GET',
        fromJson: AudioSiloPeoplePortraitsResponseDto.fromJson,
        cacheBucket: CacheBucket.libraryItems,
        noCache: forceRefresh,
      );

      final index = <String, AudioSiloPersonPortraitDto>{};
      for (final person in response.people) {
        final name = person.name?.trim().toLowerCase();
        final role = person.role?.trim().toLowerCase();
        final personId = person.personId;
        if (name == null || name.isEmpty || role == null || role.isEmpty || personId == null) {
          continue;
        }

        index['$role:$name'] = person;
      }

      _portraitIndex = index;
      return index;
    } catch (_) {
      return _portraitIndex ?? const <String, AudioSiloPersonPortraitDto>{};
    }
  }

  CoverAsset? _resolvePortraitCover(
    Map<String, AudioSiloPersonPortraitDto> index, {
    required String role,
    required String name,
  }) {
    final entry = index['${role.toLowerCase()}:${name.trim().toLowerCase()}'];
    if (entry == null) {
      return null;
    }

    return buildAudioSiloPortraitCoverAsset(
      personId: entry.personId,
      portraits: entry.portraits,
      baseUrl: _baseUrlProvider(),
      headers: _authHeadersProvider(),
    );
  }

  @override
  Future<LibraryFilterMetadata> fetchFilterData(String libraryId, {bool forceRefresh = false}) async {
    final authorsFuture = _client.requestObject<AudioSiloAuthorsResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/authors',
      method: 'GET',
      fromJson: AudioSiloAuthorsResponseDto.fromJson,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );
    final seriesFuture = _client.requestObject<AudioSiloSeriesResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/series',
      method: 'GET',
      fromJson: AudioSiloSeriesResponseDto.fromJson,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );
    final narratorsFuture = listNarrators(libraryId, forceRefresh: forceRefresh);
    final cachedItems = forceRefresh ? null : _libraries.cachedLibraryItems(libraryId);
    final sampleBooksFuture = cachedItems != null
        ? null
        : _client.requestObject<AudioSiloBooksResponseDto>(
            '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/books',
            method: 'GET',
            fromJson: AudioSiloBooksResponseDto.fromJson,
            queryParameters: const <String, dynamic>{'limit': 200, 'sort': 'recent'},
            cacheBucket: CacheBucket.libraryItems,
            noCache: forceRefresh,
          );

    final authorsDto = await authorsFuture;
    final seriesDto = await seriesFuture;
    final narrators = await narratorsFuture;
    final sampleBooksDto = sampleBooksFuture == null ? null : await sampleBooksFuture;

    final genres = <String>{};
    final tags = <String>{};
    final languages = <String>{};
    final publishers = <String>{};
    final decades = <String>{};

    void recordMetadata({
      required Iterable<String> itemGenres,
      required Iterable<String> itemTags,
      required String? itemLanguage,
      required String? itemPublisher,
      required String? itemPublishedYear,
    }) {
      for (final genre in itemGenres) {
        final trimmed = genre.trim();
        if (trimmed.isNotEmpty) {
          genres.add(trimmed);
        }
      }
      for (final tag in itemTags) {
        final trimmed = tag.trim();
        if (trimmed.isNotEmpty) {
          tags.add(trimmed);
        }
      }
      final language = itemLanguage?.trim();
      if (language != null && language.isNotEmpty) {
        languages.add(language);
      }
      final publisher = itemPublisher?.trim();
      if (publisher != null && publisher.isNotEmpty) {
        publishers.add(publisher);
      }
      final yearMatch = RegExp(r'\b(\d{4})\b').firstMatch(itemPublishedYear ?? '');
      if (yearMatch != null) {
        final year = int.tryParse(yearMatch.group(1)!);
        if (year != null && year > 0) {
          decades.add('${(year ~/ 10) * 10}s');
        }
      }
    }

    if (cachedItems != null) {
      for (final item in cachedItems) {
        recordMetadata(
          itemGenres: item.genres,
          itemTags: item.tags,
          itemLanguage: item.language,
          itemPublisher: item.publisher,
          itemPublishedYear: item.publishedYear,
        );
      }
    } else if (sampleBooksDto != null) {
      for (final book in sampleBooksDto.books) {
        recordMetadata(
          itemGenres: book.genres,
          itemTags: book.tags,
          itemLanguage: book.language,
          itemPublisher: book.publisher,
          itemPublishedYear: book.published,
        );
      }
    }

    final sortedGenres = genres.toList()..sort();
    final sortedTags = tags.toList()..sort();
    final sortedLanguages = languages.toList()..sort();
    final sortedPublishers = publishers.toList()..sort();
    final sortedDecades = decades.toList()..sort();

    final authors = authorsDto.authors
        .where((author) => author.name != null && author.name!.trim().isNotEmpty)
        .map(
          (author) => CatalogEntitySummary(
            id: author.name!,
            name: author.name!,
            itemCount: author.books,
            totalDurationSeconds: author.duration,
          ),
        )
        .toList(growable: false);

    final series = seriesDto.series
        .where((entry) => entry.name != null && entry.name!.trim().isNotEmpty)
        .map(
          (entry) => CatalogEntitySummary(
            id: entry.name!,
            name: entry.name!,
            kind: CatalogEntityKind.series,
            description: entry.author,
            itemCount: entry.books,
            totalDurationSeconds: entry.duration,
          ),
        )
        .toList(growable: false);

    return LibraryFilterMetadata(
      authors: authors,
      series: series,
      genres: sortedGenres,
      tags: sortedTags,
      narrators: narrators.map((narrator) => narrator.name).toList(growable: false),
      languages: sortedLanguages,
      publishers: sortedPublishers,
      publishedDecades: sortedDecades,
      authorCount: authors.length,
      seriesCount: series.length,
      bookCount: authorsDto.totalBooks ?? (cachedItems?.length ?? sampleBooksDto?.books.length ?? 0),
    );
  }

  Future<List<CatalogEntitySummary>> _attachSeriesPreviews(
    String libraryId,
    List<CatalogEntitySummary> items, {
    required bool forceRefresh,
  }) async {
    if (items.isEmpty || _serverCapabilitiesProvider?.call()?.seriesBooks == false) {
      return items;
    }

    final names = items.map((item) => item.name).toList(growable: false);
    final previewMap = <String, ({List<CoverAsset> covers, List<String> itemIds})>{};

    const batchSize = 50;
    for (var start = 0; start < names.length; start += batchSize) {
      final end = (start + batchSize).clamp(0, names.length);
      final batch = names.sublist(start, end);

      try {
        final response = await _client.requestObject<AudioSiloSeriesBooksResponseDto>(
          '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/series/books',
          method: 'GET',
          fromJson: AudioSiloSeriesBooksResponseDto.fromJson,
          queryParameters: <String, dynamic>{'name': batch, 'limit': 4},
          cacheBucket: CacheBucket.libraryItems,
          noCache: forceRefresh,
        );

        for (final page in response.series) {
          final seriesName = page.name;
          if (seriesName == null || seriesName.isEmpty) {
            continue;
          }

          final covers = <CoverAsset>[];
          final itemIds = <String>[];
          for (final book in page.books) {
            final mapped = mapAudioSiloBookDto(
              book,
              coverResolver: _coverResolver,
              baseUrlProvider: _baseUrlProvider,
              authHeadersProvider: _authHeadersProvider,
            );
            itemIds.add(mapped.id);

            final cover = mapped.cover;
            if (cover != null) {
              covers.add(cover);
            }
          }

          previewMap[seriesName] = (covers: covers, itemIds: itemIds);
        }
      } catch (_) {}
    }

    if (previewMap.isEmpty) {
      return items;
    }

    return items
        .map((item) {
          final preview = previewMap[item.name];
          if (preview == null) {
            return item;
          }

          return item.copyWith(previewCovers: preview.covers, previewItemIds: preview.itemIds);
        })
        .toList(growable: false);
  }

  void _sortAuthors(List<CatalogEntitySummary> items, {required AuthorSortField? sort, required bool descending}) {
    if (sort == null) {
      return;
    }

    items.sort((a, b) {
      final comparison = switch (sort) {
        AuthorSortField.itemCount => (a.itemCount ?? 0).compareTo(b.itemCount ?? 0),
        AuthorSortField.nameLastFirst ||
        AuthorSortField.nameFirstLast ||
        AuthorSortField.addedAt ||
        AuthorSortField.updatedAt => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      };
      return descending ? -comparison : comparison;
    });
  }

  void _sortSeries(List<CatalogEntitySummary> items, {required SeriesSortField? sort, required bool descending}) {
    if (sort == null) {
      return;
    }

    items.sort((a, b) {
      final comparison = switch (sort) {
        SeriesSortField.itemCount => (a.itemCount ?? 0).compareTo(b.itemCount ?? 0),
        SeriesSortField.totalDuration => (a.totalDurationSeconds ?? 0).compareTo(b.totalDurationSeconds ?? 0),
        SeriesSortField.name || SeriesSortField.addedAt => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      };
      return descending ? -comparison : comparison;
    });
  }

  @override
  Future<List<MediaItem>> getSeriesItems(String libraryId, String seriesId, {bool forceRefresh = false}) {
    return _loadItems(libraryId, LibraryFilter.bySeries(seriesId), forceRefresh: forceRefresh);
  }

  @override
  Future<List<MediaItem>> getAuthorItems(String libraryId, String authorId, {bool forceRefresh = false}) {
    return _loadItems(libraryId, LibraryFilter.byCreator(authorId), forceRefresh: forceRefresh);
  }

  Future<List<MediaItem>> _loadItems(String libraryId, LibraryFilter filter, {required bool forceRefresh}) async {
    final items = <MediaItem>[];
    final seenCursors = <String>{};
    String? cursor;
    do {
      final result = await _libraries.listItems(
        LibraryItemsQuery(libraryId: libraryId, filter: filter, cursor: cursor, limit: 200),
        forceRefresh: forceRefresh,
      );
      items.addAll(result.items);
      cursor = result.nextCursor;
    } while (cursor != null && seenCursors.add(cursor));

    return List.unmodifiable(items);
  }
}
