import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_meta_models.freezed.dart';
part 'audiosilo_meta_models.g.dart';

@freezed
abstract class AudioSiloMetaPersonRefDto with _$AudioSiloMetaPersonRefDto {
  const factory AudioSiloMetaPersonRefDto({required String id, required String name}) = _AudioSiloMetaPersonRefDto;

  factory AudioSiloMetaPersonRefDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaPersonRefDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaSeriesRefDto with _$AudioSiloMetaSeriesRefDto {
  const factory AudioSiloMetaSeriesRefDto({
    required String id,
    required String name,
    required String position,
    @JsonKey(name: 'ordering_of') String? orderingOf,
  }) = _AudioSiloMetaSeriesRefDto;

  factory AudioSiloMetaSeriesRefDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaSeriesRefDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaPositionDto with _$AudioSiloMetaPositionDto {
  const factory AudioSiloMetaPositionDto({required int chapter}) = _AudioSiloMetaPositionDto;

  factory AudioSiloMetaPositionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaPositionDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaCharacterDto with _$AudioSiloMetaCharacterDto {
  const factory AudioSiloMetaCharacterDto({
    required String id,
    required String name,
    @Default(<String>[]) List<String> aliases,
    String? role,
    AudioSiloMetaPositionDto? reveal,
    String? description,
  }) = _AudioSiloMetaCharacterDto;

  factory AudioSiloMetaCharacterDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaCharacterDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaRecapDto with _$AudioSiloMetaRecapDto {
  const factory AudioSiloMetaRecapDto({AudioSiloMetaPositionDto? through, String? scope, required String text}) =
      _AudioSiloMetaRecapDto;

  factory AudioSiloMetaRecapDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaRecapDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaRecapSummaryDto with _$AudioSiloMetaRecapSummaryDto {
  const factory AudioSiloMetaRecapSummaryDto({@JsonKey(name: 'in_short') String? inShort, String? ending}) =
      _AudioSiloMetaRecapSummaryDto;

  factory AudioSiloMetaRecapSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloMetaRecapSummaryDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaCommunityDescriptionDto with _$AudioSiloMetaCommunityDescriptionDto {
  const factory AudioSiloMetaCommunityDescriptionDto({required String text, String? license}) =
      _AudioSiloMetaCommunityDescriptionDto;

  factory AudioSiloMetaCommunityDescriptionDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloMetaCommunityDescriptionDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaWorkDetailDto with _$AudioSiloMetaWorkDetailDto {
  const factory AudioSiloMetaWorkDetailDto({
    required String id,
    required String title,
    String? subtitle,
    @Default(<AudioSiloMetaPersonRefDto>[]) List<AudioSiloMetaPersonRefDto> authors,
    String? language,
    @JsonKey(name: 'first_published') String? firstPublished,
    String? description,
    @Default(<AudioSiloMetaSeriesRefDto>[]) List<AudioSiloMetaSeriesRefDto> series,
    @Default(<AudioSiloMetaCharacterDto>[]) List<AudioSiloMetaCharacterDto> characters,
    @Default(<AudioSiloMetaRecapDto>[]) List<AudioSiloMetaRecapDto> recaps,
    @JsonKey(name: 'recap_summary') AudioSiloMetaRecapSummaryDto? recapSummary,
    @JsonKey(name: 'community_description') AudioSiloMetaCommunityDescriptionDto? communityDescription,
  }) = _AudioSiloMetaWorkDetailDto;

  factory AudioSiloMetaWorkDetailDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaWorkDetailDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaWorkCandidateDto with _$AudioSiloMetaWorkCandidateDto {
  const factory AudioSiloMetaWorkCandidateDto({
    required String id,
    required String title,
    @Default(<AudioSiloMetaPersonRefDto>[]) List<AudioSiloMetaPersonRefDto> authors,
    String? language,
    AudioSiloMetaSeriesRefDto? series,
    @JsonKey(name: 'release_date') String? releaseDate,
    @JsonKey(name: 'cover_url') String? coverUrl,
    @Default(<AudioSiloMetaPersonRefDto>[]) List<AudioSiloMetaPersonRefDto> narrators,
    int? score,
    AudioSiloMetaWorkDetailDto? work,
  }) = _AudioSiloMetaWorkCandidateDto;

  factory AudioSiloMetaWorkCandidateDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloMetaWorkCandidateDtoFromJson(json);
}

@freezed
abstract class AudioSiloMetaWorkListResponseDto with _$AudioSiloMetaWorkListResponseDto {
  const factory AudioSiloMetaWorkListResponseDto({
    @Default(<AudioSiloMetaWorkCandidateDto>[]) List<AudioSiloMetaWorkCandidateDto> results,
  }) = _AudioSiloMetaWorkListResponseDto;

  factory AudioSiloMetaWorkListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloMetaWorkListResponseDtoFromJson(json);
}
