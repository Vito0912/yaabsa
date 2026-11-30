import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:app_links/app_links.dart';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yaabsa/api/me/login.dart';
import 'package:yaabsa/api/me/server.dart';
import 'package:yaabsa/api/routes/abs_api.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/auth_secret_store.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/core/user_scope_invalidation.dart';
import 'package:yaabsa/util/development_identity.dart';
import 'package:yaabsa/util/globals.dart' show audioHandler;
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/network/dio_factory.dart';
import 'package:yaabsa/util/network/request_headers.dart';

part 'oidc_provider.g.dart';

@Riverpod(keepAlive: true)
class OidcState extends _$OidcState {
  StreamSubscription<Uri>? _linkSubscription;

  Future<void> _pendingOperation = Future<void>.value();

  @override
  AsyncValue<void> build() {
    ref.onDispose(() {
      _linkSubscription?.cancel();
    });
    return const AsyncValue.data(null);
  }

  void initializeDeepLinkListener() {
    if (_linkSubscription != null) {
      return;
    }

    final appLinks = AppLinks();

    _linkSubscription = appLinks.uriLinkStream.listen(
      (uri) {
        _handleIncomingUri(uri);
      },
      onError: (dynamic err) {
        logger('Error in app links stream: $err', tag: 'OidcProvider', level: InfoLevel.warning);
      },
    );
  }

  void _handleIncomingUri(Uri uri) {
    if (uri.scheme == oidcCallbackScheme && uri.host == 'oauth') {
      logger('Received yaabsa OAuth callback link.', tag: 'OidcProvider');
      unawaited(handleCallbackUri(uri));
      return;
    }
  }

  Future<void> initiateOidc({required String serverUrl, required Map<String, String> customHeaders}) async {
    if (state.isLoading) {
      return;
    }

    state = const AsyncValue.loading();
    await _serializeOperation(() => _initiateOidc(serverUrl: serverUrl, customHeaders: customHeaders));
  }

  Future<void> _serializeOperation(Future<void> Function() operation) {
    final result = _pendingOperation.then((_) => operation());
    _pendingOperation = result.then<void>((_) {}, onError: (Object error, StackTrace stackTrace) {});
    return result;
  }

  Future<void> _initiateOidc({required String serverUrl, required Map<String, String> customHeaders}) async {
    state = const AsyncValue.loading();
    try {
      final codeVerifier = _generateCodeVerifier();
      final sessionState = _randomBase64Url(24);
      final codeChallenge = _toBase64UrlNoPadding(sha256.convert(utf8.encode(codeVerifier)).bytes);

      final headers = buildRequestHeaders(serverHeaders: customHeaders);
      final dio = createNativeDio(
        usePlatformCookies: false,
        options: BaseOptions(
          baseUrl: serverUrl,
          connectTimeout: const Duration(milliseconds: 5000),
          receiveTimeout: const Duration(milliseconds: 5000),
          headers: headers.isEmpty ? null : headers,
        ),
      );

      final Response<dynamic> response;
      try {
        response = await dio.get<dynamic>(
          '/auth/openid',
          queryParameters: <String, dynamic>{
            'code_challenge': codeChallenge,
            'code_challenge_method': 'S256',
            'redirect_uri': oidcCallbackUri,
            'client_id': 'Yaabsa',
            'response_type': 'code',
            'state': sessionState,
          },
          options: Options(
            followRedirects: false,
            validateStatus: (status) => status != null && status >= 200 && status < 400,
          ),
        );
      } finally {
        dio.close();
      }

      final location = response.headers.value('location');
      if (location == null || location.isEmpty) {
        throw Exception('Server did not return OIDC redirect location. OIDC is likely misconfigured on the server.');
      }

      final setCookie = _parseSetCookieHeaders(response.headers['set-cookie']);
      final hasSessionCookie = setCookie?.split(';').any((cookie) => cookie.trim().startsWith('connect.sid=')) ?? false;
      if (!hasSessionCookie) {
        throw Exception(
          'The server did not return an OpenID login session cookie. Please check the server and proxy settings.',
        );
      }

      final session = <String, dynamic>{
        'serverUrl': serverUrl,
        'state': sessionState,
        'codeVerifier': codeVerifier,
        'cookie': setCookie,
        'customHeaders': customHeaders,
        'timestamp': DateTime.now().toIso8601String(),
      };

      const storage = FlutterSecureStorage();
      await storage.write(key: 'oidc_session', value: jsonEncode(session));

      logger('OIDC flow initialized. Launching the login browser.', tag: 'OidcProvider');
      final launched = await launchUrl(Uri.parse(location), mode: LaunchMode.externalApplication);
      if (!launched) {
        throw Exception('Could not launch OpenID login page in browser.');
      }

      state = const AsyncValue.data(null);
    } catch (e, st) {
      final errorToSet = isAuthSecretsUnavailableError(e)
          ? Exception(authSecretsUnavailableMessage(operation: 'saved', keyringLocked: isKeyringLockedError(e)))
          : formatOidcError(e);
      logger('Failed to initiate OIDC flow: $errorToSet', tag: 'OidcProvider', level: InfoLevel.error);
      state = AsyncValue.error(errorToSet, st);
      throw errorToSet;
    }
  }

  Future<void> handleCallbackUri(Uri uri) async {
    if (uri.scheme != oidcCallbackScheme || uri.host != 'oauth') {
      return;
    }

    await _serializeOperation(() => _handleCallbackUri(uri));
  }

  Future<void> _handleCallbackUri(Uri uri) async {
    try {
      final queryParams = uri.queryParameters;
      final code = queryParams['code'];
      final stateValue = queryParams['state'];

      if (code == null || code.isEmpty || stateValue == null || stateValue.isEmpty) {
        throw Exception('Authorization callback URL is missing code or state parameters.');
      }

      const storage = FlutterSecureStorage();
      final sessionJson = await storage.read(key: 'oidc_session');
      if (sessionJson == null) {
        logger('Ignoring an OAuth callback without an active login session.', tag: 'OidcProvider');
        return;
      }

      final session = jsonDecode(sessionJson) as Map<String, dynamic>;
      final savedState = session['state'] as String;

      if (savedState != stateValue) {
        logger('Ignoring an OAuth callback for a different login session.', tag: 'OidcProvider');
        return;
      }

      final codeVerifier = session['codeVerifier'] as String;
      final serverUrl = session['serverUrl'] as String;
      final cookie = session['cookie'] as String?;
      final customHeaders = Map<String, String>.from(session['customHeaders'] as Map);
      final timestamp = DateTime.parse(session['timestamp'] as String);

      state = const AsyncValue.loading();
      await storage.delete(key: 'oidc_session');

      if (DateTime.now().difference(timestamp) > const Duration(minutes: 5)) {
        throw Exception('Authorization session timed out. Please try logging in again.');
      }

      final baseHeaders = buildRequestHeaders(serverHeaders: customHeaders);
      final headers = Map<String, dynamic>.from(baseHeaders);
      if (cookie != null && cookie.isNotEmpty) {
        headers['Cookie'] = cookie;
      }

      final dio = createNativeDio(
        usePlatformCookies: false,
        options: BaseOptions(
          baseUrl: serverUrl,
          connectTimeout: const Duration(milliseconds: 5000),
          receiveTimeout: const Duration(milliseconds: 15000),
          headers: headers,
        ),
      );

      logger('Requesting callback token exchange at: $serverUrl/auth/openid/callback', tag: 'OidcProvider');
      final Response<dynamic> response;
      try {
        response = await dio.get<dynamic>(
          '/auth/openid/callback',
          queryParameters: <String, dynamic>{'code': code, 'state': stateValue, 'code_verifier': codeVerifier},
        );
      } finally {
        dio.close();
      }

      final responseData = response.data;
      if (responseData == null || responseData is! Map<String, dynamic>) {
        throw Exception('Server OIDC callback response is empty or malformed.');
      }

      final loginData = Login.fromJson(responseData);
      final loggedInUser = loginData.user.copyWith(setting: loginData.serverSettings);
      final serverDefaultLibraryId = loginData.userDefaultLibraryId;

      final token = loggedInUser.preferredAuthToken;
      ABSApi? authenticatedApi;
      if (token != null && token.isNotEmpty) {
        authenticatedApi = ABSApi(
          dio: createNativeDio(
            options: BaseOptions(
              baseUrl: serverUrl,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
              headers: baseHeaders.isEmpty ? null : baseHeaders,
            ),
          ),
          basePathOverride: serverUrl,
        );
        authenticatedApi.setBearerAuth('BearerAuth', token);
      }

      final db = ref.read(appDatabaseProvider);
      await db.addOrUpdateStoredUser(
        loggedInUser.copyWith(
          server: Server.fromExternalAddress(
            externalAddress: serverUrl,
            headers: baseHeaders.isEmpty ? null : baseHeaders,
            activeConnection: ServerConnection.external,
          ),
        ),
      );

      final normalizedDefaultLibraryId = serverDefaultLibraryId.trim();
      if (normalizedDefaultLibraryId.isNotEmpty) {
        await db.setUserSetting(loggedInUser.id, 'selectedLibraryId', normalizedDefaultLibraryId);
      }

      if (authenticatedApi != null) {
        try {
          final librariesResponse = await authenticatedApi.getLibraryApi().getLibraries();
          final libraries = librariesResponse.data?.libraries;
          if (libraries != null && libraries.isNotEmpty) {
            final hasValidDefault =
                normalizedDefaultLibraryId.isNotEmpty &&
                libraries.any((library) => library.id == normalizedDefaultLibraryId);
            final selectedLibraryId = hasValidDefault ? normalizedDefaultLibraryId : libraries.first.id;
            if (selectedLibraryId.isNotEmpty) {
              await db.setUserSetting(loggedInUser.id, 'selectedLibraryId', selectedLibraryId);
            }
          }
        } catch (e, s) {
          logger(
            'OIDC callback failed pre-fetching library details: $e\n$s',
            tag: 'OidcProvider',
            level: InfoLevel.warning,
          );
        }
      }

      await db.setActiveUserId(loggedInUser.id);

      ref.invalidate(allStoredUsersProvider);
      ref.invalidate(currentUserProvider);
      invalidateUserScopedProviders(ref);

      await ref.read(currentUserProvider.future);
      ref.read(absApiProvider);
      await audioHandler.androidAutoAuthenticationChanged(authenticated: true);

      state = const AsyncValue.data(null);
    } catch (e, st) {
      final errorToSet = isAuthSecretsUnavailableError(e)
          ? Exception(
              authSecretsUnavailableMessage(operation: 'loaded or saved', keyringLocked: isKeyringLockedError(e)),
            )
          : formatOidcError(e);
      logger('OIDC Callback exchange failed: $errorToSet', tag: 'OidcProvider', level: InfoLevel.error);
      state = AsyncValue.error(errorToSet, st);
    }
  }

  void clearError() {
    state = const AsyncValue.data(null);
  }
}

Object formatOidcError(Object e) {
  if (e is DioException) {
    final statusCode = e.response?.statusCode;
    if (statusCode == 400) {
      final data = e.response?.data;
      final Object? message;
      if (data is Map) {
        message = data['message'] ?? data['error'];
      } else {
        message = data;
      }

      final serverMessage = message is String ? message.trim() : null;
      if (serverMessage == 'Invalid redirect_uri') {
        return Exception(
          'HTTP 400 Bad Request: Invalid redirect_uri. Please make sure "$oidcCallbackUri" is added under Allowed Mobile Redirect URIs in the Auth settings of ABS.',
        );
      }

      if (serverMessage != null &&
          serverMessage.isNotEmpty &&
          serverMessage.length <= 500 &&
          !serverMessage.startsWith('<')) {
        return Exception('HTTP 400 Bad Request: $serverMessage');
      }

      return Exception('HTTP 400 Bad Request: The server rejected the OpenID Connect request.');
    }
  }
  return e;
}

String _generateCodeVerifier() {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';
  final random = Random.secure();
  return List.generate(64, (_) => chars[random.nextInt(chars.length)]).join();
}

String _randomBase64Url(int bytes) {
  final random = Random.secure();
  final data = List<int>.generate(bytes, (_) => random.nextInt(256));
  return _toBase64UrlNoPadding(data);
}

String _toBase64UrlNoPadding(List<int> data) {
  return base64Url.encode(data).replaceAll('=', '');
}

String? _parseSetCookieHeaders(List<String>? setCookieHeaders) {
  if (setCookieHeaders == null || setCookieHeaders.isEmpty) {
    return null;
  }

  final cookieBoundary = RegExp(r",(?=\s*[!#$%&'*+\-.^_`|~0-9A-Za-z]+=)");
  final parsedCookies = <String, String>{};
  for (final header in setCookieHeaders) {
    final cookieHeaders = header.split(cookieBoundary);
    for (final cookieHeader in cookieHeaders) {
      final cookiePair = cookieHeader.split(';').first.trim();
      final separator = cookiePair.indexOf('=');
      if (separator <= 0) {
        continue;
      }

      final name = cookiePair.substring(0, separator);
      parsedCookies[name] = cookiePair;
    }
  }

  return parsedCookies.isEmpty ? null : parsedCookies.values.join('; ');
}
