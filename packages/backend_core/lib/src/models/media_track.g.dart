// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_track.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaTrack _$MediaTrackFromJson(Map<String, dynamic> json) => _MediaTrack(
  index: (json['index'] as num).toInt(),
  title: json['title'] as String,
  streamUri: json['streamUri'] as String,
  headers:
      (json['headers'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ?? const <String, String>{},
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble() ?? 0,
  startOffsetSeconds: (json['startOffsetSeconds'] as num?)?.toDouble() ?? 0,
  mimeType: json['mimeType'] as String?,
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
  fileId: json['fileId'] as String?,
  codec: json['codec'] as String?,
);

Map<String, dynamic> _$MediaTrackToJson(_MediaTrack instance) => <String, dynamic>{
  'index': instance.index,
  'title': instance.title,
  'streamUri': instance.streamUri,
  'headers': instance.headers,
  'durationSeconds': instance.durationSeconds,
  'startOffsetSeconds': instance.startOffsetSeconds,
  'mimeType': instance.mimeType,
  'sizeBytes': instance.sizeBytes,
  'fileId': instance.fileId,
  'codec': instance.codec,
};

_MediaChapter _$MediaChapterFromJson(Map<String, dynamic> json) => _MediaChapter(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  startSeconds: (json['startSeconds'] as num).toDouble(),
  endSeconds: (json['endSeconds'] as num).toDouble(),
);

Map<String, dynamic> _$MediaChapterToJson(_MediaChapter instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'startSeconds': instance.startSeconds,
  'endSeconds': instance.endSeconds,
};
