import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_account_dto.freezed.dart';
part 'audiosilo_account_dto.g.dart';

@freezed
abstract class AudioSiloRecoveryDto with _$AudioSiloRecoveryDto {
  const factory AudioSiloRecoveryDto({
    @JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString) String? recoveryCode,
  }) = _AudioSiloRecoveryDto;

  factory AudioSiloRecoveryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRecoveryDtoFromJson(json);
}

@freezed
abstract class AudioSiloAddressesDto with _$AudioSiloAddressesDto {
  const factory AudioSiloAddressesDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? home,
    @JsonKey(fromJson: jsonNonEmptyString) String? away,
  }) = _AudioSiloAddressesDto;

  factory AudioSiloAddressesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAddressesDtoFromJson(json);
}

@freezed
abstract class AudioSiloPairingDto with _$AudioSiloPairingDto {
  const factory AudioSiloPairingDto({
    @JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString) String? pairingToken,
    @JsonKey(fromJson: jsonNonEmptyString) String? uri,
    @JsonKey(name: 'base_url', fromJson: jsonNonEmptyString) String? baseUrl,
    @JsonKey(name: 'server_name', fromJson: jsonNonEmptyString) String? serverName,
    @JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString) String? codeExpiresAt,
    @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? admin,
    AudioSiloAddressesDto? addresses,
  }) = _AudioSiloPairingDto;

  factory AudioSiloPairingDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPairingDtoFromJson(json);
}

@freezed
abstract class AudioSiloCastTokenDto with _$AudioSiloCastTokenDto {
  const factory AudioSiloCastTokenDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? token,
    @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt,
  }) = _AudioSiloCastTokenDto;

  factory AudioSiloCastTokenDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCastTokenDtoFromJson(json);
}

@freezed
abstract class AudioSiloDevicesDto with _$AudioSiloDevicesDto {
  const factory AudioSiloDevicesDto({@Default(<AudioSiloDeviceDto>[]) List<AudioSiloDeviceDto> devices}) =
      _AudioSiloDevicesDto;

  factory AudioSiloDevicesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDevicesDtoFromJson(json);
}

@freezed
abstract class AudioSiloDeviceDto with _$AudioSiloDeviceDto {
  const factory AudioSiloDeviceDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? kind,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    AudioSiloDeviceClientDto? client,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen,
    @JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString) String? lastIp,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? current,
    @JsonKey(name: 'member_sign_ins')
    @Default(<AudioSiloMemberSignInDto>[])
    List<AudioSiloMemberSignInDto> memberSignIns,
  }) = _AudioSiloDeviceDto;

  factory AudioSiloDeviceDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDeviceDtoFromJson(json);
}

@freezed
abstract class AudioSiloDeviceClientDto with _$AudioSiloDeviceClientDto {
  const factory AudioSiloDeviceClientDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? app,
    @JsonKey(fromJson: jsonNonEmptyString) String? version,
  }) = _AudioSiloDeviceClientDto;

  factory AudioSiloDeviceClientDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDeviceClientDtoFromJson(json);
}

@freezed
abstract class AudioSiloMemberSignInDto with _$AudioSiloMemberSignInDto {
  const factory AudioSiloMemberSignInDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
  }) = _AudioSiloMemberSignInDto;

  factory AudioSiloMemberSignInDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMemberSignInDtoFromJson(json);
}

@freezed
abstract class AudioSiloApiKeyDto with _$AudioSiloApiKeyDto {
  const factory AudioSiloApiKeyDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? label,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen,
  }) = _AudioSiloApiKeyDto;

  factory AudioSiloApiKeyDto.fromJson(Map<String, dynamic> json) => _$AudioSiloApiKeyDtoFromJson(json);
}

@freezed
abstract class AudioSiloApiKeysDto with _$AudioSiloApiKeysDto {
  const factory AudioSiloApiKeysDto({
    @JsonKey(name: 'api_keys') @Default(<AudioSiloApiKeyDto>[]) List<AudioSiloApiKeyDto> apiKeys,
  }) = _AudioSiloApiKeysDto;

  factory AudioSiloApiKeysDto.fromJson(Map<String, dynamic> json) => _$AudioSiloApiKeysDtoFromJson(json);
}

@freezed
abstract class AudioSiloIssuedKeyDto with _$AudioSiloIssuedKeyDto {
  const factory AudioSiloIssuedKeyDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? token,
    @JsonKey(name: 'api_key') required AudioSiloApiKeyDto apiKey,
  }) = _AudioSiloIssuedKeyDto;

  factory AudioSiloIssuedKeyDto.fromJson(Map<String, dynamic> json) => _$AudioSiloIssuedKeyDtoFromJson(json);
}

@freezed
abstract class AudioSiloReaderDto with _$AudioSiloReaderDto {
  const factory AudioSiloReaderDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen,
  }) = _AudioSiloReaderDto;

  factory AudioSiloReaderDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReaderDtoFromJson(json);
}

@freezed
abstract class AudioSiloReadersDto with _$AudioSiloReadersDto {
  const factory AudioSiloReadersDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? username,
    @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) String? kosyncPath,
    @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) String? opdsPath,
    @Default(<AudioSiloReaderDto>[]) List<AudioSiloReaderDto> readers,
  }) = _AudioSiloReadersDto;

  factory AudioSiloReadersDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReadersDtoFromJson(json);
}

@freezed
abstract class AudioSiloIssuedReaderDto with _$AudioSiloIssuedReaderDto {
  const factory AudioSiloIssuedReaderDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? secret,
    @JsonKey(fromJson: jsonNonEmptyString) String? username,
    @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) String? kosyncPath,
    @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) String? opdsPath,
    required AudioSiloReaderDto reader,
  }) = _AudioSiloIssuedReaderDto;

  factory AudioSiloIssuedReaderDto.fromJson(Map<String, dynamic> json) => _$AudioSiloIssuedReaderDtoFromJson(json);
}
