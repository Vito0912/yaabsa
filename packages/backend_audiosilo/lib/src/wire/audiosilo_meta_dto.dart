import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_meta_dto.freezed.dart';
part 'audiosilo_meta_dto.g.dart';

@freezed
abstract class AudioSiloEnrichmentDto with _$AudioSiloEnrichmentDto {
  const factory AudioSiloEnrichmentDto({
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? matched,
    AudioSiloMetaWorkDto? work,
    @Default(<AudioSiloMetaWorkDto>[]) List<AudioSiloMetaWorkDto> previous,
    @Default(<AudioSiloMetaSeriesDto>[]) List<AudioSiloMetaSeriesDto> series,
    @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) String? webUrl,
  }) = _AudioSiloEnrichmentDto;

  factory AudioSiloEnrichmentDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEnrichmentDtoFromJson(json);
}

@freezed
abstract class AudioSiloWorkResponseDto with _$AudioSiloWorkResponseDto {
  const factory AudioSiloWorkResponseDto({AudioSiloMetaWorkDto? work}) = _AudioSiloWorkResponseDto;

  factory AudioSiloWorkResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloWorkResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaWorkDto with _$AudioSiloMetaWorkDto {
  const factory AudioSiloMetaWorkDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? description,
    @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) String? coverUrl,
    @Default(<AudioSiloCharacterDto>[]) List<AudioSiloCharacterDto> characters,
    @Default(<AudioSiloRecapDto>[]) List<AudioSiloRecapDto> recaps,
    @JsonKey(name: 'recap_summary') AudioSiloSummaryDto? recapSummary,
    @JsonKey(name: 'community_description') AudioSiloDescriptionDto? communityDescription,
    AudioSiloAttributionDto? attribution,
    AudioSiloGeneratedDto? generated,
    @JsonKey(name: 'generated_description') AudioSiloDescriptionDto? generatedDescription,
  }) = _AudioSiloMetaWorkDto;

  factory AudioSiloMetaWorkDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaWorkDtoFromJson(json);
}

@freezed
abstract class AudioSiloCharacterDto with _$AudioSiloCharacterDto {
  const factory AudioSiloCharacterDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> aliases,
    @JsonKey(fromJson: jsonNonEmptyString) String? role,
    AudioSiloPositionDto? reveal,
    @JsonKey(fromJson: jsonNonEmptyString) String? description,
  }) = _AudioSiloCharacterDto;

  factory AudioSiloCharacterDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCharacterDtoFromJson(json);
}

@freezed
abstract class AudioSiloPositionDto with _$AudioSiloPositionDto {
  const factory AudioSiloPositionDto({@JsonKey(fromJson: jsonIntFromDynamic) int? chapter}) = _AudioSiloPositionDto;

  factory AudioSiloPositionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPositionDtoFromJson(json);
}

@freezed
abstract class AudioSiloRecapDto with _$AudioSiloRecapDto {
  const factory AudioSiloRecapDto({
    AudioSiloPositionDto? through,
    @JsonKey(fromJson: jsonNonEmptyString) String? scope,
    @JsonKey(fromJson: jsonNonEmptyString) String? text,
  }) = _AudioSiloRecapDto;

  factory AudioSiloRecapDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRecapDtoFromJson(json);
}

@freezed
abstract class AudioSiloSummaryDto with _$AudioSiloSummaryDto {
  const factory AudioSiloSummaryDto({
    @JsonKey(name: 'in_short', fromJson: jsonNonEmptyString) String? inShort,
    @JsonKey(fromJson: jsonNonEmptyString) String? ending,
  }) = _AudioSiloSummaryDto;

  factory AudioSiloSummaryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSummaryDtoFromJson(json);
}

@freezed
abstract class AudioSiloDescriptionDto with _$AudioSiloDescriptionDto {
  const factory AudioSiloDescriptionDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? text,
    @JsonKey(fromJson: jsonNonEmptyString) String? license,
  }) = _AudioSiloDescriptionDto;

  factory AudioSiloDescriptionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDescriptionDtoFromJson(json);
}

@freezed
abstract class AudioSiloAttributionDto with _$AudioSiloAttributionDto {
  const factory AudioSiloAttributionDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? credit,
    @JsonKey(fromJson: jsonNonEmptyString) String? license,
    @JsonKey(name: 'license_url', fromJson: jsonNonEmptyString) String? licenseUrl,
    @JsonKey(name: 'source_url', fromJson: jsonNonEmptyString) String? sourceUrl,
  }) = _AudioSiloAttributionDto;

  factory AudioSiloAttributionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAttributionDtoFromJson(json);
}

@freezed
abstract class AudioSiloGeneratedDto with _$AudioSiloGeneratedDto {
  const factory AudioSiloGeneratedDto({
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? characters,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? recaps,
    @JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic) bool? recapSummary,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? description,
  }) = _AudioSiloGeneratedDto;

  factory AudioSiloGeneratedDto.fromJson(Map<String, dynamic> json) => _$AudioSiloGeneratedDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaSeriesDto with _$AudioSiloMetaSeriesDto {
  const factory AudioSiloMetaSeriesDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? position,
    @Default(<AudioSiloSeriesWorkDto>[]) List<AudioSiloSeriesWorkDto> works,
  }) = _AudioSiloMetaSeriesDto;

  factory AudioSiloMetaSeriesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaSeriesDtoFromJson(json);
}

@freezed
abstract class AudioSiloSeriesWorkDto with _$AudioSiloSeriesWorkDto {
  const factory AudioSiloSeriesWorkDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? position,
    @Default(<AudioSiloWorkAuthorDto>[]) List<AudioSiloWorkAuthorDto> authors,
    @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) String? coverUrl,
    @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) String? webUrl,
    AudioSiloLocalDto? local,
    @JsonKey(name: 'local_others') @Default(<AudioSiloLocalDto>[]) List<AudioSiloLocalDto> localOthers,
  }) = _AudioSiloSeriesWorkDto;

  factory AudioSiloSeriesWorkDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesWorkDtoFromJson(json);
}

@freezed
abstract class AudioSiloWorkAuthorDto with _$AudioSiloWorkAuthorDto {
  const factory AudioSiloWorkAuthorDto({@JsonKey(fromJson: jsonNonEmptyString) String? name}) = _AudioSiloWorkAuthorDto;

  factory AudioSiloWorkAuthorDto.fromJson(Map<String, dynamic> json) => _$AudioSiloWorkAuthorDtoFromJson(json);
}

@freezed
abstract class AudioSiloLocalDto with _$AudioSiloLocalDto {
  const factory AudioSiloLocalDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
  }) = _AudioSiloLocalDto;

  factory AudioSiloLocalDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLocalDtoFromJson(json);
}
