import 'dart:async';
import 'dart:io' show Platform;

import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/backend/account_record.dart';
import 'package:yaabsa/backend/backend_registry.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/cast/cast_service.dart';
import 'package:yaabsa/util/device_capabilities.dart';
import 'package:yaabsa/util/download_destination.dart' as download_destination;
import 'package:yaabsa/util/globals.dart' show containerRef;
import 'package:yaabsa/util/interceptors/abs_interceptor.dart' show ABSInterceptor;
import 'package:yaabsa/util/interceptors/auth_refresh_interceptor.dart';
import 'package:yaabsa/util/interceptors/cache_interceptor.dart';
import 'package:yaabsa/util/network/dio_factory.dart';

part 'backend_providers.g.dart';

@Riverpod(keepAlive: true)
BackendRegistry backendRegistry(Ref ref) {
  return BackendRegistry();
}

@Riverpod(keepAlive: true)
Future<LocalAccountRecord?> activeAccount(Ref ref) async {
  final user = ref.watch(currentUserProvider).value;
  if (user == null) {
    return null;
  }

  final db = ref.watch(appDatabaseProvider);
  final row = await db.getStoredUserRow(user.id);

  return LocalAccountRecord.fromStoredUser(
    user: user,
    rawBackendType: row?.backendType ?? BackendTypeId.abs.value,
    rawRemoteUserId: row?.remoteUserId,
  );
}

@Riverpod(keepAlive: true)
MediaBackend? activeBackend(Ref ref) {
  final authSession = ref.watch(activeUserAuthSessionProvider);
  if (authSession != AuthSessionStatus.ready) {
    return null;
  }

  final account = ref.watch(activeAccountProvider).value;
  if (account == null || account.server == null) {
    return null;
  }

  final token = account.preferredAuthToken;
  if (token == null || token.trim().isEmpty) {
    return null;
  }

  final registry = ref.watch(backendRegistryProvider);
  final descriptor = registry.descriptorFor(account.backendType);
  if (descriptor == null) {
    return null;
  }

  final cacheSettings = ref.read(cacheStartupSettingsProvider);
  final dio = createNativeDio(
    options: BaseOptions(
      connectTimeout: BackendRegistry.connectTimeoutFor(account.backendType),
      receiveTimeout: const Duration(seconds: 20),
      baseUrl: account.server!.url,
      headers: account.server!.headers,
    ),
  );

  dio.interceptors.add(
    CacheInterceptor(
      containerRef,
      cachingEnabled: cacheSettings.cachingEnabled,
      boostLoading: cacheSettings.boostLoading,
      routeEnabledBySettingKey: cacheSettings.routeEnabledBySettingKey,
    ),
  );

  MediaBackend? createdBackend;
  dio.interceptors.add(
    AuthRefreshInterceptor(
      containerRef,
      ownerUserId: account.localAccountId,
      expectedServerUrl: account.server?.externalUrl,
      supportsSessionRefresh: descriptor.defaultCapabilities.auth.supportsSessionRefresh,
      onAuthFailed: handleBackendAuthFailed,
      onTokenRefreshed: (newToken) {
        if (ref.mounted) {
          createdBackend?.updateAuthToken(newToken);
        }
      },
    ),
  );

  dio.interceptors.add(ABSInterceptor(containerRef, ownerUserId: account.localAccountId));

  final MediaBackend backend;
  try {
    backend = registry.createBackend(account: account, dio: dio, authToken: token);
    createdBackend = backend;
  } catch (_) {
    dio.close(force: true);
    return null;
  }

  ref.onDispose(() {
    unawaited(backend.dispose());
  });

  return backend;
}

@Riverpod(keepAlive: true)
AppDeviceCapabilities appDeviceCapabilities(Ref ref) {
  final isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);
  return AppDeviceCapabilities(
    isWeb: kIsWeb,
    supportsCast: CastService.isSupportedPlatform,
    supportsCamera: isMobile,
    supportsShakeActions: DeviceCapabilities.supportsShakeActions,
    supportsCustomDownloadLocation: download_destination.supportsCustomDownloadLocation,
  );
}

@Riverpod(keepAlive: true)
EffectiveCapabilities effectiveCapabilities(Ref ref) {
  final account = ref.watch(activeAccountProvider).value;
  final backend = ref.watch(activeBackendProvider);
  final device = ref.watch(appDeviceCapabilitiesProvider);
  final registry = ref.watch(backendRegistryProvider);

  if (account == null) {
    return EffectiveCapabilities(
      backend: const BackendCapabilities(),
      permissions: const AccountPermissions(),
      device: device,
      isSignedIn: false,
    );
  }

  final resolvedCapabilities =
      backend?.capabilities ??
      account.capabilitiesSnapshot ??
      registry.descriptorFor(account.backendType)?.defaultCapabilities ??
      const BackendCapabilities();

  return EffectiveCapabilities(
    backend: resolvedCapabilities,
    permissions: account.permissions,
    device: device,
    isSignedIn: true,
  );
}
