// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_account_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerPermissionsDto _$StorytellerPermissionsDtoFromJson(Map<String, dynamic> json) => _StorytellerPermissionsDto(
  userList: jsonBoolFromDynamic(json['userList']),
  settingsUpdate: jsonBoolFromDynamic(json['settingsUpdate']),
  bookDownload: jsonBoolFromDynamic(json['bookDownload']),
  bookUpdate: jsonBoolFromDynamic(json['bookUpdate']),
  bookDelete: jsonBoolFromDynamic(json['bookDelete']),
  bookCreate: jsonBoolFromDynamic(json['bookCreate']),
  bookProcess: jsonBoolFromDynamic(json['bookProcess']),
);

Map<String, dynamic> _$StorytellerPermissionsDtoToJson(_StorytellerPermissionsDto instance) => <String, dynamic>{
  'userList': instance.userList,
  'settingsUpdate': instance.settingsUpdate,
  'bookDownload': instance.bookDownload,
  'bookUpdate': instance.bookUpdate,
  'bookDelete': instance.bookDelete,
  'bookCreate': instance.bookCreate,
  'bookProcess': instance.bookProcess,
};

_StorytellerProfileDto _$StorytellerProfileDtoFromJson(Map<String, dynamic> json) => _StorytellerProfileDto(
  id: jsonNonEmptyString(json['id']),
  username: jsonNonEmptyString(json['username']),
  email: jsonNonEmptyString(json['email']),
  permissions: json['permissions'] == null
      ? null
      : StorytellerPermissionsDto.fromJson(json['permissions'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StorytellerProfileDtoToJson(_StorytellerProfileDto instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'permissions': instance.permissions,
};

_StorytellerApiTokenDto _$StorytellerApiTokenDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerApiTokenDto(token: jsonNonEmptyString(json['token']));

Map<String, dynamic> _$StorytellerApiTokenDtoToJson(_StorytellerApiTokenDto instance) => <String, dynamic>{
  'token': instance.token,
};

_StorytellerInviteDto _$StorytellerInviteDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerInviteDto(key: jsonNonEmptyString(json['key']), email: jsonNonEmptyString(json['email']));

Map<String, dynamic> _$StorytellerInviteDtoToJson(_StorytellerInviteDto instance) => <String, dynamic>{
  'key': instance.key,
  'email': instance.email,
};
