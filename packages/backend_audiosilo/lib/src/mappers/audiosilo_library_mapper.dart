import 'package:backend_audiosilo/src/wire/audiosilo_library_dto.dart';
import 'package:backend_core/backend_core.dart';

MediaLibrary mapAudioSiloLibraryDto(AudioSiloLibraryDto dto) {
  final rawKind = (dto.kind ?? 'books').trim().toLowerCase();
  final primaryKind = rawKind == 'podcasts' ? MediaKind.podcast : MediaKind.audiobook;

  return MediaLibrary(
    id: dto.id ?? '',
    backendType: BackendTypeId.audiosilo.value,
    name: dto.name ?? '',
    displayOrder: dto.sortOrder,
    primaryKind: primaryKind,
    supportedKinds: <MediaKind>{primaryKind},
    extras: <String, Object?>{'kind': rawKind, 'default_view': ?dto.defaultView},
  );
}
