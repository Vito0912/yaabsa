// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloUserDto _$AudioSiloUserDtoFromJson(Map<String, dynamic> json) => _AudioSiloUserDto(
  id: jsonStringFromDynamic(json['id']),
  username: jsonStringFromDynamic(json['username']),
  displayName: jsonStringFromDynamic(json['display_name']),
  role: jsonStringFromDynamic(json['role']),
  disabled: json['disabled'] == null ? false : jsonBoolRequiredFromDynamic(json['disabled']),
  hasPassword: jsonBoolFromDynamic(json['has_password']),
  isDemo: json['is_demo'] == null ? false : jsonBoolRequiredFromDynamic(json['is_demo']),
);

Map<String, dynamic> _$AudioSiloUserDtoToJson(_AudioSiloUserDto instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'display_name': instance.displayName,
  'role': instance.role,
  'disabled': instance.disabled,
  'has_password': instance.hasPassword,
  'is_demo': instance.isDemo,
};

_AudioSiloLoginResponseDto _$AudioSiloLoginResponseDtoFromJson(Map<String, dynamic> json) => _AudioSiloLoginResponseDto(
  token: jsonStringFromDynamic(json['token']),
  user: json['user'] == null ? null : AudioSiloUserDto.fromJson(json['user'] as Map<String, dynamic>),
  serverId: jsonStringFromDynamic(json['server_id']),
);

Map<String, dynamic> _$AudioSiloLoginResponseDtoToJson(_AudioSiloLoginResponseDto instance) => <String, dynamic>{
  'token': instance.token,
  'user': instance.user,
  'server_id': instance.serverId,
};

_AudioSiloRedeemResponseDto _$AudioSiloRedeemResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloRedeemResponseDto(
      serverName: jsonStringFromDynamic(json['server_name']),
      serverId: jsonStringFromDynamic(json['server_id']),
      baseUrl: jsonStringFromDynamic(json['base_url']),
      pairingToken: jsonStringFromDynamic(json['pairing_token']),
      codeExpiresAt: jsonStringFromDynamic(json['code_expires_at']),
      usesRemaining: jsonIntFromDynamic(json['uses_remaining']),
      admin: jsonBoolFromDynamic(json['admin']),
    );

Map<String, dynamic> _$AudioSiloRedeemResponseDtoToJson(_AudioSiloRedeemResponseDto instance) => <String, dynamic>{
  'server_name': instance.serverName,
  'server_id': instance.serverId,
  'base_url': instance.baseUrl,
  'pairing_token': instance.pairingToken,
  'code_expires_at': instance.codeExpiresAt,
  'uses_remaining': instance.usesRemaining,
  'admin': instance.admin,
};
