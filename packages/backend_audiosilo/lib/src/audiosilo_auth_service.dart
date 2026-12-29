import 'package:backend_audiosilo/src/audiosilo_capabilities.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_user_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_auth_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloAuthService implements BackendAuthService {
  AudioSiloAuthService({
    required this._client,
    required this._baseUrlProvider,
    required this._onServerInfoUpdated,
    this.clientName,
    this.clientVersion,
    this.defaultDeviceName = 'yaabsa',
  });

  final BackendDioClient _client;
  final String Function() _baseUrlProvider;
  final void Function({
    required String? serverVersion,
    required BackendCapabilities capabilities,
    AudioSiloServerCapabilitiesDto? serverCapabilities,
    List<String>? renditions,
  })
  _onServerInfoUpdated;
  final String? clientName;
  final String? clientVersion;
  final String defaultDeviceName;

  Map<String, String>? get _clientPayload {
    final app = clientName?.trim();
    final version = clientVersion?.trim();
    final payload = <String, String>{
      if (app != null && app.isNotEmpty) 'app': app,
      if (version != null && version.isNotEmpty) 'version': version,
    };

    return payload.isEmpty ? null : payload;
  }

  Map<String, dynamic> sessionFields({String? deviceName}) {
    return <String, dynamic>{
      'device_name': jsonNonEmptyString(deviceName) ?? defaultDeviceName,
      'client': ?_clientPayload,
    };
  }

  BackendCapabilities? _lastProbedCapabilities;
  String? _lastProbedVersion;

  Future<BackendCapabilities> _resolveCapabilities() async {
    if (_lastProbedCapabilities != null) {
      return _lastProbedCapabilities!;
    }

    try {
      final probe = await probeServer();
      return probe.capabilities;
    } catch (_) {
      return audioSiloMvpCapabilities;
    }
  }

  @override
  Future<bool> ping() async {
    try {
      final healthResponse = await _client.request<dynamic>(
        '/healthz',
        method: 'GET',
        noCache: true,
        receiveTimeout: const Duration(seconds: 3),
        sendTimeout: const Duration(seconds: 3),
        extra: const <String, dynamic>{'skip_auth_refresh': true},
      );
      final statusCode = healthResponse.statusCode ?? 0;
      if (statusCode >= 200 && statusCode < 300) {
        return true;
      }
    } catch (_) {
      // Fallback to /api/v1/server below.
    }

    try {
      final serverResponse = await _client.request<dynamic>(
        '/api/v1/server',
        method: 'GET',
        noCache: true,
        receiveTimeout: const Duration(seconds: 3),
        sendTimeout: const Duration(seconds: 3),
        extra: const <String, dynamic>{'skip_auth_refresh': true},
      );
      final statusCode = serverResponse.statusCode ?? 0;
      return statusCode >= 200 && statusCode < 300;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<ServerProbeResult> probeServer() async {
    final dto = await _client.requestObject<AudioSiloServerDto>(
      '/api/v1/server',
      method: 'GET',
      fromJson: AudioSiloServerDto.fromJson,
      noCache: true,
      extra: const <String, dynamic>{'skip_auth_refresh': true},
    );

    final isAudioSilo = dto.api == 'v1' && (dto.serverId?.isNotEmpty ?? false) && dto.capabilities != null;
    if (!isAudioSilo) {
      throw BackendValidationException('Server at ${_baseUrlProvider()} is not a compatible AudioSilo server');
    }

    final capabilities = buildAudioSiloCapabilities(dto);

    _lastProbedCapabilities = capabilities;
    _lastProbedVersion = dto.version;
    _onServerInfoUpdated(
      serverVersion: dto.version,
      capabilities: capabilities,
      serverCapabilities: dto.capabilities,
      renditions: dto.renditions,
    );

    return ServerProbeResult(
      backendType: BackendTypeId.audiosilo.value,
      displayName: 'AudioSilo',
      baseUrl: _baseUrlProvider(),
      serverVersion: dto.version,
      serverName: dto.name ?? 'AudioSilo',
      isInitialized: true,
      capabilities: capabilities,
      extras: Map<String, Object?>.from(dto.toJson()),
    );
  }

  @override
  Future<AuthResult> authenticate(AuthCredentials credentials) async {
    final capabilities = await _resolveCapabilities();

    switch (credentials) {
      case PasswordCredentials(:final username, :final password):
        final loginBody = <String, dynamic>{'username': username.trim(), 'password': password, ...sessionFields()};
        final dto = await _client.requestObject<AudioSiloLoginResponseDto>(
          '/api/v1/auth/login',
          method: 'POST',
          fromJson: AudioSiloLoginResponseDto.fromJson,
          data: loginBody,
          noCache: true,
          extra: const <String, dynamic>{'skip_auth_refresh': true},
        );
        final userDto = dto.user;
        final token = dto.token;
        if (userDto == null || token == null || token.trim().isEmpty) {
          throw const BackendServerException('AudioSilo login response missing token or user');
        }

        return AuthResult(
          account: mapAudioSiloUserDtoToAccountProfile(userDto),
          tokens: SessionTokenBundle(accessToken: token),
          serverVersion: _lastProbedVersion,
          capabilities: capabilities,
        );
      case ApiKeyCredentials(:final apiKey):
        final normalizedKey = apiKey.trim();
        final userDto = await _client.requestObject<AudioSiloUserDto>(
          '/api/v1/me',
          method: 'GET',
          fromJson: AudioSiloUserDto.fromJson,
          headers: <String, dynamic>{'Authorization': 'Bearer $normalizedKey'},
          noCache: true,
          extra: const <String, dynamic>{'skip_auth_refresh': true},
        );

        return AuthResult(
          account: mapAudioSiloUserDtoToAccountProfile(userDto),
          tokens: ApiKeyTokenBundle(apiKey: normalizedKey),
          serverVersion: _lastProbedVersion,
          capabilities: capabilities,
        );
      case OidcTokenCredentials():
        throw const BackendUnsupportedException('OIDC sign-in is not supported by AudioSilo MVP');
    }
  }

  @override
  Future<BackendAccountProfile> fetchCurrentAccount() async {
    final dto = await _client.requestObject<AudioSiloUserDto>(
      '/api/v1/me',
      method: 'GET',
      fromJson: AudioSiloUserDto.fromJson,
      noCache: true,
    );

    return mapAudioSiloUserDtoToAccountProfile(dto);
  }

  @override
  Future<AuthResult?> refreshSession({required String refreshToken}) async {
    return null;
  }

  @override
  Future<void> logout({String? refreshToken}) async {
    await _client.request<dynamic>(
      '/api/v1/auth/logout',
      method: 'POST',
      data: const <String, dynamic>{},
      noCache: true,
      extra: const <String, dynamic>{'skip_auth_refresh': true},
    );
  }
}
