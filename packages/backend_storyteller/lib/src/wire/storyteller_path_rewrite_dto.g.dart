// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_path_rewrite_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerRewriteDto _$StorytellerRewriteDtoFromJson(Map<String, dynamic> json) => _StorytellerRewriteDto(
  preview: json['preview'] == null ? null : StorytellerPreviewDto.fromJson(json['preview'] as Map<String, dynamic>),
  result: json['result'] == null ? null : StorytellerRewriteResultDto.fromJson(json['result'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StorytellerRewriteDtoToJson(_StorytellerRewriteDto instance) => <String, dynamic>{
  'preview': instance.preview,
  'result': instance.result,
};

_StorytellerPreviewDto _$StorytellerPreviewDtoFromJson(Map<String, dynamic> json) => _StorytellerPreviewDto(
  from: jsonNonEmptyString(json['from']),
  to: jsonNonEmptyString(json['to']),
  columns:
      (json['columns'] as List<dynamic>?)
          ?.map((e) => StorytellerColumnDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StorytellerColumnDto>[],
  totalMatches: jsonIntFromDynamic(json['totalMatches']),
);

Map<String, dynamic> _$StorytellerPreviewDtoToJson(_StorytellerPreviewDto instance) => <String, dynamic>{
  'from': instance.from,
  'to': instance.to,
  'columns': instance.columns,
  'totalMatches': instance.totalMatches,
};

_StorytellerColumnDto _$StorytellerColumnDtoFromJson(Map<String, dynamic> json) => _StorytellerColumnDto(
  table: jsonNonEmptyString(json['table']),
  column: jsonNonEmptyString(json['column']),
  matchCount: jsonIntFromDynamic(json['matchCount']),
  checkedCount: jsonIntFromDynamic(json['checkedCount']),
  existingCount: jsonIntFromDynamic(json['existingCount']),
  samples:
      (json['samples'] as List<dynamic>?)
          ?.map((e) => StorytellerSampleDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StorytellerSampleDto>[],
);

Map<String, dynamic> _$StorytellerColumnDtoToJson(_StorytellerColumnDto instance) => <String, dynamic>{
  'table': instance.table,
  'column': instance.column,
  'matchCount': instance.matchCount,
  'checkedCount': instance.checkedCount,
  'existingCount': instance.existingCount,
  'samples': instance.samples,
};

_StorytellerSampleDto _$StorytellerSampleDtoFromJson(Map<String, dynamic> json) => _StorytellerSampleDto(
  before: jsonNonEmptyString(json['before']),
  after: jsonNonEmptyString(json['after']),
  targetExists: jsonBoolFromDynamic(json['targetExists']),
);

Map<String, dynamic> _$StorytellerSampleDtoToJson(_StorytellerSampleDto instance) => <String, dynamic>{
  'before': instance.before,
  'after': instance.after,
  'targetExists': instance.targetExists,
};

_StorytellerRewriteResultDto _$StorytellerRewriteResultDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerRewriteResultDto(
      from: jsonNonEmptyString(json['from']),
      to: jsonNonEmptyString(json['to']),
      updated:
          (json['updated'] as List<dynamic>?)
              ?.map((e) => StorytellerUpdateDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StorytellerUpdateDto>[],
      totalUpdated: jsonIntFromDynamic(json['totalUpdated']),
    );

Map<String, dynamic> _$StorytellerRewriteResultDtoToJson(_StorytellerRewriteResultDto instance) => <String, dynamic>{
  'from': instance.from,
  'to': instance.to,
  'updated': instance.updated,
  'totalUpdated': instance.totalUpdated,
};

_StorytellerUpdateDto _$StorytellerUpdateDtoFromJson(Map<String, dynamic> json) => _StorytellerUpdateDto(
  table: jsonNonEmptyString(json['table']),
  column: jsonNonEmptyString(json['column']),
  count: jsonIntFromDynamic(json['count']),
);

Map<String, dynamic> _$StorytellerUpdateDtoToJson(_StorytellerUpdateDto instance) => <String, dynamic>{
  'table': instance.table,
  'column': instance.column,
  'count': instance.count,
};
