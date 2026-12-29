// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaBookmark _$MediaBookmarkFromJson(Map<String, dynamic> json) => _MediaBookmark(
  id: json['id'] as String?,
  itemId: json['itemId'] as String,
  timeSeconds: (json['timeSeconds'] as num).toDouble(),
  title: json['title'] as String,
  label: json['label'] as String?,
  clientId: json['clientId'] as String?,
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  supportsLabels: json['supportsLabels'] as bool? ?? true,
  supportsOfflineMutations: json['supportsOfflineMutations'] as bool? ?? true,
);

Map<String, dynamic> _$MediaBookmarkToJson(_MediaBookmark instance) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'timeSeconds': instance.timeSeconds,
  'title': instance.title,
  'label': instance.label,
  'clientId': instance.clientId,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'supportsLabels': instance.supportsLabels,
  'supportsOfflineMutations': instance.supportsOfflineMutations,
};
