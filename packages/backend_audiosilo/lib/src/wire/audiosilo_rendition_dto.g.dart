// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_rendition_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloRenditionStatusDto _$AudioSiloRenditionStatusDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloRenditionStatusDto(
      kind: jsonNonEmptyString(json['kind']),
      files:
          (json['files'] as List<dynamic>?)
              ?.map((e) => AudioSiloRenditionFileDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloRenditionFileDto>[],
    );

Map<String, dynamic> _$AudioSiloRenditionStatusDtoToJson(_AudioSiloRenditionStatusDto instance) => <String, dynamic>{
  'kind': instance.kind,
  'files': instance.files,
};

_AudioSiloRenditionFileDto _$AudioSiloRenditionFileDtoFromJson(Map<String, dynamic> json) => _AudioSiloRenditionFileDto(
  path: jsonNonEmptyString(json['path']),
  state: jsonNonEmptyString(json['state']),
  bytes: jsonIntFromDynamic(json['bytes']),
  retryAfterSeconds: jsonIntFromDynamic(json['retry_after_seconds']),
);

Map<String, dynamic> _$AudioSiloRenditionFileDtoToJson(_AudioSiloRenditionFileDto instance) => <String, dynamic>{
  'path': instance.path,
  'state': instance.state,
  'bytes': instance.bytes,
  'retry_after_seconds': instance.retryAfterSeconds,
};
