import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/storyteller_library_service.dart';
import 'package:backend_storyteller/src/wire/storyteller_ebook_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_json_helpers.dart';

class StorytellerEbookService implements BackendEbookService {
  StorytellerEbookService({
    required this._client,
    required this._libraries,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final StorytellerLibraryService _libraries;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<EbookAsset> resolveEbookAsset(String itemId) async {
    final dto = await _libraries.fetchBookDto(itemId);
    final useReadaloud = dto.hasReadaloud && dto.isReadaloudReady;
    if (!useReadaloud && !dto.hasEbook) {
      throw BackendNotFoundException('This book has no ebook or readaloud: $itemId');
    }

    final formatParam = useReadaloud ? 'readaloud' : 'ebook';
    final uri = storytellerBookFileUri(baseUrl: _baseUrlProvider(), bookUuid: dto.uuid, format: formatParam);

    return EbookAsset(
      downloadUri: uri.toString(),
      headers: _authHeadersProvider(),
      format: 'epub',
      fileId: formatParam,
      hasMediaOverlays: useReadaloud,
    );
  }

  @override
  Future<DocumentReadingProgress?> fetchReadingProgress(String itemId, {String? mediaFormat}) async {
    final format = mediaFormat ?? await _resolveFormat(itemId);

    try {
      final dto = await _client.requestObject<StorytellerProgressDto>(
        '/api/v3/books/${Uri.encodeComponent(itemId)}/progress',
        method: 'GET',
        queryParameters: <String, dynamic>{'format': format},
        fromJson: StorytellerProgressDto.fromJson,
        noCache: true,
      );

      final progression = (dto.progression ?? 0).clamp(0.0, 1.0);
      final references = dto.references;
      final firstRef = references.isNotEmpty ? references.first : '';
      final href = firstRef.split('#').first;
      final fragment = firstRef.contains('#') ? firstRef.substring(firstRef.indexOf('#') + 1) : null;

      final locator = DocumentLocator(
        href: href,
        type: 'application/xhtml+xml',
        title: dto.title,
        locations: DocumentLocatorLocations(
          fragments: fragment != null && fragment.isNotEmpty ? <String>[fragment] : null,
          totalProgression: progression,
        ),
      );

      return DocumentReadingProgress(
        itemId: itemId,
        location: firstRef,
        progress: progression,
        locator: locator,
        updatedAtEpochMs: parseIsoEpochMs(dto.modified),
        source: 'storyteller-v3',
      );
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
    String? mediaFormat,
    int? updatedAtEpochMs,
  }) async {
    final clampedProgress = progress.clamp(0.0, 1.0);
    final format = mediaFormat ?? await _resolveFormat(itemId);
    final reference = _buildUriReference(location: location, locator: locator);
    if (reference == null) {
      throw const BackendValidationException(
        'A valid document reference is required for Storyteller v3 progress sync.',
      );
    }

    final normalizedBase = _baseUrlProvider().trim();
    final safeDeviceId = normalizedBase.startsWith('http') ? normalizedBase : 'https://yaabsa.app';
    final modified = updatedAtEpochMs == null ? DateTime.now() : DateTime.fromMillisecondsSinceEpoch(updatedAtEpochMs);
    final nowIso = modified.toUtc().toIso8601String();

    final body = <String, dynamic>{
      if (locator?.title != null && locator!.title!.isNotEmpty) 'title': locator.title,
      'modified': nowIso,
      'device': <String, String>{'id': deviceId ?? safeDeviceId, 'name': 'yaabsa'},
      'progression': clampedProgress,
      'references': <String>[reference],
    };

    await _client.request<dynamic>(
      '/api/v3/books/${Uri.encodeComponent(itemId)}/progress',
      method: 'POST',
      queryParameters: <String, dynamic>{'format': format},
      data: body,
      cancelToken: BackendDioClient.cancelTokenFor(cancelSignal),
      noCache: true,
    );

    return DocumentReadingProgress(
      itemId: itemId,
      location: reference,
      progress: clampedProgress,
      locator: locator,
      updatedAtEpochMs: modified.millisecondsSinceEpoch,
      source: 'storyteller-v3',
    );
  }

  Future<String> _resolveFormat(String itemId) async {
    try {
      final dto = await _libraries.fetchBookDto(itemId);
      if (dto.hasReadaloud && dto.isReadaloudReady) {
        return 'readaloud';
      }
      if (dto.hasEbook) {
        return 'ebook';
      }
      if (dto.hasAudiobook) {
        return 'audiobook';
      }
    } on BackendException {
      // Fall back to ebook format.
    }

    return 'ebook';
  }

  String? _buildUriReference({required String location, DocumentLocator? locator}) {
    final href = locator?.href.trim() ?? '';
    if (href.isNotEmpty) {
      final fragments = locator?.locations?.fragments;
      if (fragments != null && fragments.isNotEmpty) {
        return '$href#${fragments.first}';
      }
      return href;
    }

    final trimmed = location.trim();
    if (trimmed.isNotEmpty && !trimmed.startsWith('epubcfi(')) {
      return trimmed;
    }

    return null;
  }
}
