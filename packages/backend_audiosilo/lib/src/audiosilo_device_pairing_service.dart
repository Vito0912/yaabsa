import 'package:backend_audiosilo/src/audiosilo_auth_service.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_user_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_account_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_auth_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloDevicePairingService implements BackendDevicePairingService {
  AudioSiloDevicePairingService({
    required this._client,
    required this._capabilitiesProvider,
    required this._serverVersionProvider,
    required this._auth,
  });

  final BackendDioClient _client;
  final Future<BackendCapabilities> Function() _capabilitiesProvider;
  final String? Function() _serverVersionProvider;
  final AudioSiloAuthService _auth;

  @override
  Future<PairingTicket> createPairingTicket({int? ttlSeconds}) async {
    final data = <String, dynamic>{'ttl_seconds': ?ttlSeconds};
    final response = await _client.requestObject<AudioSiloPairingDto>(
      '/api/v1/auth/pair',
      method: 'POST',
      fromJson: AudioSiloPairingDto.fromJson,
      data: data.isEmpty ? null : data,
      noCache: true,
    );

    return parsePairingTicket(response);
  }

  @override
  Future<String> redeemPairingCode({required String code}) async {
    final dto = await _client.requestObject<AudioSiloRedeemResponseDto>(
      '/api/v1/auth/redeem',
      method: 'POST',
      fromJson: AudioSiloRedeemResponseDto.fromJson,
      data: <String, dynamic>{'code': code.trim()},
      noCache: true,
      extra: const <String, dynamic>{'skip_auth_refresh': true},
    );

    final pairingToken = jsonNonEmptyString(dto.pairingToken);
    if (pairingToken == null) {
      throw const BackendServerException('AudioSilo redeem response missing pairing_token');
    }

    return pairingToken;
  }

  @override
  Future<AuthResult> exchangePairingToken({required String pairingToken, String? deviceName}) async {
    final capabilities = await _capabilitiesProvider();
    final body = <String, dynamic>{
      'pairing_token': pairingToken.trim(),
      ..._auth.sessionFields(deviceName: deviceName),
    };
    final dto = await _client.requestObject<AudioSiloLoginResponseDto>(
      '/api/v1/auth/exchange',
      method: 'POST',
      fromJson: AudioSiloLoginResponseDto.fromJson,
      data: body,
      noCache: true,
      extra: const <String, dynamic>{'skip_auth_refresh': true},
    );

    return _mapAuthResult(dto, capabilities: capabilities, errorContext: 'exchange');
  }

  @override
  Future<AuthResult> redeemAndExchangePairingCode({required String code, String? deviceName}) async {
    final pairingToken = await redeemPairingCode(code: code);
    return exchangePairingToken(pairingToken: pairingToken, deviceName: deviceName);
  }

  @override
  Future<AuthResult> createDemoSession({String? deviceName}) async {
    final capabilities = await _capabilitiesProvider();
    final body = _auth.sessionFields(deviceName: deviceName);
    final dto = await _client.requestObject<AudioSiloLoginResponseDto>(
      '/api/v1/demo/session',
      method: 'POST',
      fromJson: AudioSiloLoginResponseDto.fromJson,
      data: body,
      noCache: true,
      extra: const <String, dynamic>{'skip_auth_refresh': true},
    );

    return _mapAuthResult(dto, capabilities: capabilities, errorContext: 'demo session');
  }

  AuthResult _mapAuthResult(
    AudioSiloLoginResponseDto dto, {
    required BackendCapabilities capabilities,
    required String errorContext,
  }) {
    final userDto = dto.user;
    final token = jsonNonEmptyString(dto.token);
    if (userDto == null || token == null) {
      throw BackendServerException('AudioSilo $errorContext response missing token or user');
    }

    return AuthResult(
      account: mapAudioSiloUserDtoToAccountProfile(userDto),
      tokens: SessionTokenBundle(accessToken: token),
      serverVersion: _serverVersionProvider(),
      capabilities: capabilities,
    );
  }

  @override
  Future<DeviceAuthorizationSession> startDeviceAuthorization() {
    throw const BackendUnsupportedException('AudioSilo uses pairing tickets instead of device-code polling');
  }

  @override
  Future<DeviceAuthorizationStatus> checkDeviceAuthorizationStatus(String deviceCode) {
    throw const BackendUnsupportedException('AudioSilo uses pairing tickets instead of device-code polling');
  }

  @override
  Future<DeviceAuthorizationPollResult> pollDeviceAuthorizationToken(String deviceCode) {
    throw const BackendUnsupportedException('AudioSilo uses pairing tickets instead of device-code polling');
  }
}
