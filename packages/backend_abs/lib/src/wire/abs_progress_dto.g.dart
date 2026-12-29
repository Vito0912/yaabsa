// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_progress_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsMediaProgressDto _$AbsMediaProgressDtoFromJson(Map<String, dynamic> json) => _AbsMediaProgressDto(
  id: jsonStringFromDynamic(json['id']),
  libraryItemId: jsonStringFromDynamic(json['libraryItemId']),
  itemId: jsonStringFromDynamic(json['itemId']),
  episodeId: jsonStringFromDynamic(json['episodeId']),
  currentTime: json['currentTime'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['currentTime']),
  duration: json['duration'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['duration']),
  progress: jsonDoubleFromDynamic(json['progress']),
  isFinished: json['isFinished'] == null ? false : jsonBoolRequiredFromDynamic(json['isFinished']),
  hideFromContinueListening: json['hideFromContinueListening'] == null
      ? false
      : jsonBoolRequiredFromDynamic(json['hideFromContinueListening']),
  ebookLocation: jsonStringFromDynamic(json['ebookLocation']),
  ebookProgress: jsonDoubleFromDynamic(json['ebookProgress']),
  startedAt: jsonIntFromDynamic(json['startedAt']),
  finishedAt: jsonIntFromDynamic(json['finishedAt']),
  lastUpdate: jsonIntFromDynamic(json['lastUpdate']),
  updatedAt: jsonIntFromDynamic(json['updatedAt']),
);

Map<String, dynamic> _$AbsMediaProgressDtoToJson(_AbsMediaProgressDto instance) => <String, dynamic>{
  'id': instance.id,
  'libraryItemId': instance.libraryItemId,
  'itemId': instance.itemId,
  'episodeId': instance.episodeId,
  'currentTime': instance.currentTime,
  'duration': instance.duration,
  'progress': instance.progress,
  'isFinished': instance.isFinished,
  'hideFromContinueListening': instance.hideFromContinueListening,
  'ebookLocation': instance.ebookLocation,
  'ebookProgress': instance.ebookProgress,
  'startedAt': instance.startedAt,
  'finishedAt': instance.finishedAt,
  'lastUpdate': instance.lastUpdate,
  'updatedAt': instance.updatedAt,
};

_AbsMediaProgressResponseDto _$AbsMediaProgressResponseDtoFromJson(Map<String, dynamic> json) =>
    _AbsMediaProgressResponseDto(
      mediaProgress:
          (json['mediaProgress'] as List<dynamic>?)
              ?.map((e) => AbsMediaProgressDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AbsMediaProgressDto>[],
    );

Map<String, dynamic> _$AbsMediaProgressResponseDtoToJson(_AbsMediaProgressResponseDto instance) => <String, dynamic>{
  'mediaProgress': instance.mediaProgress,
};
