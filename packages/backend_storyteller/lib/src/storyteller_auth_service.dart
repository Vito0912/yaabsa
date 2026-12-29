import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/storyteller_capabilities.dart';
import 'package:backend_storyteller/src/wire/storyteller_account_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_auth_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_server_dto.dart';

class StorytellerAuthService implements BackendAuthService {
  StorytellerAuthService({required this._client, required this._baseUrlProvider});

  final BackendDioClient _client;
  final String Function() _baseUrlProvider;

  @override
  Future<bool> ping() async {
    try {
      await _client.request<dynamic>('/api/v2/validate', method: 'GET', noCache: true);
      return true;
    } on BackendForbiddenException {
      return true;
    } on BackendUnauthorizedException {
      return true;
    } on BackendException {
      return false;
    }
  }

  @override
  Future<ServerProbeResult> probeServer() async {
    final baseUrl = _baseUrlProvider();
    final server = await _client.requestObject<StorytellerPublicServerDto>(
      '/api/v2/server/public',
      method: 'GET',
      fromJson: StorytellerPublicServerDto.fromJson,
      noCache: true,
    );
    if (server.id == null || server.publicKey == null) {
      throw const BackendValidationException('Missing Storyteller server identity');
    }

    final supportsV3 = server.capabilities.contains('progress-sync/v3');
    return ServerProbeResult(
      backendType: BackendTypeId.storyteller.value,
      displayName: 'Storyteller',
      baseUrl: baseUrl,
      serverName: 'Storyteller',
      isVersionSupported: supportsV3,
      minimumSupportedVersion: supportsV3 ? null : '3.0.0+',
      capabilities: storytellerMvpCapabilities,
      extras: server.toJson(),
    );
  }

  @override
  Future<AuthResult> authenticate(AuthCredentials credentials) async {
    if (credentials is! PasswordCredentials) {
      throw const BackendUnsupportedException('Storyteller currently supports password sign-in only');
    }

    final tokenResponse = await _client.requestObject<StorytellerAccessTokenDto>(
      '/api/v2/token',
      method: 'POST',
      data: <String, String>{'usernameOrEmail': credentials.username, 'password': credentials.password},
      contentType: 'application/x-www-form-urlencoded',
      fromJson: StorytellerAccessTokenDto.fromJson,
      noCache: true,
    );

    final accessToken = tokenResponse.accessToken;
    if (accessToken == null || accessToken.isEmpty) {
      throw const BackendUnauthorizedException('Storyteller login response did not include an access token');
    }

    BackendAccountProfile profile;
    try {
      final userJson = await _client.requestObject<StorytellerProfileDto>(
        '/api/v2/user',
        method: 'GET',
        fromJson: StorytellerProfileDto.fromJson,
        headers: <String, String>{'Authorization': 'Bearer $accessToken'},
        noCache: true,
      );
      profile = _mapAccountProfile(userJson, fallbackUsername: credentials.username);
    } on BackendException {
      profile = BackendAccountProfile(
        remoteUserId: credentials.username,
        backendType: BackendTypeId.storyteller.value,
        username: credentials.username,
        permissions: const AccountPermissions(canDownload: true, canAccessAllLibraries: true),
      );
    }

    String? serverVersion;
    try {
      final detailsJson = await _client.requestObject<StorytellerServerDetailsDto>(
        '/api/v2/server/details',
        method: 'GET',
        fromJson: StorytellerServerDetailsDto.fromJson,
        headers: <String, String>{'Authorization': 'Bearer $accessToken'},
        noCache: true,
      );
      serverVersion = detailsJson.version;
    } on BackendException {
      // Server details are optional during sign-in.
    }

    return AuthResult(
      account: profile,
      tokens: SessionTokenBundle(accessToken: accessToken),
      serverVersion: serverVersion,
      capabilities: storytellerMvpCapabilities,
    );
  }

  @override
  Future<BackendAccountProfile> fetchCurrentAccount() async {
    final json = await _client.requestObject<StorytellerProfileDto>(
      '/api/v2/user',
      method: 'GET',
      fromJson: StorytellerProfileDto.fromJson,
      noCache: true,
    );

    return _mapAccountProfile(json, fallbackUsername: 'Storyteller User');
  }

  @override
  Future<AuthResult?> refreshSession({required String refreshToken}) async => null;

  @override
  Future<void> logout({String? refreshToken}) async {
    try {
      await _client.request<dynamic>('/api/v2/logout', method: 'POST', noCache: true);
    } on BackendException {
      // Logout is best-effort on the server.
    }
  }

  BackendAccountProfile _mapAccountProfile(StorytellerProfileDto profile, {required String fallbackUsername}) {
    final permissions = profile.permissions;
    final isAdmin = permissions?.userList == true || permissions?.settingsUpdate == true;
    return BackendAccountProfile(
      remoteUserId: profile.id ?? fallbackUsername,
      backendType: BackendTypeId.storyteller.value,
      username: profile.username ?? fallbackUsername,
      email: profile.email,
      permissions: AccountPermissions(
        isAdmin: isAdmin,
        canDownload: permissions?.bookDownload == true,
        canUpdate: permissions?.bookUpdate == true,
        canDelete: permissions?.bookDelete == true,
        canUpload: permissions?.bookCreate == true,
        canAccessAllLibraries: true,
      ),
    );
  }
}
