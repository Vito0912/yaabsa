import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_catalog_dto.freezed.dart';
part 'audiosilo_catalog_dto.g.dart';

@freezed
abstract class AudioSiloPersonDto with _$AudioSiloPersonDto {
  const factory AudioSiloPersonDto({
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) @Default(0) int books,
    @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double duration,
  }) = _AudioSiloPersonDto;

  factory AudioSiloPersonDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPersonDtoFromJson(json);
}

@freezed
abstract class AudioSiloAuthorsResponseDto with _$AudioSiloAuthorsResponseDto {
  const factory AudioSiloAuthorsResponseDto({
    @JsonKey(name: 'authors') @Default(<AudioSiloPersonDto>[]) List<AudioSiloPersonDto> authors,
    @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) @Default(0) int unknown,
    @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) int? totalBooks,
  }) = _AudioSiloAuthorsResponseDto;

  factory AudioSiloAuthorsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloAuthorsResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloNarratorsResponseDto with _$AudioSiloNarratorsResponseDto {
  const factory AudioSiloNarratorsResponseDto({
    @JsonKey(name: 'narrators') @Default(<AudioSiloPersonDto>[]) List<AudioSiloPersonDto> narrators,
    @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) @Default(0) int unknown,
    @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) int? totalBooks,
  }) = _AudioSiloNarratorsResponseDto;

  factory AudioSiloNarratorsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloNarratorsResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloSeriesEntryDto with _$AudioSiloSeriesEntryDto {
  const factory AudioSiloSeriesEntryDto({
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,
    @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) @Default(0) int books,
    @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double duration,
    @JsonKey(name: 'positions') @Default(<double>[]) List<double> positions,
    @JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic) @Default(0) int extraBooks,
  }) = _AudioSiloSeriesEntryDto;

  factory AudioSiloSeriesEntryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesEntryDtoFromJson(json);
}

@freezed
abstract class AudioSiloSeriesResponseDto with _$AudioSiloSeriesResponseDto {
  const factory AudioSiloSeriesResponseDto({
    @JsonKey(name: 'series') @Default(<AudioSiloSeriesEntryDto>[]) List<AudioSiloSeriesEntryDto> series,
  }) = _AudioSiloSeriesResponseDto;

  factory AudioSiloSeriesResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloSeriesBooksPageDto with _$AudioSiloSeriesBooksPageDto {
  const factory AudioSiloSeriesBooksPageDto({
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'books') @Default(<AudioSiloBookDto>[]) List<AudioSiloBookDto> books,
  }) = _AudioSiloSeriesBooksPageDto;

  factory AudioSiloSeriesBooksPageDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloSeriesBooksPageDtoFromJson(json);
}

@freezed
abstract class AudioSiloSeriesBooksResponseDto with _$AudioSiloSeriesBooksResponseDto {
  const factory AudioSiloSeriesBooksResponseDto({
    @JsonKey(name: 'series') @Default(<AudioSiloSeriesBooksPageDto>[]) List<AudioSiloSeriesBooksPageDto> series,
  }) = _AudioSiloSeriesBooksResponseDto;

  factory AudioSiloSeriesBooksResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloSeriesBooksResponseDtoFromJson(json);
}
