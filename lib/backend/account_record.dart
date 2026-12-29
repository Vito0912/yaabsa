import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:crypto/crypto.dart';
import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/api/me/user.dart';

String buildLocalAccountId({
  required BackendTypeId backendType,
  required String externalUrl,
  required String remoteUserId,
  String? existingLocalId,
}) {
  if (existingLocalId != null && existingLocalId.trim().isNotEmpty) {
    return existingLocalId.trim();
  }

  final normalizedRemoteId = remoteUserId.trim();
  if (backendType.isAbs) {
    return normalizedRemoteId;
  }

  final normalizedUrl = normalizeServerUrl(externalUrl) ?? externalUrl.trim().toLowerCase();
  final urlDigest = sha256.convert(utf8.encode(normalizedUrl)).toString();
  final shortHash = urlDigest.substring(0, 8);
  return '${backendType.value}:$shortHash:$normalizedRemoteId';
}

class LocalAccountRecord {
  const LocalAccountRecord({
    required this.localAccountId,
    required this.backendType,
    required this.remoteUserId,
    required this.username,
    this.email,
    this.role,
    required this.permissions,
    this.server,
    this.serverVersion,
    this.capabilitiesSnapshot,
    this.authToken,
    this.legacyAbsUser,
  });

  final String localAccountId;
  final BackendTypeId backendType;
  final String remoteUserId;
  final String username;
  final String? email;
  final String? role;
  final AccountPermissions permissions;
  final Server? server;
  final String? serverVersion;
  final BackendCapabilities? capabilitiesSnapshot;
  final String? authToken;
  final User? legacyAbsUser;

  String? get preferredAuthToken => authToken ?? legacyAbsUser?.preferredAuthToken;

  factory LocalAccountRecord.fromStoredUser({
    required User user,
    required String rawBackendType,
    String? rawRemoteUserId,
    BackendCapabilities? capabilitiesSnapshot,
  }) {
    final trimmedBackendType = rawBackendType.trim();
    final backendType = BackendTypeId(trimmedBackendType.isEmpty ? BackendTypeId.abs.value : trimmedBackendType);
    final trimmedRemoteId = rawRemoteUserId?.trim();
    final remoteUserId = (trimmedRemoteId == null || trimmedRemoteId.isEmpty) ? user.id : trimmedRemoteId;

    final roleLower = user.type.toLowerCase();
    final isAdmin = roleLower == 'root' || roleLower == 'admin';

    final permissions = AccountPermissions(
      isAdmin: isAdmin,
      canDownload: user.permissions.download,
      canUpdate: user.permissions.update,
      canDelete: user.permissions.delete,
      canUpload: user.permissions.upload,
      canAccessAllLibraries: user.permissions.accessAllLibraries,
      canAccessExplicitContent: user.permissions.accessExplicitContent,
      accessibleLibraryIds: user.librariesAccessible ?? const <String>[],
    );

    final emailString = user.email?.toString();

    return LocalAccountRecord(
      localAccountId: user.id,
      backendType: backendType,
      remoteUserId: remoteUserId,
      username: user.username,
      email: (emailString == null || emailString.trim().isEmpty) ? null : emailString.trim(),
      role: user.type,
      permissions: permissions,
      server: user.server,
      serverVersion: user.setting?.version,
      capabilitiesSnapshot: capabilitiesSnapshot,
      authToken: user.preferredAuthToken,
      legacyAbsUser: backendType.isAbs ? user : null,
    );
  }
}
