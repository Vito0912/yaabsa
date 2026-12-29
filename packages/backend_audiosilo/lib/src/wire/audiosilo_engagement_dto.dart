import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_engagement_dto.freezed.dart';
part 'audiosilo_engagement_dto.g.dart';

@freezed
abstract class AudioSiloReadingDto with _$AudioSiloReadingDto {
  const factory AudioSiloReadingDto({@JsonKey(name: 'reading_progress') AudioSiloReadingProgressDto? readingProgress}) =
      _AudioSiloReadingDto;

  factory AudioSiloReadingDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReadingDtoFromJson(json);
}

@freezed
abstract class AudioSiloReadingProgressDto with _$AudioSiloReadingProgressDto {
  const factory AudioSiloReadingProgressDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? cfi,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? progression,
    @JsonKey(fromJson: jsonIntFromDynamic) int? version,
    @JsonKey(name: 'device_id', fromJson: jsonNonEmptyString) String? deviceId,
    @JsonKey(name: 'device_name', fromJson: jsonNonEmptyString) String? deviceName,
    @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,
    @JsonKey(fromJson: jsonNonEmptyString) String? source,
  }) = _AudioSiloReadingProgressDto;

  factory AudioSiloReadingProgressDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloReadingProgressDtoFromJson(json);
}

@freezed
abstract class AudioSiloRatingResponseDto with _$AudioSiloRatingResponseDto {
  const factory AudioSiloRatingResponseDto({AudioSiloRatingDto? rating}) = _AudioSiloRatingResponseDto;

  factory AudioSiloRatingResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRatingResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloRatingDto with _$AudioSiloRatingDto {
  const factory AudioSiloRatingDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(fromJson: jsonIntFromDynamic) int? rating,
    @JsonKey(fromJson: jsonNonEmptyString) String? note,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,
    AudioSiloBookDto? book,
  }) = _AudioSiloRatingDto;

  factory AudioSiloRatingDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRatingDtoFromJson(json);
}

@freezed
abstract class AudioSiloRatingsDto with _$AudioSiloRatingsDto {
  const factory AudioSiloRatingsDto({@Default(<AudioSiloRatingDto>[]) List<AudioSiloRatingDto> ratings}) =
      _AudioSiloRatingsDto;

  factory AudioSiloRatingsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRatingsDtoFromJson(json);
}

@freezed
abstract class AudioSiloFavouritesDto with _$AudioSiloFavouritesDto {
  const factory AudioSiloFavouritesDto({@Default(<AudioSiloFavouriteDto>[]) List<AudioSiloFavouriteDto> favourites}) =
      _AudioSiloFavouritesDto;

  factory AudioSiloFavouritesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFavouritesDtoFromJson(json);
}

@freezed
abstract class AudioSiloFavouriteDto with _$AudioSiloFavouriteDto {
  const factory AudioSiloFavouriteDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic) bool? isBook,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? author,
    @JsonKey(fromJson: jsonNonEmptyString) String? series,
    @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) String? seriesIndex,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,
    @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion,
  }) = _AudioSiloFavouriteDto;

  factory AudioSiloFavouriteDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFavouriteDtoFromJson(json);
}

@freezed
abstract class AudioSiloStaleAlignmentDto with _$AudioSiloStaleAlignmentDto {
  const factory AudioSiloStaleAlignmentDto({@JsonKey(fromJson: jsonNonEmptyString) String? reason}) =
      _AudioSiloStaleAlignmentDto;

  factory AudioSiloStaleAlignmentDto.fromJson(Map<String, dynamic> json) => _$AudioSiloStaleAlignmentDtoFromJson(json);
}
