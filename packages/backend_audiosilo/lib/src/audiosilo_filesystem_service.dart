import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_fs_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloFilesystemService implements BackendFilesystemService {
  AudioSiloFilesystemService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<FilesystemEntry>> listDirectory({required String libraryId, String path = ''}) async {
    final dto = await _client.requestObject<AudioSiloFsResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/fs',
      method: 'GET',
      fromJson: AudioSiloFsResponseDto.fromJson,
      queryParameters: <String, dynamic>{if (path.isNotEmpty) 'path': path, 'limit': 500},
      cacheBucket: CacheBucket.libraryItems,
    );

    return dto.entries
        .map((entry) {
          final entryPath = entry.path ?? '';
          final fallbackName = entry.name ?? entryPath;
          final displayName = entry.title?.trim().isNotEmpty == true ? entry.title!.trim() : fallbackName;
          return FilesystemEntry(
            name: displayName,
            path: entryPath,
            isDirectory: entry.isDir,
            sizeBytes: entry.size,
            itemId: entry.isBook && entryPath.isNotEmpty
                ? AudioSiloIdCodec.encode(libraryId: libraryId, relPath: entryPath)
                : null,
          );
        })
        .toList(growable: false);
  }
}
