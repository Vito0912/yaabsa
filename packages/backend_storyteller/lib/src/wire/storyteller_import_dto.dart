import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_import_dto.freezed.dart';
part 'storyteller_import_dto.g.dart';

@freezed
abstract class StorytellerImportResultDto with _$StorytellerImportResultDto {
  const factory StorytellerImportResultDto({String? uuid, bool? epub2Detected, List<String>? paths}) =
      _StorytellerImportResultDto;

  factory StorytellerImportResultDto.fromJson(Map<String, dynamic> json) => _$StorytellerImportResultDtoFromJson(json);
}

@freezed
abstract class StorytellerImportRuleDto with _$StorytellerImportRuleDto {
  const factory StorytellerImportRuleDto({
    required String uuid,
    required String kind,
    required String path,
    String? importMode,
  }) = _StorytellerImportRuleDto;

  factory StorytellerImportRuleDto.fromJson(Map<String, dynamic> json) => _$StorytellerImportRuleDtoFromJson(json);
}
