// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_account_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloRecoveryDto _$AudioSiloRecoveryDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloRecoveryDto(recoveryCode: jsonNonEmptyString(json['recovery_code']));

Map<String, dynamic> _$AudioSiloRecoveryDtoToJson(_AudioSiloRecoveryDto instance) => <String, dynamic>{
  'recovery_code': instance.recoveryCode,
};

_AudioSiloAddressesDto _$AudioSiloAddressesDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloAddressesDto(home: jsonNonEmptyString(json['home']), away: jsonNonEmptyString(json['away']));

Map<String, dynamic> _$AudioSiloAddressesDtoToJson(_AudioSiloAddressesDto instance) => <String, dynamic>{
  'home': instance.home,
  'away': instance.away,
};

_AudioSiloPairingDto _$AudioSiloPairingDtoFromJson(Map<String, dynamic> json) => _AudioSiloPairingDto(
  pairingToken: jsonNonEmptyString(json['pairing_token']),
  uri: jsonNonEmptyString(json['uri']),
  baseUrl: jsonNonEmptyString(json['base_url']),
  serverName: jsonNonEmptyString(json['server_name']),
  codeExpiresAt: jsonNonEmptyString(json['code_expires_at']),
  usesRemaining: jsonIntFromDynamic(json['uses_remaining']),
  admin: jsonBoolFromDynamic(json['admin']),
  addresses: json['addresses'] == null
      ? null
      : AudioSiloAddressesDto.fromJson(json['addresses'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloPairingDtoToJson(_AudioSiloPairingDto instance) => <String, dynamic>{
  'pairing_token': instance.pairingToken,
  'uri': instance.uri,
  'base_url': instance.baseUrl,
  'server_name': instance.serverName,
  'code_expires_at': instance.codeExpiresAt,
  'uses_remaining': instance.usesRemaining,
  'admin': instance.admin,
  'addresses': instance.addresses,
};

_AudioSiloCastTokenDto _$AudioSiloCastTokenDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloCastTokenDto(token: jsonNonEmptyString(json['token']), expiresAt: jsonNonEmptyString(json['expires_at']));

Map<String, dynamic> _$AudioSiloCastTokenDtoToJson(_AudioSiloCastTokenDto instance) => <String, dynamic>{
  'token': instance.token,
  'expires_at': instance.expiresAt,
};

_AudioSiloDevicesDto _$AudioSiloDevicesDtoFromJson(Map<String, dynamic> json) => _AudioSiloDevicesDto(
  devices:
      (json['devices'] as List<dynamic>?)
          ?.map((e) => AudioSiloDeviceDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloDeviceDto>[],
);

Map<String, dynamic> _$AudioSiloDevicesDtoToJson(_AudioSiloDevicesDto instance) => <String, dynamic>{
  'devices': instance.devices,
};

_AudioSiloDeviceDto _$AudioSiloDeviceDtoFromJson(Map<String, dynamic> json) => _AudioSiloDeviceDto(
  id: jsonStringFromDynamic(json['id']),
  kind: jsonNonEmptyString(json['kind']),
  name: jsonNonEmptyString(json['name']),
  client: json['client'] == null ? null : AudioSiloDeviceClientDto.fromJson(json['client'] as Map<String, dynamic>),
  createdAt: jsonNonEmptyString(json['created_at']),
  lastSeen: jsonNonEmptyString(json['last_seen']),
  lastIp: jsonNonEmptyString(json['last_ip']),
  current: jsonBoolFromDynamic(json['current']),
  memberSignIns:
      (json['member_sign_ins'] as List<dynamic>?)
          ?.map((e) => AudioSiloMemberSignInDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloMemberSignInDto>[],
);

Map<String, dynamic> _$AudioSiloDeviceDtoToJson(_AudioSiloDeviceDto instance) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'name': instance.name,
  'client': instance.client,
  'created_at': instance.createdAt,
  'last_seen': instance.lastSeen,
  'last_ip': instance.lastIp,
  'current': instance.current,
  'member_sign_ins': instance.memberSignIns,
};

_AudioSiloDeviceClientDto _$AudioSiloDeviceClientDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloDeviceClientDto(app: jsonNonEmptyString(json['app']), version: jsonNonEmptyString(json['version']));

Map<String, dynamic> _$AudioSiloDeviceClientDtoToJson(_AudioSiloDeviceClientDto instance) => <String, dynamic>{
  'app': instance.app,
  'version': instance.version,
};

_AudioSiloMemberSignInDto _$AudioSiloMemberSignInDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMemberSignInDto(id: jsonStringFromDynamic(json['id']), name: jsonNonEmptyString(json['name']));

Map<String, dynamic> _$AudioSiloMemberSignInDtoToJson(_AudioSiloMemberSignInDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_AudioSiloApiKeyDto _$AudioSiloApiKeyDtoFromJson(Map<String, dynamic> json) => _AudioSiloApiKeyDto(
  id: jsonStringFromDynamic(json['id']),
  label: jsonNonEmptyString(json['label']),
  createdAt: jsonNonEmptyString(json['created_at']),
  lastSeen: jsonNonEmptyString(json['last_seen']),
);

Map<String, dynamic> _$AudioSiloApiKeyDtoToJson(_AudioSiloApiKeyDto instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'created_at': instance.createdAt,
  'last_seen': instance.lastSeen,
};

_AudioSiloApiKeysDto _$AudioSiloApiKeysDtoFromJson(Map<String, dynamic> json) => _AudioSiloApiKeysDto(
  apiKeys:
      (json['api_keys'] as List<dynamic>?)
          ?.map((e) => AudioSiloApiKeyDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloApiKeyDto>[],
);

Map<String, dynamic> _$AudioSiloApiKeysDtoToJson(_AudioSiloApiKeysDto instance) => <String, dynamic>{
  'api_keys': instance.apiKeys,
};

_AudioSiloIssuedKeyDto _$AudioSiloIssuedKeyDtoFromJson(Map<String, dynamic> json) => _AudioSiloIssuedKeyDto(
  token: jsonNonEmptyString(json['token']),
  apiKey: AudioSiloApiKeyDto.fromJson(json['api_key'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloIssuedKeyDtoToJson(_AudioSiloIssuedKeyDto instance) => <String, dynamic>{
  'token': instance.token,
  'api_key': instance.apiKey,
};

_AudioSiloReaderDto _$AudioSiloReaderDtoFromJson(Map<String, dynamic> json) => _AudioSiloReaderDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonNonEmptyString(json['name']),
  createdAt: jsonNonEmptyString(json['created_at']),
  lastSeen: jsonNonEmptyString(json['last_seen']),
);

Map<String, dynamic> _$AudioSiloReaderDtoToJson(_AudioSiloReaderDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'created_at': instance.createdAt,
  'last_seen': instance.lastSeen,
};

_AudioSiloReadersDto _$AudioSiloReadersDtoFromJson(Map<String, dynamic> json) => _AudioSiloReadersDto(
  username: jsonNonEmptyString(json['username']),
  kosyncPath: jsonNonEmptyString(json['kosync_path']),
  opdsPath: jsonNonEmptyString(json['opds_path']),
  readers:
      (json['readers'] as List<dynamic>?)
          ?.map((e) => AudioSiloReaderDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloReaderDto>[],
);

Map<String, dynamic> _$AudioSiloReadersDtoToJson(_AudioSiloReadersDto instance) => <String, dynamic>{
  'username': instance.username,
  'kosync_path': instance.kosyncPath,
  'opds_path': instance.opdsPath,
  'readers': instance.readers,
};

_AudioSiloIssuedReaderDto _$AudioSiloIssuedReaderDtoFromJson(Map<String, dynamic> json) => _AudioSiloIssuedReaderDto(
  secret: jsonNonEmptyString(json['secret']),
  username: jsonNonEmptyString(json['username']),
  kosyncPath: jsonNonEmptyString(json['kosync_path']),
  opdsPath: jsonNonEmptyString(json['opds_path']),
  reader: AudioSiloReaderDto.fromJson(json['reader'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloIssuedReaderDtoToJson(_AudioSiloIssuedReaderDto instance) => <String, dynamic>{
  'secret': instance.secret,
  'username': instance.username,
  'kosync_path': instance.kosyncPath,
  'opds_path': instance.opdsPath,
  'reader': instance.reader,
};
