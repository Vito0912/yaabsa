// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsPermissionsDto _$AbsPermissionsDtoFromJson(Map<String, dynamic> json) => _AbsPermissionsDto(
  download: json['download'] == null ? false : jsonBoolRequiredFromDynamic(json['download']),
  update: json['update'] == null ? false : jsonBoolRequiredFromDynamic(json['update']),
  delete: json['delete'] == null ? false : jsonBoolRequiredFromDynamic(json['delete']),
  upload: json['upload'] == null ? false : jsonBoolRequiredFromDynamic(json['upload']),
  createEreader: json['createEreader'] == null ? false : jsonBoolRequiredFromDynamic(json['createEreader']),
  accessAllLibraries: json['accessAllLibraries'] == null
      ? true
      : jsonBoolRequiredFromDynamic(json['accessAllLibraries']),
  accessExplicitContent: json['accessExplicitContent'] == null
      ? false
      : jsonBoolRequiredFromDynamic(json['accessExplicitContent']),
);

Map<String, dynamic> _$AbsPermissionsDtoToJson(_AbsPermissionsDto instance) => <String, dynamic>{
  'download': instance.download,
  'update': instance.update,
  'delete': instance.delete,
  'upload': instance.upload,
  'createEreader': instance.createEreader,
  'accessAllLibraries': instance.accessAllLibraries,
  'accessExplicitContent': instance.accessExplicitContent,
};

_AbsServerSettingsDto _$AbsServerSettingsDtoFromJson(Map<String, dynamic> json) => _AbsServerSettingsDto(
  id: jsonStringFromDynamic(json['id']),
  version: jsonStringFromDynamic(json['version']),
  buildNumber: jsonIntFromDynamic(json['buildNumber']),
);

Map<String, dynamic> _$AbsServerSettingsDtoToJson(_AbsServerSettingsDto instance) => <String, dynamic>{
  'id': instance.id,
  'version': instance.version,
  'buildNumber': instance.buildNumber,
};

_AbsUserDto _$AbsUserDtoFromJson(Map<String, dynamic> json) => _AbsUserDto(
  id: jsonStringFromDynamic(json['id']),
  username: jsonStringFromDynamic(json['username']),
  email: jsonStringFromDynamic(json['email']),
  type: jsonStringFromDynamic(json['type']),
  token: jsonStringFromDynamic(json['token']),
  accessToken: jsonStringFromDynamic(json['accessToken']),
  refreshToken: jsonStringFromDynamic(json['refreshToken']),
  apiKey: jsonStringFromDynamic(json['apiKey']),
  isActive: json['isActive'] == null ? true : jsonBoolRequiredFromDynamic(json['isActive']),
  permissions: json['permissions'] == null
      ? const AbsPermissionsDto()
      : AbsPermissionsDto.fromJson(json['permissions'] as Map<String, dynamic>),
  librariesAccessible: json['librariesAccessible'] == null
      ? const <String>[]
      : jsonStringListFromDynamic(json['librariesAccessible']),
);

Map<String, dynamic> _$AbsUserDtoToJson(_AbsUserDto instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'type': instance.type,
  'token': instance.token,
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
  'apiKey': instance.apiKey,
  'isActive': instance.isActive,
  'permissions': instance.permissions,
  'librariesAccessible': instance.librariesAccessible,
};

_AbsLoginResponseDto _$AbsLoginResponseDtoFromJson(Map<String, dynamic> json) => _AbsLoginResponseDto(
  user: json['user'] == null ? null : AbsUserDto.fromJson(json['user'] as Map<String, dynamic>),
  userDefaultLibraryId: jsonStringFromDynamic(json['userDefaultLibraryId']),
  serverSettings: json['serverSettings'] == null
      ? null
      : AbsServerSettingsDto.fromJson(json['serverSettings'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbsLoginResponseDtoToJson(_AbsLoginResponseDto instance) => <String, dynamic>{
  'user': instance.user,
  'userDefaultLibraryId': instance.userDefaultLibraryId,
  'serverSettings': instance.serverSettings,
};

_AbsServerStatusDto _$AbsServerStatusDtoFromJson(Map<String, dynamic> json) => _AbsServerStatusDto(
  app: jsonStringFromDynamic(json['app']),
  serverVersion: jsonStringFromDynamic(json['serverVersion']),
  isInit: json['isInit'] == null ? true : jsonBoolRequiredFromDynamic(json['isInit']),
  language: jsonStringFromDynamic(json['language']),
  authFormData: json['authFormData'] == null
      ? null
      : AuthFormData.fromJson(json['authFormData'] as Map<String, dynamic>),
  authMethods: json['authMethods'] == null ? const <String>[] : jsonStringListFromDynamic(json['authMethods']),
  configPath: jsonStringFromDynamic(json['ConfigPath']),
  metadataPath: jsonStringFromDynamic(json['MetadataPath']),
);

Map<String, dynamic> _$AbsServerStatusDtoToJson(_AbsServerStatusDto instance) => <String, dynamic>{
  'app': instance.app,
  'serverVersion': instance.serverVersion,
  'isInit': instance.isInit,
  'language': instance.language,
  'authFormData': instance.authFormData?.toJson(),
  'authMethods': instance.authMethods,
  'ConfigPath': instance.configPath,
  'MetadataPath': instance.metadataPath,
};
