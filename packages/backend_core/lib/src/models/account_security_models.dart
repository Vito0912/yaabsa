import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_security_models.freezed.dart';
part 'account_security_models.g.dart';

@freezed
abstract class ServerAddresses with _$ServerAddresses {
  const factory ServerAddresses({String? homeUrl, String? awayUrl}) = _ServerAddresses;

  factory ServerAddresses.fromJson(Map<String, dynamic> json) => _$ServerAddressesFromJson(json);
}

@freezed
abstract class PairingTicket with _$PairingTicket {
  const factory PairingTicket({
    required String pairingToken,
    String? deepLink,
    String? baseUrl,
    String? serverName,
    int? expiresAtEpochMs,
    int? usesRemaining,
    @Default(false) bool isAdmin,
    ServerAddresses? addresses,
  }) = _PairingTicket;

  factory PairingTicket.fromJson(Map<String, dynamic> json) => _$PairingTicketFromJson(json);
}

@freezed
abstract class ConnectedDeviceMemberSignIn with _$ConnectedDeviceMemberSignIn {
  const factory ConnectedDeviceMemberSignIn({required String memberId, required String memberName}) =
      _ConnectedDeviceMemberSignIn;

  factory ConnectedDeviceMemberSignIn.fromJson(Map<String, dynamic> json) =>
      _$ConnectedDeviceMemberSignInFromJson(json);
}

@freezed
abstract class ConnectedDevice with _$ConnectedDevice {
  const factory ConnectedDevice({
    required String id,
    required String kind,
    required String name,
    String? clientName,
    int? createdAtEpochMs,
    int? lastSeenEpochMs,
    String? lastIp,
    @Default(false) bool isCurrent,
    @Default(<ConnectedDeviceMemberSignIn>[]) List<ConnectedDeviceMemberSignIn> memberSignIns,
  }) = _ConnectedDevice;

  factory ConnectedDevice.fromJson(Map<String, dynamic> json) => _$ConnectedDeviceFromJson(json);
}

@freezed
abstract class PersonalApiToken with _$PersonalApiToken {
  const factory PersonalApiToken({
    required String id,
    required String label,
    String? prefix,
    int? createdAtEpochMs,
    int? lastUsedEpochMs,
  }) = _PersonalApiToken;

  factory PersonalApiToken.fromJson(Map<String, dynamic> json) => _$PersonalApiTokenFromJson(json);
}

@freezed
abstract class CreatedPersonalApiToken with _$CreatedPersonalApiToken {
  const factory CreatedPersonalApiToken({required String secret, required PersonalApiToken token}) =
      _CreatedPersonalApiToken;

  factory CreatedPersonalApiToken.fromJson(Map<String, dynamic> json) => _$CreatedPersonalApiTokenFromJson(json);
}

@freezed
abstract class ReaderSyncToken with _$ReaderSyncToken {
  const factory ReaderSyncToken({
    required String id,
    required String name,
    int? createdAtEpochMs,
    int? lastUsedEpochMs,
  }) = _ReaderSyncToken;

  factory ReaderSyncToken.fromJson(Map<String, dynamic> json) => _$ReaderSyncTokenFromJson(json);
}

@freezed
abstract class ReaderSyncTokensOverview with _$ReaderSyncTokensOverview {
  const factory ReaderSyncTokensOverview({
    required String username,
    String? syncPath,
    String? opdsPath,
    @Default(<ReaderSyncToken>[]) List<ReaderSyncToken> tokens,
  }) = _ReaderSyncTokensOverview;

  factory ReaderSyncTokensOverview.fromJson(Map<String, dynamic> json) => _$ReaderSyncTokensOverviewFromJson(json);
}

@freezed
abstract class CreatedReaderSyncToken with _$CreatedReaderSyncToken {
  const factory CreatedReaderSyncToken({
    required String secret,
    required String username,
    String? syncPath,
    String? opdsPath,
    required ReaderSyncToken token,
  }) = _CreatedReaderSyncToken;

  factory CreatedReaderSyncToken.fromJson(Map<String, dynamic> json) => _$CreatedReaderSyncTokenFromJson(json);
}

@freezed
abstract class CastToken with _$CastToken {
  const factory CastToken({required String token, int? expiresAtEpochMs}) = _CastToken;

  factory CastToken.fromJson(Map<String, dynamic> json) => _$CastTokenFromJson(json);
}

enum DeviceAuthorizationStatus { pending, approved, denied, expired, consumed }

@freezed
abstract class DeviceAuthorizationSession with _$DeviceAuthorizationSession {
  const factory DeviceAuthorizationSession({
    required String deviceCode,
    required String userCode,
    String? verificationUri,
    String? verificationUriComplete,
    String? qrCodeUri,
    int? expiresInSeconds,
    @Default(5) int intervalSeconds,
  }) = _DeviceAuthorizationSession;

  factory DeviceAuthorizationSession.fromJson(Map<String, dynamic> json) => _$DeviceAuthorizationSessionFromJson(json);
}

class DeviceAuthorizationPollResult {
  const DeviceAuthorizationPollResult({required this.status, this.token, this.retryAfterSeconds, this.errorMessage});

  final DeviceAuthorizationStatus status;
  final String? token;
  final int? retryAfterSeconds;
  final String? errorMessage;
}
