import 'package:backend_abs/src/abs_library_service.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsEbookService implements BackendEbookService {
  AbsEbookService({
    required this._client,
    required this._libraries,
    required this._progress,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final AbsLibraryService _libraries;
  final BackendProgressSyncService _progress;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<EbookAsset> resolveEbookAsset(String itemId) async {
    final item = await _libraries.getItemDetails(itemId);
    final ebook = item.ebook;
    if (ebook == null || ebook.format.trim().isEmpty) {
      throw BackendNotFoundException('No ebook available for item $itemId');
    }

    final downloadUri = joinUrlPath(_baseUrlProvider(), '/api/items/${Uri.encodeComponent(itemId)}/ebook');

    return EbookAsset(
      downloadUri: downloadUri,
      headers: _authHeadersProvider(),
      format: ebook.format,
      sizeBytes: ebook.sizeBytes,
      fileId: ebook.fileId,
    );
  }

  @override
  Future<DocumentReadingProgress?> fetchReadingProgress(String itemId) async {
    final record = await _progress.fetchItemProgress(itemId: itemId);
    final document = record?.document;
    if (record == null || document == null) {
      return null;
    }

    return DocumentReadingProgress(
      itemId: itemId,
      location: document.location ?? '',
      progress: document.fraction,
      updatedAtEpochMs: record.updatedAtEpochMs,
    );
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
    await _client.request<dynamic>(
      '/api/me/progress/${Uri.encodeComponent(itemId)}',
      method: 'PATCH',
      data: <String, dynamic>{'ebookLocation': location, 'ebookProgress': progress},
      cancelToken: BackendDioClient.cancelTokenFor(cancelSignal),
      noCache: true,
    );

    return DocumentReadingProgress(
      itemId: itemId,
      location: location,
      progress: progress,
      deviceId: deviceId,
      updatedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );
  }
}
