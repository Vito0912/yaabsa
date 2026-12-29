import 'package:backend_core/src/models/cover_asset.dart';
import 'package:backend_core/src/models/media_item.dart';
import 'package:backend_core/src/models/server_admin_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'query_models.freezed.dart';
part 'query_models.g.dart';

enum LibrarySortField {
  title,
  author,
  authorFirstLast,
  authorLastFirst,
  publishedYear,
  addedAt,
  size,
  duration,
  tracks,
  birthtime,
  modified,
  progressUpdated,
  progressStarted,
  progressFinished,
  random,
  sequence,
  recent,
}

enum AuthorSortField { nameFirstLast, nameLastFirst, itemCount, addedAt, updatedAt }

enum SeriesSortField { name, itemCount, totalDuration, addedAt }

enum LibraryFilterGroup { genres, tags, series, authors, progress, narrators, missing, languages, tracks }

enum LibraryFacet {
  shelves,
  authors,
  narrators,
  translators,
  series,
  tags,
  collections,
  statuses,
  publicationYears,
  ratings,
  formats,
  identifiers,
  alignmentGrades,
}

@freezed
abstract class LibraryFacetValue with _$LibraryFacetValue {
  const factory LibraryFacetValue({
    required LibraryFacet facet,
    required String key,
    required String name,
    @Default(false) bool missing,
    @Default(0) int bookCount,
  }) = _LibraryFacetValue;

  factory LibraryFacetValue.fromJson(Map<String, dynamic> json) => _$LibraryFacetValueFromJson(json);
}

enum LibraryMissingField {
  asin,
  isbn,
  subtitle,
  authors,
  publishedYear,
  series,
  description,
  genres,
  tags,
  narrators,
  publisher,
  language,
}

enum LibraryTracksMode { single, multi }

enum ProgressFilterValue { finished, notStarted, notFinished, inProgress }

@Freezed(unionKey: 'type')
sealed class LibraryFilter with _$LibraryFilter {
  const factory LibraryFilter.byGenre(String genre) = GenreLibraryFilter;
  const factory LibraryFilter.byTag(String tag) = TagLibraryFilter;
  const factory LibraryFilter.byCreator(String creatorIdOrName) = CreatorLibraryFilter;
  const factory LibraryFilter.bySeries(String seriesIdOrName) = SeriesLibraryFilter;
  const factory LibraryFilter.byNarrator(String narrator) = NarratorLibraryFilter;
  const factory LibraryFilter.byLanguage(String language) = LanguageLibraryFilter;
  const factory LibraryFilter.byProgress(ProgressFilterValue progress) = ProgressLibraryFilter;
  const factory LibraryFilter.byMissing(LibraryMissingField field) = MissingLibraryFilter;
  const factory LibraryFilter.byTracks(LibraryTracksMode mode) = TracksLibraryFilter;
  const factory LibraryFilter.feedOpen() = FeedOpenLibraryFilter;
  const factory LibraryFilter.issues() = IssuesLibraryFilter;
  const factory LibraryFilter.rawFallback(String rawExpression) = RawFallbackLibraryFilter;

  factory LibraryFilter.fromJson(Map<String, dynamic> json) => _$LibraryFilterFromJson(json);
}

enum CatalogEntityKind { author, narrator, series, artist, album, collection, playlist, genre, tag, movie, show }

@freezed
abstract class LibraryItemsQuery with _$LibraryItemsQuery {
  const factory LibraryItemsQuery({
    required String libraryId,
    @Default(0) int page,
    @Default(50) int limit,
    String? cursor,
    LibrarySortField? sort,
    @Default(false) bool descending,
    LibraryFilter? filter,
    ShelfRuleNode? rules,
    @Default(<LibraryFacetValue>[]) List<LibraryFacetValue> facets,
    @Default(false) bool collapseSeries,
    String? searchQuery,
  }) = _LibraryItemsQuery;

  factory LibraryItemsQuery.fromJson(Map<String, dynamic> json) => _$LibraryItemsQueryFromJson(json);
}

@freezed
abstract class CatalogEntitySummary with _$CatalogEntitySummary {
  const factory CatalogEntitySummary({
    required String id,
    required String name,
    @Default(CatalogEntityKind.author) CatalogEntityKind kind,
    String? description,
    int? itemCount,
    double? totalDurationSeconds,
    int? finishedItemCount,
    double? listenedDurationSeconds,
    int? addedAtEpochMs,
    int? updatedAtEpochMs,
    CoverAsset? image,
    @Default(<CoverAsset>[]) List<CoverAsset> previewCovers,
    @Default(<String>[]) List<String> previewItemIds,
  }) = _CatalogEntitySummary;

  factory CatalogEntitySummary.fromJson(Map<String, dynamic> json) => _$CatalogEntitySummaryFromJson(json);
}

@freezed
abstract class LibraryFilterMetadata with _$LibraryFilterMetadata {
  const factory LibraryFilterMetadata({
    @Default(<CatalogEntitySummary>[]) List<CatalogEntitySummary> authors,
    @Default(<CatalogEntitySummary>[]) List<CatalogEntitySummary> series,
    @Default(<String>[]) List<String> genres,
    @Default(<String>[]) List<String> tags,
    @Default(<String>[]) List<String> narrators,
    @Default(<String>[]) List<String> languages,
    @Default(<String>[]) List<String> publishers,
    @Default(<String>[]) List<String> publishedDecades,
    @Default(0) int bookCount,
    @Default(0) int authorCount,
    @Default(0) int seriesCount,
    @Default(0) int podcastCount,
    @Default(0) int numIssues,
  }) = _LibraryFilterMetadata;

  factory LibraryFilterMetadata.fromJson(Map<String, dynamic> json) => _$LibraryFilterMetadataFromJson(json);
}

@freezed
abstract class LibrarySearchResult with _$LibrarySearchResult {
  const factory LibrarySearchResult({
    @Default(<MediaItem>[]) List<MediaItem> items,
    @Default(<CatalogEntitySummary>[]) List<CatalogEntitySummary> authors,
    @Default(<CatalogEntitySummary>[]) List<CatalogEntitySummary> series,
    @Default(<CatalogEntitySummary>[]) List<CatalogEntitySummary> narrators,
    @Default(<CatalogEntitySummary>[]) List<CatalogEntitySummary> entities,
    @Default(<PodcastEpisodeItem>[]) List<PodcastEpisodeItem> episodes,
  }) = _LibrarySearchResult;

  factory LibrarySearchResult.fromJson(Map<String, dynamic> json) => _$LibrarySearchResultFromJson(json);
}
