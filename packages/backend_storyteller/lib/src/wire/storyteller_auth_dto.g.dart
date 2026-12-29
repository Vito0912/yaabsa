// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerAccessTokenDto _$StorytellerAccessTokenDtoFromJson(Map<String, dynamic> json) => _StorytellerAccessTokenDto(
  accessToken: jsonNonEmptyString(json['access_token']),
  interval: jsonIntFromDynamic(json['interval']),
);

Map<String, dynamic> _$StorytellerAccessTokenDtoToJson(_StorytellerAccessTokenDto instance) => <String, dynamic>{
  'access_token': instance.accessToken,
  'interval': instance.interval,
};

_StorytellerDeviceStartDto _$StorytellerDeviceStartDtoFromJson(Map<String, dynamic> json) => _StorytellerDeviceStartDto(
  deviceCode: jsonNonEmptyString(json['device_code']),
  userCode: jsonNonEmptyString(json['user_code']),
  verificationUri: jsonNonEmptyString(json['verification_uri']),
  verificationUriComplete: jsonNonEmptyString(json['verification_uri_complete']),
  qrCodeUri: jsonNonEmptyString(json['qr_svg_url']),
  expiresIn: jsonIntFromDynamic(json['expires_in']),
  interval: jsonIntFromDynamic(json['interval']),
);

Map<String, dynamic> _$StorytellerDeviceStartDtoToJson(_StorytellerDeviceStartDto instance) => <String, dynamic>{
  'device_code': instance.deviceCode,
  'user_code': instance.userCode,
  'verification_uri': instance.verificationUri,
  'verification_uri_complete': instance.verificationUriComplete,
  'qr_svg_url': instance.qrCodeUri,
  'expires_in': instance.expiresIn,
  'interval': instance.interval,
};

_StorytellerDeviceStatusDto _$StorytellerDeviceStatusDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerDeviceStatusDto(status: jsonNonEmptyString(json['status']));

Map<String, dynamic> _$StorytellerDeviceStatusDtoToJson(_StorytellerDeviceStatusDto instance) => <String, dynamic>{
  'status': instance.status,
};
