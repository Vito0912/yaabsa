// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_import_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerImportResultDto _$StorytellerImportResultDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerImportResultDto(
      uuid: json['uuid'] as String?,
      epub2Detected: json['epub2Detected'] as bool?,
      paths: (json['paths'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$StorytellerImportResultDtoToJson(_StorytellerImportResultDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'epub2Detected': instance.epub2Detected,
  'paths': instance.paths,
};

_StorytellerImportRuleDto _$StorytellerImportRuleDtoFromJson(Map<String, dynamic> json) => _StorytellerImportRuleDto(
  uuid: json['uuid'] as String,
  kind: json['kind'] as String,
  path: json['path'] as String,
  importMode: json['importMode'] as String?,
);

Map<String, dynamic> _$StorytellerImportRuleDtoToJson(_StorytellerImportRuleDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'kind': instance.kind,
  'path': instance.path,
  'importMode': instance.importMode,
};
