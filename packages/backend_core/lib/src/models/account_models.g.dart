// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServerProbeResult _$ServerProbeResultFromJson(Map<String, dynamic> json) => _ServerProbeResult(
  backendType: json['backendType'] as String,
  displayName: json['displayName'] as String,
  baseUrl: json['baseUrl'] as String,
  serverVersion: json['serverVersion'] as String?,
  serverName: json['serverName'] as String?,
  isInitialized: json['isInitialized'] as bool? ?? true,
  isVersionSupported: json['isVersionSupported'] as bool? ?? true,
  minimumSupportedVersion: json['minimumSupportedVersion'] as String?,
  capabilities: json['capabilities'] == null
      ? const BackendCapabilities()
      : BackendCapabilities.fromJson(json['capabilities'] as Map<String, dynamic>),
  extras: json['extras'] as Map<String, dynamic>? ?? const <String, Object?>{},
);

Map<String, dynamic> _$ServerProbeResultToJson(_ServerProbeResult instance) => <String, dynamic>{
  'backendType': instance.backendType,
  'displayName': instance.displayName,
  'baseUrl': instance.baseUrl,
  'serverVersion': instance.serverVersion,
  'serverName': instance.serverName,
  'isInitialized': instance.isInitialized,
  'isVersionSupported': instance.isVersionSupported,
  'minimumSupportedVersion': instance.minimumSupportedVersion,
  'capabilities': instance.capabilities,
  'extras': instance.extras,
};

_AccountPermissions _$AccountPermissionsFromJson(Map<String, dynamic> json) => _AccountPermissions(
  isAdmin: json['isAdmin'] as bool? ?? false,
  canDownload: json['canDownload'] as bool? ?? false,
  canUpdate: json['canUpdate'] as bool? ?? false,
  canDelete: json['canDelete'] as bool? ?? false,
  canUpload: json['canUpload'] as bool? ?? false,
  canAccessAllLibraries: json['canAccessAllLibraries'] as bool? ?? true,
  canAccessExplicitContent: json['canAccessExplicitContent'] as bool? ?? false,
  accessibleLibraryIds:
      (json['accessibleLibraryIds'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
);

Map<String, dynamic> _$AccountPermissionsToJson(_AccountPermissions instance) => <String, dynamic>{
  'isAdmin': instance.isAdmin,
  'canDownload': instance.canDownload,
  'canUpdate': instance.canUpdate,
  'canDelete': instance.canDelete,
  'canUpload': instance.canUpload,
  'canAccessAllLibraries': instance.canAccessAllLibraries,
  'canAccessExplicitContent': instance.canAccessExplicitContent,
  'accessibleLibraryIds': instance.accessibleLibraryIds,
};

_BackendAccountProfile _$BackendAccountProfileFromJson(Map<String, dynamic> json) => _BackendAccountProfile(
  remoteUserId: json['remoteUserId'] as String,
  backendType: json['backendType'] as String,
  username: json['username'] as String,
  email: json['email'] as String?,
  role: json['role'] as String?,
  isActive: json['isActive'] as bool? ?? true,
  permissions: json['permissions'] == null
      ? const AccountPermissions()
      : AccountPermissions.fromJson(json['permissions'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BackendAccountProfileToJson(_BackendAccountProfile instance) => <String, dynamic>{
  'remoteUserId': instance.remoteUserId,
  'backendType': instance.backendType,
  'username': instance.username,
  'email': instance.email,
  'role': instance.role,
  'isActive': instance.isActive,
  'permissions': instance.permissions,
};
