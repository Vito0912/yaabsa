// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_playback_session_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsPlaybackSessionDto _$AbsPlaybackSessionDtoFromJson(Map<String, dynamic> json) => _AbsPlaybackSessionDto(
  id: jsonStringFromDynamic(json['id']),
  libraryId: jsonStringFromDynamic(json['libraryId']),
  libraryItemId: jsonStringFromDynamic(json['libraryItemId']),
  episodeId: jsonStringFromDynamic(json['episodeId']),
  mediaType: jsonStringFromDynamic(json['mediaType']),
  displayTitle: jsonStringFromDynamic(json['displayTitle']),
  displayAuthor: jsonStringFromDynamic(json['displayAuthor']),
  duration: json['duration'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['duration']),
  currentTime: json['currentTime'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['currentTime']),
  playMethod: jsonIntFromDynamic(json['playMethod']),
  audioTracks:
      (json['audioTracks'] as List<dynamic>?)
          ?.map((e) => AbsAudioTrackDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsAudioTrackDto>[],
  chapters:
      (json['chapters'] as List<dynamic>?)?.map((e) => AbsChapterDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsChapterDto>[],
);

Map<String, dynamic> _$AbsPlaybackSessionDtoToJson(_AbsPlaybackSessionDto instance) => <String, dynamic>{
  'id': instance.id,
  'libraryId': instance.libraryId,
  'libraryItemId': instance.libraryItemId,
  'episodeId': instance.episodeId,
  'mediaType': instance.mediaType,
  'displayTitle': instance.displayTitle,
  'displayAuthor': instance.displayAuthor,
  'duration': instance.duration,
  'currentTime': instance.currentTime,
  'playMethod': instance.playMethod,
  'audioTracks': instance.audioTracks,
  'chapters': instance.chapters,
};
