import 'package:backend_abs/src/wire/abs_optional_dtos.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsStatsService implements BackendStatsService, BackendListeningHistoryService {
  AbsStatsService({required this._client});

  final BackendDioClient _client;

  @override
  Future<ListeningStatsSummary> fetchListeningStats() async {
    final dto = await _client.requestObject<AbsListeningStatsDto>(
      '/api/me/listening-stats',
      method: 'GET',
      fromJson: AbsListeningStatsDto.fromJson,
      noCache: true,
    );

    final topEntries = <ListeningStatItem>[];
    for (final entry in dto.items.entries) {
      final raw = entry.value;
      if (raw is! Map) {
        continue;
      }

      final map = Map<String, dynamic>.from(raw);
      final id = jsonStringFromDynamic(map['id']) ?? entry.key;
      final metadata = map['mediaMetadata'];
      String title = '';
      String? author;
      if (metadata is Map) {
        title = jsonStringFromDynamic(metadata['title']) ?? '';
        author = jsonStringFromDynamic(metadata['authorName']);
        if (author == null || author.isEmpty) {
          final authors = metadata['authors'];
          if (authors is List) {
            final names = authors
                .whereType<Map>()
                .map((authorEntry) => jsonStringFromDynamic(authorEntry['name']))
                .whereType<String>()
                .where((name) => name.isNotEmpty)
                .toList(growable: false);
            if (names.isNotEmpty) {
              author = names.join(', ');
            }
          }
        }
      }

      topEntries.add(
        ListeningStatItem(
          itemId: id,
          title: title,
          author: author,
          timeListeningSeconds: jsonDoubleRequiredFromDynamic(map['timeListening']),
        ),
      );
    }

    topEntries.sort((a, b) => b.timeListeningSeconds.compareTo(a.timeListeningSeconds));
    final topItems = <String, ListeningStatItem>{for (final item in topEntries) item.itemId: item};

    return ListeningStatsSummary(
      totalTimeSeconds: dto.totalTime,
      todaySeconds: dto.today,
      itemsFinishedCount: 0,
      dailySeconds: _toDoubleMap(dto.days),
      weekdaySeconds: _toDoubleMap(dto.dayOfWeek),
      topItems: topItems,
    );
  }

  @override
  Future<PagedResult<ListeningSessionRecord>> fetchListeningSessions({int page = 0, int limit = 50, String? cursor}) {
    return _fetchSessionsPage(route: '/api/me/listening-sessions', page: page, limit: limit);
  }

  @override
  Future<PagedResult<ListeningSessionRecord>> fetchItemListeningSessions(
    String itemId, {
    int page = 0,
    int limit = 50,
    String? cursor,
  }) {
    return _fetchSessionsPage(
      route: '/api/me/item/listening-sessions/${Uri.encodeComponent(itemId)}',
      page: page,
      limit: limit,
    );
  }

  @override
  Future<YearInReviewSummary> fetchYearInReview(int year) async {
    final response = await _client.request<dynamic>('/api/me/stats/year/$year', method: 'GET', noCache: true);

    final raw = response.data;
    if (raw is! Map) {
      return YearInReviewSummary(year: year);
    }

    final map = Map<String, dynamic>.from(raw);
    final topAuthors = <String, double>{};
    final rawAuthors = map['topAuthors'];
    if (rawAuthors is List) {
      for (final entry in rawAuthors) {
        if (entry is! Map) {
          continue;
        }

        final name = jsonStringFromDynamic(entry['name']);
        if (name == null || name.isEmpty) {
          continue;
        }

        topAuthors[name] = jsonDoubleRequiredFromDynamic(entry['time']);
      }
    }

    return YearInReviewSummary(
      year: year,
      totalTimeSeconds: jsonDoubleRequiredFromDynamic(map['totalListeningTime']),
      booksFinished: jsonIntRequiredFromDynamic(map['numBooksFinished']),
      topAuthors: topAuthors,
    );
  }

  @override
  Future<void> deleteListeningSession(String sessionId) async {
    await _client.request<dynamic>('/api/sessions/${Uri.encodeComponent(sessionId)}', method: 'DELETE', noCache: true);
  }

  @override
  Future<ListeningGoalStatus> fetchListeningGoal() {
    throw UnsupportedError('Audiobookshelf does not support listening goals');
  }

  @override
  Future<ListeningGoalStatus> setListeningGoal({required int targetBooksPerYear}) {
    throw UnsupportedError('Audiobookshelf does not support listening goals');
  }

  @override
  Future<void> deleteListeningGoal() {
    throw UnsupportedError('Audiobookshelf does not support listening goals');
  }

  Future<PagedResult<ListeningSessionRecord>> _fetchSessionsPage({
    required String route,
    required int page,
    required int limit,
  }) async {
    final response = await _client.request<dynamic>(
      route,
      method: 'GET',
      queryParameters: <String, dynamic>{'page': page, 'itemsPerPage': limit},
      noCache: true,
    );

    final raw = response.data;
    if (raw is! Map) {
      return PagedResult<ListeningSessionRecord>(
        items: const <ListeningSessionRecord>[],
        page: page,
        totalCount: 0,
        hasMore: false,
      );
    }

    final map = Map<String, dynamic>.from(raw);
    final rawSessions = map['sessions'];
    final records = <ListeningSessionRecord>[];
    if (rawSessions is List) {
      for (final rawSession in rawSessions) {
        if (rawSession is! Map) {
          continue;
        }

        records.add(_mapSession(Map<String, dynamic>.from(rawSession)));
      }
    }

    final total = jsonIntFromDynamic(map['total']) ?? records.length;
    final itemsPerPage = jsonIntFromDynamic(map['itemsPerPage']) ?? limit;
    final numPages = jsonIntFromDynamic(map['numPages']);
    final currentPage = jsonIntFromDynamic(map['page']) ?? page;
    final hasMore = numPages != null
        ? currentPage + 1 < numPages
        : (itemsPerPage > 0 && (currentPage + 1) * itemsPerPage < total);

    return PagedResult<ListeningSessionRecord>(items: records, page: currentPage, totalCount: total, hasMore: hasMore);
  }

  ListeningSessionRecord _mapSession(Map<String, dynamic> map) {
    final metadata = map['mediaMetadata'] is Map ? Map<String, dynamic>.from(map['mediaMetadata'] as Map) : null;
    final deviceInfo = map['deviceInfo'] is Map ? Map<String, dynamic>.from(map['deviceInfo'] as Map) : null;
    final title = jsonStringFromDynamic(map['displayTitle']) ?? jsonStringFromDynamic(metadata?['title']) ?? '';
    final author = jsonStringFromDynamic(map['displayAuthor']) ?? jsonStringFromDynamic(metadata?['authorName']);
    final rawMethod = map['playMethod'];

    return ListeningSessionRecord(
      id: jsonStringFromDynamic(map['id']) ?? '',
      itemId: jsonStringFromDynamic(map['libraryItemId']) ?? '',
      episodeId: jsonStringFromDynamic(map['episodeId']),
      title: title,
      author: author,
      startPositionSeconds: jsonDoubleRequiredFromDynamic(map['startTime']),
      endPositionSeconds: jsonDoubleRequiredFromDynamic(map['currentTime']),
      durationSeconds: jsonDoubleRequiredFromDynamic(map['duration']),
      timeListeningSeconds: jsonDoubleRequiredFromDynamic(map['timeListening']),
      startedAtEpochMs: jsonIntFromDynamic(map['startedAt']),
      updatedAtEpochMs: jsonIntFromDynamic(map['updatedAt']),
      deviceName: jsonStringFromDynamic(deviceInfo?['deviceName']),
      playMethod: rawMethod?.toString(),
      isEditable: false,
    );
  }

  Map<String, double> _toDoubleMap(Map<String, dynamic> raw) {
    final result = <String, double>{};
    for (final entry in raw.entries) {
      final parsed = jsonDoubleFromDynamic(entry.value);
      if (parsed != null) {
        result[entry.key] = parsed;
      }
    }

    return result;
  }
}
