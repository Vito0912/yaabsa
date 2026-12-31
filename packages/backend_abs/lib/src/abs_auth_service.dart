import 'package:backend_abs/src/abs_capabilities_builder.dart';
import 'package:backend_abs/src/mappers/abs_user_mapper.dart';
import 'package:backend_abs/src/wire/abs_user_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsAuthService implements BackendAuthService {
  AbsAuthService({
    required this._client,
    required this._baseUrlProvider,
    required this._onServerVersionUpdated,
  });

  final BackendDioClient _client;
  final String Function() _baseUrlProvider;
  final void Function(String? serverVersion) _onServerVersionUpdated;

  @override
  Future<bool> ping() async {
    try {
      final response = await _client.request<dynamic>(
        '/ping',
        method: 'GET',
        noCache: true,
        receiveTimeout: const Duration(seconds: 3),
        sendTimeout: const Duration(seconds: 3),
        extra: const <String, dynamic>{'skip_auth_refresh': true},
      );

      final statusCode = response.statusCode ?? 0;
      return statusCode >= 200 && statusCode < 300;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<ServerProbeResult> probeServer() async {
    final response =
        await _client.request >
        (
          '/status',
          method: 'GET',
          noCache: true,
          extra: const <String, dynamic>{'skip_auth_refresh': true},
        );
    final rawStatus = response.data ?? const <String, dynamic>{};
    final dto = AbsServerStatusDto.fromJson(rawStatus);

    if ((dto.app ?? '').toLowerCase() != 'audiobookshelf') {
      throw BackendValidationException(
        'Server at ${_baseUrlProvider()} is not Audiobookshelf',
      );
    }

    _onServerVersionUpdated(dto.serverVersion);

    final extras = <String, Object?>{
      ...rawStatus,
      ...dto.toJson(),
      'language': (rawStatus['language'] as String?) ?? 'en',
    };

    return ServerProbeResult(
      backendType: BackendTypeId.abs.value,
      displayName: 'Audiobookshelf',
      baseUrl: _baseUrlProvider(),
      serverVersion: dto.serverVersion,
      serverName: 'Audiobookshelf',
      isInitialized: dto.isInit,
      capabilities: buildAbsCapabilities(
        serverVersion: dto.serverVersion,
        authMethods: dto.authMethods,
      ),
      extras: extras,
    );
  }

  @override
  Future<AuthResult> authenticate(AuthCredentials credentials) async {
    switch (credentials) {
      case PasswordCredentials(:final username, :final password):
        final dto = await _client.requestObject<AbsLoginResponseDto>(
          '/login',
          method: 'POST',
          fromJson: AbsLoginResponseDto.fromJson,
          data: <String, dynamic>{
            'username': username.trim(),
            'password': password,
          },
          headers: const <String, dynamic>{'x-return-tokens': 'true'},
          noCache: true,
          extra: const <String, dynamic>{'skip_auth_refresh': true},
        );
        return _toAuthResult(dto);
      case ApiKeyCredentials(:final apiKey):
        final normalizedKey = apiKey.trim();
        final dto = await _client.requestObject<AbsLoginResponseDto>(
          '/api/authorize',
          method: 'POST',
          fromJson: AbsLoginResponseDto.fromJson,
          data: const <String, dynamic>{},
          headers: <String, dynamic>{'Authorization': 'Bearer $normalizedKey'},
          noCache: true,
          extra: const <String, dynamic>{'skip_auth_refresh': true},
        );
        return _toAuthResult(dto, explicitApiKey: normalizedKey);
      case OidcTokenCredentials(:final accessToken, :final refreshToken):
        final dto = await _client.requestObject<AbsLoginResponseDto>(
          '/api/authorize',
          method: 'POST',
          fromJson: AbsLoginResponseDto.fromJson,
          data: const <String, dynamic>{},
          headers: <String, dynamic>{'Authorization': 'Bearer $accessToken'},
          noCache: true,
          extra: const <String, dynamic>{'skip_auth_refresh': true},
        );
        return _toAuthResult(
          dto,
          overrideAccessToken: accessToken,
          overrideRefreshToken: refreshToken,
        );
    }
  }

  @override
  Future<BackendAccountProfile> fetchCurrentAccount() async {
    final dto = await _client.requestObject<AbsLoginResponseDto>(
      '/api/authorize',
      method: 'POST',
      fromJson: AbsLoginResponseDto.fromJson,
      data: const <String, dynamic>{},
      noCache: true,
    );

    return _toAuthResult(dto).account;
  }

  @override
  Future<AuthResult?> refreshSession({required String refreshToken}) async {
    final dto = await _client.requestObject<AbsLoginResponseDto>(
      '/auth/refresh',
      method: 'POST',
      fromJson: AbsLoginResponseDto.fromJson,
      data: const <String, dynamic>{},
      headers: <String, dynamic>{'x-refresh-token': refreshToken},
      noCache: true,
      extra: const <String, dynamic>{'skip_auth_refresh': true},
    );

    return _toAuthResult(dto);
  }

  @override
  Future<void> logout({String? refreshToken}) async {
    final headers = <String, dynamic>{};
    if (refreshToken != null && refreshToken.isNotEmpty) {
      headers['x-refresh-token'] = refreshToken;
    }

    await _client.request<dynamic>(
      '/logout',
      method: 'POST',
      data: const <String, dynamic>{},
      headers: headers,
      noCache: true,
      extra: const <String, dynamic>{'skip_auth_refresh': true},
    );
  }

  AuthResult _toAuthResult(
    AbsLoginResponseDto dto, {
    String? explicitApiKey,
    String? overrideAccessToken,
    String? overrideRefreshToken,
  }) {
    final userDto = dto.user;
    if (userDto == null) {
      throw const BackendServerException(
        'Authentication response missing user object',
      );
    }

    final serverVersion = dto.serverSettings?.version;
    if (serverVersion != null && serverVersion.isNotEmpty) {
      _onServerVersionUpdated(serverVersion);
    }

    final apiKey = explicitApiKey ?? userDto.apiKey;
    final accessToken =
        overrideAccessToken ?? userDto.accessToken ?? userDto.token;
    final refreshToken = overrideRefreshToken ?? userDto.refreshToken;
    final AuthTokenBundle tokens = (apiKey != null && apiKey.isNotEmpty)
        ? ApiKeyTokenBundle(apiKey: apiKey)
        : SessionTokenBundle(
            accessToken: accessToken ?? '',
            refreshToken: refreshToken,
          );

    return AuthResult(
      account: mapAbsUserDtoToAccountProfile(userDto),
      tokens: tokens,
      defaultLibraryId: dto.userDefaultLibraryId,
      serverVersion: serverVersion,
      capabilities: buildAbsCapabilities(serverVersion: serverVersion),
    );
  }
}
