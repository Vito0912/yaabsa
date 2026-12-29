// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_logs_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerLogsResponseDto _$StorytellerLogsResponseDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerLogsResponseDto(
      lines: json['lines'] == null ? const <String>[] : _parseLogLines(json['lines']),
      date: jsonNonEmptyString(json['date']),
      availableDates: json['availableDates'] == null ? const <String>[] : _parseAvailableDates(json['availableDates']),
      totalBytes: jsonIntFromDynamic(json['totalBytes']),
    );

Map<String, dynamic> _$StorytellerLogsResponseDtoToJson(_StorytellerLogsResponseDto instance) => <String, dynamic>{
  'lines': instance.lines,
  'date': instance.date,
  'availableDates': instance.availableDates,
  'totalBytes': instance.totalBytes,
};
