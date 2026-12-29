import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'abs_media_item_dto.freezed.dart';
part 'abs_media_item_dto.g.dart';

@freezed
abstract class AbsAuthorRefDto with _$AbsAuthorRefDto {
  const factory AbsAuthorRefDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
  }) = _AbsAuthorRefDto;

  factory AbsAuthorRefDto.fromJson(Map<String, dynamic> json) => _$AbsAuthorRefDtoFromJson(json);
}

@freezed
abstract class AbsSeriesRefDto with _$AbsSeriesRefDto {
  const factory AbsSeriesRefDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) String? sequence,
  }) = _AbsSeriesRefDto;

  factory AbsSeriesRefDto.fromJson(Map<String, dynamic> json) => _$AbsSeriesRefDtoFromJson(json);
}

@freezed
abstract class AbsChapterDto with _$AbsChapterDto {
  const factory AbsChapterDto({
    @JsonKey(name: 'id', fromJson: jsonIntFromDynamic) int? id,
    @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double start,
    @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double end,
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
  }) = _AbsChapterDto;

  factory AbsChapterDto.fromJson(Map<String, dynamic> json) => _$AbsChapterDtoFromJson(json);
}

@freezed
abstract class AbsFileMetadataDto with _$AbsFileMetadataDto {
  const factory AbsFileMetadataDto({@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size}) =
      _AbsFileMetadataDto;

  factory AbsFileMetadataDto.fromJson(Map<String, dynamic> json) => _$AbsFileMetadataDtoFromJson(json);
}

@freezed
abstract class AbsAudioTrackDto with _$AbsAudioTrackDto {
  const factory AbsAudioTrackDto({
    @JsonKey(name: 'index', fromJson: jsonIntFromDynamic) int? index,
    @JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double startOffset,
    @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double duration,
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
    @JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic) String? contentUrl,
    @JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic) String? mimeType,
    @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,
    @JsonKey(name: 'metadata') AbsFileMetadataDto? metadata,
  }) = _AbsAudioTrackDto;

  factory AbsAudioTrackDto.fromJson(Map<String, dynamic> json) => _$AbsAudioTrackDtoFromJson(json);
}

@freezed
abstract class AbsEbookFileDto with _$AbsEbookFileDto {
  const factory AbsEbookFileDto({
    @JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) String? ino,
    @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) String? ebookFormat,
    @JsonKey(name: 'metadata') AbsFileMetadataDto? metadata,
  }) = _AbsEbookFileDto;

  factory AbsEbookFileDto.fromJson(Map<String, dynamic> json) => _$AbsEbookFileDtoFromJson(json);
}

@freezed
abstract class AbsEpisodeAudioFileDto with _$AbsEpisodeAudioFileDto {
  const factory AbsEpisodeAudioFileDto({@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration}) =
      _AbsEpisodeAudioFileDto;

  factory AbsEpisodeAudioFileDto.fromJson(Map<String, dynamic> json) => _$AbsEpisodeAudioFileDtoFromJson(json);
}

@freezed
abstract class AbsEpisodeDto with _$AbsEpisodeDto {
  const factory AbsEpisodeDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
    @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,
    @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) int? publishedAt,
    @JsonKey(name: 'season', fromJson: jsonStringFromDynamic) String? season,
    @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) String? episode,
    @JsonKey(name: 'audioFile') AbsEpisodeAudioFileDto? audioFile,
  }) = _AbsEpisodeDto;

  factory AbsEpisodeDto.fromJson(Map<String, dynamic> json) => _$AbsEpisodeDtoFromJson(json);
}

@freezed
abstract class AbsMediaMetadataDto with _$AbsMediaMetadataDto {
  const factory AbsMediaMetadataDto({
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
    @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,
    @JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,
    @JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic) String? authorName,
    @JsonKey(name: 'authors') @Default(<Object?>[]) List<Object?> authors,
    @JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic) String? narratorName,
    @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> narrators,
    @JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic) String? seriesName,
    @JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic)
    @Default(<AbsSeriesRefDto>[])
    List<AbsSeriesRefDto> series,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,
    @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) String? publisher,
    @JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic) String? publishedYear,
    @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> genres,
    @JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic) String? feedUrl,
  }) = _AbsMediaMetadataDto;

  factory AbsMediaMetadataDto.fromJson(Map<String, dynamic> json) => _$AbsMediaMetadataDtoFromJson(json);
}

@freezed
abstract class AbsMediaDto with _$AbsMediaDto {
  const factory AbsMediaDto({
    @JsonKey(name: 'metadata') @Default(AbsMediaMetadataDto()) AbsMediaMetadataDto metadata,
    @JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic) String? coverPath,
    @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,
    @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> tags,
    @JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic) @Default(0) int numAudioFiles,
    @JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic) int? numTracks,
    @JsonKey(name: 'audioFiles') @Default(<Object?>[]) List<Object?> audioFiles,
    @JsonKey(name: 'tracks') @Default(<AbsAudioTrackDto>[]) List<AbsAudioTrackDto> tracks,
    @JsonKey(name: 'chapters') @Default(<AbsChapterDto>[]) List<AbsChapterDto> chapters,
    @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) String? ebookFormat,
    @JsonKey(name: 'ebookFile') AbsEbookFileDto? ebookFile,
    @JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic) int? numEpisodes,
    @JsonKey(name: 'episodes') List<AbsEpisodeDto>? episodes,
  }) = _AbsMediaDto;

  factory AbsMediaDto.fromJson(Map<String, dynamic> json) => _$AbsMediaDtoFromJson(json);
}

@freezed
abstract class AbsCollapsedSeriesDto with _$AbsCollapsedSeriesDto {
  const factory AbsCollapsedSeriesDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) String? sequence,
    @JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic)
    @Default(<String>[])
    List<String> libraryItemIds,
    @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks,
  }) = _AbsCollapsedSeriesDto;

  factory AbsCollapsedSeriesDto.fromJson(Map<String, dynamic> json) => _$AbsCollapsedSeriesDtoFromJson(json);
}

@freezed
abstract class AbsLibraryItemDto with _$AbsLibraryItemDto {
  const factory AbsLibraryItemDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) String? ino,
    @JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic) String? relPath,
    @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,
    @JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic) bool? isMissing,
    @JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic) bool? isInvalid,
    @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,
    @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,
    @JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic) int? birthtimeMs,
    @JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic) int? mtimeMs,
    @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,
    @JsonKey(name: 'media') AbsMediaDto? media,
    @JsonKey(name: 'collapsedSeries') AbsCollapsedSeriesDto? collapsedSeries,
  }) = _AbsLibraryItemDto;

  factory AbsLibraryItemDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryItemDtoFromJson(json);
}

@freezed
abstract class AbsLibraryItemsResponseDto with _$AbsLibraryItemsResponseDto {
  const factory AbsLibraryItemsResponseDto({
    @JsonKey(name: 'results') @Default(<AbsLibraryItemDto>[]) List<AbsLibraryItemDto> results,
    @JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,
    @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,
    @JsonKey(name: 'page', fromJson: jsonIntFromDynamic) int? page,
  }) = _AbsLibraryItemsResponseDto;

  factory AbsLibraryItemsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryItemsResponseDtoFromJson(json);
}

@freezed
abstract class AbsSearchEntryDto with _$AbsSearchEntryDto {
  const factory AbsSearchEntryDto({@JsonKey(name: 'libraryItem') AbsLibraryItemDto? libraryItem}) = _AbsSearchEntryDto;

  factory AbsSearchEntryDto.fromJson(Map<String, dynamic> json) => _$AbsSearchEntryDtoFromJson(json);
}

@freezed
abstract class AbsSearchEntityDto with _$AbsSearchEntityDto {
  const factory AbsSearchEntityDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks,
    @JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic) int? numItems,
  }) = _AbsSearchEntityDto;

  factory AbsSearchEntityDto.fromJson(Map<String, dynamic> json) => _$AbsSearchEntityDtoFromJson(json);
}

@freezed
abstract class AbsSearchSeriesDto with _$AbsSearchSeriesDto {
  const factory AbsSearchSeriesDto({
    @JsonKey(name: 'series') AbsSearchEntityDto? series,
    @JsonKey(name: 'books') @Default(<AbsLibraryItemDto>[]) List<AbsLibraryItemDto> books,
  }) = _AbsSearchSeriesDto;

  factory AbsSearchSeriesDto.fromJson(Map<String, dynamic> json) => _$AbsSearchSeriesDtoFromJson(json);
}

@freezed
abstract class AbsSearchResponseDto with _$AbsSearchResponseDto {
  const factory AbsSearchResponseDto({
    @JsonKey(name: 'book') @Default(<AbsSearchEntryDto>[]) List<AbsSearchEntryDto> book,
    @JsonKey(name: 'podcast') @Default(<AbsSearchEntryDto>[]) List<AbsSearchEntryDto> podcast,
    @JsonKey(name: 'authors') @Default(<AbsSearchEntityDto>[]) List<AbsSearchEntityDto> authors,
    @JsonKey(name: 'narrators') @Default(<AbsSearchEntityDto>[]) List<AbsSearchEntityDto> narrators,
    @Default(<AbsSearchEntityDto>[]) List<AbsSearchEntityDto> tags,
    @Default(<AbsSearchEntityDto>[]) List<AbsSearchEntityDto> genres,
    @JsonKey(name: 'series') @Default(<AbsSearchSeriesDto>[]) List<AbsSearchSeriesDto> series,
  }) = _AbsSearchResponseDto;

  factory AbsSearchResponseDto.fromJson(Map<String, dynamic> json) => _$AbsSearchResponseDtoFromJson(json);
}

List<AbsSeriesRefDto> _absSeriesRefListFromDynamic(Object? raw) {
  if (raw == null) {
    return const <AbsSeriesRefDto>[];
  }

  if (raw is List) {
    final result = <AbsSeriesRefDto>[];
    for (final entry in raw) {
      if (entry is! Map) {
        throw const FormatException('Expected object entry in ABS series metadata list.');
      }
      result.add(AbsSeriesRefDto.fromJson(jsonMapFromDynamic(entry)));
    }
    return result;
  }

  if (raw is Map) {
    return <AbsSeriesRefDto>[AbsSeriesRefDto.fromJson(jsonMapFromDynamic(raw))];
  }

  throw const FormatException('Expected list or map for ABS series metadata.');
}
