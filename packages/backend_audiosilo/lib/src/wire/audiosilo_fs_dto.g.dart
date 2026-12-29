// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_fs_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloFsEntryDto _$AudioSiloFsEntryDtoFromJson(Map<String, dynamic> json) => _AudioSiloFsEntryDto(
  name: jsonStringFromDynamic(json['name']),
  path: jsonStringFromDynamic(json['path']),
  isDir: json['is_dir'] == null ? false : jsonBoolRequiredFromDynamic(json['is_dir']),
  isAudio: json['is_audio'] == null ? false : jsonBoolRequiredFromDynamic(json['is_audio']),
  size: jsonIntFromDynamic(json['size']),
  isBook: json['is_book'] == null ? false : jsonBoolRequiredFromDynamic(json['is_book']),
  title: jsonStringFromDynamic(json['title']),
  author: jsonStringFromDynamic(json['author']),
  coverVersion: jsonStringFromDynamic(json['cover_version']),
);

Map<String, dynamic> _$AudioSiloFsEntryDtoToJson(_AudioSiloFsEntryDto instance) => <String, dynamic>{
  'name': instance.name,
  'path': instance.path,
  'is_dir': instance.isDir,
  'is_audio': instance.isAudio,
  'size': instance.size,
  'is_book': instance.isBook,
  'title': instance.title,
  'author': instance.author,
  'cover_version': instance.coverVersion,
};

_AudioSiloFsResponseDto _$AudioSiloFsResponseDtoFromJson(Map<String, dynamic> json) => _AudioSiloFsResponseDto(
  path: jsonStringFromDynamic(json['path']),
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map((e) => AudioSiloFsEntryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloFsEntryDto>[],
);

Map<String, dynamic> _$AudioSiloFsResponseDtoToJson(_AudioSiloFsResponseDto instance) => <String, dynamic>{
  'path': instance.path,
  'entries': instance.entries,
};
