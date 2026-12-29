// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LibraryFacetValue _$LibraryFacetValueFromJson(Map<String, dynamic> json) => _LibraryFacetValue(
  facet: $enumDecode(_$LibraryFacetEnumMap, json['facet']),
  key: json['key'] as String,
  name: json['name'] as String,
  missing: json['missing'] as bool? ?? false,
  bookCount: (json['bookCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$LibraryFacetValueToJson(_LibraryFacetValue instance) => <String, dynamic>{
  'facet': _$LibraryFacetEnumMap[instance.facet]!,
  'key': instance.key,
  'name': instance.name,
  'missing': instance.missing,
  'bookCount': instance.bookCount,
};

const _$LibraryFacetEnumMap = {
  LibraryFacet.shelves: 'shelves',
  LibraryFacet.authors: 'authors',
  LibraryFacet.narrators: 'narrators',
  LibraryFacet.translators: 'translators',
  LibraryFacet.series: 'series',
  LibraryFacet.tags: 'tags',
  LibraryFacet.collections: 'collections',
  LibraryFacet.statuses: 'statuses',
  LibraryFacet.publicationYears: 'publicationYears',
  LibraryFacet.ratings: 'ratings',
  LibraryFacet.formats: 'formats',
  LibraryFacet.identifiers: 'identifiers',
  LibraryFacet.alignmentGrades: 'alignmentGrades',
};

GenreLibraryFilter _$GenreLibraryFilterFromJson(Map<String, dynamic> json) =>
    GenreLibraryFilter(json['genre'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$GenreLibraryFilterToJson(GenreLibraryFilter instance) => <String, dynamic>{
  'genre': instance.genre,
  'type': instance.$type,
};

TagLibraryFilter _$TagLibraryFilterFromJson(Map<String, dynamic> json) =>
    TagLibraryFilter(json['tag'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$TagLibraryFilterToJson(TagLibraryFilter instance) => <String, dynamic>{
  'tag': instance.tag,
  'type': instance.$type,
};

CreatorLibraryFilter _$CreatorLibraryFilterFromJson(Map<String, dynamic> json) =>
    CreatorLibraryFilter(json['creatorIdOrName'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$CreatorLibraryFilterToJson(CreatorLibraryFilter instance) => <String, dynamic>{
  'creatorIdOrName': instance.creatorIdOrName,
  'type': instance.$type,
};

SeriesLibraryFilter _$SeriesLibraryFilterFromJson(Map<String, dynamic> json) =>
    SeriesLibraryFilter(json['seriesIdOrName'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$SeriesLibraryFilterToJson(SeriesLibraryFilter instance) => <String, dynamic>{
  'seriesIdOrName': instance.seriesIdOrName,
  'type': instance.$type,
};

NarratorLibraryFilter _$NarratorLibraryFilterFromJson(Map<String, dynamic> json) =>
    NarratorLibraryFilter(json['narrator'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$NarratorLibraryFilterToJson(NarratorLibraryFilter instance) => <String, dynamic>{
  'narrator': instance.narrator,
  'type': instance.$type,
};

LanguageLibraryFilter _$LanguageLibraryFilterFromJson(Map<String, dynamic> json) =>
    LanguageLibraryFilter(json['language'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$LanguageLibraryFilterToJson(LanguageLibraryFilter instance) => <String, dynamic>{
  'language': instance.language,
  'type': instance.$type,
};

ProgressLibraryFilter _$ProgressLibraryFilterFromJson(Map<String, dynamic> json) =>
    ProgressLibraryFilter($enumDecode(_$ProgressFilterValueEnumMap, json['progress']), $type: json['type'] as String?);

Map<String, dynamic> _$ProgressLibraryFilterToJson(ProgressLibraryFilter instance) => <String, dynamic>{
  'progress': _$ProgressFilterValueEnumMap[instance.progress]!,
  'type': instance.$type,
};

const _$ProgressFilterValueEnumMap = {
  ProgressFilterValue.finished: 'finished',
  ProgressFilterValue.notStarted: 'notStarted',
  ProgressFilterValue.notFinished: 'notFinished',
  ProgressFilterValue.inProgress: 'inProgress',
};

MissingLibraryFilter _$MissingLibraryFilterFromJson(Map<String, dynamic> json) =>
    MissingLibraryFilter($enumDecode(_$LibraryMissingFieldEnumMap, json['field']), $type: json['type'] as String?);

Map<String, dynamic> _$MissingLibraryFilterToJson(MissingLibraryFilter instance) => <String, dynamic>{
  'field': _$LibraryMissingFieldEnumMap[instance.field]!,
  'type': instance.$type,
};

const _$LibraryMissingFieldEnumMap = {
  LibraryMissingField.asin: 'asin',
  LibraryMissingField.isbn: 'isbn',
  LibraryMissingField.subtitle: 'subtitle',
  LibraryMissingField.authors: 'authors',
  LibraryMissingField.publishedYear: 'publishedYear',
  LibraryMissingField.series: 'series',
  LibraryMissingField.description: 'description',
  LibraryMissingField.genres: 'genres',
  LibraryMissingField.tags: 'tags',
  LibraryMissingField.narrators: 'narrators',
  LibraryMissingField.publisher: 'publisher',
  LibraryMissingField.language: 'language',
};

TracksLibraryFilter _$TracksLibraryFilterFromJson(Map<String, dynamic> json) =>
    TracksLibraryFilter($enumDecode(_$LibraryTracksModeEnumMap, json['mode']), $type: json['type'] as String?);

Map<String, dynamic> _$TracksLibraryFilterToJson(TracksLibraryFilter instance) => <String, dynamic>{
  'mode': _$LibraryTracksModeEnumMap[instance.mode]!,
  'type': instance.$type,
};

const _$LibraryTracksModeEnumMap = {LibraryTracksMode.single: 'single', LibraryTracksMode.multi: 'multi'};

FeedOpenLibraryFilter _$FeedOpenLibraryFilterFromJson(Map<String, dynamic> json) =>
    FeedOpenLibraryFilter($type: json['type'] as String?);

Map<String, dynamic> _$FeedOpenLibraryFilterToJson(FeedOpenLibraryFilter instance) => <String, dynamic>{
  'type': instance.$type,
};

IssuesLibraryFilter _$IssuesLibraryFilterFromJson(Map<String, dynamic> json) =>
    IssuesLibraryFilter($type: json['type'] as String?);

Map<String, dynamic> _$IssuesLibraryFilterToJson(IssuesLibraryFilter instance) => <String, dynamic>{
  'type': instance.$type,
};

RawFallbackLibraryFilter _$RawFallbackLibraryFilterFromJson(Map<String, dynamic> json) =>
    RawFallbackLibraryFilter(json['rawExpression'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$RawFallbackLibraryFilterToJson(RawFallbackLibraryFilter instance) => <String, dynamic>{
  'rawExpression': instance.rawExpression,
  'type': instance.$type,
};

_LibraryItemsQuery _$LibraryItemsQueryFromJson(Map<String, dynamic> json) => _LibraryItemsQuery(
  libraryId: json['libraryId'] as String,
  page: (json['page'] as num?)?.toInt() ?? 0,
  limit: (json['limit'] as num?)?.toInt() ?? 50,
  cursor: json['cursor'] as String?,
  sort: $enumDecodeNullable(_$LibrarySortFieldEnumMap, json['sort']),
  descending: json['descending'] as bool? ?? false,
  filter: json['filter'] == null ? null : LibraryFilter.fromJson(json['filter'] as Map<String, dynamic>),
  rules: json['rules'] == null ? null : ShelfRuleNode.fromJson(json['rules'] as Map<String, dynamic>),
  facets:
      (json['facets'] as List<dynamic>?)?.map((e) => LibraryFacetValue.fromJson(e as Map<String, dynamic>)).toList() ??
      const <LibraryFacetValue>[],
  collapseSeries: json['collapseSeries'] as bool? ?? false,
  searchQuery: json['searchQuery'] as String?,
);

Map<String, dynamic> _$LibraryItemsQueryToJson(_LibraryItemsQuery instance) => <String, dynamic>{
  'libraryId': instance.libraryId,
  'page': instance.page,
  'limit': instance.limit,
  'cursor': instance.cursor,
  'sort': _$LibrarySortFieldEnumMap[instance.sort],
  'descending': instance.descending,
  'filter': instance.filter,
  'rules': instance.rules,
  'facets': instance.facets,
  'collapseSeries': instance.collapseSeries,
  'searchQuery': instance.searchQuery,
};

const _$LibrarySortFieldEnumMap = {
  LibrarySortField.title: 'title',
  LibrarySortField.author: 'author',
  LibrarySortField.authorFirstLast: 'authorFirstLast',
  LibrarySortField.authorLastFirst: 'authorLastFirst',
  LibrarySortField.publishedYear: 'publishedYear',
  LibrarySortField.addedAt: 'addedAt',
  LibrarySortField.size: 'size',
  LibrarySortField.duration: 'duration',
  LibrarySortField.tracks: 'tracks',
  LibrarySortField.birthtime: 'birthtime',
  LibrarySortField.modified: 'modified',
  LibrarySortField.progressUpdated: 'progressUpdated',
  LibrarySortField.progressStarted: 'progressStarted',
  LibrarySortField.progressFinished: 'progressFinished',
  LibrarySortField.random: 'random',
  LibrarySortField.sequence: 'sequence',
  LibrarySortField.recent: 'recent',
};

_CatalogEntitySummary _$CatalogEntitySummaryFromJson(Map<String, dynamic> json) => _CatalogEntitySummary(
  id: json['id'] as String,
  name: json['name'] as String,
  kind: $enumDecodeNullable(_$CatalogEntityKindEnumMap, json['kind']) ?? CatalogEntityKind.author,
  description: json['description'] as String?,
  itemCount: (json['itemCount'] as num?)?.toInt(),
  totalDurationSeconds: (json['totalDurationSeconds'] as num?)?.toDouble(),
  finishedItemCount: (json['finishedItemCount'] as num?)?.toInt(),
  listenedDurationSeconds: (json['listenedDurationSeconds'] as num?)?.toDouble(),
  addedAtEpochMs: (json['addedAtEpochMs'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
  image: json['image'] == null ? null : CoverAsset.fromJson(json['image'] as Map<String, dynamic>),
  previewCovers:
      (json['previewCovers'] as List<dynamic>?)?.map((e) => CoverAsset.fromJson(e as Map<String, dynamic>)).toList() ??
      const <CoverAsset>[],
  previewItemIds: (json['previewItemIds'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
);

Map<String, dynamic> _$CatalogEntitySummaryToJson(_CatalogEntitySummary instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'kind': _$CatalogEntityKindEnumMap[instance.kind]!,
  'description': instance.description,
  'itemCount': instance.itemCount,
  'totalDurationSeconds': instance.totalDurationSeconds,
  'finishedItemCount': instance.finishedItemCount,
  'listenedDurationSeconds': instance.listenedDurationSeconds,
  'addedAtEpochMs': instance.addedAtEpochMs,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
  'image': instance.image,
  'previewCovers': instance.previewCovers,
  'previewItemIds': instance.previewItemIds,
};

const _$CatalogEntityKindEnumMap = {
  CatalogEntityKind.author: 'author',
  CatalogEntityKind.narrator: 'narrator',
  CatalogEntityKind.series: 'series',
  CatalogEntityKind.artist: 'artist',
  CatalogEntityKind.album: 'album',
  CatalogEntityKind.collection: 'collection',
  CatalogEntityKind.playlist: 'playlist',
  CatalogEntityKind.genre: 'genre',
  CatalogEntityKind.tag: 'tag',
  CatalogEntityKind.movie: 'movie',
  CatalogEntityKind.show: 'show',
};

_LibraryFilterMetadata _$LibraryFilterMetadataFromJson(Map<String, dynamic> json) => _LibraryFilterMetadata(
  authors:
      (json['authors'] as List<dynamic>?)
          ?.map((e) => CatalogEntitySummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogEntitySummary>[],
  series:
      (json['series'] as List<dynamic>?)
          ?.map((e) => CatalogEntitySummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogEntitySummary>[],
  genres: (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  narrators: (json['narrators'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  languages: (json['languages'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  publishers: (json['publishers'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  publishedDecades: (json['publishedDecades'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  bookCount: (json['bookCount'] as num?)?.toInt() ?? 0,
  authorCount: (json['authorCount'] as num?)?.toInt() ?? 0,
  seriesCount: (json['seriesCount'] as num?)?.toInt() ?? 0,
  podcastCount: (json['podcastCount'] as num?)?.toInt() ?? 0,
  numIssues: (json['numIssues'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$LibraryFilterMetadataToJson(_LibraryFilterMetadata instance) => <String, dynamic>{
  'authors': instance.authors,
  'series': instance.series,
  'genres': instance.genres,
  'tags': instance.tags,
  'narrators': instance.narrators,
  'languages': instance.languages,
  'publishers': instance.publishers,
  'publishedDecades': instance.publishedDecades,
  'bookCount': instance.bookCount,
  'authorCount': instance.authorCount,
  'seriesCount': instance.seriesCount,
  'podcastCount': instance.podcastCount,
  'numIssues': instance.numIssues,
};

_LibrarySearchResult _$LibrarySearchResultFromJson(Map<String, dynamic> json) => _LibrarySearchResult(
  items:
      (json['items'] as List<dynamic>?)?.map((e) => MediaItem.fromJson(e as Map<String, dynamic>)).toList() ??
      const <MediaItem>[],
  authors:
      (json['authors'] as List<dynamic>?)
          ?.map((e) => CatalogEntitySummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogEntitySummary>[],
  series:
      (json['series'] as List<dynamic>?)
          ?.map((e) => CatalogEntitySummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogEntitySummary>[],
  narrators:
      (json['narrators'] as List<dynamic>?)
          ?.map((e) => CatalogEntitySummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogEntitySummary>[],
  entities:
      (json['entities'] as List<dynamic>?)
          ?.map((e) => CatalogEntitySummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogEntitySummary>[],
  episodes:
      (json['episodes'] as List<dynamic>?)
          ?.map((e) => PodcastEpisodeItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PodcastEpisodeItem>[],
);

Map<String, dynamic> _$LibrarySearchResultToJson(_LibrarySearchResult instance) => <String, dynamic>{
  'items': instance.items,
  'authors': instance.authors,
  'series': instance.series,
  'narrators': instance.narrators,
  'entities': instance.entities,
  'episodes': instance.episodes,
};
