import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_book_dto.freezed.dart';
part 'audiosilo_book_dto.g.dart';

@freezed
abstract class AudioSiloSeriesRefDto with _$AudioSiloSeriesRefDto {
  const factory AudioSiloSeriesRefDto({
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic) double? position,
    @JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic) double? positionEnd,
  }) = _AudioSiloSeriesRefDto;

  factory AudioSiloSeriesRefDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesRefDtoFromJson(json);
}

@freezed
abstract class AudioSiloEbookDto with _$AudioSiloEbookDto {
  const factory AudioSiloEbookDto({
    @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,
    @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,
    @JsonKey(name: 'source', fromJson: jsonStringFromDynamic) String? source,
  }) = _AudioSiloEbookDto;

  factory AudioSiloEbookDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEbookDtoFromJson(json);
}

@freezed
abstract class AudioSiloReadalongDto with _$AudioSiloReadalongDto {
  const factory AudioSiloReadalongDto({
    @JsonKey(name: 'state', fromJson: jsonStringFromDynamic) String? state,
    @JsonKey(name: 'reason', fromJson: jsonStringFromDynamic) String? reason,
    @JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic) double? coverage,
    @JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic) String? generatedAt,
  }) = _AudioSiloReadalongDto;

  factory AudioSiloReadalongDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReadalongDtoFromJson(json);
}

@freezed
abstract class AudioSiloBookFileDto with _$AudioSiloBookFileDto {
  const factory AudioSiloBookFileDto({
    @JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) String? relPath,
    @JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic) @Default(0) int seq,
    @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double duration,
    @JsonKey(name: 'format', fromJson: jsonStringFromDynamic) String? format,
    @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,
  }) = _AudioSiloBookFileDto;

  factory AudioSiloBookFileDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBookFileDtoFromJson(json);
}

@freezed
abstract class AudioSiloChapterDto with _$AudioSiloChapterDto {
  const factory AudioSiloChapterDto({
    @JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic) @Default(0) int index,
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
    @JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic) @Default(0) int fileIndex,
    @JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic) String? filePath,
    @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double start,
    @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double end,
    @JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double bookOffset,
  }) = _AudioSiloChapterDto;

  factory AudioSiloChapterDto.fromJson(Map<String, dynamic> json) => _$AudioSiloChapterDtoFromJson(json);
}

@freezed
abstract class AudioSiloBookDto with _$AudioSiloBookDto {
  const factory AudioSiloBookDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) String? relPath,
    @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool isFolder,
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
    @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,
    @JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,
    @JsonKey(name: 'series', fromJson: jsonStringFromDynamic) String? series,
    @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) String? seriesIndex,
    @JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic) double? seriesIndexEnd,
    @JsonKey(name: 'series_list') @Default(<AudioSiloSeriesRefDto>[]) List<AudioSiloSeriesRefDto> seriesList,
    @JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic) String? narrator,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) String? publisher,
    @JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,
    @JsonKey(name: 'published', fromJson: jsonStringFromDynamic) String? published,
    @JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic) bool? abridged,
    @JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic) String? workId,
    @JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool generated,
    @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> genres,
    @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> tags,
    @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,
    @JsonKey(name: 'format', fromJson: jsonStringFromDynamic) String? format,
    @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,
    @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,
    @JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic) String? addedAt,
    @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) String? coverVersion,
    @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) bool? directPlayable,
    @JsonKey(name: 'ebook') AudioSiloEbookDto? ebook,
    @JsonKey(name: 'readalong') AudioSiloReadalongDto? readalong,
    @JsonKey(name: 'other_recordings') @Default(<AudioSiloBookDto>[]) List<AudioSiloBookDto> otherRecordings,
    @JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic) String? chaptersSource,
    @JsonKey(name: 'files') @Default(<AudioSiloBookFileDto>[]) List<AudioSiloBookFileDto> files,
    @JsonKey(name: 'chapters') @Default(<AudioSiloChapterDto>[]) List<AudioSiloChapterDto> chapters,
  }) = _AudioSiloBookDto;

  factory AudioSiloBookDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBookDtoFromJson(json);
}

@freezed
abstract class AudioSiloBooksResponseDto with _$AudioSiloBooksResponseDto {
  const factory AudioSiloBooksResponseDto({
    @JsonKey(name: 'books') @Default(<AudioSiloBookDto>[]) List<AudioSiloBookDto> books,
    @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) String? nextCursor,
  }) = _AudioSiloBooksResponseDto;

  factory AudioSiloBooksResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBooksResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloChaptersResponseDto with _$AudioSiloChaptersResponseDto {
  const factory AudioSiloChaptersResponseDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,
    @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,
    @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool isFolder,
    @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,
    @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) bool? directPlayable,
    @JsonKey(name: 'files') @Default(<AudioSiloBookFileDto>[]) List<AudioSiloBookFileDto> files,
    @JsonKey(name: 'chapters') @Default(<AudioSiloChapterDto>[]) List<AudioSiloChapterDto> chapters,
  }) = _AudioSiloChaptersResponseDto;

  factory AudioSiloChaptersResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloChaptersResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloListItemDto with _$AudioSiloListItemDto {
  const factory AudioSiloListItemDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    AudioSiloBookDto? book,
  }) = _AudioSiloListItemDto;

  factory AudioSiloListItemDto.fromJson(Map<String, dynamic> json) => _$AudioSiloListItemDtoFromJson(json);
}

@freezed
abstract class AudioSiloQueueDto with _$AudioSiloQueueDto {
  const factory AudioSiloQueueDto({required List<AudioSiloListItemDto> queue}) = _AudioSiloQueueDto;

  factory AudioSiloQueueDto.fromJson(Map<String, dynamic> json) => _$AudioSiloQueueDtoFromJson(json);
}
