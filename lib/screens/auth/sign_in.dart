import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/app/sign_out_confirmation_dialog.dart';
import 'package:yaabsa/components/common/backend_brand_icon.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/ui/components/menus/yaabsa_context_menu_button.dart';

import 'dart:async';
import 'dart:convert';

import 'package:yaabsa/util/auth/account_sign_in.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:backend_abs/api/me/request/login_request.dart';
import 'package:yaabsa/util/auth/magic_config.dart';
import 'package:backend_abs/api/me/status.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/auth_secret_store.dart';
import 'package:yaabsa/provider/core/user_scope_invalidation.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/core/oidc_provider.dart';
import 'package:yaabsa/provider/core/magic_config_provider.dart';
import 'package:yaabsa/provider/wear/wear_phone_channel.dart';
import 'package:yaabsa/screens/auth/widgets/glow_orb.dart';
import 'package:yaabsa/screens/auth/widgets/sign_in_advanced_options.dart';
import 'package:yaabsa/screens/auth/widgets/sign_in_auth_section.dart';
import 'package:yaabsa/screens/auth/widgets/sign_in_error_panel.dart';
import 'package:yaabsa/screens/auth/widgets/sign_in_header_editor_dialog.dart';
import 'package:yaabsa/screens/auth/widgets/sign_in_pairing_code_section.dart';
import 'package:yaabsa/screens/auth/widgets/magic_config_import_dialog.dart';
import 'package:yaabsa/screens/auth/widgets/sign_in_server_status.dart';
import 'package:yaabsa/util/globals.dart' show audioHandler;
import 'package:yaabsa/util/aaos_service.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/network/dio_factory.dart';
import 'package:yaabsa/util/network/request_headers.dart';
import 'package:yaabsa/util/router.dart' show clearOfflineDownloadsBypass, enterOfflineDownloadsBypass;
import 'package:yaabsa/util/l10n.dart';

class SignIn extends HookConsumerWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final serverAddressController = useTextEditingController();
    final usernameController = useTextEditingController();
    final passwordController = useTextEditingController();
    final apiKeyController = useTextEditingController();
    final pairingCodeController = useTextEditingController();
    final passwordFocusNode = useFocusNode(debugLabel: 'authentication-code-password');

    final isLoading = useState(false);
    final useApiKey = useState(false);
    final isStatusLoading = useState(false);
    final errorMessage = useState<String?>(null);
    final loginErrorDetails = useState<String?>(null);
    final status = useState<ServerStatus?>(null);
    final probeResult = useState<ServerProbeResult?>(null);
    final selectedBackendType = useState<String?>(null);
    final statusError = useState<String?>(null);
    final lastCheckedServer = useState<String?>(null);
    final serverFocusNode = useFocusNode(debugLabel: 'server-address');
    final statusCancelToken = useRef<CancelToken?>(null);
    final customHeaders = useState<Map<String, String>>(<String, String>{});
    final advancedOptionsExpanded = useState(false);
    final autoSignInAfterAuthenticationCode = useState(false);
    final importedMagicConfig = useState<MagicConfig?>(null);
    final processedMagicLink = useRef<String?>(null);
    final pendingMagicConfig = ref.watch(magicConfigImportProvider);
    final hasStoredUsers = ref
        .watch(allStoredUsersProvider)
        .maybeWhen(data: (users) => users.isNotEmpty, orElse: () => false);
    final signInQuery = GoRouterState.of(context).uri.queryParameters;
    final isWearPairing = signInQuery['wear'] == '1';
    final keyringLockedFromRoute = signInQuery['keyringLocked'] == '1';
    final isReauthenticate = signInQuery['reauthenticate'] == '1';
    final currentUserState = ref.watch(currentUserProvider);
    final activeUser = currentUserState.value;
    final authSession = ref.watch(activeUserAuthSessionProvider);
    final keyringError = currentUserState.error;
    final keyringUnavailable = keyringLockedFromRoute || isAuthSecretsUnavailableError(keyringError);
    final needsReauthentication = isReauthenticate || authSession == AuthSessionStatus.reauthenticationRequired;
    final reauthPrefilled = useRef(false);

    Future<void> handleReauthSignOut(User user) async {
      final confirmed = await showSignOutConfirmationDialog(context: context, user: user);
      if (!confirmed || !context.mounted) {
        return;
      }

      try {
        final hasRemainingUser = await removeAccountAndUpdateActiveUser(
          db: ref.read(appDatabaseProvider),
          ref: ref,
          user: user,
        );
        if (!context.mounted) {
          return;
        }

        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.settingsAccountRemoved(user.username))));
        reauthPrefilled.value = false;
        context.go(hasRemainingUser ? '/' : '/add-user');
      } catch (_) {
        if (!context.mounted) {
          return;
        }

        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.settingsAccountRemovalFailed(user.username))));
      }
    }

    final oidcState = ref.watch(oidcStateProvider);
    final oidcLoading = oidcState.isLoading;
    final oidcError = oidcState.maybeWhen(
      error: (error, _) => error is Exception ? error.toString().replaceFirst('Exception: ', '') : error.toString(),
      orElse: () => null,
    );

    void redirectHomeIfReady() {
      if (ref.read(activeUserAuthSessionProvider) != AuthSessionStatus.ready ||
          ref.read(currentUserProvider).value == null) {
        return;
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.go('/');
        }
      });
    }

    ref.listen<AsyncValue<String?>>(activeUserIdProvider, (previous, next) {
      if (next.value != null && !keyringUnavailable && !isLoading.value && !oidcLoading) {
        redirectHomeIfReady();
      }
    });

    ref.listen<AsyncValue<User?>>(currentUserProvider, (previous, next) {
      if (next.hasValue && next.value != null && !isLoading.value && !oidcLoading) {
        redirectHomeIfReady();
      }
    });

    ref.listen<AuthSessionStatus>(activeUserAuthSessionProvider, (previous, next) {
      if (previous != AuthSessionStatus.ready && next == AuthSessionStatus.ready && !isLoading.value && !oidcLoading) {
        redirectHomeIfReady();
      }
    });

    ref.listen<AsyncValue<void>>(oidcStateProvider, (previous, next) {
      if (previous?.isLoading == true && next.hasValue) {
        redirectHomeIfReady();
      }
    });

    ABSApi buildServerApi(String baseUrl) {
      final headers = buildRequestHeaders(serverHeaders: customHeaders.value);
      return ABSApi(
        dio: createNativeDio(
          options: BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(milliseconds: 5000),
            receiveTimeout: const Duration(milliseconds: 3000),
            headers: headers.isEmpty ? null : headers,
          ),
        ),
        basePathOverride: baseUrl,
      );
    }

    void setErrorMessage(String? message, {String? details}) {
      errorMessage.value = message;
      loginErrorDetails.value = details;
    }

    Future<void> showHeaderEditor({String? originalHeaderName}) async {
      final result = await showSignInHeaderEditorDialog(
        context: context,
        existingHeaders: customHeaders.value,
        originalHeaderName: originalHeaderName,
      );

      if (result == null) {
        return;
      }

      final nextHeaders = Map<String, String>.from(customHeaders.value);
      if (originalHeaderName != null && originalHeaderName != result.name) {
        nextHeaders.remove(originalHeaderName);
      }
      nextHeaders[result.name] = result.value;
      customHeaders.value = nextHeaders;

      status.value = null;
      probeResult.value = null;
      statusError.value = null;
      lastCheckedServer.value = null;
    }

    void removeHeader(String headerName) {
      final nextHeaders = Map<String, String>.from(customHeaders.value);
      nextHeaders.remove(headerName);
      customHeaders.value = nextHeaders;
      status.value = null;
      probeResult.value = null;
      statusError.value = null;
      lastCheckedServer.value = null;
    }

    Future<ServerStatus?> fetchStatus({required bool showErrors}) async {
      if (showErrors) {
        setErrorMessage(null);
      }

      final normalizedServer = normalizeServerAddress(serverAddressController.text.trim());
      if (normalizedServer == null) {
        if (showErrors) {
          statusError.value = 'Please enter a valid server address.';
        }
        status.value = null;
        probeResult.value = null;
        lastCheckedServer.value = null;
        return null;
      }

      statusCancelToken.value?.cancel('Superseded by a newer address check');
      final cancelToken = CancelToken();
      statusCancelToken.value = cancelToken;

      isStatusLoading.value = true;
      statusError.value = null;

      try {
        final expectedType = selectedBackendType.value == null ? null : BackendTypeId(selectedBackendType.value!);
        final headers = buildRequestHeaders(serverHeaders: customHeaders.value);
        final registry = ref.read(backendRegistryProvider);

        final probed = await registry.probeServer(
          baseUrl: normalizedServer,
          expectedType: expectedType,
          headers: headers.isEmpty ? null : headers,
        );

        if (!identical(statusCancelToken.value, cancelToken)) {
          return null;
        }

        if (probed != null) {
          if (probed.capabilities.auth.supportsMagicConfig) {
            final absStatus = ServerStatus.fromJson(Map<String, dynamic>.from(probed.extras));
            probeResult.value = probed;
            status.value = absStatus;
            lastCheckedServer.value = normalizedServer;
            statusError.value = null;
            return absStatus;
          }

          probeResult.value = probed;
          status.value = null;
          lastCheckedServer.value = normalizedServer;
          statusError.value = null;
          return null;
        }

        if (expectedType != null &&
            ref
                    .read(backendRegistryProvider)
                    .descriptorFor(expectedType)
                    ?.defaultCapabilities
                    .auth
                    .supportsMagicConfig !=
                true) {
          probeResult.value = null;
          status.value = null;
          lastCheckedServer.value = null;
          if (showErrors) {
            statusError.value = 'Could not verify a compatible server at this address.';
          }
          return null;
        }

        final response = await buildServerApi(normalizedServer).getMeApi().getStatus(cancelToken: cancelToken);
        final fetchedStatus = response.data;

        if (fetchedStatus == null) {
          if (showErrors) {
            statusError.value = 'Server status request returned no data.';
          }
          return null;
        }

        final isAudiobookshelf = fetchedStatus.app.toLowerCase() == 'audiobookshelf';
        if (!isAudiobookshelf) {
          if (showErrors) {
            statusError.value = 'Server is reachable, but it is not an Audiobookshelf server.';
          }
          status.value = null;
          probeResult.value = null;
          lastCheckedServer.value = null;
          return null;
        }

        status.value = fetchedStatus;
        probeResult.value = ServerProbeResult(
          backendType: BackendTypeId.abs.value,
          displayName: 'Audiobookshelf',
          baseUrl: normalizedServer,
          serverVersion: fetchedStatus.serverVersion,
          serverName: 'Audiobookshelf',
          isInitialized: fetchedStatus.isInit,
          capabilities: registry.descriptorFor(BackendTypeId.abs)!.defaultCapabilities,
          extras: fetchedStatus.toJson(),
        );
        lastCheckedServer.value = normalizedServer;
        statusError.value = null;
        return fetchedStatus;
      } on DioException catch (e) {
        if (!CancelToken.isCancel(e)) {
          if (showErrors) {
            statusError.value = _parseDioErrorMessage(e, fallback: 'Failed to fetch server status.');
          }
        }
      } catch (e) {
        if (showErrors) {
          statusError.value = 'Failed to fetch server status: $e';
        }
      } finally {
        if (identical(statusCancelToken.value, cancelToken)) {
          isStatusLoading.value = false;
          statusCancelToken.value = null;
        }
      }

      return null;
    }

    Future<ServerStatus?> ensureStatusForServer(String normalizedServer, {required bool showErrors}) async {
      if ((status.value != null || probeResult.value != null) && lastCheckedServer.value == normalizedServer) {
        return status.value;
      }
      return fetchStatus(showErrors: showErrors);
    }

    Future<void> importMagicConfig(String input) async {
      if (processedMagicLink.value == input) {
        return;
      }
      processedMagicLink.value = input;
      setErrorMessage(null);

      try {
        final serverUrl = await MagicConfigCodec.serverUrlFromInput(input);
        _setControllerTextKeepingCursor(serverAddressController, serverUrl);
        status.value = null;
        lastCheckedServer.value = null;

        late final MagicConfig config;
        try {
          config = await MagicConfigCodec.decode(input: input);
        } on MagicConfigServerKeyRequiredException {
          final importedStatus = await fetchStatus(showErrors: true);
          if (importedStatus == null) {
            throw FormatException(statusError.value ?? 'The Authentication Code server could not be reached.');
          }

          final customMessage = importedStatus.authFormData?.authLoginCustomMessage;
          final marker =
              MagicConfigKeyMarker.extract(customMessage) ??
              MagicConfigKeyMarker.fromSerializedName(MagicConfigKeyMarker.extractFromSanitizedHtml(customMessage));
          if (marker == null) {
            throw const FormatException('The server key for this Authentication Code is unavailable.');
          }
          config = await MagicConfigCodec.decode(input: input, marker: marker);
        }
        customHeaders.value = Map<String, String>.from(config.headers);
        importedMagicConfig.value = config;
        autoSignInAfterAuthenticationCode.value = config.isPasswordBearing;
        useApiKey.value = false;
        passwordController.clear();
        _setControllerTextKeepingCursor(serverAddressController, config.serverUrl);
        _setControllerTextKeepingCursor(usernameController, config.username);
        advancedOptionsExpanded.value = config.isPasswordBearing;
        errorMessage.value = null;
        loginErrorDetails.value = null;
        ref.read(magicConfigImportProvider.notifier).clear();
        if (!config.isPasswordBearing) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) {
              passwordFocusNode.requestFocus();
            }
          });
        }
      } catch (error, stackTrace) {
        processedMagicLink.value = null;
        ref.read(magicConfigImportProvider.notifier).clear();
        final message = error is FormatException ? error.message : error.toString();
        setErrorMessage(
          'Could not import Authentication Code: $message',
          details: _buildLoginErrorDetails(error: error, stackTrace: stackTrace),
        );
      }
    }

    Future<void> promptMagicConfigImport() async {
      final value = await showMagicConfigImportDialog(context);
      if (value != null && value.isNotEmpty) {
        ref.read(magicConfigImportProvider.notifier).receive(value);
      }
    }

    void clearImportedMagicConfig() {
      importedMagicConfig.value = null;
      autoSignInAfterAuthenticationCode.value = false;
      processedMagicLink.value = null;
      ref.read(magicConfigImportProvider.notifier).clear();
    }

    Future<void> pairWatch({
      required BackendTypeId backendType,
      required String serverUrl,
      required String? accessToken,
      required String? refreshToken,
      required Map<String, String> headers,
    }) async {
      if (accessToken == null || accessToken.isEmpty) {
        setErrorMessage(currentAppLocalizations().errorWatchTokenMissing);
        return;
      }

      final sent = await sendWearCredentialsToWatch(
        backendType: backendType,
        isApiKey: useApiKey.value,
        serverUrl: serverUrl,
        accessToken: accessToken,
        refreshToken: refreshToken,
        headers: headers,
      );

      if (!context.mounted) {
        return;
      }
      if (!sent) {
        setErrorMessage(currentAppLocalizations().errorWatchCredentialSendFailed);
        return;
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.authWatchConnected), behavior: SnackBarBehavior.floating));
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/');
      }
    }

    Future<void> validateAndSignIn() async {
      setErrorMessage(null);

      final normalizedServer = normalizeServerAddress(serverAddressController.text.trim());
      if (normalizedServer == null) {
        setErrorMessage(currentAppLocalizations().validationServerAddressRequired);
        return;
      }
      _setControllerTextKeepingCursor(serverAddressController, normalizedServer);

      final currentStatus = await ensureStatusForServer(normalizedServer, showErrors: true);
      final currentProbe = probeResult.value;
      if (currentProbe != null && !currentProbe.isVersionSupported) {
        return;
      }
      if (currentProbe != null && !currentProbe.capabilities.auth.supportsMagicConfig) {
        isLoading.value = true;
        var authenticationSucceeded = false;
        try {
          final headers = buildRequestHeaders(serverHeaders: customHeaders.value);
          final registry = ref.read(backendRegistryProvider);
          final dio = createNativeDio(
            options: BaseOptions(
              baseUrl: normalizedServer,
              connectTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 15),
              headers: headers.isEmpty ? null : headers,
            ),
          );
          final backend = registry.createUnauthenticatedBackend(
            backendType: currentProbe.backendTypeId,
            baseUrl: normalizedServer,
            dio: dio,
            capabilities: currentProbe.capabilities,
            customHeaders: headers,
            authToken: useApiKey.value ? apiKeyController.text.trim() : null,
          );

          try {
            final credentials = useApiKey.value
                ? ApiKeyCredentials(apiKey: apiKeyController.text.trim())
                : PasswordCredentials(username: usernameController.text.trim(), password: passwordController.text);
            final authResult = await signInToBackend(backend: backend, credentials: credentials);
            if (isWearPairing) {
              final tokens = authResult.tokens;
              await pairWatch(
                backendType: currentProbe.backendTypeId,
                serverUrl: normalizedServer,
                accessToken: authResult.primaryBearerToken,
                refreshToken: tokens is SessionTokenBundle ? tokens.refreshToken : null,
                headers: headers,
              );
              return;
            }

            final db = ref.read(appDatabaseProvider);
            await storeSignedInBackendAccount(
              db: db,
              authResult: authResult,
              serverUrl: normalizedServer,
              headers: headers,
              backend: backend,
            );
            ref.invalidate(allStoredUsersProvider);
            ref.invalidate(currentUserProvider);
            invalidateUserScopedProviders(ref);
            authenticationSucceeded = true;
          } finally {
            await backend.dispose();
          }
        } catch (e, s) {
          setErrorMessage(
            'Login failed: $e',
            details: _buildLoginErrorDetails(error: e, stackTrace: s),
          );
        } finally {
          isLoading.value = false;
        }

        if (authenticationSucceeded && context.mounted) {
          clearOfflineDownloadsBypass();
          context.go('/');
        }
        return;
      }

      if (currentStatus == null) {
        setErrorMessage(statusError.value ?? 'Unable to verify server status.');
        return;
      }

      final allowsLocal = currentStatus.authMethods.contains('local');
      if (!useApiKey.value && !allowsLocal) {
        setErrorMessage(currentAppLocalizations().errorLocalLoginDisabled);
        return;
      }

      isLoading.value = true;
      var authenticationSucceeded = false;
      final magicConfig = importedMagicConfig.value;
      final magicConfigMatches =
          magicConfig != null &&
          magicConfig.serverUrl == normalizedServer &&
          magicConfig.username == usernameController.text.trim();

      try {
        late User loggedInUser;
        ABSApi? authenticatedApi;
        String? serverDefaultLibraryId;
        String? loginPassword;

        if (useApiKey.value) {
          final apiKey = apiKeyController.text.trim();
          if (apiKey.isEmpty) {
            setErrorMessage(currentAppLocalizations().validationApiKeyRequired);
            return;
          }

          logger('Attempting API key auth against server: $normalizedServer', tag: 'SignIn');

          final api = buildServerApi(normalizedServer);
          api.setBearerAuth('BearerAuth', apiKey);
          final userResponse = await api.getMeApi().getUser();
          final userData = userResponse.data;
          if (userData == null) {
            setErrorMessage(currentAppLocalizations().errorApiKeyInvalidResponse);
            return;
          }

          loggedInUser = userData.copyWith(apiKey: apiKey);
          authenticatedApi = api;
        } else {
          final username = usernameController.text.trim();
          final importedPassword = magicConfig != null && magicConfigMatches && magicConfig.isPasswordBearing
              ? magicConfig.password
              : null;
          final password = importedPassword ?? passwordController.text;

          if (username.isEmpty || password.isEmpty) {
            setErrorMessage(currentAppLocalizations().errorCredentialsRequired);
            return;
          }
          loginPassword = password;

          logger('Attempting login to server: $normalizedServer with username: $username', tag: 'SignIn');

          final api = buildServerApi(normalizedServer);

          final loginData = await signInWithPassword(api: api, username: username, password: password);

          loggedInUser = loginData.user.copyWith(setting: loginData.serverSettings);
          serverDefaultLibraryId = loginData.userDefaultLibraryId;

          final token = loggedInUser.preferredAuthToken;
          if (token != null && token.isNotEmpty) {
            api.setBearerAuth('BearerAuth', token);
            authenticatedApi = api;
          }
        }

        if (magicConfig != null && magicConfigMatches && magicConfig.isPasswordBearing) {
          final initialPassword = loginPassword;
          if (initialPassword == null || initialPassword.isEmpty) {
            setErrorMessage(currentAppLocalizations().errorInitialPasswordUnavailable);
            return;
          }

          final isGuest = loggedInUser.type.trim().toLowerCase() == 'guest';
          if (isGuest) {
            if (!context.mounted) {
              return;
            }
            final continueWithGuestPassword = await showDialog<bool>(
              context: context,
              barrierDismissible: false,
              builder: (context) => AlertDialog(
                title: Text(context.l10n.authGuestPasswordCannotChange),
                content: Text(context.l10n.authGuestPasswordWarning),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context, false), child: Text(context.l10n.actionCancel)),
                  FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(context.l10n.actionContinue)),
                ],
              ),
            );
            if (continueWithGuestPassword != true) {
              clearImportedMagicConfig();
              setErrorMessage(currentAppLocalizations().errorGuestPasswordNotRotated);
              return;
            }
          } else {
            if (!context.mounted) {
              return;
            }
            final newPassword = await showMagicPasswordChangeDialog(context);
            if (newPassword == null || newPassword.isEmpty) {
              clearImportedMagicConfig();
              setErrorMessage(currentAppLocalizations().errorPasswordChangeRequired);
              return;
            }

            final api = authenticatedApi;
            if (api == null) {
              throw const FormatException('The server did not return a token needed to change the initial password.');
            }

            final passwordResponse = await api.getMeApi().updatePassword(
              password: initialPassword,
              newPassword: newPassword,
              refreshToken: loggedInUser.refreshToken,
            );
            final responseData = passwordResponse.data;
            final responseUser = responseData is Map ? responseData['user'] : null;
            final responseAccessToken = responseUser is Map ? responseUser['accessToken'] as String? : null;
            final responseRefreshToken = responseUser is Map ? responseUser['refreshToken'] as String? : null;

            if (responseAccessToken != null && responseAccessToken.isNotEmpty) {
              loggedInUser = loggedInUser.copyWith(
                accessToken: responseAccessToken,
                refreshToken: responseRefreshToken ?? loggedInUser.refreshToken,
              );
              api.setBearerAuth('BearerAuth', responseAccessToken);
            } else {
              final reloginApi = buildServerApi(normalizedServer);
              final reloginResponse = await reloginApi.getMeApi().login(
                loginRequest: LoginRequest(username: loggedInUser.username, password: newPassword),
                returnTokens: true,
              );
              final reloginData = reloginResponse.data;
              if (reloginData == null) {
                throw const FormatException('Password changed, but the follow-up login returned no account data.');
              }
              loggedInUser = reloginData.user.copyWith(setting: reloginData.serverSettings);
              serverDefaultLibraryId = reloginData.userDefaultLibraryId;
              final reloginToken = loggedInUser.preferredAuthToken;
              if (reloginToken != null && reloginToken.isNotEmpty) {
                reloginApi.setBearerAuth('BearerAuth', reloginToken);
                authenticatedApi = reloginApi;
              }
            }
          }
        }

        if (isWearPairing) {
          await pairWatch(
            backendType: BackendTypeId.abs,
            serverUrl: normalizedServer,
            accessToken: useApiKey.value ? loggedInUser.apiKey : (loggedInUser.accessToken ?? loggedInUser.token),
            refreshToken: useApiKey.value ? null : loggedInUser.refreshToken,
            headers: buildRequestHeaders(serverHeaders: customHeaders.value),
          );
          return;
        }

        final headers = buildRequestHeaders(serverHeaders: customHeaders.value);
        final db = ref.read(appDatabaseProvider);
        await storeSignedInAccount(
          db: db,
          user: loggedInUser,
          serverUrl: normalizedServer,
          headers: headers,
          api: authenticatedApi,
          serverDefaultLibraryId: serverDefaultLibraryId,
        );
        if (magicConfig != null) {
          clearImportedMagicConfig();
        }

        ref.invalidate(allStoredUsersProvider);
        ref.invalidate(currentUserProvider);
        invalidateUserScopedProviders(ref);

        await ref.read(currentUserProvider.future);
        ref.read(absApiProvider);

        try {
          await db
              .watchGlobalSetting('activeUserId')
              .map((setting) => setting?.value)
              .firstWhere((activeUserId) => activeUserId == loggedInUser.id)
              .timeout(const Duration(seconds: 2));
        } on TimeoutException {
          logger(
            'Timed out waiting for activeUserId to publish ${loggedInUser.id} after sign in.',
            tag: 'SignIn',
            level: InfoLevel.debug,
          );
        }

        await audioHandler.androidAutoAuthenticationChanged(authenticated: true);
        authenticationSucceeded = true;
      } on DioException catch (e) {
        final needsPasswordFallback = magicConfig != null && magicConfigMatches && magicConfig.isPasswordBearing;
        clearImportedMagicConfig();
        setErrorMessage(
          needsPasswordFallback
              ? 'Authentication Code login failed. Enter the account password and try again.'
              : _parseDioErrorMessage(e, fallback: 'Login failed.'),
          details: null,
        );
      } catch (e, s) {
        final needsPasswordFallback = magicConfig != null && magicConfigMatches && magicConfig.isPasswordBearing;
        clearImportedMagicConfig();
        final storageError = isAuthSecretsUnavailableError(e)
            ? authSecretsUnavailableMessage(operation: 'saved', keyringLocked: isKeyringLockedError(e))
            : null;
        setErrorMessage(
          storageError != null
              ? 'Login could not be completed. $storageError'
              : needsPasswordFallback
              ? 'Authentication Code login failed. Enter the account password and try again.'
              : 'Login failed: $e',
          details: storageError == null ? _buildLoginErrorDetails(error: e, stackTrace: s) : null,
        );
      } finally {
        isLoading.value = false;
      }

      if (authenticationSucceeded && context.mounted) {
        clearOfflineDownloadsBypass();
        context.go('/');
      }
    }

    Future<BackendTypeId?> resolveBackendTypeForAction(
      String normalizedServer, {
      required bool Function(BackendCapabilities capabilities) matchesCapability,
    }) async {
      await ensureStatusForServer(normalizedServer, showErrors: false);

      final activeProbe = probeResult.value;
      if (activeProbe != null && matchesCapability(activeProbe.capabilities)) {
        return activeProbe.backendTypeId;
      }

      final registry = ref.read(backendRegistryProvider);
      if (selectedBackendType.value != null) {
        final selectedType = BackendTypeId(selectedBackendType.value!);
        final descriptor = registry.descriptorFor(selectedType);
        if (descriptor != null && matchesCapability(descriptor.defaultCapabilities)) {
          return selectedType;
        }
      }

      for (final descriptor in registry.descriptors) {
        if (matchesCapability(descriptor.defaultCapabilities)) {
          return descriptor.typeId;
        }
      }

      return null;
    }

    Future<void> startDemoSession() async {
      setErrorMessage(null);

      final normalizedServer = normalizeServerAddress(serverAddressController.text.trim());
      if (normalizedServer == null) {
        setErrorMessage(currentAppLocalizations().validationServerAddressRequired);
        return;
      }

      isLoading.value = true;
      var authenticationSucceeded = false;

      try {
        final backendType = await resolveBackendTypeForAction(
          normalizedServer,
          matchesCapability: (capabilities) => capabilities.auth.supportsDemoSession,
        );
        if (backendType == null) {
          throw const BackendUnsupportedException('Demo sign-in is not supported by this server');
        }

        final headers = buildRequestHeaders(serverHeaders: customHeaders.value);
        final registry = ref.read(backendRegistryProvider);
        final dio = createNativeDio(
          options: BaseOptions(
            baseUrl: normalizedServer,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 15),
            headers: headers.isEmpty ? null : headers,
          ),
        );
        final backend = registry.createUnauthenticatedBackend(
          backendType: backendType,
          baseUrl: normalizedServer,
          dio: dio,
          capabilities: probeResult.value?.capabilities,
          customHeaders: headers,
        );

        try {
          final pairing = backend.devicePairing;
          if (pairing == null) {
            throw const BackendUnsupportedException('Demo sign-in is not supported by this backend');
          }

          final authResult = await pairing.createDemoSession();
          final token = authResult.primaryBearerToken;
          if (token != null && token.isNotEmpty) {
            backend.updateAuthToken(token);
          }

          final db = ref.read(appDatabaseProvider);
          await storeSignedInBackendAccount(
            db: db,
            authResult: authResult,
            serverUrl: normalizedServer,
            headers: headers,
            backend: backend,
          );
          ref.invalidate(allStoredUsersProvider);
          ref.invalidate(currentUserProvider);
          invalidateUserScopedProviders(ref);
          authenticationSucceeded = true;
        } finally {
          await backend.dispose();
        }
      } catch (e, s) {
        setErrorMessage(
          'Demo sign-in failed: $e',
          details: _buildLoginErrorDetails(error: e, stackTrace: s),
        );
      } finally {
        isLoading.value = false;
      }

      if (authenticationSucceeded && context.mounted) {
        clearOfflineDownloadsBypass();
        context.go('/');
      }
    }

    Future<void> startPairingCodeSignIn() async {
      setErrorMessage(null);

      final normalizedServer = normalizeServerAddress(serverAddressController.text.trim());
      if (normalizedServer == null) {
        setErrorMessage(currentAppLocalizations().validationServerAddressRequired);
        return;
      }

      final code = pairingCodeController.text.trim();
      if (code.isEmpty) {
        setErrorMessage(currentAppLocalizations().authPairingCodeLabel);
        return;
      }

      isLoading.value = true;
      var authenticationSucceeded = false;

      try {
        final backendType = await resolveBackendTypeForAction(
          normalizedServer,
          matchesCapability: (capabilities) => capabilities.auth.supportsMethod(BackendAuthMethod.qrPairing),
        );
        if (backendType == null) {
          throw const BackendUnsupportedException('Pairing code sign-in is not supported by this server');
        }

        final headers = buildRequestHeaders(serverHeaders: customHeaders.value);
        final registry = ref.read(backendRegistryProvider);
        final dio = createNativeDio(
          options: BaseOptions(
            baseUrl: normalizedServer,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 15),
            headers: headers.isEmpty ? null : headers,
          ),
        );
        final backend = registry.createUnauthenticatedBackend(
          backendType: backendType,
          baseUrl: normalizedServer,
          dio: dio,
          capabilities: probeResult.value?.capabilities,
          customHeaders: headers,
        );

        try {
          final authResult = await signInWithPairingCode(backend: backend, code: code);
          final db = ref.read(appDatabaseProvider);
          await storeSignedInBackendAccount(
            db: db,
            authResult: authResult,
            serverUrl: normalizedServer,
            headers: headers,
            backend: backend,
          );
          ref.invalidate(allStoredUsersProvider);
          ref.invalidate(currentUserProvider);
          invalidateUserScopedProviders(ref);
          authenticationSucceeded = true;
        } finally {
          await backend.dispose();
        }
      } catch (e, s) {
        setErrorMessage(
          currentAppLocalizations().authPairingFailed(e.toString()),
          details: _buildLoginErrorDetails(error: e, stackTrace: s),
        );
      } finally {
        isLoading.value = false;
      }

      if (authenticationSucceeded && context.mounted) {
        clearOfflineDownloadsBypass();
        context.go('/');
      }
    }

    Future<void> startPairingWithQrPayload(String rawPayload) async {
      setErrorMessage(null);
      final trimmed = rawPayload.trim();
      if (trimmed.isEmpty) {
        return;
      }

      final parsed = _parsePairingQrPayload(trimmed);
      final qrServerUrl = parsed.serverUrl;
      final qrPairingToken = parsed.pairingToken;
      final qrCode = parsed.code;

      if (qrServerUrl != null && qrServerUrl.isNotEmpty) {
        _setControllerTextKeepingCursor(serverAddressController, qrServerUrl);
        status.value = null;
        probeResult.value = null;
        statusError.value = null;
        lastCheckedServer.value = null;
        selectedBackendType.value = null;
      }

      if (qrCode != null && qrCode.isNotEmpty) {
        _setControllerTextKeepingCursor(pairingCodeController, qrCode);
        await startPairingCodeSignIn();
        return;
      }

      if (qrPairingToken == null || qrPairingToken.isEmpty) {
        _setControllerTextKeepingCursor(pairingCodeController, trimmed);
        await startPairingCodeSignIn();
        return;
      }

      final normalizedServer = normalizeServerAddress(serverAddressController.text.trim());
      if (normalizedServer == null) {
        setErrorMessage(currentAppLocalizations().validationServerAddressRequired);
        return;
      }

      isLoading.value = true;
      var authenticationSucceeded = false;

      try {
        final backendType = await resolveBackendTypeForAction(
          normalizedServer,
          matchesCapability: (capabilities) => capabilities.auth.supportsMethod(BackendAuthMethod.qrPairing),
        );
        if (backendType == null) {
          throw const BackendUnsupportedException('QR pairing is not supported by this server');
        }

        final headers = buildRequestHeaders(serverHeaders: customHeaders.value);
        final registry = ref.read(backendRegistryProvider);
        final dio = createNativeDio(
          options: BaseOptions(
            baseUrl: normalizedServer,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 15),
            headers: headers.isEmpty ? null : headers,
          ),
        );
        final backend = registry.createUnauthenticatedBackend(
          backendType: backendType,
          baseUrl: normalizedServer,
          dio: dio,
          capabilities: probeResult.value?.capabilities,
          customHeaders: headers,
        );

        try {
          final pairing = backend.devicePairing;
          if (pairing == null) {
            throw const BackendUnsupportedException('QR pairing is not supported by this backend');
          }

          final authResult = await pairing.exchangePairingToken(pairingToken: qrPairingToken);
          final token = authResult.primaryBearerToken;
          if (token != null && token.isNotEmpty) {
            backend.updateAuthToken(token);
          }

          final db = ref.read(appDatabaseProvider);
          await storeSignedInBackendAccount(
            db: db,
            authResult: authResult,
            serverUrl: normalizedServer,
            headers: headers,
            backend: backend,
          );
          ref.invalidate(allStoredUsersProvider);
          ref.invalidate(currentUserProvider);
          invalidateUserScopedProviders(ref);
          authenticationSucceeded = true;
        } finally {
          await backend.dispose();
        }
      } catch (e, s) {
        setErrorMessage(
          currentAppLocalizations().authPairingFailed(e.toString()),
          details: _buildLoginErrorDetails(error: e, stackTrace: s),
        );
      } finally {
        isLoading.value = false;
      }

      if (authenticationSucceeded && context.mounted) {
        clearOfflineDownloadsBypass();
        context.go('/');
      }
    }

    Future<void> startOpenIdConnect() async {
      setErrorMessage(null);
      ref.read(oidcStateProvider.notifier).clearError();

      final normalizedServer = normalizeServerAddress(serverAddressController.text.trim());
      if (normalizedServer == null) {
        setErrorMessage(currentAppLocalizations().validationServerAddressRequired);
        return;
      }
      _setControllerTextKeepingCursor(serverAddressController, normalizedServer);

      final currentStatus = await ensureStatusForServer(normalizedServer, showErrors: true);
      if (currentStatus == null) {
        setErrorMessage(statusError.value ?? 'Unable to verify server status');
        return;
      }

      final allowsOpenId = currentStatus.authMethods.contains('openid');
      if (!allowsOpenId) {
        setErrorMessage(currentAppLocalizations().errorOpenIdDisabled);
        return;
      }

      try {
        await ref
            .read(oidcStateProvider.notifier)
            .initiateOidc(serverUrl: normalizedServer, customHeaders: customHeaders.value);
        if (!context.mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.authOpenIdRedirect), behavior: SnackBarBehavior.floating));
      } catch (e) {
        final formatted = formatOidcError(e);
        if (formatted is Exception) {
          final msg = formatted.toString().replaceFirst('Exception: ', '');
          setErrorMessage(msg);
        } else {
          setErrorMessage(currentAppLocalizations().errorOpenIdStartFailed(formatted.toString()));
        }
      }
    }

    useEffect(() {
      if (!autoSignInAfterAuthenticationCode.value || importedMagicConfig.value == null) {
        return null;
      }

      autoSignInAfterAuthenticationCode.value = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          unawaited(validateAndSignIn());
        }
      });
      return null;
    }, [autoSignInAfterAuthenticationCode.value]);

    void invalidateServerCheck() {
      statusCancelToken.value?.cancel('Server address or type changed');
      statusCancelToken.value = null;
      isStatusLoading.value = false;
      status.value = null;
      probeResult.value = null;
      statusError.value = null;
      lastCheckedServer.value = null;
    }

    void checkServerAfterEditing() {
      if (serverFocusNode.hasFocus || importedMagicConfig.value != null || isStatusLoading.value || isLoading.value) {
        return;
      }

      final address = serverAddressController.text.trim();
      final normalized = normalizeServerAddress(address);
      if (address.length < 5 || normalized == null) {
        return;
      }

      unawaited(ensureStatusForServer(normalized, showErrors: false));
    }

    useEffect(() {
      serverFocusNode.addListener(checkServerAfterEditing);
      return () {
        serverFocusNode.removeListener(checkServerAfterEditing);
        statusCancelToken.value?.cancel('Sign-in view disposed');
        statusCancelToken.value = null;
      };
    }, [serverFocusNode]);

    useEffect(() {
      if (!needsReauthentication || reauthPrefilled.value) {
        return null;
      }

      var disposed = false;
      Future<void>(() async {
        final db = ref.read(appDatabaseProvider);
        final activeId = (await db.getGlobalSetting('activeUserId'))?.value;
        if (disposed || activeId == null || activeId.trim().isEmpty) {
          return;
        }

        final metadata = await db.getStoredUserMetadata(activeId);
        if (disposed || metadata == null || !context.mounted) {
          return;
        }

        reauthPrefilled.value = true;
        final serverUrl = metadata.server?.externalUrl;
        if (serverUrl != null && serverUrl.isNotEmpty && serverAddressController.text.isEmpty) {
          _setControllerTextKeepingCursor(serverAddressController, serverUrl);
        }
        if (metadata.username.isNotEmpty && usernameController.text.isEmpty) {
          _setControllerTextKeepingCursor(usernameController, metadata.username);
        }
        final savedHeaders = metadata.server?.headers;
        if (savedHeaders != null && savedHeaders.isNotEmpty && customHeaders.value.isEmpty) {
          customHeaders.value = Map<String, String>.from(savedHeaders);
        }
      });

      return () {
        disposed = true;
      };
    }, [needsReauthentication]);

    useEffect(() {
      if (isWearPairing) {
        final prefillServer = signInQuery['serverUrl'];
        final prefillUsername = signInQuery['username'];
        if (prefillServer != null && prefillServer.isNotEmpty && serverAddressController.text.isEmpty) {
          serverAddressController.text = prefillServer;
        }
        if (prefillUsername != null && prefillUsername.isNotEmpty && usernameController.text.isEmpty) {
          usernameController.text = prefillUsername;
        }
      }
      return null;
    }, const []);

    useEffect(() {
      if (pendingMagicConfig != null) {
        unawaited(importMagicConfig(pendingMagicConfig));
      }
      return null;
    }, [pendingMagicConfig]);

    final registry = ref.watch(backendRegistryProvider);
    final activeStatus = status.value;
    final activeProbe = probeResult.value;
    final isServerVersionSupported = activeProbe?.isVersionSupported ?? true;
    final selectedDescriptor = selectedBackendType.value == null
        ? null
        : registry.descriptorFor(BackendTypeId(selectedBackendType.value!));
    final probedDescriptor = activeProbe == null ? null : registry.descriptorFor(activeProbe.backendTypeId);
    final effectiveDescriptor = selectedDescriptor ?? probedDescriptor;
    final activeBackendName = effectiveDescriptor?.displayName ?? activeProbe?.displayName;
    final effectiveAuthCaps = activeProbe?.capabilities.auth ?? selectedDescriptor?.defaultCapabilities.auth;
    final importedCodeNeedsPassword = importedMagicConfig.value?.isPasswordBearing == false;
    final isAutomotive = AaosService.instance.currentState.isAutomotiveDevice;
    final isForcedAaosAuth = signInQuery['authRequired'] == '1' && isAutomotive;

    Future<void> closeAutomotiveSignIn() async {
      final launched = await AaosService.instance.launchMediaCenter(finishActivity: true);
      if (!launched) {
        await SystemNavigator.pop();
      }
    }

    final anySupportsApiKey = registry.descriptors.any(
      (descriptor) => descriptor.defaultCapabilities.auth.supportsMethod(BackendAuthMethod.apiKey),
    );
    final anySupportsMagicConfig = registry.descriptors.any(
      (descriptor) => descriptor.defaultCapabilities.auth.supportsMagicConfig,
    );
    final allowsLocal = effectiveAuthCaps != null ? effectiveAuthCaps.supportsMethod(BackendAuthMethod.password) : true;
    final allowsOpenId = (effectiveAuthCaps?.supportsMethod(BackendAuthMethod.oidc) ?? false) && !isWearPairing;
    final allowsApiKey = effectiveAuthCaps != null
        ? effectiveAuthCaps.supportsMethod(BackendAuthMethod.apiKey)
        : anySupportsApiKey;
    final allowsPairingCode =
        (effectiveAuthCaps?.supportsMethod(BackendAuthMethod.qrPairing) ?? false) && !isWearPairing;
    final allowsMagicConfig = (effectiveAuthCaps?.supportsMagicConfig ?? anySupportsMagicConfig) && !isWearPairing;
    final allowsDemoSession = !isWearPairing && (effectiveAuthCaps?.supportsDemoSession == true);
    final customMessage = activeStatus?.authFormData?.authLoginCustomMessage;
    final openIdButtonText = activeStatus?.authFormData?.authOpenIDButtonText ?? 'Continue with OpenID Connect';
    final keyringErrorMessage = keyringUnavailable
        ? authSecretsUnavailableMessage(
            operation: 'loaded',
            keyringLocked: keyringLockedFromRoute || (keyringError != null && isKeyringLockedError(keyringError)),
          )
        : null;
    final displayedErrorMessage = keyringErrorMessage ?? errorMessage.value ?? oidcError;
    // Rebuild on every edit so the warning follows the typed address.
    final serverAddressText = useValueListenable(serverAddressController).text;
    final headersSentOverHttp =
        customHeaders.value.isNotEmpty &&
        (normalizeServerAddress(serverAddressText)?.toLowerCase().startsWith('http://') ?? false);

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: !isAutomotive,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop && isAutomotive) {
          await closeAutomotiveSignIn();
        }
      },
      child: Scaffold(
        appBar: isAutomotive
            ? AppBar(
                title: Text(context.l10n.actionSignIn),
                leading: IconButton(
                  tooltip: context.l10n.actionClose,
                  icon: const Icon(Icons.close),
                  onPressed: closeAutomotiveSignIn,
                ),
              )
            : null,
        backgroundColor: colorScheme.surface,
        body: Stack(
          children: [
            Positioned(
              top: -100,
              right: -70,
              child: GlowOrb(size: 250, color: colorScheme.primary.withValues(alpha: 0.16)),
            ),
            Positioned(
              bottom: -90,
              left: -55,
              child: GlowOrb(size: 220, color: colorScheme.tertiary.withValues(alpha: 0.14)),
            ),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Card(
                      elevation: 1,
                      shadowColor: colorScheme.shadow.withValues(alpha: 0.08),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                      color: colorScheme.surfaceContainerLowest.withValues(alpha: 0.96),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (hasStoredUsers && !needsReauthentication && !isForcedAaosAuth && !isAutomotive) ...[
                              Align(
                                alignment: Alignment.centerLeft,
                                child: IconButton(
                                  onPressed: (isLoading.value || oidcLoading)
                                      ? null
                                      : () {
                                          if (context.canPop()) {
                                            context.pop();
                                          } else {
                                            context.go('/');
                                          }
                                        },
                                  tooltip: context.l10n.actionBack,
                                  icon: const Icon(Icons.arrow_back_rounded),
                                ),
                              ),
                              const SizedBox(height: 4),
                            ],
                            Text(
                              'yaabsa',
                              textAlign: TextAlign.center,
                              style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isWearPairing
                                  ? context.l10n.authSignInWear
                                  : (activeBackendName != null
                                        ? context.l10n.authSignInNamedServer(activeBackendName)
                                        : context.l10n.authSignInServer),
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                            ),
                            if (needsReauthentication && !isWearPairing) ...[
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: colorScheme.secondaryContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(Icons.info_outline_rounded, color: colorScheme.onSecondaryContainer),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            context.l10n.authReauthenticationPreservedMessage,
                                            style: textTheme.bodyMedium?.copyWith(
                                              color: colorScheme.onSecondaryContainer,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if ((!kIsWeb && !isAutomotive) || activeUser != null) ...[
                                      const SizedBox(height: 10),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        alignment: WrapAlignment.end,
                                        children: [
                                          if (activeUser != null)
                                            TextButton.icon(
                                              onPressed: (isLoading.value || oidcLoading)
                                                  ? null
                                                  : () => unawaited(handleReauthSignOut(activeUser)),
                                              style: TextButton.styleFrom(foregroundColor: colorScheme.error),
                                              icon: const Icon(Icons.logout_rounded, size: 18),
                                              label: Text(context.l10n.actionSignOut),
                                            ),
                                          if (!kIsWeb && !isAutomotive) ...[
                                            TextButton(
                                              onPressed: () {
                                                ref.invalidate(currentUserProvider);
                                                if (serverAddressController.text.trim().isNotEmpty) {
                                                  unawaited(fetchStatus(showErrors: true));
                                                }
                                              },
                                              child: Text(context.l10n.actionRetry),
                                            ),
                                            FilledButton.tonalIcon(
                                              onPressed: () {
                                                enterOfflineDownloadsBypass();
                                                context.go('/?tab=downloads');
                                              },
                                              icon: const Icon(Icons.download_done_rounded, size: 18),
                                              label: Text(context.l10n.actionViewDownloadsOffline),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 22),
                            StyledTextField(
                              controller: serverAddressController,
                              focusNode: serverFocusNode,
                              onChanged: (_) => invalidateServerCheck(),
                              enabled: !isLoading.value && !oidcLoading && !importedCodeNeedsPassword,
                              keyboardType: TextInputType.url,
                              label: context.l10n.fieldServerAddress,
                              hintText: context.l10n.authServerAddressHint,
                              prefixIcon: isWearPairing
                                  ? const Icon(Icons.dns_outlined)
                                  : YaabsaContextMenuButton<String>(
                                      enabled: !isLoading.value && !oidcLoading && !importedCodeNeedsPassword,
                                      tooltip: effectiveDescriptor?.displayName ?? context.l10n.authServerTypeAuto,
                                      initialValue: selectedBackendType.value ?? '',
                                      position: PopupMenuPosition.under,
                                      offset: const Offset(-1, 6),
                                      onSelected: (value) {
                                        if (isLoading.value || oidcLoading) {
                                          return;
                                        }

                                        final nextType = value.isEmpty ? null : value;
                                        selectedBackendType.value = nextType;
                                        invalidateServerCheck();
                                        checkServerAfterEditing();
                                      },
                                      menuNodeBuilder: (menuContext) {
                                        final currentSelection = selectedBackendType.value ?? '';
                                        return <M3EMenuNode>[
                                          M3EMenuWidget(
                                            value: '',
                                            selected: currentSelection.isEmpty,
                                            semanticLabel: menuContext.l10n.authServerTypeAuto,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(Icons.dns_outlined, size: 20),
                                                const SizedBox(width: 12),
                                                Text(menuContext.l10n.authServerTypeAuto),
                                              ],
                                            ),
                                          ),
                                          const M3EMenuDivider(),
                                          ...registry.descriptors.map((descriptor) {
                                            return M3EMenuWidget(
                                              value: descriptor.typeId.value,
                                              selected: currentSelection == descriptor.typeId.value,
                                              semanticLabel: descriptor.displayName,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  BackendBrandIcon(descriptor: descriptor, size: 20),
                                                  const SizedBox(width: 12),
                                                  Text(descriptor.displayName),
                                                ],
                                              ),
                                            );
                                          }),
                                        ];
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 12, right: 4),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            BackendBrandIcon(
                                              descriptor: effectiveDescriptor,
                                              size: 20,
                                              fallbackColor: colorScheme.onSurfaceVariant,
                                            ),
                                            Icon(
                                              Icons.arrow_drop_down_rounded,
                                              size: 18,
                                              color: colorScheme.onSurfaceVariant,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                            ),
                            const SizedBox(height: 8),
                            SignInServerStatus(
                              isLoading: isStatusLoading.value,
                              status: activeStatus,
                              probeResult: activeProbe,
                              error: statusError.value,
                            ),
                            if (headersSentOverHttp) ...[
                              const SizedBox(height: 8),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.warning_amber_rounded, size: 18, color: colorScheme.error),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      context.l10n.authHttpHeadersWarning,
                                      style: textTheme.bodySmall?.copyWith(color: colorScheme.error),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            if (customMessage != null && customMessage.trim().isNotEmpty) ...[
                              const SizedBox(height: 12),
                              HtmlWidget(
                                customMessage,
                                onTapUrl: (url) async {
                                  final uri = Uri.tryParse(url);
                                  if (uri == null) {
                                    return false;
                                  }

                                  return launchUrl(uri, mode: LaunchMode.externalApplication);
                                },
                              ),
                            ],
                            if (kIsWeb)
                              Text(
                                context.l10n.authWebSupportNote('https://github.com/Vito0912/yaabsa/discussions/59'),
                                style: textTheme.bodyMedium?.copyWith(color: colorScheme.error),
                              ),
                            if (allowsDemoSession) ...[
                              const SizedBox(height: 12),
                              FilledButton.tonalIcon(
                                onPressed: (isLoading.value || oidcLoading || !isServerVersionSupported)
                                    ? null
                                    : startDemoSession,
                                icon: const Icon(Icons.play_lesson_outlined),
                                label: const Text('Try demo session'),
                              ),
                            ],
                            if (allowsPairingCode && isServerVersionSupported)
                              SignInPairingCodeSection(
                                controller: pairingCodeController,
                                isLoading: isLoading.value || oidcLoading,
                                onSubmit: startPairingCodeSignIn,
                                onQrScanned: (payload) => unawaited(startPairingWithQrPayload(payload)),
                              ),
                            SignInAuthSection(
                              useApiKey: useApiKey.value,
                              isLoading: isLoading.value || oidcLoading,
                              canSubmit: isServerVersionSupported,
                              allowsLocal: allowsLocal,
                              allowsOpenId: allowsOpenId,
                              openIdButtonText: openIdButtonText,
                              usernameController: usernameController,
                              passwordController: passwordController,
                              passwordFocusNode: passwordFocusNode,
                              lockImportedIdentity: importedCodeNeedsPassword,
                              apiKeyController: apiKeyController,
                              onValidateAndSignIn: validateAndSignIn,
                              onStartOpenIdConnect: startOpenIdConnect,
                            ),
                            if (displayedErrorMessage != null) ...[
                              const SizedBox(height: 12),
                              SignInErrorPanel(
                                message: displayedErrorMessage,
                                stackTraceDetails: keyringErrorMessage == null ? loginErrorDetails.value : null,
                                onRetry: keyringErrorMessage == null ? null : () => ref.invalidate(currentUserProvider),
                              ),
                            ],
                            SignInAdvancedOptions(
                              isExpanded: advancedOptionsExpanded.value,
                              onExpandedChanged: (value) => advancedOptionsExpanded.value = value,
                              isLoading: isLoading.value || oidcLoading,
                              allowsApiKey: allowsApiKey,
                              allowsMagicConfig: allowsMagicConfig,
                              useApiKey: useApiKey.value,
                              onUseApiKeyChanged: (value) {
                                useApiKey.value = value;
                                setErrorMessage(null);
                                if (value) {
                                  advancedOptionsExpanded.value = true;
                                }
                              },
                              onImportMagicConfig: promptMagicConfigImport,
                              customHeaders: customHeaders.value,
                              onAddHeader: () => showHeaderEditor(),
                              onEditHeader: (headerName) => showHeaderEditor(originalHeaderName: headerName),
                              onRemoveHeader: removeHeader,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _parseDioErrorMessage(DioException exception, {required String fallback}) {
  final responseData = exception.response?.data;

  if (responseData is Map<String, dynamic>) {
    final message = responseData['message']?.toString() ?? responseData['error']?.toString();
    if (message != null && message.isNotEmpty) {
      return message;
    }
  }

  if (responseData is String && responseData.trim().isNotEmpty) {
    return responseData;
  }

  if ((exception.message ?? '').isNotEmpty) {
    return exception.message!;
  }

  return fallback;
}

String _buildLoginErrorDetails({required Object error, required StackTrace stackTrace}) {
  final buffer = StringBuffer()
    ..writeln('Error: $error')
    ..writeln('Type: ${error.runtimeType}');

  if (error is BackendException) {
    final cause = error.cause;
    if (cause != null) {
      buffer
        ..writeln('Cause: $cause')
        ..writeln('Cause type: ${cause.runtimeType}');
      if (cause is DioException) {
        buffer
          ..writeln('Dio type: ${cause.type}')
          ..writeln('Dio status: ${cause.response?.statusCode}')
          ..writeln('Dio message: ${cause.message}')
          ..writeln('Dio error: ${cause.error}')
          ..writeln('Dio uri: ${cause.requestOptions.uri}');
      }
    }
  }

  buffer
    ..writeln('Stack trace:')
    ..writeln(stackTrace.toString());

  return buffer.toString();
}

({String? serverUrl, String? pairingToken, String? code}) _parsePairingQrPayload(String trimmed) {
  String? qrServerUrl;
  String? qrPairingToken;
  String? qrCode;

  if (trimmed.startsWith('{')) {
    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map<String, dynamic>) {
        qrServerUrl = (decoded['base_url'] ?? decoded['server_url'])?.toString().trim();
        qrPairingToken = decoded['pairing_token']?.toString().trim();
        qrCode = decoded['code']?.toString().trim();
      }
    } catch (_) {}

    return (serverUrl: qrServerUrl, pairingToken: qrPairingToken, code: qrCode);
  }

  final uri = Uri.tryParse(trimmed);
  if (uri == null) {
    return (serverUrl: null, pairingToken: null, code: null);
  }

  final params = <String, String>{};
  if (uri.hasQuery) {
    params.addAll(uri.queryParameters);
  }

  if (uri.hasFragment && uri.fragment.trim().isNotEmpty) {
    final rawFragment = uri.fragment.trim();
    final fragmentQuery = rawFragment.startsWith('?') ? rawFragment.substring(1) : rawFragment;
    if (fragmentQuery.contains('=')) {
      try {
        params.addAll(Uri.splitQueryString(fragmentQuery));
      } catch (_) {}
    } else {
      final fragmentUri = Uri.tryParse(rawFragment);
      if (fragmentUri != null && fragmentUri.hasQuery) {
        params.addAll(fragmentUri.queryParameters);
      }
    }
  }

  qrServerUrl = (params['url'] ?? params['server'] ?? params['base_url'])?.trim();
  qrPairingToken = (params['token'] ?? params['pairing_token'])?.trim();
  qrCode = params['code']?.trim();

  if ((qrServerUrl == null || qrServerUrl.isEmpty) &&
      (qrCode?.isNotEmpty == true || qrPairingToken?.isNotEmpty == true) &&
      (uri.scheme == 'http' || uri.scheme == 'https')) {
    final path = uri.path;
    if (path.endsWith('/connect')) {
      final basePath = path.substring(0, path.length - '/connect'.length);
      qrServerUrl = uri.replace(path: basePath, query: null, fragment: null).toString();
    }
  }

  return (serverUrl: qrServerUrl, pairingToken: qrPairingToken, code: qrCode);
}

void _setControllerTextKeepingCursor(TextEditingController controller, String text) {
  if (controller.text == text) return;
  controller.value = controller.value.copyWith(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
    composing: TextRange.empty,
  );
}
