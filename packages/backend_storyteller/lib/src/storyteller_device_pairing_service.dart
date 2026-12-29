import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_auth_dto.dart';

class StorytellerDevicePairingService implements BackendDevicePairingService {
  StorytellerDevicePairingService({required this._client});

  final BackendDioClient _client;

  @override
  Future<DeviceAuthorizationSession> startDeviceAuthorization() async {
    final dto = await _client.requestObject<StorytellerDeviceStartDto>(
      '/api/v2/device/start',
      method: 'POST',
      fromJson: StorytellerDeviceStartDto.fromJson,
      noCache: true,
    );

    final deviceCode = dto.deviceCode;
    final userCode = dto.userCode;
    if (deviceCode == null || userCode == null) {
      throw const BackendServerException('Storyteller device authorization response missing codes');
    }

    return DeviceAuthorizationSession(
      deviceCode: deviceCode,
      userCode: userCode,
      verificationUri: dto.verificationUri,
      verificationUriComplete: dto.verificationUriComplete,
      qrCodeUri: dto.qrCodeUri,
      expiresInSeconds: dto.expiresIn,
      intervalSeconds: dto.interval ?? 5,
    );
  }

  @override
  Future<DeviceAuthorizationStatus> checkDeviceAuthorizationStatus(String deviceCode) async {
    try {
      final dto = await _client.requestObject<StorytellerDeviceStatusDto>(
        '/api/v2/device/status/${Uri.encodeComponent(deviceCode)}',
        method: 'GET',
        fromJson: StorytellerDeviceStatusDto.fromJson,
        noCache: true,
      );

      final rawStatus = dto.status?.toLowerCase() ?? 'pending';
      return _parseStatus(rawStatus);
    } on BackendNotFoundException {
      return DeviceAuthorizationStatus.expired;
    }
  }

  @override
  Future<DeviceAuthorizationPollResult> pollDeviceAuthorizationToken(String deviceCode) async {
    try {
      final dto = await _client.requestObject<StorytellerAccessTokenDto>(
        '/api/v2/device/token',
        method: 'POST',
        data: <String, String>{'device_code': deviceCode},
        fromJson: StorytellerAccessTokenDto.fromJson,
        noCache: true,
      );

      final token = dto.accessToken;
      if (token != null) {
        return DeviceAuthorizationPollResult(
          status: DeviceAuthorizationStatus.approved,
          token: token,
          retryAfterSeconds: dto.interval,
        );
      }

      return const DeviceAuthorizationPollResult(status: DeviceAuthorizationStatus.pending);
    } on BackendValidationException catch (error) {
      final message = error.message.toLowerCase();
      if (message.contains('authorization_pending')) {
        return const DeviceAuthorizationPollResult(status: DeviceAuthorizationStatus.pending);
      }

      if (message.contains('slow_down')) {
        return const DeviceAuthorizationPollResult(status: DeviceAuthorizationStatus.pending, retryAfterSeconds: 5);
      }

      if (message.contains('access_denied')) {
        return DeviceAuthorizationPollResult(status: DeviceAuthorizationStatus.denied, errorMessage: error.message);
      }

      if (message.contains('expired_token')) {
        return DeviceAuthorizationPollResult(status: DeviceAuthorizationStatus.expired, errorMessage: error.message);
      }

      rethrow;
    }
  }

  DeviceAuthorizationStatus _parseStatus(String raw) {
    switch (raw) {
      case 'approved':
        return DeviceAuthorizationStatus.approved;
      case 'denied':
        return DeviceAuthorizationStatus.denied;
      case 'expired':
        return DeviceAuthorizationStatus.expired;
      case 'consumed':
        return DeviceAuthorizationStatus.consumed;
      default:
        return DeviceAuthorizationStatus.pending;
    }
  }

  @override
  Future<PairingTicket> createPairingTicket({int? ttlSeconds}) {
    throw const BackendUnsupportedException('Storyteller uses device-code authorization instead of pairing tickets');
  }

  @override
  Future<String> redeemPairingCode({required String code}) {
    throw const BackendUnsupportedException('Storyteller uses device-code authorization instead of pairing codes');
  }

  @override
  Future<AuthResult> exchangePairingToken({required String pairingToken, String? deviceName}) {
    throw const BackendUnsupportedException('Storyteller uses device-code authorization instead of pairing tokens');
  }

  @override
  Future<AuthResult> redeemAndExchangePairingCode({required String code, String? deviceName}) {
    throw const BackendUnsupportedException('Storyteller uses device-code authorization instead of pairing codes');
  }

  @override
  Future<AuthResult> createDemoSession({String? deviceName}) {
    throw const BackendUnsupportedException('Storyteller does not expose demo session pairing');
  }
}
