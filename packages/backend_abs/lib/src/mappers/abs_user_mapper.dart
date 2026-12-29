import 'package:backend_abs/src/wire/abs_user_dto.dart';
import 'package:backend_core/backend_core.dart';

BackendAccountProfile mapAbsUserDtoToAccountProfile(AbsUserDto dto) {
  final role = dto.type ?? 'user';
  final isAdmin = role.toLowerCase() == 'root' || role.toLowerCase() == 'admin';

  final permissions = AccountPermissions(
    isAdmin: isAdmin,
    canDownload: dto.permissions.download,
    canUpdate: dto.permissions.update,
    canDelete: dto.permissions.delete,
    canUpload: dto.permissions.upload,
    canAccessAllLibraries: dto.permissions.accessAllLibraries,
    canAccessExplicitContent: dto.permissions.accessExplicitContent,
    accessibleLibraryIds: dto.librariesAccessible,
  );

  return BackendAccountProfile(
    remoteUserId: dto.id ?? '',
    backendType: BackendTypeId.abs.value,
    username: dto.username ?? '',
    email: dto.email,
    role: role,
    isActive: dto.isActive,
    permissions: permissions,
  );
}
