// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerServerUserDto _$StorytellerServerUserDtoFromJson(Map<String, dynamic> json) => _StorytellerServerUserDto(
  id: jsonNonEmptyString(json['id']),
  username: jsonNonEmptyString(json['username']),
  name: jsonNonEmptyString(json['name']),
  email: jsonNonEmptyString(json['email']),
  permissions: json['permissions'] == null ? const <String, bool>{} : _parsePermissions(json['permissions']),
);

Map<String, dynamic> _$StorytellerServerUserDtoToJson(_StorytellerServerUserDto instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'name': instance.name,
  'email': instance.email,
  'permissions': instance.permissions,
};
