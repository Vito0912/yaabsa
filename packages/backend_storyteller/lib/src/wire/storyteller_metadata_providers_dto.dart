import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_metadata_providers_dto.freezed.dart';
part 'storyteller_metadata_providers_dto.g.dart';

Map<String, String> _parseThresholds(Object? value) {
  final rawThresholds = jsonMapFromDynamic(value);
  final thresholds = <String, String>{};

  for (final entry in rawThresholds.entries) {
    final key = entry.key.trim();
    final parsedValue = jsonNonEmptyString(entry.value);
    if (key.isEmpty || parsedValue == null) {
      continue;
    }

    thresholds[key] = parsedValue;
  }

  return Map<String, String>.unmodifiable(thresholds);
}

@freezed
abstract class StorytellerMetadataProvidersConfigDto with _$StorytellerMetadataProvidersConfigDto {
  const factory StorytellerMetadataProvidersConfigDto({
    @JsonKey(fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool available,
    @JsonKey(fromJson: _parseThresholds) @Default(<String, String>{}) Map<String, String> thresholds,
  }) = _StorytellerMetadataProvidersConfigDto;

  factory StorytellerMetadataProvidersConfigDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerMetadataProvidersConfigDtoFromJson(json);
}

@freezed
abstract class StorytellerMetadataMatchDto with _$StorytellerMetadataMatchDto {
  const factory StorytellerMetadataMatchDto({
    required String provider,
    required String id,
    required String title,
    String? subtitle,
    String? releaseDate,
    required List<String> authors,
    required List<String> narrators,
    String? seriesName,
    String? imageUrl,
  }) = _StorytellerMetadataMatchDto;

  factory StorytellerMetadataMatchDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerMetadataMatchDtoFromJson(json);
}

@freezed
abstract class StorytellerMetadataSeriesDto with _$StorytellerMetadataSeriesDto {
  const factory StorytellerMetadataSeriesDto({required String name}) = _StorytellerMetadataSeriesDto;

  factory StorytellerMetadataSeriesDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerMetadataSeriesDtoFromJson(json);
}

@freezed
abstract class StorytellerMetadataCandidateDto with _$StorytellerMetadataCandidateDto {
  const factory StorytellerMetadataCandidateDto({
    required String title,
    String? subtitle,
    String? description,
    String? language,
    String? releaseDate,
    required List<String> authors,
    required List<String> narrators,
    required List<StorytellerMetadataSeriesDto> series,
    String? imageUrl,
  }) = _StorytellerMetadataCandidateDto;

  factory StorytellerMetadataCandidateDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerMetadataCandidateDtoFromJson(json);
}
