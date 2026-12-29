// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listening_sync_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListeningSyncEvent _$ListeningSyncEventFromJson(Map<String, dynamic> json) => _ListeningSyncEvent(
  id: json['id'] as String,
  kind: json['kind'] as String,
  itemId: json['itemId'] as String,
  fromPositionSeconds: (json['fromPositionSeconds'] as num?)?.toDouble(),
  toPositionSeconds: (json['toPositionSeconds'] as num?)?.toDouble(),
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble(),
  playbackSpeed: (json['playbackSpeed'] as num?)?.toDouble(),
  startedAtIso: json['startedAtIso'] as String?,
  endedAtIso: json['endedAtIso'] as String?,
  atIso: json['atIso'] as String?,
  startReason: json['startReason'] as String?,
  baseVersion: (json['baseVersion'] as num?)?.toInt(),
);

Map<String, dynamic> _$ListeningSyncEventToJson(_ListeningSyncEvent instance) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'itemId': instance.itemId,
  'fromPositionSeconds': instance.fromPositionSeconds,
  'toPositionSeconds': instance.toPositionSeconds,
  'durationSeconds': instance.durationSeconds,
  'playbackSpeed': instance.playbackSpeed,
  'startedAtIso': instance.startedAtIso,
  'endedAtIso': instance.endedAtIso,
  'atIso': instance.atIso,
  'startReason': instance.startReason,
  'baseVersion': instance.baseVersion,
};

_ListeningSyncResultItem _$ListeningSyncResultItemFromJson(Map<String, dynamic> json) => _ListeningSyncResultItem(
  id: json['id'] as String,
  status: json['status'] as String,
  acknowledged: json['acknowledged'] as bool? ?? false,
  version: (json['version'] as num?)?.toInt(),
  error: json['error'] as String?,
);

Map<String, dynamic> _$ListeningSyncResultItemToJson(_ListeningSyncResultItem instance) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'acknowledged': instance.acknowledged,
  'version': instance.version,
  'error': instance.error,
};

_ListeningSyncBatchResult _$ListeningSyncBatchResultFromJson(Map<String, dynamic> json) => _ListeningSyncBatchResult(
  serverTimeIso: json['serverTimeIso'] as String?,
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => ListeningSyncResultItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ListeningSyncResultItem>[],
);

Map<String, dynamic> _$ListeningSyncBatchResultToJson(_ListeningSyncBatchResult instance) => <String, dynamic>{
  'serverTimeIso': instance.serverTimeIso,
  'results': instance.results,
};
