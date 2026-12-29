// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_status_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerStatusDto _$StorytellerStatusDtoFromJson(Map<String, dynamic> json) => _StorytellerStatusDto(
  uuid: jsonNonEmptyString(json['uuid']),
  name: jsonNonEmptyString(json['name']),
  label: jsonNonEmptyString(json['label']),
  isDefault: jsonBoolFromDynamic(json['isDefault']),
);

Map<String, dynamic> _$StorytellerStatusDtoToJson(_StorytellerStatusDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'name': instance.name,
  'label': instance.label,
  'isDefault': instance.isDefault,
};
