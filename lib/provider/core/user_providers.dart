import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show Provider;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:backend_abs/api/routes/interceptors/bearer_auth_interceptor.dart';
import 'package:backend_abs/api/routes/interceptors/o_auth_interceptor.dart';
import 'package:yaabsa/backend/account_record.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/backend_registry.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/auth_secret_store.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/core/user_scope_invalidation.dart';
import 'package:yaabsa/util/globals.dart' show audioHandler, containerRef, isAudioHandlerInitialized;
import 'package:yaabsa/util/interceptors/abs_interceptor.dart' show ABSInterceptor;
import 'package:yaabsa/util/interceptors/auth_refresh_interceptor.dart';
import 'package:yaabsa/util/interceptors/cache_interceptor.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/network/dio_factory.dart';
import 'package:yaabsa/util/setting_key.dart';

part 'user_providers.g.dart';

enum AuthSessionStatus { signedOut, ready, reauthenticationRequired, storageUnavailable }

@Riverpod(keepAlive: true)
Stream<String?> activeUserId(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchGlobalSetting('activeUserId').map((e) => e?.value);
}

@Riverpod(keepAlive: true)
Stream<String?> activeUserReauthenticationReason(Ref ref) async* {
  final db = ref.watch(appDatabaseProvider);
  final activeUserId = ref.watch(activeUserIdProvider).value;

  if (activeUserId == null || activeUserId.trim().isEmpty) {
    yield null;
    return;
  }

  yield* db.watchReauthenticationReason(activeUserId);
}

@Riverpod(keepAlive: true)
AuthSessionStatus activeUserAuthSession(Ref ref) {
  final currentUserAsync = ref.watch(currentUserProvider);
  if (isAuthSecretsUnavailableError(currentUserAsync.error)) {
    return AuthSessionStatus.storageUnavailable;
  }

  final activeUserId = ref.watch(activeUserIdProvider).value;
  if (activeUserId == null || activeUserId.trim().isEmpty) {
    return AuthSessionStatus.signedOut;
  }

  final reason = ref.watch(activeUserReauthenticationReasonProvider).value;
  if (reason != null && reason.isNotEmpty) {
    return AuthSessionStatus.reauthenticationRequired;
  }

  return AuthSessionStatus.ready;
}

@Riverpod(keepAlive: true)
Stream<User?> currentUser(Ref ref) async* {
  final db = ref.watch(appDatabaseProvider);
  final activeUserIdStream = db.watchGlobalSetting('activeUserId').map((e) => e?.value);

  await for (final userId in activeUserIdStream) {
    if (userId == null) {
      logger('Active user ID is null, yielding null User.', tag: 'currentUserProvider');
      yield null;
      continue;
    }

    logger('Active user ID changed to: $userId. Fetching local user.', tag: 'currentUserProvider');
    User? user;
    try {
      user = await db.getStoredUser(userId);
    } on AuthSecretsUnavailableException catch (e, s) {
      logger(
        'Auth secrets are temporarily unavailable for active user $userId: ${e.runtimeType}\n$s',
        tag: 'currentUserProvider',
        level: InfoLevel.warning,
      );
      rethrow;
    }

    if (user == null || user.server == null) {
      logger('User or user server is null, cannot proceed with server sync.', tag: 'currentUserProvider');
      yield user;
      continue;
    }

    yield user;

    final refreshedUser = await _refreshCurrentUserFromServer(db: db, user: user);
    if (refreshedUser != null &&
        refreshedUser.id == userId &&
        _shouldEmitRefreshedUser(previous: user, next: refreshedUser)) {
      yield refreshedUser;
    }
  }
}

bool _shouldEmitRefreshedUser({required User previous, required User next}) {
  if (previous.id != next.id) {
    return true;
  }

  final previousServer = previous.server;
  final nextServer = next.server;
  if (previousServer?.url != nextServer?.url) {
    return true;
  }

  final previousHeaders = previousServer?.headers;
  final nextHeaders = nextServer?.headers;
  if (!_stringMapEquals(previousHeaders, nextHeaders)) {
    return true;
  }

  if (previous.preferredAuthToken != next.preferredAuthToken) {
    return true;
  }

  if (previous.setting?.version != next.setting?.version || previous.setting?.timeZone != next.setting?.timeZone) {
    return true;
  }

  return false;
}

bool _stringMapEquals(Map<String, dynamic>? a, Map<String, dynamic>? b) {
  if (identical(a, b)) {
    return true;
  }
  if (a == null || b == null || a.length != b.length) {
    return false;
  }

  for (final entry in a.entries) {
    if (b[entry.key] != entry.value) {
      return false;
    }
  }
  return true;
}

Future<User?> _refreshCurrentUserFromServer({required AppDatabase db, required User user}) async {
  final reauthReason = await db.getReauthenticationReason(user.id);
  if (reauthReason != null) {
    logger(
      'Skipping server user refresh while reauthentication is pending for user=${user.id} reason=$reauthReason.',
      tag: 'currentUserProvider',
      level: InfoLevel.debug,
    );
    return null;
  }

  final currentToken = user.preferredAuthToken;
  final rawBackendType = await db.getStoredUserBackendType(user.id);
  final backendType = BackendTypeId(rawBackendType);

  if (!backendType.isAbs) {
    return _refreshNonAbsAccountFromServer(db: db, user: user, backendType: backendType, bearerToken: currentToken);
  }

  final hasRefresh = nonEmptyAuthSecret(user.refreshToken) != null;
  if (currentToken == null && !hasRefresh) {
    await _handleAuthFailed(user.id, 'missingCredentials');
    return null;
  }

  if (currentToken == null || AuthRefreshInterceptor.isJwtExpired(currentToken)) {
    logger('Refreshing session directly for user=${user.id}.', tag: 'currentUserProvider');
    return AuthRefreshInterceptor.refreshSession(
      containerRef,
      ownerUserId: user.id,
      expectedServerUrl: user.server?.externalUrl,
      onAuthFailed: _handleAuthFailed,
    );
  }

  final tmp = ABSApi(
    dio: createNativeDio(
      options: BaseOptions(baseUrl: user.server!.url, headers: user.server!.headers),
    ),
    interceptors: [
      OAuthInterceptor(),
      BearerAuthInterceptor(),
      AuthRefreshInterceptor(
        containerRef,
        ownerUserId: user.id,
        expectedServerUrl: user.server?.externalUrl,
        onAuthFailed: _handleAuthFailed,
      ),
    ],
    basePathOverride: user.server!.url,
  );
  tmp.setBearerAuth('BearerAuth', currentToken);

  try {
    final result = await tmp.getMeApi().checkLogin(extra: const <String, dynamic>{'skip_auth_refresh': true});
    final serverUser = result.data?.user;
    if (serverUser == null) {
      return null;
    }

    logger('Fetched user from server: ${serverUser.username}. Updating local metadata.', tag: 'currentUserProvider');
    final mergedUser = serverUser.copyWith(
      server: user.server,
      isActive: user.isActive,
      token: user.token,
      accessToken: user.accessToken,
      refreshToken: user.refreshToken,
      apiKey: user.apiKey,
      setting: result.data?.serverSettings ?? serverUser.setting ?? user.setting,
    );
    await db.updateStoredUserMetadata(mergedUser);
    return mergedUser;
  } catch (e, s) {
    if (e is AuthSecretsUnavailableException) {
      rethrow;
    }

    if (e is DioException && e.response?.statusCode == 401) {
      final latestUser = await db.getStoredUser(user.id);
      final authHeader = e.requestOptions.headers['Authorization']?.toString();
      final failedToken = authHeader != null && authHeader.startsWith('Bearer ')
          ? authHeader.substring(7).trim()
          : authHeader?.trim();

      if (latestUser != null && latestUser.preferredAuthToken != failedToken) {
        logger(
          '401 detected for stale token, but token has already been updated in database. Skipping refresh.',
          tag: 'currentUserProvider',
          level: InfoLevel.info,
        );
        return latestUser;
      }

      logger('checkLogin returned 401. Triggering shared refreshSession.', tag: 'currentUserProvider');
      return AuthRefreshInterceptor.refreshSession(
        containerRef,
        ownerUserId: user.id,
        expectedServerUrl: user.server?.externalUrl,
        onAuthFailed: _handleAuthFailed,
      );
    }

    final statusCode = e is DioException ? e.response?.statusCode : null;
    logger(
      'Error fetching user from server type=${e.runtimeType} status=$statusCode. Keeping local user.\n$s',
      tag: 'currentUserProvider',
      level: InfoLevel.warning,
    );
    return null;
  } finally {
    tmp.dio.close(force: true);
  }
}

Future<User?> _refreshNonAbsAccountFromServer({
  required AppDatabase db,
  required User user,
  required BackendTypeId backendType,
  required String? bearerToken,
}) async {
  if (bearerToken == null || bearerToken.trim().isEmpty) {
    await _handleAuthFailed(user.id, 'missingCredentials');
    return null;
  }

  final registry = containerRef.read(backendRegistryProvider);
  final descriptor = registry.descriptorFor(backendType);
  if (descriptor == null) {
    return null;
  }

  final dio = createNativeDio(
    options: BaseOptions(
      baseUrl: user.server!.url,
      headers: user.server!.headers,
      connectTimeout: BackendRegistry.connectTimeoutFor(backendType),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  final account = LocalAccountRecord.fromStoredUser(user: user, rawBackendType: backendType.value);

  MediaBackend? backend;
  try {
    backend = registry.createBackend(account: account, dio: dio, authToken: bearerToken);
    final profile = await backend.auth.fetchCurrentAccount();
    final updatedUser = user.copyWith(
      username: profile.username.isEmpty ? user.username : profile.username,
      email: profile.email ?? user.email,
      type: profile.role ?? user.type,
      isActive: profile.isActive,
    );
    await db.updateStoredUserMetadata(updatedUser);
    return updatedUser;
  } on BackendUnauthorizedException {
    await _handleAuthFailed(user.id, 'sessionExpired');
    return null;
  } catch (e, s) {
    logger(
      'Error refreshing ${backendType.value} account user=${user.id}: ${e.runtimeType}\n$s',
      tag: 'currentUserProvider',
      level: InfoLevel.warning,
    );
    return null;
  } finally {
    if (backend != null) {
      await backend.dispose();
    } else {
      dio.close(force: true);
    }
  }
}

Future<void> handleBackendAuthFailed(String userId, String reason) {
  return _handleAuthFailed(userId, reason);
}

Future<void> _handleAuthFailed(String userId, String reason) async {
  final db = containerRef.read(appDatabaseProvider);
  AuthRefreshInterceptor.bumpSessionRevision(userId);

  try {
    await db.markReauthenticationRequired(userId, reason);
  } catch (e, s) {
    logger(
      'Failed to persist reauthentication state for user=$userId: ${e.runtimeType}\n$s',
      tag: 'currentUserProvider',
      level: InfoLevel.warning,
    );
  }

  logger(
    'reauthenticationRequired user=$userId reason=$reason accountPreserved=true',
    tag: 'currentUserProvider',
    level: InfoLevel.warning,
  );

  containerRef.invalidate(activeUserReauthenticationReasonProvider);
  containerRef.invalidate(activeUserAuthSessionProvider);
  containerRef.invalidate(absApiProvider);
  containerRef.invalidate(activeAccountProvider);
  containerRef.invalidate(activeBackendProvider);
  containerRef.invalidate(effectiveCapabilitiesProvider);
  containerRef.invalidate(currentUserProvider);
  invalidateUserScopedProviders(containerRef);

  if (isAudioHandlerInitialized) {
    unawaited(audioHandler.androidAutoAuthenticationChanged(authenticated: false));
  }
}

@Riverpod(keepAlive: true)
Stream<List<User>> allStoredUsers(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchAllStoredUsers();
}

@Riverpod(keepAlive: true)
Future<Map<String, String>> storedUserBackendTypes(Ref ref) async {
  ref.watch(allStoredUsersProvider);
  final db = ref.watch(appDatabaseProvider);
  final rows = await db.getAllStoredUserRows();
  return <String, String>{for (final row in rows) row.id: row.backendType};
}

class CacheStartupSettings {
  const CacheStartupSettings({
    required this.cachingEnabled,
    required this.boostLoading,
    required this.routeEnabledBySettingKey,
  });

  final bool cachingEnabled;
  final bool boostLoading;
  final Map<String, bool> routeEnabledBySettingKey;
}

final cacheStartupSettingsProvider = Provider<CacheStartupSettings>((ref) {
  final settingsManager = ref.read(settingsManagerProvider.notifier);
  final cachingEnabled = settingsManager.getGlobalSetting<bool>(SettingKeys.caching, defaultValue: true);
  final boostLoading = settingsManager.getGlobalSetting<bool>(SettingKeys.boostLoading, defaultValue: true);

  final routeEnabledBySettingKey = <String, bool>{
    for (final route in cacheRouteDefinitions)
      route.settingKey: settingsManager.getGlobalSetting<bool>(
        route.settingKey,
        defaultValue: (defaultSettings[route.settingKey] as bool?) ?? !route.aggressiveCache,
      ),
  };

  return CacheStartupSettings(
    cachingEnabled: cachingEnabled,
    boostLoading: boostLoading,
    routeEnabledBySettingKey: routeEnabledBySettingKey,
  );
});

@Riverpod(keepAlive: true)
ABSApi? absApi(Ref ref) {
  final authSession = ref.watch(activeUserAuthSessionProvider);
  if (authSession != AuthSessionStatus.ready) {
    return null;
  }

  final currentUser = ref.watch(currentUserProvider).value;
  if (currentUser == null) {
    return null;
  }

  final activeAccount = ref.watch(activeAccountProvider).value;
  if (activeAccount != null && activeAccount.localAccountId == currentUser.id && !activeAccount.backendType.isAbs) {
    return null;
  }

  final token = currentUser.preferredAuthToken;
  if (token == null) {
    return null;
  }

  final cacheSettings = ref.read(cacheStartupSettingsProvider);
  final basePathOverride = currentUser.server?.url;

  final bearerInterceptor = BearerAuthInterceptor();
  final oauthInterceptor = OAuthInterceptor();

  final interceptors = <Interceptor>[
    bearerInterceptor,
    oauthInterceptor,
    CacheInterceptor(
      containerRef,
      cachingEnabled: cacheSettings.cachingEnabled,
      boostLoading: cacheSettings.boostLoading,
      routeEnabledBySettingKey: cacheSettings.routeEnabledBySettingKey,
    ),
    AuthRefreshInterceptor(
      containerRef,
      ownerUserId: currentUser.id,
      expectedServerUrl: currentUser.server?.externalUrl,
      bearerAuthInterceptor: bearerInterceptor,
      oAuthInterceptor: oauthInterceptor,
      onAuthFailed: _handleAuthFailed,
    ),
    ABSInterceptor(containerRef, ownerUserId: currentUser.id),
  ];

  final api = ABSApi(
    dio: createNativeDio(
      options: BaseOptions(
        connectTimeout: const Duration(seconds: 3),
        receiveTimeout: const Duration(seconds: 20),
        baseUrl: basePathOverride ?? ABSApi.basePath,
        headers: currentUser.server?.headers,
      ),
    ),
    interceptors: interceptors,
    basePathOverride: basePathOverride,
    user: currentUser,
  );

  logger('Setting BearerAuth token for user ${currentUser.username}.', tag: 'absApiProvider', level: InfoLevel.debug);
  api.setBearerAuth('BearerAuth', token);

  return api;
}

@Riverpod(keepAlive: true)
String? serverVersion(Ref ref) {
  return ref.watch(currentUserProvider).value?.setting?.version;
}
