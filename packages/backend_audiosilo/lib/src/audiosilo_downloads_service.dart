import 'package:backend_audiosilo/src/audiosilo_library_service.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_core/backend_core.dart';

class AudioSiloDownloadsService implements BackendDownloadsService {
  AudioSiloDownloadsService({
    required this._libraries,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final AudioSiloLibraryService _libraries;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<List<DownloadFileDescriptor>> resolveDownloadFiles({required String itemId, String? episodeId}) async {
    final ref = requireAudioSiloRef(itemId);

    final chaptersResponse = await _libraries.fetchChapters(ref);
    final headers = _authHeadersProvider();
    final tracks = buildAudioSiloTracks(
      libraryId: ref.libraryId,
      files: chaptersResponse.files,
      baseUrl: _baseUrlProvider(),
      headers: headers,
      fallbackCodec: chaptersResponse.codec,
    );

    return tracks
        .map(
          (track) => DownloadFileDescriptor(
            fileId: track.fileId ?? '${ref.libraryId}:${track.index}',
            fileName: track.title.isNotEmpty ? track.title : 'track_${track.index}',
            downloadUri: track.streamUri,
            headers: track.headers,
            sizeBytes: track.sizeBytes,
            mimeType: track.mimeType,
          ),
        )
        .toList(growable: false);
  }
}
