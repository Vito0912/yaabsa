import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_stats_dto.dart';

class StorytellerLibraryStatsService implements BackendLibraryStatsService {
  StorytellerLibraryStatsService({required this._client});

  final BackendDioClient _client;

  @override
  Future<LibraryStatsSummary> fetchLibraryStats({String? libraryId}) async {
    final dto = await _client.requestObject<StorytellerStatsDto>(
      '/api/v2/home/stats',
      method: 'GET',
      fromJson: StorytellerStatsDto.fromJson,
      noCache: true,
    );

    return LibraryStatsSummary(
      totalItems: dto.inLibrary,
      totalAuthors: dto.authors,
      totalTags: dto.tags,
      inProgressCount: dto.inProgress,
      finishedThisYearCount: dto.finishedThisYear,
    );
  }
}
