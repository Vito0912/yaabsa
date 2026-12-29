import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/backend/account_record.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/auth/account_sign_in.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/network/dio_factory.dart';

part 'wear_sign_in_provider.g.dart';

@riverpod
class WearSignIn extends _$WearSignIn {
  @override
  FutureOr<void> build() {}

  Future<void> signIn({
    required String serverAddress,
    required String username,
    required String password,
    required Map<String, String> headers,
  }) async {
    if (state.isLoading) {
      return;
    }

    final serverUrl = normalizeServerAddress(serverAddress);
    if (serverUrl == null) {
      state = AsyncError(
        FormatException(currentAppLocalizations().validationServerAddressRequired),
        StackTrace.current,
      );
      return;
    }

    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    state = const AsyncLoading();

    try {
      final registry = ref.read(backendRegistryProvider);
      final probe = await registry.probeServer(baseUrl: serverUrl, headers: headers);

      if (!ref.mounted || cancelToken.isCancelled) {
        return;
      }

      if (probe != null && !probe.isVersionSupported) {
        final minimum = probe.minimumSupportedVersion;
        final l10n = currentAppLocalizations();
        throw FormatException(minimum == null ? l10n.errorRetryCheckConnection : l10n.serverVersionRequired(minimum));
      }
      if (probe != null && !probe.backendTypeId.isAbs) {
        final accountRecord = LocalAccountRecord(
          localAccountId: '',
          backendType: probe.backendTypeId,
          remoteUserId: '',
          username: username,
          permissions: const AccountPermissions(),
          server: Server.fromExternalAddress(
            externalAddress: serverUrl,
            headers: headers,
            activeConnection: ServerConnection.external,
          ),
          serverVersion: probe.serverVersion,
          capabilitiesSnapshot: probe.capabilities,
        );
        final backend = registry.createBackend(
          account: accountRecord,
          dio: createNativeDio(
            options: BaseOptions(
              baseUrl: serverUrl,
              headers: headers,
              connectTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 20),
            ),
          ),
          authToken: null,
        );

        try {
          final authResult = await signInToBackend(
            backend: backend,
            credentials: PasswordCredentials(username: username, password: password),
          );
          if (!ref.mounted || cancelToken.isCancelled) {
            return;
          }

          await storeSignedInBackendAccount(
            db: ref.read(appDatabaseProvider),
            authResult: authResult,
            serverUrl: serverUrl,
            headers: headers,
            backend: backend,
          );
        } finally {
          await backend.dispose();
        }

        if (ref.mounted) {
          ref.invalidate(allStoredUsersProvider);
          ref.invalidate(currentUserProvider);
          state = const AsyncData(null);
        }
        return;
      }
    } catch (error, stackTrace) {
      if (ref.mounted && !cancelToken.isCancelled) {
        state = AsyncError(error, stackTrace);
      }
      return;
    }

    final api = ABSApi(
      dio: createNativeDio(
        options: BaseOptions(
          baseUrl: serverUrl,
          headers: headers,
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 20),
        ),
      ),
      basePathOverride: serverUrl,
    );

    try {
      final statusResponse = await api.getMeApi().getStatus(cancelToken: cancelToken);
      final status = statusResponse.data;
      if (status == null || status.app.toLowerCase() != 'audiobookshelf') {
        throw FormatException(currentAppLocalizations().errorServerNotAudiobookshelf);
      }
      if (!status.authMethods.contains('local')) {
        throw FormatException(currentAppLocalizations().errorLocalLoginDisabled);
      }

      final login = await signInWithPassword(
        api: api,
        username: username,
        password: password,
        cancelToken: cancelToken,
      );
      if (!ref.mounted || cancelToken.isCancelled) {
        return;
      }

      await storeSignedInAccount(
        db: ref.read(appDatabaseProvider),
        user: login.user.copyWith(setting: login.serverSettings),
        serverUrl: serverUrl,
        headers: headers,
        serverDefaultLibraryId: login.userDefaultLibraryId,
      );
      if (ref.mounted) {
        ref.invalidate(allStoredUsersProvider);
        ref.invalidate(currentUserProvider);
        state = const AsyncData(null);
      }
    } catch (error, stackTrace) {
      if (ref.mounted && !cancelToken.isCancelled) {
        state = AsyncError(error, stackTrace);
      }
    } finally {
      api.dio.close();
    }
  }
}

String wearRequestError(Object error) {
  final l10n = currentAppLocalizations();

  if (error is FormatException) {
    return error.message;
  }

  if (error is BackendUnauthorizedException || error is BackendForbiddenException) {
    return l10n.errorCredentialsRejected;
  }

  if (error is DioException) {
    final code = error.response?.statusCode;
    if (code == 401 || code == 403) {
      return l10n.errorCredentialsRejected;
    }

    if (error.type == DioExceptionType.badCertificate) {
      return l10n.errorCertificateUnverified;
    }
  }

  return l10n.errorRetryCheckConnection;
}
