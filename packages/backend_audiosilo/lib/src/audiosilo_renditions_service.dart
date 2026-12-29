import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_rendition_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloRenditionFile {
  const AudioSiloRenditionFile({required this.path, required this.state, this.bytes, this.retryAfterSeconds});

  final String path;
  final String state;
  final int? bytes;
  final int? retryAfterSeconds;
}

class AudioSiloRenditionStatus {
  const AudioSiloRenditionStatus({required this.kind, required this.files});

  final String kind;
  final List<AudioSiloRenditionFile> files;
}

class AudioSiloRenditionsService {
  AudioSiloRenditionsService({required this._client, required this._baseUrlProvider, this._serverCapabilitiesProvider});

  final BackendDioClient _client;
  final String Function() _baseUrlProvider;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;

  Future<AudioSiloRenditionStatus> requestRendition(String itemId, {String kind = 'watch'}) async {
    _requireRenditionsSupport();
    final ref = requireAudioSiloRef(itemId);
    final resolvedKind = _resolveKind(kind);

    final response = await _client.requestObject<AudioSiloRenditionStatusDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/renditions',
      method: 'POST',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: <String, dynamic>{'kind': resolvedKind},
      fromJson: AudioSiloRenditionStatusDto.fromJson,
      noCache: true,
    );

    return _mapStatus(response, fallbackKind: resolvedKind);
  }

  Future<AudioSiloRenditionStatus> getRenditionStatus(String itemId, {String kind = 'watch'}) async {
    _requireRenditionsSupport();
    final ref = requireAudioSiloRef(itemId);
    final resolvedKind = _resolveKind(kind);

    final response = await _client.requestObject<AudioSiloRenditionStatusDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/renditions',
      method: 'GET',
      queryParameters: <String, dynamic>{'path': ref.relPath, 'kind': resolvedKind},
      fromJson: AudioSiloRenditionStatusDto.fromJson,
      noCache: true,
    );

    return _mapStatus(response, fallbackKind: resolvedKind);
  }

  Uri buildRenditionStreamUri({
    required String libraryId,
    required String filePath,
    String kind = 'watch',
    bool download = false,
  }) {
    _requireRenditionsSupport();
    final resolvedLibraryId = jsonNonEmptyString(libraryId);
    if (resolvedLibraryId == null) {
      throw const BackendValidationException('libraryId is required to build a rendition stream URI');
    }

    final resolvedFilePath = jsonNonEmptyString(filePath);
    if (resolvedFilePath == null) {
      throw const BackendValidationException('filePath is required to build a rendition stream URI');
    }

    final resolvedKind = _resolveKind(kind);
    final normalizedBase = trimTrailingSlash(_baseUrlProvider());
    final queryParameters = <String, String>{
      'path': resolvedFilePath,
      'rendition': resolvedKind,
      if (download) 'download': '1',
    };

    return Uri.parse('$normalizedBase/api/v1/libraries/${Uri.encodeComponent(resolvedLibraryId)}/stream')
        .replace(queryParameters: queryParameters);
  }

  void _requireRenditionsSupport() {
    if (_serverCapabilitiesProvider?.call()?.renditions != true) {
      throw const BackendUnsupportedException('Audio renditions are not supported by this server');
    }
  }

  String _resolveKind(String kind) {
    final trimmed = jsonNonEmptyString(kind);
    if (trimmed == null) {
      throw const BackendValidationException('Rendition kind must not be empty');
    }

    return trimmed;
  }

  AudioSiloRenditionStatus _mapStatus(AudioSiloRenditionStatusDto dto, {required String fallbackKind}) {
    final files = <AudioSiloRenditionFile>[];
    for (final file in dto.files) {
      final path = file.path;
      if (path == null) {
        continue;
      }

      files.add(
        AudioSiloRenditionFile(
          path: path,
          state: file.state ?? 'missing',
          bytes: file.bytes,
          retryAfterSeconds: file.retryAfterSeconds,
        ),
      );
    }

    return AudioSiloRenditionStatus(
      kind: dto.kind ?? fallbackKind,
      files: List<AudioSiloRenditionFile>.unmodifiable(files),
    );
  }
}
