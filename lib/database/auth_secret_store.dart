import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/util/development_identity.dart';
import 'package:yaabsa/util/logger.dart';

part 'auth_secret_store.g.dart';

String? nonEmptyAuthSecret(String? value) {
  if (value == null || value.trim().isEmpty) {
    return null;
  }

  return value;
}

class AuthSecrets {
  const AuthSecrets({this.legacyToken, this.accessToken, this.refreshToken, this.apiKey});

  final String? legacyToken;
  final String? accessToken;
  final String? refreshToken;
  final String? apiKey;

  bool get hasLegacyToken => nonEmptyAuthSecret(legacyToken) != null;

  bool get hasAccessToken => nonEmptyAuthSecret(accessToken) != null;

  bool get hasRefreshToken => nonEmptyAuthSecret(refreshToken) != null;

  bool get hasApiKey => nonEmptyAuthSecret(apiKey) != null;

  bool get hasAny => hasLegacyToken || hasAccessToken || hasRefreshToken || hasApiKey;

  String? get preferredAuthToken {
    return nonEmptyAuthSecret(apiKey) ?? nonEmptyAuthSecret(accessToken) ?? nonEmptyAuthSecret(legacyToken);
  }

  String presenceSummary() {
    return 'legacy=$hasLegacyToken access=$hasAccessToken refresh=$hasRefreshToken apiKey=$hasApiKey';
  }
}

class AuthSecretsUnavailableException implements Exception {
  const AuthSecretsUnavailableException({required this.error, required this.stackTrace});

  final Object error;
  final StackTrace stackTrace;

  @override
  String toString() => 'AuthSecretsUnavailableException($error)';
}

bool isKeyringLockedError(Object error) {
  final cause = error is AuthSecretsUnavailableException ? error.error : error;

  return cause is PlatformException && cause.code == 'KeyringLocked';
}

bool isAuthSecretsUnavailableError(Object? error) {
  return error is AuthSecretsUnavailableException || error is PlatformException;
}

String authSecretsUnavailableMessage({required String operation, required bool keyringLocked}) {
  final reason = keyringLocked ? 'the system keyring is locked' : 'secure credential storage is unavailable';

  return 'The user could not be $operation because $reason. Unlock your keyring or wallet (for example, GNOME Keyring or KDE Wallet), then try again';
}

class AuthSecretStore {
  AuthSecretStore({FlutterSecureStorage? storage, FlutterSecureStorage? legacyStorage})
    : _storage =
          storage ??
          const FlutterSecureStorage(iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock)),
      _legacyStorage = legacyStorage ?? storage ?? const FlutterSecureStorage(),
      _usesSystemStorage = storage == null && legacyStorage == null;

  final FlutterSecureStorage _storage;
  final FlutterSecureStorage _legacyStorage;
  final bool _usesSystemStorage;

  static const String _legacyTokenKey = 'legacyToken';
  static const String _accessTokenKey = 'accessToken';
  static const String _refreshTokenKey = 'refreshToken';
  static const String _apiKeyKey = 'apiKey';
  static const MethodChannel _iosKeychainMigrationChannel = MethodChannel('de.vito0912.yaabsa/auth_secret_migration');
  final Map<String, String> _lastLoggedPresenceByUser = <String, String>{};

  String _key(String userId, String field) => '${developmentStoragePrefix}auth.$userId.$field';

  String _errorCategory(Object error) {
    if (isKeyringLockedError(error)) {
      return 'keyringLocked';
    }
    if (error is PlatformException) {
      final code = error.code.trim();
      if (code.isNotEmpty) {
        return 'platformError:$code';
      }
    }
    return 'storageUnavailable';
  }

  Future<String?> readSpeechProviderApiKey(String providerId) async {
    try {
      return await _readField('${developmentStoragePrefix}tts.$providerId.apiKey');
    } catch (error, stackTrace) {
      throw AuthSecretsUnavailableException(error: error, stackTrace: stackTrace);
    }
  }

  Future<void> writeSpeechProviderApiKey(String providerId, String value) async {
    final key = '${developmentStoragePrefix}tts.$providerId.apiKey';

    try {
      if (value.trim().isEmpty) {
        await _storage.delete(key: key);

        if (!identical(_storage, _legacyStorage)) {
          await _legacyStorage.delete(key: key);
        }
      } else {
        await _storage.write(key: key, value: value.trim());
      }
    } catch (error, stackTrace) {
      throw AuthSecretsUnavailableException(error: error, stackTrace: stackTrace);
    }
  }

  Future<AuthSecrets> read(String userId) async {
    try {
      final values = await Future.wait<String?>([
        _readField(_key(userId, _legacyTokenKey)),
        _readField(_key(userId, _accessTokenKey)),
        _readField(_key(userId, _refreshTokenKey)),
        _readField(_key(userId, _apiKeyKey)),
      ]);

      final secrets = AuthSecrets(
        legacyToken: values[0],
        accessToken: values[1],
        refreshToken: values[2],
        apiKey: values[3],
      );
      final summary = secrets.presenceSummary();
      if (_lastLoggedPresenceByUser[userId] != summary) {
        _lastLoggedPresenceByUser[userId] = summary;
        logger('credentialRead=success $summary', tag: 'AuthSecretStore', level: InfoLevel.debug);
      }
      return secrets;
    } catch (error, stackTrace) {
      _lastLoggedPresenceByUser.remove(userId);
      logger(
        'credentialRead=unavailable category=${_errorCategory(error)}',
        tag: 'AuthSecretStore',
        level: InfoLevel.warning,
      );
      throw AuthSecretsUnavailableException(error: error, stackTrace: stackTrace);
    }
  }

  Future<void> writeForUser(
    String userId, {
    String? legacyToken,
    String? accessToken,
    String? refreshToken,
    String? apiKey,
    bool clearMissing = false,
  }) async {
    _lastLoggedPresenceByUser.remove(userId);
    try {
      await _writeField(userId, _legacyTokenKey, legacyToken, clearMissing);
      await _writeField(userId, _accessTokenKey, accessToken, clearMissing);
      await _writeField(userId, _refreshTokenKey, refreshToken, clearMissing);
      await _writeField(userId, _apiKeyKey, apiKey, clearMissing);
    } catch (error, stackTrace) {
      logger(
        'credentialWrite=unavailable category=${_errorCategory(error)}',
        tag: 'AuthSecretStore',
        level: InfoLevel.warning,
      );
      throw AuthSecretsUnavailableException(error: error, stackTrace: stackTrace);
    }
  }

  Future<void> deleteForUser(String userId) async {
    _lastLoggedPresenceByUser.remove(userId);
    final keys = <String>[
      _key(userId, _legacyTokenKey),
      _key(userId, _accessTokenKey),
      _key(userId, _refreshTokenKey),
      _key(userId, _apiKeyKey),
    ];

    try {
      await Future.wait<void>([
        for (final key in keys) _storage.delete(key: key),
        if (!identical(_storage, _legacyStorage))
          for (final key in keys) _legacyStorage.delete(key: key),
      ]);
    } catch (error, stackTrace) {
      logger(
        'credentialDelete=unavailable category=${_errorCategory(error)}',
        tag: 'AuthSecretStore',
        level: InfoLevel.warning,
      );
      throw AuthSecretsUnavailableException(error: error, stackTrace: stackTrace);
    }
  }

  Future<void> _writeField(String userId, String field, String? value, bool clearMissing) async {
    final fieldKey = _key(userId, field);

    if (value != null) {
      final migrated = await _migrateLegacyValueIfNeeded(fieldKey);

      await (migrated ? _storage : _legacyStorage).write(key: fieldKey, value: value);

      return;
    }

    if (clearMissing) {
      await _storage.delete(key: fieldKey);
      if (!identical(_storage, _legacyStorage)) {
        await _legacyStorage.delete(key: fieldKey);
      }
    }
  }

  Future<String?> _readField(String key) async {
    final value = await _storage.read(key: key);

    if (value != null || identical(_storage, _legacyStorage)) {
      return value;
    }

    final legacyValue = await _legacyStorage.read(key: key);

    if (legacyValue == null) {
      return null;
    }

    await _migrateLegacyValue(key);

    return legacyValue;
  }

  Future<bool> _migrateLegacyValueIfNeeded(String key) async {
    if (identical(_storage, _legacyStorage)) {
      return true;
    }

    final value = await _storage.read(key: key);

    if (value != null) {
      return true;
    }

    final legacyValue = await _legacyStorage.read(key: key);

    if (legacyValue != null) {
      return _migrateLegacyValue(key);
    }

    return true;
  }

  Future<bool> _migrateLegacyValue(String key) async {
    if (!_usesSystemStorage || kIsWeb || defaultTargetPlatform != TargetPlatform.iOS) {
      return true;
    }

    try {
      await _iosKeychainMigrationChannel.invokeMethod<void>('migrateAccessibility', <String, String>{'key': key});

      return true;
    } catch (_) {
      return false;
    }
  }
}

@Riverpod(keepAlive: true)
AuthSecretStore authSecretStore(Ref ref) {
  return AuthSecretStore();
}
