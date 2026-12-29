// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_processing_tools_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerJobDto _$StorytellerJobDtoFromJson(Map<String, dynamic> json) => _StorytellerJobDto(
  uuid: json['uuid'] as String,
  type: json['type'] as String,
  bookTitle: json['bookTitle'] as String?,
  status: json['status'] as String,
  stage: json['stage'] as String?,
  progress: (json['progress'] as num).toDouble(),
  error: json['error'] as String?,
);

Map<String, dynamic> _$StorytellerJobDtoToJson(_StorytellerJobDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'type': instance.type,
  'bookTitle': instance.bookTitle,
  'status': instance.status,
  'stage': instance.stage,
  'progress': instance.progress,
  'error': instance.error,
};

_StorytellerQualityDto _$StorytellerQualityDtoFromJson(Map<String, dynamic> json) => _StorytellerQualityDto(
  grade: json['grade'] as String,
  score: (json['score'] as num?)?.toDouble(),
  confidence: (json['confidence'] as num?)?.toDouble(),
  sentenceCoverage: (json['sentenceCoverage'] as num?)?.toDouble(),
  audioCoverage: (json['audioCoverage'] as num?)?.toDouble(),
);

Map<String, dynamic> _$StorytellerQualityDtoToJson(_StorytellerQualityDto instance) => <String, dynamic>{
  'grade': instance.grade,
  'score': instance.score,
  'confidence': instance.confidence,
  'sentenceCoverage': instance.sentenceCoverage,
  'audioCoverage': instance.audioCoverage,
};

_StorytellerTotalsDto _$StorytellerTotalsDtoFromJson(Map<String, dynamic> json) => _StorytellerTotalsDto(
  sentences: (json['sentences'] as num).toInt(),
  unmatchedSentences: (json['unmatchedSentences'] as num).toInt(),
  unalignedTracks: (json['unalignedTracks'] as num).toInt(),
);

Map<String, dynamic> _$StorytellerTotalsDtoToJson(_StorytellerTotalsDto instance) => <String, dynamic>{
  'sentences': instance.sentences,
  'unmatchedSentences': instance.unmatchedSentences,
  'unalignedTracks': instance.unalignedTracks,
};

_StorytellerReportDto _$StorytellerReportDtoFromJson(Map<String, dynamic> json) => _StorytellerReportDto(
  summary: StorytellerQualityDto.fromJson(json['summary'] as Map<String, dynamic>),
  previous: json['previous'] == null ? null : StorytellerQualityDto.fromJson(json['previous'] as Map<String, dynamic>),
  createdAt: json['createdAt'] as String,
  totals: StorytellerTotalsDto.fromJson(json['totals'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StorytellerReportDtoToJson(_StorytellerReportDto instance) => <String, dynamic>{
  'summary': instance.summary,
  'previous': instance.previous,
  'createdAt': instance.createdAt,
  'totals': instance.totals,
};

_StorytellerScanProgressDto _$StorytellerScanProgressDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerScanProgressDto(processed: (json['processed'] as num).toInt(), total: (json['total'] as num).toInt());

Map<String, dynamic> _$StorytellerScanProgressDtoToJson(_StorytellerScanProgressDto instance) => <String, dynamic>{
  'processed': instance.processed,
  'total': instance.total,
};

_StorytellerScanDto _$StorytellerScanDtoFromJson(Map<String, dynamic> json) => _StorytellerScanDto(
  running: json['running'] as bool,
  progress: json['progress'] == null
      ? null
      : StorytellerScanProgressDto.fromJson(json['progress'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StorytellerScanDtoToJson(_StorytellerScanDto instance) => <String, dynamic>{
  'running': instance.running,
  'progress': instance.progress,
};

_StorytellerLogLevelDto _$StorytellerLogLevelDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerLogLevelDto(level: json['level'] as String);

Map<String, dynamic> _$StorytellerLogLevelDtoToJson(_StorytellerLogLevelDto instance) => <String, dynamic>{
  'level': instance.level,
};
