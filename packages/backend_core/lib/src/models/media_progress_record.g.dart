// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_progress_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimedProgress _$TimedProgressFromJson(Map<String, dynamic> json) => _TimedProgress(
  positionSeconds: (json['positionSeconds'] as num?)?.toDouble() ?? 0,
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$TimedProgressToJson(_TimedProgress instance) => <String, dynamic>{
  'positionSeconds': instance.positionSeconds,
  'durationSeconds': instance.durationSeconds,
};

_DocumentProgress _$DocumentProgressFromJson(Map<String, dynamic> json) =>
    _DocumentProgress(location: json['location'] as String?, fraction: (json['fraction'] as num?)?.toDouble() ?? 0);

Map<String, dynamic> _$DocumentProgressToJson(_DocumentProgress instance) => <String, dynamic>{
  'location': instance.location,
  'fraction': instance.fraction,
};

_MediaProgressRecord _$MediaProgressRecordFromJson(Map<String, dynamic> json) => _MediaProgressRecord(
  id: json['id'] as String?,
  itemId: json['itemId'] as String,
  episodeId: json['episodeId'] as String?,
  timed: json['timed'] == null ? null : TimedProgress.fromJson(json['timed'] as Map<String, dynamic>),
  document: json['document'] == null ? null : DocumentProgress.fromJson(json['document'] as Map<String, dynamic>),
  reportedFraction: (json['reportedFraction'] as num?)?.toDouble(),
  isFinished: json['isFinished'] as bool? ?? false,
  hideFromContinueListening: json['hideFromContinueListening'] as bool? ?? false,
  startedAtEpochMs: (json['startedAtEpochMs'] as num?)?.toInt(),
  finishedAtEpochMs: (json['finishedAtEpochMs'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$MediaProgressRecordToJson(_MediaProgressRecord instance) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'episodeId': instance.episodeId,
  'timed': instance.timed,
  'document': instance.document,
  'reportedFraction': instance.reportedFraction,
  'isFinished': instance.isFinished,
  'hideFromContinueListening': instance.hideFromContinueListening,
  'startedAtEpochMs': instance.startedAtEpochMs,
  'finishedAtEpochMs': instance.finishedAtEpochMs,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
};

_ProgressUpdateRequest _$ProgressUpdateRequestFromJson(Map<String, dynamic> json) => _ProgressUpdateRequest(
  itemId: json['itemId'] as String,
  episodeId: json['episodeId'] as String?,
  sessionId: json['sessionId'] as String?,
  timed: json['timed'] == null ? null : TimedProgress.fromJson(json['timed'] as Map<String, dynamic>),
  document: json['document'] == null ? null : DocumentProgress.fromJson(json['document'] as Map<String, dynamic>),
  timeListenedDeltaSeconds: (json['timeListenedDeltaSeconds'] as num?)?.toDouble(),
  isFinished: json['isFinished'] as bool?,
  hideFromContinueListening: json['hideFromContinueListening'] as bool?,
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$ProgressUpdateRequestToJson(_ProgressUpdateRequest instance) => <String, dynamic>{
  'itemId': instance.itemId,
  'episodeId': instance.episodeId,
  'sessionId': instance.sessionId,
  'timed': instance.timed,
  'document': instance.document,
  'timeListenedDeltaSeconds': instance.timeListenedDeltaSeconds,
  'isFinished': instance.isFinished,
  'hideFromContinueListening': instance.hideFromContinueListening,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
};
