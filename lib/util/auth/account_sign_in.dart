import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:backend_abs/api/me/login.dart';
import 'package:backend_abs/api/me/permissions.dart';
import 'package:backend_abs/api/me/request/login_request.dart';
import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/api/me/server_settings.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/backend/account_record.dart';
import 'package:yaabsa/backend/client_identity.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/util/interceptors/auth_refresh_interceptor.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/logger.dart';

String? normalizeServerAddress(String input) {
  final trimmedInput = input.trim();
  if (trimmedInput.isEmpty) {
    return null;
  }

  final lowerInput = trimmedInput.toLowerCase();
  final hasExplicitHttpScheme = RegExp(r'^https?://').hasMatch(lowerInput);
  final hasExplicitScheme = lowerInput.contains('://');
  final isIncompleteHttpScheme =
      lowerInput == 'http' || lowerInput == 'https' || RegExp(r'^https?:/{0,2}$').hasMatch(lowerInput);
  if (isIncompleteHttpScheme || (hasExplicitScheme && !hasExplicitHttpScheme)) {
    return null;
  }

  final withScheme = hasExplicitHttpScheme ? trimmedInput : 'https://$trimmedInput';
  final uri = Uri.tryParse(withScheme);
  final scheme = uri?.scheme.toLowerCase();

  if (uri == null || !uri.hasAuthority || uri.host.isEmpty || (scheme != 'http' && scheme != 'https')) {
    return null;
  }

  final pathSegments = uri.pathSegments.where((segment) => segment.trim().isNotEmpty).toList(growable: false);
  final normalizedPath = pathSegments.isEmpty ? '' : '/${pathSegments.join('/')}';

  final normalized = uri.replace(path: normalizedPath, query: null, fragment: null).toString();
  return normalized.endsWith('/') ? normalized.substring(0, normalized.length - 1) : normalized;
}

Future<Login> signInWithPassword({
  required ABSApi api,
  required String username,
  required String password,
  CancelToken? cancelToken,
}) async {
  if (username.trim().isEmpty || password.isEmpty) {
    throw FormatException(currentAppLocalizations().errorCredentialsRequired);
  }

  final response = await api.getMeApi().login(
    loginRequest: LoginRequest(username: username.trim(), password: password),
    returnTokens: true,
    cancelToken: cancelToken,
  );
  final login = response.data;
  if (login == null || login.user.preferredAuthToken?.isNotEmpty != true) {
    throw FormatException(currentAppLocalizations().errorAccountSessionInvalid);
  }

  api.setBearerAuth('BearerAuth', login.user.preferredAuthToken!);
  return login;
}

Future<void> storeSignedInAccount({
  required AppDatabase db,
  required User user,
  required String serverUrl,
  Map<String, String>? headers,
  ABSApi? api,
  String? serverDefaultLibraryId,
}) async {
  final token = user.preferredAuthToken;
  if (token == null || token.trim().isEmpty) {
    throw FormatException(currentAppLocalizations().errorAccountSessionInvalid);
  }

  final existingMetadata = await db.getStoredUserMetadata(user.id);
  final existingServer = existingMetadata?.server;
  final normalizedTargetUrl = normalizeServerAddress(serverUrl) ?? serverUrl;
  final normalizedExistingUrl = existingServer == null
      ? null
      : (normalizeServerAddress(existingServer.externalUrl) ?? existingServer.externalUrl);
  final matchesExistingServer = existingServer != null && normalizedExistingUrl == normalizedTargetUrl;

  final effectiveHeaders = headers == null
      ? (matchesExistingServer ? existingServer.headers : null)
      : (headers.isEmpty ? null : headers);

  final Server nextServer;
  if (matchesExistingServer) {
    nextServer = existingServer.copyWith(headers: effectiveHeaders);
  } else {
    nextServer = Server.fromExternalAddress(
      externalAddress: serverUrl,
      headers: effectiveHeaders,
      activeConnection: ServerConnection.external,
    );
  }

  final storedUser = user.copyWith(server: nextServer, isActive: true);
  await db.saveSignedInAccount(storedUser);
  AuthRefreshInterceptor.bumpSessionRevision(user.id);

  final existingLibrarySetting = (await db.getUserSetting(user.id, 'selectedLibraryId'))?.value.trim();
  final shouldInitializeLibrary =
      !matchesExistingServer || existingLibrarySetting == null || existingLibrarySetting.isEmpty;

  if (shouldInitializeLibrary) {
    final defaultLibraryId = serverDefaultLibraryId?.trim();
    if (defaultLibraryId != null && defaultLibraryId.isNotEmpty) {
      await db.setUserSetting(user.id, 'selectedLibraryId', defaultLibraryId);
    }

    if (api != null) {
      try {
        final response = await api.getLibraryApi().getLibraries();
        final libraries = response.data?.libraries ?? [];
        if (libraries.isNotEmpty) {
          final hasDefault = libraries.any((library) => library.id == defaultLibraryId);
          final selectedId = hasDefault ? defaultLibraryId! : libraries.first.id;
          await db.setUserSetting(user.id, 'selectedLibraryId', selectedId);
        }
      } catch (error, stackTrace) {
        logger('Could not initialize library selection: $error\n$stackTrace', tag: 'SignIn');
      }
    }
  }

  await db.setActiveUserId(user.id);
}

Future<AuthResult> signInToBackend({required MediaBackend backend, required AuthCredentials credentials}) async {
  final result = await backend.auth.authenticate(credentials);
  final token = result.primaryBearerToken;
  if (token == null || token.trim().isEmpty) {
    throw FormatException(currentAppLocalizations().errorAccountSessionInvalid);
  }

  backend.updateAuthToken(token);
  return result;
}

Future<AuthResult> signInWithPairingCode({
  required MediaBackend backend,
  required String code,
  String? deviceName,
}) async {
  final pairing = backend.devicePairing;
  if (pairing == null) {
    throw const BackendUnsupportedException('Pairing code sign-in is not supported by this backend');
  }

  final resolvedDeviceName = (deviceName != null && deviceName.trim().isNotEmpty)
      ? deviceName.trim()
      : getBackendDeviceName();
  final result = await pairing.redeemAndExchangePairingCode(code: code, deviceName: resolvedDeviceName);
  final token = result.primaryBearerToken;
  if (token == null || token.trim().isEmpty) {
    throw FormatException(currentAppLocalizations().errorAccountSessionInvalid);
  }

  backend.updateAuthToken(token);
  return result;
}

Future<String> storeSignedInBackendAccount({
  required AppDatabase db,
  required AuthResult authResult,
  required String serverUrl,
  Map<String, String>? headers,
  MediaBackend? backend,
  String? existingLocalAccountId,
}) async {
  final token = authResult.primaryBearerToken;
  if (token == null || token.trim().isEmpty) {
    throw FormatException(currentAppLocalizations().errorAccountSessionInvalid);
  }

  final account = authResult.account;
  final backendType = account.backendTypeId;
  final normalizedTargetUrl = normalizeServerAddress(serverUrl) ?? serverUrl;

  final localAccountId = buildLocalAccountId(
    backendType: backendType,
    externalUrl: normalizedTargetUrl,
    remoteUserId: account.remoteUserId,
    existingLocalId: existingLocalAccountId,
  );

  final existingMetadata = await db.getStoredUserMetadata(localAccountId);
  final existingServer = existingMetadata?.server;
  final normalizedExistingUrl = existingServer == null
      ? null
      : (normalizeServerAddress(existingServer.externalUrl) ?? existingServer.externalUrl);
  final matchesExistingServer = existingServer != null && normalizedExistingUrl == normalizedTargetUrl;

  final effectiveHeaders = headers == null
      ? (matchesExistingServer ? existingServer.headers : null)
      : (headers.isEmpty ? null : headers);

  final Server nextServer;
  if (matchesExistingServer) {
    nextServer = existingServer.copyWith(headers: effectiveHeaders);
  } else {
    nextServer = Server.fromExternalAddress(
      externalAddress: serverUrl,
      headers: effectiveHeaders,
      activeConnection: ServerConnection.external,
    );
  }

  final tokens = authResult.tokens;
  final String? resolvedAccessToken;
  final String? resolvedRefreshToken;
  final String? resolvedApiKey;
  switch (tokens) {
    case SessionTokenBundle(:final accessToken, :final refreshToken):
      resolvedAccessToken = accessToken;
      resolvedRefreshToken = refreshToken;
      resolvedApiKey = null;
    case ApiKeyTokenBundle(:final apiKey):
      resolvedAccessToken = null;
      resolvedRefreshToken = null;
      resolvedApiKey = apiKey;
  }

  final mappedUser = User(
    id: localAccountId,
    username: account.username,
    email: account.email,
    type: account.role ?? 'user',
    token: null,
    accessToken: resolvedAccessToken,
    refreshToken: resolvedRefreshToken,
    apiKey: resolvedApiKey,
    isActive: true,
    permissions: Permissions(
      download: account.permissions.canDownload,
      update: account.permissions.canUpdate,
      delete: account.permissions.canDelete,
      upload: account.permissions.canUpload,
      accessAllLibraries: account.permissions.canAccessAllLibraries,
      accessAllTags: account.permissions.canAccessAllLibraries,
      accessExplicitContent: account.permissions.canAccessExplicitContent,
    ),
    librariesAccessible: account.permissions.accessibleLibraryIds,
    setting: authResult.serverVersion == null
        ? existingMetadata?.setting
        : ServerSettings(
            id: existingMetadata?.setting?.id ?? '',
            version: authResult.serverVersion!,
            buildNumber: existingMetadata?.setting?.buildNumber,
          ),
    server: nextServer,
  );

  await db.saveSignedInAccount(mappedUser, backendType: backendType.value, remoteUserId: account.remoteUserId);
  AuthRefreshInterceptor.bumpSessionRevision(localAccountId);

  final existingLibrarySetting = (await db.getUserSetting(localAccountId, 'selectedLibraryId'))?.value.trim();
  final shouldInitializeLibrary =
      !matchesExistingServer || existingLibrarySetting == null || existingLibrarySetting.isEmpty;

  if (shouldInitializeLibrary) {
    final defaultLibraryId = authResult.defaultLibraryId?.trim();
    if (defaultLibraryId != null && defaultLibraryId.isNotEmpty) {
      await db.setUserSetting(localAccountId, 'selectedLibraryId', defaultLibraryId);
    }

    if (backend != null) {
      try {
        final libraries = await backend.libraries.listLibraries();
        if (libraries.isNotEmpty) {
          final hasDefault = libraries.any((library) => library.id == defaultLibraryId);
          final selectedId = hasDefault ? defaultLibraryId! : libraries.first.id;
          await db.setUserSetting(localAccountId, 'selectedLibraryId', selectedId);
        }
      } catch (error, stackTrace) {
        logger('Could not initialize library selection: $error\n$stackTrace', tag: 'SignIn');
      }
    }
  }

  await db.setActiveUserId(localAccountId);
  return localAccountId;
}
