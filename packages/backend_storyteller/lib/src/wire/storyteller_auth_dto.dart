import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_auth_dto.freezed.dart';
part 'storyteller_auth_dto.g.dart';

@freezed
abstract class StorytellerAccessTokenDto with _$StorytellerAccessTokenDto {
  const factory StorytellerAccessTokenDto({
    @JsonKey(name: 'access_token', fromJson: jsonNonEmptyString) String? accessToken,
    @JsonKey(fromJson: jsonIntFromDynamic) int? interval,
  }) = _StorytellerAccessTokenDto;

  factory StorytellerAccessTokenDto.fromJson(Map<String, dynamic> json) => _$StorytellerAccessTokenDtoFromJson(json);
}

@freezed
abstract class StorytellerDeviceStartDto with _$StorytellerDeviceStartDto {
  const factory StorytellerDeviceStartDto({
    @JsonKey(name: 'device_code', fromJson: jsonNonEmptyString) String? deviceCode,
    @JsonKey(name: 'user_code', fromJson: jsonNonEmptyString) String? userCode,
    @JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString) String? verificationUri,
    @JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString) String? verificationUriComplete,
    @JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString) String? qrCodeUri,
    @JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic) int? expiresIn,
    @JsonKey(fromJson: jsonIntFromDynamic) int? interval,
  }) = _StorytellerDeviceStartDto;

  factory StorytellerDeviceStartDto.fromJson(Map<String, dynamic> json) => _$StorytellerDeviceStartDtoFromJson(json);
}

@freezed
abstract class StorytellerDeviceStatusDto with _$StorytellerDeviceStatusDto {
  const factory StorytellerDeviceStatusDto({@JsonKey(fromJson: jsonNonEmptyString) String? status}) =
      _StorytellerDeviceStatusDto;

  factory StorytellerDeviceStatusDto.fromJson(Map<String, dynamic> json) => _$StorytellerDeviceStatusDtoFromJson(json);
}
