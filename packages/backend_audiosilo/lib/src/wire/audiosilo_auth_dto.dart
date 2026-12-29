import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_auth_dto.freezed.dart';
part 'audiosilo_auth_dto.g.dart';

@freezed
abstract class AudioSiloUserDto with _$AudioSiloUserDto {
  const factory AudioSiloUserDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username,
    @JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic) String? displayName,
    @JsonKey(name: 'role', fromJson: jsonStringFromDynamic) String? role,
    @JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool disabled,
    @JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic) bool? hasPassword,
    @JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool isDemo,
  }) = _AudioSiloUserDto;

  factory AudioSiloUserDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUserDtoFromJson(json);
}

@freezed
abstract class AudioSiloLoginResponseDto with _$AudioSiloLoginResponseDto {
  const factory AudioSiloLoginResponseDto({
    @JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,
    @JsonKey(name: 'user') AudioSiloUserDto? user,
    @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,
  }) = _AudioSiloLoginResponseDto;

  factory AudioSiloLoginResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLoginResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloRedeemResponseDto with _$AudioSiloRedeemResponseDto {
  const factory AudioSiloRedeemResponseDto({
    @JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic) String? serverName,
    @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,
    @JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic) String? baseUrl,
    @JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic) String? pairingToken,
    @JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic) String? codeExpiresAt,
    @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,
    @JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic) bool? admin,
  }) = _AudioSiloRedeemResponseDto;

  factory AudioSiloRedeemResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRedeemResponseDtoFromJson(json);
}
