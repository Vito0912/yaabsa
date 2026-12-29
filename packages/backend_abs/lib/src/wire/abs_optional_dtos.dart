import 'package:backend_abs/src/wire/abs_media_item_dto.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'abs_optional_dtos.freezed.dart';
part 'abs_optional_dtos.g.dart';

@freezed
abstract class AbsAuthorSummaryDto with _$AbsAuthorSummaryDto {
  const factory AbsAuthorSummaryDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,
    @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,
    @JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic) String? imagePath,
    @JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic) @Default(0) int numBooks,
  }) = _AbsAuthorSummaryDto;

  factory AbsAuthorSummaryDto.fromJson(Map<String, dynamic> json) => _$AbsAuthorSummaryDtoFromJson(json);
}

@freezed
abstract class AbsAuthorsResponseDto with _$AbsAuthorsResponseDto {
  const factory AbsAuthorsResponseDto({
    @Default(<AbsAuthorSummaryDto>[]) List<AbsAuthorSummaryDto> results,
    @JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,
    @JsonKey(name: 'authors') @Default(<AbsAuthorSummaryDto>[]) List<AbsAuthorSummaryDto> authors,
  }) = _AbsAuthorsResponseDto;

  factory AbsAuthorsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsAuthorsResponseDtoFromJson(json);
}

@freezed
abstract class AbsSeriesSummaryDto with _$AbsSeriesSummaryDto {
  const factory AbsSeriesSummaryDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,
    @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,
    @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks,
    @JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic) double? totalDuration,
    @JsonKey(name: 'books') @Default(<AbsLibraryItemDto>[]) List<AbsLibraryItemDto> books,
  }) = _AbsSeriesSummaryDto;

  factory AbsSeriesSummaryDto.fromJson(Map<String, dynamic> json) => _$AbsSeriesSummaryDtoFromJson(json);
}

@freezed
abstract class AbsSeriesResponseDto with _$AbsSeriesResponseDto {
  const factory AbsSeriesResponseDto({
    @JsonKey(name: 'results') @Default(<AbsSeriesSummaryDto>[]) List<AbsSeriesSummaryDto> results,
    @JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic) @Default(0) int total,
    @JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic) @Default(0) int page,
    @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,
  }) = _AbsSeriesResponseDto;

  factory AbsSeriesResponseDto.fromJson(Map<String, dynamic> json) => _$AbsSeriesResponseDtoFromJson(json);
}

@freezed
abstract class AbsRecentEpisodeDto with _$AbsRecentEpisodeDto {
  const factory AbsRecentEpisodeDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
    @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,
    @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) int? publishedAt,
    @JsonKey(name: 'season', fromJson: jsonStringFromDynamic) String? season,
    @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) String? episode,
  }) = _AbsRecentEpisodeDto;

  factory AbsRecentEpisodeDto.fromJson(Map<String, dynamic> json) => _$AbsRecentEpisodeDtoFromJson(json);
}

@freezed
abstract class AbsRecentEpisodesResponseDto with _$AbsRecentEpisodesResponseDto {
  const factory AbsRecentEpisodesResponseDto({
    @JsonKey(name: 'episodes') @Default(<AbsRecentEpisodeDto>[]) List<AbsRecentEpisodeDto> episodes,
  }) = _AbsRecentEpisodesResponseDto;

  factory AbsRecentEpisodesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AbsRecentEpisodesResponseDtoFromJson(json);
}

@freezed
abstract class AbsFilesystemDirDto with _$AbsFilesystemDirDto {
  const factory AbsFilesystemDirDto({
    @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,
    @JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic) String? dirname,
    @JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic) @Default(0) int level,
  }) = _AbsFilesystemDirDto;

  factory AbsFilesystemDirDto.fromJson(Map<String, dynamic> json) => _$AbsFilesystemDirDtoFromJson(json);
}

@freezed
abstract class AbsFilesystemResponseDto with _$AbsFilesystemResponseDto {
  const factory AbsFilesystemResponseDto({
    @JsonKey(name: 'directories') @Default(<AbsFilesystemDirDto>[]) List<AbsFilesystemDirDto> directories,
  }) = _AbsFilesystemResponseDto;

  factory AbsFilesystemResponseDto.fromJson(Map<String, dynamic> json) => _$AbsFilesystemResponseDtoFromJson(json);
}

@freezed
abstract class AbsFilterDataDto with _$AbsFilterDataDto {
  const factory AbsFilterDataDto({
    @Default(<AbsAuthorSummaryDto>[]) List<AbsAuthorSummaryDto> authors,
    @Default(<AbsAuthorSummaryDto>[]) List<AbsAuthorSummaryDto> series,
    @JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic)
    @Default(<String>[])
    List<String> publishedDecades,
    @JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic) @Default(0) int numIssues,
    @JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic) @Default(0) int bookCount,
    @JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic) @Default(0) int podcastCount,
    @JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic) @Default(0) int authorCount,
    @JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic) @Default(0) int seriesCount,
    @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> genres,
    @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> tags,
    @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> narrators,
    @JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> languages,
    @JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> publishers,
  }) = _AbsFilterDataDto;

  factory AbsFilterDataDto.fromJson(Map<String, dynamic> json) => _$AbsFilterDataDtoFromJson(json);
}

@freezed
abstract class AbsLibraryFilterDetailsResponseDto with _$AbsLibraryFilterDetailsResponseDto {
  const factory AbsLibraryFilterDetailsResponseDto({@JsonKey(name: 'filterdata') AbsFilterDataDto? filterData}) =
      _AbsLibraryFilterDetailsResponseDto;

  factory AbsLibraryFilterDetailsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AbsLibraryFilterDetailsResponseDtoFromJson(json);
}

@freezed
abstract class AbsCollectionDto with _$AbsCollectionDto {
  const factory AbsCollectionDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'books') @Default(<AbsLibraryItemDto>[]) List<AbsLibraryItemDto> books,
    @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,
    @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate,
  }) = _AbsCollectionDto;

  factory AbsCollectionDto.fromJson(Map<String, dynamic> json) => _$AbsCollectionDtoFromJson(json);
}

@freezed
abstract class AbsCollectionsResponseDto with _$AbsCollectionsResponseDto {
  const factory AbsCollectionsResponseDto({
    @JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,
    @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,
    @JsonKey(name: 'results') @Default(<AbsCollectionDto>[]) List<AbsCollectionDto> results,
    @JsonKey(name: 'collections') @Default(<AbsCollectionDto>[]) List<AbsCollectionDto> collections,
  }) = _AbsCollectionsResponseDto;

  factory AbsCollectionsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsCollectionsResponseDtoFromJson(json);
}

@freezed
abstract class AbsPlaylistItemDto with _$AbsPlaylistItemDto {
  const factory AbsPlaylistItemDto({
    @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? itemId,
    @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId,
    AbsLibraryItemDto? libraryItem,
    AbsEpisodeDto? episode,
  }) = _AbsPlaylistItemDto;

  factory AbsPlaylistItemDto.fromJson(Map<String, dynamic> json) => _$AbsPlaylistItemDtoFromJson(json);
}

@freezed
abstract class AbsPlaylistDto with _$AbsPlaylistDto {
  const factory AbsPlaylistDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'userId', fromJson: jsonStringFromDynamic) String? userId,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'items') @Default(<AbsPlaylistItemDto>[]) List<AbsPlaylistItemDto> items,
    @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,
    @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate,
  }) = _AbsPlaylistDto;

  factory AbsPlaylistDto.fromJson(Map<String, dynamic> json) => _$AbsPlaylistDtoFromJson(json);
}

@freezed
abstract class AbsPlaylistsResponseDto with _$AbsPlaylistsResponseDto {
  const factory AbsPlaylistsResponseDto({
    @JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,
    @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,
    @JsonKey(name: 'results') @Default(<AbsPlaylistDto>[]) List<AbsPlaylistDto> results,
    @JsonKey(name: 'playlists') @Default(<AbsPlaylistDto>[]) List<AbsPlaylistDto> playlists,
  }) = _AbsPlaylistsResponseDto;

  factory AbsPlaylistsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsPlaylistsResponseDtoFromJson(json);
}

@freezed
abstract class AbsListeningStatsDto with _$AbsListeningStatsDto {
  const factory AbsListeningStatsDto({
    @JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double totalTime,
    @JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double today,
    @JsonKey(name: 'items') @Default(<String, dynamic>{}) Map<String, dynamic> items,
    @JsonKey(name: 'days') @Default(<String, dynamic>{}) Map<String, dynamic> days,
    @JsonKey(name: 'dayOfWeek') @Default(<String, dynamic>{}) Map<String, dynamic> dayOfWeek,
  }) = _AbsListeningStatsDto;

  factory AbsListeningStatsDto.fromJson(Map<String, dynamic> json) => _$AbsListeningStatsDtoFromJson(json);
}

@freezed
abstract class AbsShelfDto with _$AbsShelfDto {
  const factory AbsShelfDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'label', fromJson: jsonStringFromDynamic) String? label,
    @JsonKey(name: 'type', fromJson: jsonStringFromDynamic) String? type,
    @JsonKey(name: 'entities') @Default(<dynamic>[]) List<dynamic> entities,
  }) = _AbsShelfDto;

  factory AbsShelfDto.fromJson(Map<String, dynamic> json) => _$AbsShelfDtoFromJson(json);
}
