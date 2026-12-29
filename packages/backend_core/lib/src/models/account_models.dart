import 'package:backend_core/src/capabilities/backend_capabilities.dart';
import 'package:backend_core/src/identity/backend_type_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_models.freezed.dart';
part 'account_models.g.dart';

@freezed
abstract class ServerProbeResult with _$ServerProbeResult {
  const ServerProbeResult._();

  const factory ServerProbeResult({
    required String backendType,
    required String displayName,
    required String baseUrl,
    String? serverVersion,
    String? serverName,
    @Default(true) bool isInitialized,
    @Default(true) bool isVersionSupported,
    String? minimumSupportedVersion,
    @Default(BackendCapabilities()) BackendCapabilities capabilities,
    @Default(<String, Object?>{}) Map<String, Object?> extras,
  }) = _ServerProbeResult;

  factory ServerProbeResult.fromJson(Map<String, dynamic> json) => _$ServerProbeResultFromJson(json);

  BackendTypeId get backendTypeId => BackendTypeId(backendType);
}

@freezed
abstract class AccountPermissions with _$AccountPermissions {
  const factory AccountPermissions({
    @Default(false) bool isAdmin,
    @Default(false) bool canDownload,
    @Default(false) bool canUpdate,
    @Default(false) bool canDelete,
    @Default(false) bool canUpload,
    @Default(true) bool canAccessAllLibraries,
    @Default(false) bool canAccessExplicitContent,
    @Default(<String>[]) List<String> accessibleLibraryIds,
  }) = _AccountPermissions;

  factory AccountPermissions.fromJson(Map<String, dynamic> json) => _$AccountPermissionsFromJson(json);
}

@freezed
abstract class BackendAccountProfile with _$BackendAccountProfile {
  const BackendAccountProfile._();

  const factory BackendAccountProfile({
    required String remoteUserId,
    required String backendType,
    required String username,
    String? email,
    String? role,
    @Default(true) bool isActive,
    @Default(AccountPermissions()) AccountPermissions permissions,
  }) = _BackendAccountProfile;

  factory BackendAccountProfile.fromJson(Map<String, dynamic> json) => _$BackendAccountProfileFromJson(json);

  BackendTypeId get backendTypeId => BackendTypeId(backendType);
}

@immutable
sealed class AuthCredentials {
  const AuthCredentials();
}

final class PasswordCredentials extends AuthCredentials {
  const PasswordCredentials({required this.username, required this.password});

  final String username;
  final String password;
}

final class ApiKeyCredentials extends AuthCredentials {
  const ApiKeyCredentials({required this.apiKey});

  final String apiKey;
}

final class OidcTokenCredentials extends AuthCredentials {
  const OidcTokenCredentials({required this.accessToken, this.refreshToken});

  final String accessToken;
  final String? refreshToken;
}

@immutable
sealed class AuthTokenBundle {
  const AuthTokenBundle();

  String? get primaryBearerToken;
}

final class SessionTokenBundle extends AuthTokenBundle {
  const SessionTokenBundle({required this.accessToken, this.refreshToken});

  final String accessToken;
  final String? refreshToken;

  @override
  String get primaryBearerToken => accessToken;
}

final class ApiKeyTokenBundle extends AuthTokenBundle {
  const ApiKeyTokenBundle({required this.apiKey});

  final String apiKey;

  @override
  String get primaryBearerToken => apiKey;
}

@immutable
class AuthResult {
  const AuthResult({
    required this.account,
    required this.tokens,
    this.defaultLibraryId,
    this.serverVersion,
    this.capabilities,
  });

  final BackendAccountProfile account;
  final AuthTokenBundle tokens;
  final String? defaultLibraryId;
  final String? serverVersion;
  final BackendCapabilities? capabilities;

  String? get primaryBearerToken => tokens.primaryBearerToken;

  String? get refreshToken {
    final bundle = tokens;
    if (bundle is SessionTokenBundle) {
      return bundle.refreshToken;
    }

    return null;
  }
}
