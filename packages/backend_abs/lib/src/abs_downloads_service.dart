import 'package:backend_abs/src/abs_library_service.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsDownloadsService implements BackendDownloadsService {
  AbsDownloadsService({required this._libraries, required this._baseUrlProvider, required this._authHeadersProvider});

  final AbsLibraryService _libraries;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<List<DownloadFileDescriptor>> resolveDownloadFiles({required String itemId, String? episodeId}) async {
    final item = await _libraries.getItemDetails(itemId);
    final baseUrl = _baseUrlProvider();
    final headers = _authHeadersProvider();
    final descriptors = <DownloadFileDescriptor>[];

    final tracks = item.audio?.tracks ?? const <MediaTrack>[];
    for (final track in tracks) {
      final fileId = track.fileId;
      if (fileId == null || fileId.isEmpty) {
        continue;
      }

      descriptors.add(
        DownloadFileDescriptor(
          fileId: fileId,
          fileName: track.title.isNotEmpty ? track.title : 'track_${track.index}',
          downloadUri: joinUrlPath(
            baseUrl,
            '/api/items/${Uri.encodeComponent(itemId)}/file/${Uri.encodeComponent(fileId)}/download',
          ),
          headers: headers,
          sizeBytes: track.sizeBytes,
          mimeType: track.mimeType,
        ),
      );
    }

    final ebookFileId = item.ebook?.fileId;
    if (episodeId == null && ebookFileId != null && ebookFileId.isNotEmpty) {
      descriptors.add(
        DownloadFileDescriptor(
          fileId: ebookFileId,
          fileName: '${item.title}.${item.ebook!.format}',
          downloadUri: joinUrlPath(
            baseUrl,
            '/api/items/${Uri.encodeComponent(itemId)}/file/${Uri.encodeComponent(ebookFileId)}/download',
          ),
          headers: headers,
          sizeBytes: item.ebook!.sizeBytes,
        ),
      );
    }

    return descriptors;
  }
}
