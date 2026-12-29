import 'package:backend_core/src/identity/backend_type_id.dart';
import 'package:backend_core/src/models/media_kind.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_library.freezed.dart';
part 'media_library.g.dart';

@freezed
abstract class MediaLibrary with _$MediaLibrary {
  const MediaLibrary._();

  const factory MediaLibrary({
    required String id,
    required String backendType,
    required String name,
    @Default(0) int displayOrder,
    String? iconHint,
    required MediaKind primaryKind,
    @Default(<MediaKind>{}) Set<MediaKind> supportedKinds,
    int? itemCount,
    @Default(<String, Object?>{}) Map<String, Object?> extras,
  }) = _MediaLibrary;

  factory MediaLibrary.fromJson(Map<String, dynamic> json) => _$MediaLibraryFromJson(json);

  BackendTypeId get backendTypeId => BackendTypeId(backendType);

  bool supportsKind(MediaKind kind) {
    if (primaryKind == kind) {
      return true;
    }

    return supportedKinds.contains(kind);
  }
}
