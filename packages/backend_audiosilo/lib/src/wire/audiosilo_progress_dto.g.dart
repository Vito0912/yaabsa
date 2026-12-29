// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_progress_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloProgressDto _$AudioSiloProgressDtoFromJson(Map<String, dynamic> json) => _AudioSiloProgressDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonStringFromDynamic(json['path']),
  position: json['position'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['position']),
  duration: json['duration'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['duration']),
  finished: json['finished'] == null ? false : jsonBoolRequiredFromDynamic(json['finished']),
  playbackSpeed: jsonDoubleFromDynamic(json['playback_speed']),
  version: json['version'] == null ? 0 : jsonIntRequiredFromDynamic(json['version']),
  deviceId: jsonStringFromDynamic(json['device_id']),
  updatedAt: jsonStringFromDynamic(json['updated_at']),
  startedAt: jsonStringFromDynamic(json['started_at']),
  finishedAt: jsonStringFromDynamic(json['finished_at']),
);

Map<String, dynamic> _$AudioSiloProgressDtoToJson(_AudioSiloProgressDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'position': instance.position,
  'duration': instance.duration,
  'finished': instance.finished,
  'playback_speed': instance.playbackSpeed,
  'version': instance.version,
  'device_id': instance.deviceId,
  'updated_at': instance.updatedAt,
  'started_at': instance.startedAt,
  'finished_at': instance.finishedAt,
};

_AudioSiloProgressSingleResponseDto _$AudioSiloProgressSingleResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloProgressSingleResponseDto(
      progress: json['progress'] == null
          ? null
          : AudioSiloProgressDto.fromJson(json['progress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AudioSiloProgressSingleResponseDtoToJson(_AudioSiloProgressSingleResponseDto instance) =>
    <String, dynamic>{'progress': instance.progress};

_AudioSiloProgressListResponseDto _$AudioSiloProgressListResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloProgressListResponseDto(
      progress:
          (json['progress'] as List<dynamic>?)
              ?.map((e) => AudioSiloProgressDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloProgressDto>[],
    );

Map<String, dynamic> _$AudioSiloProgressListResponseDtoToJson(_AudioSiloProgressListResponseDto instance) =>
    <String, dynamic>{'progress': instance.progress};

_AudioSiloSyncResultDto _$AudioSiloSyncResultDtoFromJson(Map<String, dynamic> json) => _AudioSiloSyncResultDto(
  id: jsonNonEmptyString(json['id']),
  status: jsonNonEmptyString(json['status']),
  reason: jsonNonEmptyString(json['reason']),
);

Map<String, dynamic> _$AudioSiloSyncResultDtoToJson(_AudioSiloSyncResultDto instance) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'reason': instance.reason,
};

_AudioSiloSyncResponseDto _$AudioSiloSyncResponseDtoFromJson(Map<String, dynamic> json) => _AudioSiloSyncResponseDto(
  serverTime: jsonNonEmptyString(json['server_time']),
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => AudioSiloSyncResultDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloSyncResultDto>[],
);

Map<String, dynamic> _$AudioSiloSyncResponseDtoToJson(_AudioSiloSyncResponseDto instance) => <String, dynamic>{
  'server_time': instance.serverTime,
  'results': instance.results,
};
