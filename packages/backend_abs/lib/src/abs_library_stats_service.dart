import 'package:backend_abs/api/library/stats/library_stats.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsLibraryStatsService implements BackendLibraryStatsService {
  AbsLibraryStatsService({required this._client});

  final BackendDioClient _client;

  @override
  Future<LibraryStatsSummary> fetchLibraryStats({String? libraryId}) async {
    final targetLibraryId = libraryId?.trim() ?? '';
    if (targetLibraryId.isEmpty) {
      throw const BackendValidationException('Audiobookshelf requires a libraryId for library stats');
    }

    final dto = await _client.requestObject<LibraryStats>(
      '/api/libraries/${Uri.encodeComponent(targetLibraryId)}/stats',
      method: 'GET',
      fromJson: LibraryStats.fromJson,
      noCache: true,
    );

    return LibraryStatsSummary(
      totalItems: dto.totalItems,
      totalAuthors: dto.totalAuthors,
      totalGenres: dto.totalGenres,
      totalDurationSeconds: dto.totalDuration,
      totalSizeBytes: dto.totalSize,
      numAudioTracks: dto.numAudioTracks,
      numAudioFiles: dto.numAudioFiles,
    );
  }
}
