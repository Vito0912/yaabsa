import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_meta_dto.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_upcoming_dto.freezed.dart';
part 'audiosilo_upcoming_dto.g.dart';

@freezed
abstract class AudioSiloNextDto with _$AudioSiloNextDto {
  const factory AudioSiloNextDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? source,
    AudioSiloLocalDto? next,
    AudioSiloBookDto? book,
    AudioSiloSeriesWorkDto? work,
  }) = _AudioSiloNextDto;

  factory AudioSiloNextDto.fromJson(Map<String, dynamic> json) => _$AudioSiloNextDtoFromJson(json);
}

@freezed
abstract class AudioSiloUpcomingDto with _$AudioSiloUpcomingDto {
  const factory AudioSiloUpcomingDto({@Default(<AudioSiloUpcomingItemDto>[]) List<AudioSiloUpcomingItemDto> items}) =
      _AudioSiloUpcomingDto;

  factory AudioSiloUpcomingDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUpcomingDtoFromJson(json);
}

@freezed
abstract class AudioSiloUpcomingItemDto with _$AudioSiloUpcomingItemDto {
  const factory AudioSiloUpcomingItemDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? kind,
    @JsonKey(name: 'release_date', fromJson: jsonNonEmptyString) String? releaseDate,
    required AudioSiloSeriesWorkDto work,
    AudioSiloMetaSeriesDto? series,
    AudioSiloUpcomingLocalDto? local,
  }) = _AudioSiloUpcomingItemDto;

  factory AudioSiloUpcomingItemDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUpcomingItemDtoFromJson(json);
}

@freezed
abstract class AudioSiloUpcomingLocalDto with _$AudioSiloUpcomingLocalDto {
  const factory AudioSiloUpcomingLocalDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? series,
  }) = _AudioSiloUpcomingLocalDto;

  factory AudioSiloUpcomingLocalDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUpcomingLocalDtoFromJson(json);
}

@freezed
abstract class AudioSiloCalendarDto with _$AudioSiloCalendarDto {
  const factory AudioSiloCalendarDto({
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? active,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
  }) = _AudioSiloCalendarDto;

  factory AudioSiloCalendarDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCalendarDtoFromJson(json);
}

@freezed
abstract class AudioSiloCalendarTokenDto with _$AudioSiloCalendarTokenDto {
  const factory AudioSiloCalendarTokenDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
  }) = _AudioSiloCalendarTokenDto;

  factory AudioSiloCalendarTokenDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCalendarTokenDtoFromJson(json);
}
