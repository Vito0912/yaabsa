import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:backend_abs/api/routes/interceptors/bearer_auth_interceptor.dart';
import 'package:backend_abs/api/routes/interceptors/o_auth_interceptor.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/auth_secret_store.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/network/dio_factory.dart';

typedef AuthFailureCallback = FutureOr<void> Function(String userId, String reason);
typedef TokenRefreshedCallback = void Function(String newToken);

class AuthRefreshInterceptor extends Interceptor {
  AuthRefreshInterceptor(
    this.container, {
    required this.ownerUserId,
    this.expectedServerUrl,
    this.bearerAuthInterceptor,
    this.oAuthInterceptor,
    this.onAuthFailed,
    this.onTokenRefreshed,
    this.supportsSessionRefresh = true,
  });

  static const String _retryExtraKey = 'auth_retry_attempted';
  static const String _skipRefreshExtraKey = 'skip_auth_refresh';

  final ProviderContainer container;
  final String ownerUserId;
  final String? expectedServerUrl;
  final BearerAuthInterceptor? bearerAuthInterceptor;
  final OAuthInterceptor? oAuthInterceptor;
  final AuthFailureCallback? onAuthFailed;
  final TokenRefreshedCallback? onTokenRefreshed;
  final bool supportsSessionRefresh;

  static final Map<String, Completer<User?>> _inFlightRefreshes = <String, Completer<User?>>{};
  static final Map<String, int> _sessionRevisions = <String, int>{};

  static int sessionRevision(String userId) {
    return _sessionRevisions[userId] ?? 0;
  }

  static int bumpSessionRevision(String userId) {
    final next = (_sessionRevisions[userId] ?? 0) + 1;
    _sessionRevisions[userId] = next;
    return next;
  }

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (_shouldSkip(options)) {
      return handler.next(options);
    }

    if (!container.read(serverReachabilityProvider)) {
      return handler.reject(
        DioException(
          requestOptions: options,
          error: 'Audiobookshelf server is currently unreachable.',
          type: DioExceptionType.connectionError,
        ),
      );
    }

    if (!supportsSessionRefresh) {
      return handler.next(options);
    }

    final authHeader = options.headers['Authorization'] as String?;
    if (authHeader != null && authHeader.startsWith('Bearer ') && isJwtExpired(authHeader.substring(7))) {
      try {
        final refreshedUser = await refreshSession(
          container,
          ownerUserId: ownerUserId,
          expectedServerUrl: expectedServerUrl,
          onAuthFailed: onAuthFailed,
        );
        final newToken = refreshedUser?.preferredAuthToken;
        if (refreshedUser == null || newToken == null || newToken.isEmpty) {
          logger(
            'Token refresh unavailable for user=$ownerUserId',
            tag: 'AuthRefreshInterceptor',
            level: InfoLevel.warning,
          );
          _rejectUnauthorized(handler, options, 'Unauthorized (Token refresh failed)');
          return;
        }

        if (!_matchesRequestServer(options.uri, refreshedUser.server)) {
          logger(
            'Blocked attaching refreshed token to unexpected destination',
            tag: 'AuthRefreshInterceptor',
            level: InfoLevel.warning,
          );
          _rejectUnauthorized(handler, options, 'Unauthorized (Destination mismatch)');
          return;
        }

        _updateClientTokens(newToken);
        options.headers['Authorization'] = 'Bearer $newToken';
      } catch (e) {
        logger(
          'Token refresh error in onRequest type=${e.runtimeType}',
          tag: 'AuthRefreshInterceptor',
          level: InfoLevel.warning,
        );
        _rejectUnauthorized(handler, options, 'Unauthorized (Token refresh failed)');
        return;
      }
    }

    return handler.next(options);
  }

  void _rejectUnauthorized(RequestInterceptorHandler handler, RequestOptions options, String reason) {
    handler.reject(
      DioException(
        requestOptions: options,
        error: reason,
        type: DioExceptionType.badResponse,
        response: Response(requestOptions: options, statusCode: 401, statusMessage: 'Unauthorized'),
      ),
    );
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != 401 || _shouldSkip(err.requestOptions)) {
      return handler.next(err);
    }

    if (!supportsSessionRefresh) {
      await onAuthFailed?.call(ownerUserId, 'sessionExpired');
      return handler.next(err);
    }

    try {
      final refreshedUser = await refreshSession(
        container,
        ownerUserId: ownerUserId,
        expectedServerUrl: expectedServerUrl,
        onAuthFailed: onAuthFailed,
      );
      final newToken = refreshedUser?.preferredAuthToken;
      if (refreshedUser == null || newToken == null || newToken.isEmpty) {
        return handler.next(err);
      }

      if (!_matchesRequestServer(err.requestOptions.uri, refreshedUser.server)) {
        logger(
          'Skipped retry after refresh due to server destination mismatch',
          tag: 'AuthRefreshInterceptor',
          level: InfoLevel.warning,
        );
        return handler.next(err);
      }

      _updateClientTokens(newToken);

      final retryResponse = await _retryRequest(
        originalRequest: err.requestOptions,
        user: refreshedUser,
        token: newToken,
      );
      return handler.resolve(retryResponse);
    } on DioException catch (e) {
      return handler.next(e);
    } catch (_) {
      return handler.next(err);
    }
  }

  void _updateClientTokens(String newToken) {
    if (bearerAuthInterceptor != null) {
      bearerAuthInterceptor!.tokens['BearerAuth'] = newToken;
    }
    if (oAuthInterceptor != null) {
      oAuthInterceptor!.tokens['BearerAuth'] = newToken;
    }
    final callback = onTokenRefreshed;
    if (callback != null) {
      callback(newToken);
      return;
    }

    final activeAccount = container.read(activeAccountProvider).value;
    if (activeAccount?.localAccountId == ownerUserId &&
        (expectedServerUrl == null || activeAccount?.server?.externalUrl == expectedServerUrl)) {
      container.read(activeBackendProvider)?.updateAuthToken(newToken);
    }
  }

  bool _shouldSkip(RequestOptions requestOptions) {
    if (requestOptions.extra[_retryExtraKey] == true || requestOptions.extra[_skipRefreshExtraKey] == true) {
      return true;
    }

    final path = requestOptions.path.toLowerCase();
    return path.endsWith('/login') ||
        path.endsWith('/auth/refresh') ||
        path.endsWith('/logout') ||
        path.endsWith('/status') ||
        path.endsWith('/ping');
  }

  static Future<User?> _loadExpectedOwnerMetadata(AppDatabase db, String ownerUserId, String? expectedServerUrl) async {
    if (!await db.hasStoredUserRow(ownerUserId)) {
      return null;
    }

    final metadata = await db.getStoredUserMetadata(ownerUserId);
    final server = metadata?.server;
    if (metadata == null || server == null) {
      return null;
    }

    if (expectedServerUrl != null) {
      final expectedUri = Uri.tryParse(expectedServerUrl);
      if (expectedUri == null || !server.matchesUri(expectedUri, allowSubpath: false)) {
        logger(
          'Skipping refresh for user=$ownerUserId because server configuration changed',
          tag: 'AuthRefreshInterceptor',
          level: InfoLevel.warning,
        );
        return null;
      }
    }

    return metadata;
  }

  static Future<User?> refreshSession(
    ProviderContainer container, {
    required String ownerUserId,
    String? expectedServerUrl,
    AuthFailureCallback? onAuthFailed,
  }) async {
    final flightKey = '${identityHashCode(container)}::$ownerUserId';
    final inFlight = _inFlightRefreshes[flightKey];
    if (inFlight != null) {
      return inFlight.future;
    }

    if (!container.read(serverReachabilityProvider)) {
      return null;
    }

    final completer = Completer<User?>();
    _inFlightRefreshes[flightKey] = completer;
    final startRevision = sessionRevision(ownerUserId);

    () async {
      ABSApi? refreshApi;
      try {
        final db = container.read(appDatabaseProvider);
        final ownerMetadata = await _loadExpectedOwnerMetadata(db, ownerUserId, expectedServerUrl);
        if (ownerMetadata == null) {
          completer.complete(null);
          return;
        }

        final secrets = await db.getUserAuthSecrets(ownerUserId);
        final refreshToken = secrets.refreshToken;
        if (!secrets.hasRefreshToken || refreshToken == null) {
          final reason = secrets.hasApiKey
              ? 'invalidApiKey'
              : secrets.hasLegacyToken
              ? 'invalidLegacyToken'
              : 'missingRefreshToken';
          logger(
            'reauthenticationRequired user=$ownerUserId reason=$reason accountPreserved=true ${secrets.presenceSummary()}',
            tag: 'AuthRefreshInterceptor',
            level: InfoLevel.warning,
          );
          if (onAuthFailed != null &&
              sessionRevision(ownerUserId) == startRevision &&
              await db.hasStoredUserRow(ownerUserId)) {
            await _notifyAuthFailed(onAuthFailed, ownerUserId, reason);
          }
          completer.complete(null);
          return;
        }

        final server = ownerMetadata.server!;
        logger('Refreshing session for user=$ownerUserId ${secrets.presenceSummary()}', tag: 'AuthRefreshInterceptor');

        refreshApi = ABSApi(
          dio: createNativeDio(
            options: BaseOptions(
              baseUrl: server.url,
              connectTimeout: const Duration(seconds: 3),
              receiveTimeout: const Duration(seconds: 5),
              headers: server.headers,
            ),
          ),
          basePathOverride: server.url,
        );

        final loginResponse = await refreshApi.getMeApi().refreshAuth(
          refreshToken: refreshToken,
          extra: const {_skipRefreshExtraKey: true},
        );
        final refreshedLogin = loginResponse.data;
        if (refreshedLogin == null || refreshedLogin.user.id != ownerUserId) {
          completer.complete(null);
          return;
        }

        if (sessionRevision(ownerUserId) != startRevision) {
          completer.complete(null);
          return;
        }

        final latestMetadata = await _loadExpectedOwnerMetadata(db, ownerUserId, expectedServerUrl);
        if (latestMetadata == null) {
          completer.complete(null);
          return;
        }

        final incomingRefresh = nonEmptyAuthSecret(refreshedLogin.user.refreshToken);
        final refreshedUser = refreshedLogin.user.copyWith(
          server: latestMetadata.server,
          isActive: latestMetadata.isActive,
          setting: refreshedLogin.serverSettings,
          refreshToken: incomingRefresh ?? refreshToken,
        );

        final saved = await db.saveRefreshedUserSession(user: refreshedUser, previousRefreshToken: refreshToken);
        completer.complete(saved ? refreshedUser : null);
      } catch (e, s) {
        if (e is AuthSecretsUnavailableException) {
          logger(
            'Token refresh aborted because secure storage is unavailable for user=$ownerUserId',
            tag: 'AuthRefreshInterceptor',
            level: InfoLevel.warning,
          );
          if (!completer.isCompleted) {
            completer.completeError(e, s);
          }
          return;
        }

        if (e is DioException) {
          final status = e.response?.statusCode;
          logger(
            'Refresh failed user=$ownerUserId status=$status type=${e.type.name}',
            tag: 'AuthRefreshInterceptor',
            level: InfoLevel.warning,
          );

          if (_isConnectivityFailure(e) && container.read(currentUserProvider).value?.id == ownerUserId) {
            container.read(serverReachabilityProvider.notifier).reportConnectionFailure();
          }

          if ((status == 401 || status == 403) &&
              sessionRevision(ownerUserId) == startRevision &&
              await container.read(appDatabaseProvider).hasStoredUserRow(ownerUserId)) {
            logger(
              'reauthenticationRequired user=$ownerUserId reason=refreshRejected_$status accountPreserved=true',
              tag: 'AuthRefreshInterceptor',
              level: InfoLevel.warning,
            );
            if (onAuthFailed != null) {
              await _notifyAuthFailed(onAuthFailed, ownerUserId, 'refreshRejected_$status');
            }
          }
        } else {
          logger(
            'Refresh error user=$ownerUserId type=${e.runtimeType}',
            tag: 'AuthRefreshInterceptor',
            level: InfoLevel.warning,
          );
        }

        if (!completer.isCompleted) {
          completer.complete(null);
        }
      } finally {
        refreshApi?.dio.close(force: true);
        if (identical(_inFlightRefreshes[flightKey], completer)) {
          _inFlightRefreshes.remove(flightKey);
        }
        if (!completer.isCompleted) {
          completer.complete(null);
        }
      }
    }();

    return completer.future;
  }

  static Future<void> _notifyAuthFailed(AuthFailureCallback callback, String userId, String reason) async {
    try {
      await callback(userId, reason);
    } catch (e, s) {
      logger(
        'Auth failure handler did not complete for user=$userId: ${e.runtimeType}\n$s',
        tag: 'AuthRefreshInterceptor',
        level: InfoLevel.warning,
      );
    }
  }

  static bool _isConnectivityFailure(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.connectionError) {
      return true;
    }

    final statusCode = error.response?.statusCode;
    return statusCode == 502 || statusCode == 503 || statusCode == 504;
  }

  static bool _matchesRequestServer(Uri requestUri, Server? server) {
    if (server == null) {
      return false;
    }
    if (!requestUri.hasScheme || requestUri.host.isEmpty) {
      return true;
    }
    return server.matchesUri(requestUri);
  }

  Future<Response<dynamic>> _retryRequest({
    required RequestOptions originalRequest,
    required User user,
    required String token,
  }) async {
    final retryDio = createNativeDio(
      options: BaseOptions(
        baseUrl: user.server!.url,
        connectTimeout: const Duration(seconds: 3),
        receiveTimeout: const Duration(seconds: 20),
        headers: user.server!.headers,
      ),
    );

    final headers = <String, dynamic>{...originalRequest.headers, 'Authorization': 'Bearer $token'};
    final options = Options(
      method: originalRequest.method,
      headers: headers,
      sendTimeout: originalRequest.sendTimeout,
      receiveTimeout: originalRequest.receiveTimeout,
      extra: <String, dynamic>{...originalRequest.extra, _retryExtraKey: true},
      contentType: originalRequest.contentType,
      responseType: originalRequest.responseType,
      followRedirects: originalRequest.followRedirects,
      validateStatus: originalRequest.validateStatus,
      receiveDataWhenStatusError: originalRequest.receiveDataWhenStatusError,
      listFormat: originalRequest.listFormat,
    );

    try {
      return await retryDio.request<dynamic>(
        originalRequest.path,
        data: originalRequest.data,
        queryParameters: originalRequest.queryParameters,
        cancelToken: originalRequest.cancelToken,
        options: options,
        onReceiveProgress: originalRequest.onReceiveProgress,
        onSendProgress: originalRequest.onSendProgress,
      );
    } finally {
      retryDio.close(force: originalRequest.responseType != ResponseType.stream);
    }
  }

  static Map<String, dynamic>? _parseJwt(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      return null;
    }
    try {
      var payload = parts[1];
      while (payload.length % 4 != 0) {
        payload += '=';
      }
      final decoded = utf8.decode(base64Url.decode(payload));
      return json.decode(decoded) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  static bool isJwtExpired(String token) {
    final payload = _parseJwt(token);
    if (payload == null) {
      return false;
    }
    final exp = payload['exp'];
    if (exp is int) {
      final expDateTime = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      return DateTime.now().add(const Duration(seconds: 5)).isAfter(expDateTime);
    }
    return false;
  }
}
