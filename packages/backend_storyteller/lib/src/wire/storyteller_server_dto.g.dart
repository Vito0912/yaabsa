// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_server_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerPublicServerDto _$StorytellerPublicServerDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerPublicServerDto(
      id: jsonNonEmptyString(json['id']),
      publicKey: jsonNonEmptyString(json['publicKey']),
      publicUrl: jsonNonEmptyString(json['publicUrl']),
      capabilities: json['capabilities'] == null ? const <String>[] : jsonStringListFromDynamic(json['capabilities']),
    );

Map<String, dynamic> _$StorytellerPublicServerDtoToJson(_StorytellerPublicServerDto instance) => <String, dynamic>{
  'id': instance.id,
  'publicKey': instance.publicKey,
  'publicUrl': instance.publicUrl,
  'capabilities': instance.capabilities,
};

_StorytellerServerDetailsDto _$StorytellerServerDetailsDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerServerDetailsDto(version: jsonNonEmptyString(json['version']));

Map<String, dynamic> _$StorytellerServerDetailsDtoToJson(_StorytellerServerDetailsDto instance) => <String, dynamic>{
  'version': instance.version,
};
