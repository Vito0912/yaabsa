import 'package:backend_audiosilo/src/wire/audiosilo_auth_dto.dart';
import 'package:backend_core/backend_core.dart';

BackendAccountProfile mapAudioSiloUserDtoToAccountProfile(AudioSiloUserDto dto) {
  final role = (dto.role ?? 'user').trim();
  final isAdmin = role.toLowerCase() == 'admin';

  return BackendAccountProfile(
    remoteUserId: dto.id ?? '',
    backendType: BackendTypeId.audiosilo.value,
    username: dto.displayName?.isNotEmpty == true ? dto.displayName! : (dto.username ?? ''),
    role: role,
    isActive: !dto.disabled,
    permissions: AccountPermissions(
      isAdmin: isAdmin,
      canDownload: true,
      canUpdate: isAdmin,
      canDelete: false,
      canUpload: false,
      canAccessAllLibraries: isAdmin,
    ),
  );
}
