import 'package:backend_audiosilo/src/audiosilo_library_service.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_engagement_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloEbookService implements BackendEbookService {
  AudioSiloEbookService({
    required this._client,
    required this._libraries,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final AudioSiloLibraryService _libraries;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<EbookAsset> resolveEbookAsset(String itemId) async {
    final ref = requireAudioSiloRef(itemId);
    final item = await _libraries.getItemDetails(itemId);
    final ebook = item.ebook;
    if (ebook == null) {
      throw BackendNotFoundException('This book has no ebook: $itemId');
    }

    final normalizedBase = trimTrailingSlash(_baseUrlProvider());
    final uri = Uri.parse('$normalizedBase/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/ebook')
        .replace(queryParameters: <String, String>{'path': ref.relPath});

    return EbookAsset(
      downloadUri: uri.toString(),
      headers: _authHeadersProvider(),
      format: ebook.format,
      sizeBytes: ebook.sizeBytes,
      fileId: ebook.fileId,
    );
  }

  @override
  Future<DocumentReadingProgress?> fetchReadingProgress(String itemId) async {
    final ref = requireAudioSiloRef(itemId);

    try {
      final response = await _client.requestObject<AudioSiloReadingDto>(
        '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/reading-progress',
        method: 'GET',
        queryParameters: <String, dynamic>{'path': ref.relPath},
        fromJson: AudioSiloReadingDto.fromJson,
        noCache: true,
      );

      final progressNode = response.readingProgress;
      if (progressNode == null) {
        return null;
      }

      return _parseReadingProgress(itemId, progressNode);
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<DocumentReadingProgress> saveReadingProgress({
    required String itemId,
    required String location,
    required double progress,
    DocumentLocator? locator,
    String? deviceId,
    int? baseVersion,
    Future<void>? cancelSignal,
  }) async {
    final ref = requireAudioSiloRef(itemId);
    final body = <String, dynamic>{
      'cfi': location,
      'progression': progress.clamp(0.0, 1.0),
      'updated_at': DateTime.now().toUtc().toIso8601String(),
      if (deviceId != null && deviceId.isNotEmpty) 'device_id': deviceId,
      'base_version': ?baseVersion,
    };

    final response = await _client.requestObject<AudioSiloReadingDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/reading-progress',
      method: 'PUT',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: body,
      fromJson: AudioSiloReadingDto.fromJson,
      cancelToken: BackendDioClient.cancelTokenFor(cancelSignal),
      noCache: true,
    );

    final progressNode = response.readingProgress;
    if (progressNode == null) {
      throw const BackendServerException('AudioSilo reading progress response missing reading_progress');
    }

    return _parseReadingProgress(itemId, progressNode);
  }

  DocumentReadingProgress _parseReadingProgress(String itemId, AudioSiloReadingProgressDto map) {
    return DocumentReadingProgress(
      itemId: itemId,
      location: map.cfi ?? '',
      progress: map.progression ?? 0,
      version: map.version,
      deviceId: map.deviceId,
      deviceName: map.deviceName,
      updatedAtEpochMs: parseIsoEpochMs(map.updatedAt),
      source: map.source,
    );
  }
}
