// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_security_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServerAddresses _$ServerAddressesFromJson(Map<String, dynamic> json) =>
    _ServerAddresses(homeUrl: json['homeUrl'] as String?, awayUrl: json['awayUrl'] as String?);

Map<String, dynamic> _$ServerAddressesToJson(_ServerAddresses instance) => <String, dynamic>{
  'homeUrl': instance.homeUrl,
  'awayUrl': instance.awayUrl,
};

_PairingTicket _$PairingTicketFromJson(Map<String, dynamic> json) => _PairingTicket(
  pairingToken: json['pairingToken'] as String,
  deepLink: json['deepLink'] as String?,
  baseUrl: json['baseUrl'] as String?,
  serverName: json['serverName'] as String?,
  expiresAtEpochMs: (json['expiresAtEpochMs'] as num?)?.toInt(),
  usesRemaining: (json['usesRemaining'] as num?)?.toInt(),
  isAdmin: json['isAdmin'] as bool? ?? false,
  addresses: json['addresses'] == null ? null : ServerAddresses.fromJson(json['addresses'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PairingTicketToJson(_PairingTicket instance) => <String, dynamic>{
  'pairingToken': instance.pairingToken,
  'deepLink': instance.deepLink,
  'baseUrl': instance.baseUrl,
  'serverName': instance.serverName,
  'expiresAtEpochMs': instance.expiresAtEpochMs,
  'usesRemaining': instance.usesRemaining,
  'isAdmin': instance.isAdmin,
  'addresses': instance.addresses,
};

_ConnectedDeviceMemberSignIn _$ConnectedDeviceMemberSignInFromJson(Map<String, dynamic> json) =>
    _ConnectedDeviceMemberSignIn(memberId: json['memberId'] as String, memberName: json['memberName'] as String);

Map<String, dynamic> _$ConnectedDeviceMemberSignInToJson(_ConnectedDeviceMemberSignIn instance) => <String, dynamic>{
  'memberId': instance.memberId,
  'memberName': instance.memberName,
};

_ConnectedDevice _$ConnectedDeviceFromJson(Map<String, dynamic> json) => _ConnectedDevice(
  id: json['id'] as String,
  kind: json['kind'] as String,
  name: json['name'] as String,
  clientName: json['clientName'] as String?,
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  lastSeenEpochMs: (json['lastSeenEpochMs'] as num?)?.toInt(),
  lastIp: json['lastIp'] as String?,
  isCurrent: json['isCurrent'] as bool? ?? false,
  memberSignIns:
      (json['memberSignIns'] as List<dynamic>?)
          ?.map((e) => ConnectedDeviceMemberSignIn.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ConnectedDeviceMemberSignIn>[],
);

Map<String, dynamic> _$ConnectedDeviceToJson(_ConnectedDevice instance) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'name': instance.name,
  'clientName': instance.clientName,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'lastSeenEpochMs': instance.lastSeenEpochMs,
  'lastIp': instance.lastIp,
  'isCurrent': instance.isCurrent,
  'memberSignIns': instance.memberSignIns,
};

_PersonalApiToken _$PersonalApiTokenFromJson(Map<String, dynamic> json) => _PersonalApiToken(
  id: json['id'] as String,
  label: json['label'] as String,
  prefix: json['prefix'] as String?,
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  lastUsedEpochMs: (json['lastUsedEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$PersonalApiTokenToJson(_PersonalApiToken instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'prefix': instance.prefix,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'lastUsedEpochMs': instance.lastUsedEpochMs,
};

_CreatedPersonalApiToken _$CreatedPersonalApiTokenFromJson(Map<String, dynamic> json) => _CreatedPersonalApiToken(
  secret: json['secret'] as String,
  token: PersonalApiToken.fromJson(json['token'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreatedPersonalApiTokenToJson(_CreatedPersonalApiToken instance) => <String, dynamic>{
  'secret': instance.secret,
  'token': instance.token,
};

_ReaderSyncToken _$ReaderSyncTokenFromJson(Map<String, dynamic> json) => _ReaderSyncToken(
  id: json['id'] as String,
  name: json['name'] as String,
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  lastUsedEpochMs: (json['lastUsedEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$ReaderSyncTokenToJson(_ReaderSyncToken instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'lastUsedEpochMs': instance.lastUsedEpochMs,
};

_ReaderSyncTokensOverview _$ReaderSyncTokensOverviewFromJson(Map<String, dynamic> json) => _ReaderSyncTokensOverview(
  username: json['username'] as String,
  syncPath: json['syncPath'] as String?,
  opdsPath: json['opdsPath'] as String?,
  tokens:
      (json['tokens'] as List<dynamic>?)?.map((e) => ReaderSyncToken.fromJson(e as Map<String, dynamic>)).toList() ??
      const <ReaderSyncToken>[],
);

Map<String, dynamic> _$ReaderSyncTokensOverviewToJson(_ReaderSyncTokensOverview instance) => <String, dynamic>{
  'username': instance.username,
  'syncPath': instance.syncPath,
  'opdsPath': instance.opdsPath,
  'tokens': instance.tokens,
};

_CreatedReaderSyncToken _$CreatedReaderSyncTokenFromJson(Map<String, dynamic> json) => _CreatedReaderSyncToken(
  secret: json['secret'] as String,
  username: json['username'] as String,
  syncPath: json['syncPath'] as String?,
  opdsPath: json['opdsPath'] as String?,
  token: ReaderSyncToken.fromJson(json['token'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreatedReaderSyncTokenToJson(_CreatedReaderSyncToken instance) => <String, dynamic>{
  'secret': instance.secret,
  'username': instance.username,
  'syncPath': instance.syncPath,
  'opdsPath': instance.opdsPath,
  'token': instance.token,
};

_CastToken _$CastTokenFromJson(Map<String, dynamic> json) =>
    _CastToken(token: json['token'] as String, expiresAtEpochMs: (json['expiresAtEpochMs'] as num?)?.toInt());

Map<String, dynamic> _$CastTokenToJson(_CastToken instance) => <String, dynamic>{
  'token': instance.token,
  'expiresAtEpochMs': instance.expiresAtEpochMs,
};

_DeviceAuthorizationSession _$DeviceAuthorizationSessionFromJson(Map<String, dynamic> json) =>
    _DeviceAuthorizationSession(
      deviceCode: json['deviceCode'] as String,
      userCode: json['userCode'] as String,
      verificationUri: json['verificationUri'] as String?,
      verificationUriComplete: json['verificationUriComplete'] as String?,
      qrCodeUri: json['qrCodeUri'] as String?,
      expiresInSeconds: (json['expiresInSeconds'] as num?)?.toInt(),
      intervalSeconds: (json['intervalSeconds'] as num?)?.toInt() ?? 5,
    );

Map<String, dynamic> _$DeviceAuthorizationSessionToJson(_DeviceAuthorizationSession instance) => <String, dynamic>{
  'deviceCode': instance.deviceCode,
  'userCode': instance.userCode,
  'verificationUri': instance.verificationUri,
  'verificationUriComplete': instance.verificationUriComplete,
  'qrCodeUri': instance.qrCodeUri,
  'expiresInSeconds': instance.expiresInSeconds,
  'intervalSeconds': instance.intervalSeconds,
};
