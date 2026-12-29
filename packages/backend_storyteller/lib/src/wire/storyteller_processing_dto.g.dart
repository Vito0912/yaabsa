// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_processing_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerProcessingDto _$StorytellerProcessingDtoFromJson(Map<String, dynamic> json) => _StorytellerProcessingDto(
  enqueued: jsonIntFromDynamic(json['enqueued']),
  skipped: jsonIntFromDynamic(json['skipped']),
);

Map<String, dynamic> _$StorytellerProcessingDtoToJson(_StorytellerProcessingDto instance) => <String, dynamic>{
  'enqueued': instance.enqueued,
  'skipped': instance.skipped,
};
