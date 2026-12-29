// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerStatsDto _$StorytellerStatsDtoFromJson(Map<String, dynamic> json) => _StorytellerStatsDto(
  inLibrary: jsonIntFromDynamic(json['inLibrary']),
  authors: jsonIntFromDynamic(json['authors']),
  tags: jsonIntFromDynamic(json['tags']),
  inProgress: jsonIntFromDynamic(json['inProgress']),
  finishedThisYear: jsonIntFromDynamic(json['finishedThisYear']),
);

Map<String, dynamic> _$StorytellerStatsDtoToJson(_StorytellerStatsDto instance) => <String, dynamic>{
  'inLibrary': instance.inLibrary,
  'authors': instance.authors,
  'tags': instance.tags,
  'inProgress': instance.inProgress,
  'finishedThisYear': instance.finishedThisYear,
};
