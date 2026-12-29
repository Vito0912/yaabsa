import 'package:backend_abs/src/wire/abs_library_dto.dart';
import 'package:backend_core/backend_core.dart';

MediaLibrary mapAbsLibraryDto(AbsLibraryDto dto) {
  final rawMediaType = dto.mediaType ?? 'book';
  final primaryKind = MediaKind.fromWireName(rawMediaType);

  final supportedKinds = <MediaKind>{primaryKind};
  if (primaryKind == MediaKind.audiobook) {
    supportedKinds.add(MediaKind.ebook);
  }

  final extras = <String, Object?>{
    'mediaType': rawMediaType,
    'provider': ?dto.provider,
    'folders': ?dto.folders,
    'createdAt': ?dto.createdAt,
    'lastUpdate': ?dto.lastUpdate,
    if (dto.settings != null) 'settings': Map<String, Object?>.from(dto.settings!),
  };

  return MediaLibrary(
    id: dto.id ?? '',
    backendType: BackendTypeId.abs.value,
    name: dto.name ?? '',
    displayOrder: dto.displayOrder,
    iconHint: dto.icon,
    primaryKind: primaryKind,
    supportedKinds: supportedKinds,
    itemCount: dto.stats?.totalItems,
    extras: extras,
  );
}

MediaLibrary restoreAbsLibrarySnapshot(Map<String, dynamic> snapshot) {
  return mapAbsLibraryDto(AbsLibraryDto.fromJson(snapshot));
}
