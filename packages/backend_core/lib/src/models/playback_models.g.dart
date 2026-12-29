// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playback_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RemotePlaybackSession _$RemotePlaybackSessionFromJson(Map<String, dynamic> json) =>
    _RemotePlaybackSession(sessionId: json['sessionId'] as String);

Map<String, dynamic> _$RemotePlaybackSessionToJson(_RemotePlaybackSession instance) => <String, dynamic>{
  'sessionId': instance.sessionId,
};

_PlaybackStartRequest _$PlaybackStartRequestFromJson(Map<String, dynamic> json) => _PlaybackStartRequest(
  itemId: json['itemId'] as String,
  episodeId: json['episodeId'] as String?,
  preferredPlayMode:
      $enumDecodeNullable(_$PreferredPlayModeEnumMap, json['preferredPlayMode']) ?? PreferredPlayMode.auto,
  supportedMimeTypes:
      (json['supportedMimeTypes'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  deviceDisplayName: json['deviceDisplayName'] as String?,
  deviceId: json['deviceId'] as String?,
  clientName: json['clientName'] as String?,
  clientVersion: json['clientVersion'] as String?,
  manufacturer: json['manufacturer'] as String?,
  deviceModel: json['deviceModel'] as String?,
  sdkVersion: json['sdkVersion'] as String?,
  mediaPlayer: json['mediaPlayer'] as String?,
);

Map<String, dynamic> _$PlaybackStartRequestToJson(_PlaybackStartRequest instance) => <String, dynamic>{
  'itemId': instance.itemId,
  'episodeId': instance.episodeId,
  'preferredPlayMode': _$PreferredPlayModeEnumMap[instance.preferredPlayMode]!,
  'supportedMimeTypes': instance.supportedMimeTypes,
  'deviceDisplayName': instance.deviceDisplayName,
  'deviceId': instance.deviceId,
  'clientName': instance.clientName,
  'clientVersion': instance.clientVersion,
  'manufacturer': instance.manufacturer,
  'deviceModel': instance.deviceModel,
  'sdkVersion': instance.sdkVersion,
  'mediaPlayer': instance.mediaPlayer,
};

const _$PreferredPlayModeEnumMap = {
  PreferredPlayMode.auto: 'auto',
  PreferredPlayMode.directPlay: 'directPlay',
  PreferredPlayMode.transcode: 'transcode',
};

_ResolvedPlayback _$ResolvedPlaybackFromJson(Map<String, dynamic> json) => _ResolvedPlayback(
  itemId: json['itemId'] as String,
  libraryId: json['libraryId'] as String?,
  episodeId: json['episodeId'] as String?,
  playMethod: $enumDecode(_$PlayMethodEnumMap, json['playMethod']),
  tracks:
      (json['tracks'] as List<dynamic>?)?.map((e) => MediaTrack.fromJson(e as Map<String, dynamic>)).toList() ??
      const <MediaTrack>[],
  chapters:
      (json['chapters'] as List<dynamic>?)?.map((e) => MediaChapter.fromJson(e as Map<String, dynamic>)).toList() ??
      const <MediaChapter>[],
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble() ?? 0,
  startPositionSeconds: (json['startPositionSeconds'] as num?)?.toDouble() ?? 0,
  cover: json['cover'] == null ? null : CoverAsset.fromJson(json['cover'] as Map<String, dynamic>),
  title: json['title'] as String?,
  author: json['author'] as String?,
);

Map<String, dynamic> _$ResolvedPlaybackToJson(_ResolvedPlayback instance) => <String, dynamic>{
  'itemId': instance.itemId,
  'libraryId': instance.libraryId,
  'episodeId': instance.episodeId,
  'playMethod': _$PlayMethodEnumMap[instance.playMethod]!,
  'tracks': instance.tracks,
  'chapters': instance.chapters,
  'durationSeconds': instance.durationSeconds,
  'startPositionSeconds': instance.startPositionSeconds,
  'cover': instance.cover,
  'title': instance.title,
  'author': instance.author,
};

const _$PlayMethodEnumMap = {
  PlayMethod.directPlay: 'directPlay',
  PlayMethod.directStream: 'directStream',
  PlayMethod.transcode: 'transcode',
  PlayMethod.local: 'local',
};

_PlaybackSessionHandle _$PlaybackSessionHandleFromJson(Map<String, dynamic> json) => _PlaybackSessionHandle(
  playback: ResolvedPlayback.fromJson(json['playback'] as Map<String, dynamic>),
  remoteSession: json['remoteSession'] == null
      ? null
      : RemotePlaybackSession.fromJson(json['remoteSession'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlaybackSessionHandleToJson(_PlaybackSessionHandle instance) => <String, dynamic>{
  'playback': instance.playback,
  'remoteSession': instance.remoteSession,
};
