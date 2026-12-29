// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_ebook_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerProgressDto _$StorytellerProgressDtoFromJson(Map<String, dynamic> json) => _StorytellerProgressDto(
  progression: jsonDoubleFromDynamic(json['progression']),
  references: json['references'] == null ? const <String>[] : jsonStringListFromDynamic(json['references']),
  title: jsonNonEmptyString(json['title']),
  modified: jsonNonEmptyString(json['modified']),
);

Map<String, dynamic> _$StorytellerProgressDtoToJson(_StorytellerProgressDto instance) => <String, dynamic>{
  'progression': instance.progression,
  'references': instance.references,
  'title': instance.title,
  'modified': instance.modified,
};
