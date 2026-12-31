import 'package:backend_abs/api/me/status.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'abs_user_dto.freezed.dart';
part 'abs_user_dto.g.dart';

@freezed
abstract class AbsPermissionsDto with _$AbsPermissionsDto {
  const factory AbsPermissionsDto({
    @JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool download,
    @JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool update,
    @JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool delete,
    @JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool upload,
    @JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool createEreader,
    @JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic) @Default(true) bool accessAllLibraries,
    @JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic)
    @Default(false)
    bool accessExplicitContent,
  }) = _AbsPermissionsDto;

  factory AbsPermissionsDto.fromJson(Map<String, dynamic> json) => _$AbsPermissionsDtoFromJson(json);
}

@freezed
abstract class AbsServerSettingsDto with _$AbsServerSettingsDto {
  const factory AbsServerSettingsDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'version', fromJson: jsonStringFromDynamic) String? version,
    @JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic) int? buildNumber,
  }) = _AbsServerSettingsDto;

  factory AbsServerSettingsDto.fromJson(Map<String, dynamic> json) => _$AbsServerSettingsDtoFromJson(json);
}

@freezed
abstract class AbsUserDto with _$AbsUserDto {
  const factory AbsUserDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username,
    @JsonKey(name: 'email', fromJson: jsonStringFromDynamic) String? email,
    @JsonKey(name: 'type', fromJson: jsonStringFromDynamic) String? type,
    @JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,
    @JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic) String? accessToken,
    @JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic) String? refreshToken,
    @JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic) String? apiKey,
    @JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic) @Default(true) bool isActive,
    @JsonKey(name: 'permissions') @Default(AbsPermissionsDto()) AbsPermissionsDto permissions,
    @JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic)
    @Default(<String>[])
    List<String> librariesAccessible,
  }) = _AbsUserDto;

  factory AbsUserDto.fromJson(Map<String, dynamic> json) => _$AbsUserDtoFromJson(json);
}

@freezed
abstract class AbsLoginResponseDto with _$AbsLoginResponseDto {
  const factory AbsLoginResponseDto({
    @JsonKey(name: 'user') AbsUserDto? user,
    @JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic) String? userDefaultLibraryId,
    @JsonKey(name: 'serverSettings') AbsServerSettingsDto? serverSettings,
  }) = _AbsLoginResponseDto;

  factory AbsLoginResponseDto.fromJson(Map<String, dynamic> json) => _$AbsLoginResponseDtoFromJson(json);
}

@freezed
abstract class AbsServerStatusDto with _$AbsServerStatusDto {
  @JsonSerializable(explicitToJson: true)
  const factory AbsServerStatusDto({
    @JsonKey(name: 'app', fromJson: jsonStringFromDynamic) String? app,
    @JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic) String? serverVersion,
    @JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic) @Default(true) bool isInit,
    @JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,
    @JsonKey(name: 'authFormData') AuthFormData? authFormData,
    @JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> authMethods,
    @JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic) String? configPath,
    @JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic) String? metadataPath,
  }) = _AbsServerStatusDto;

  factory AbsServerStatusDto.fromJson(Map<String, dynamic> json) => _$AbsServerStatusDtoFromJson(json);
}
