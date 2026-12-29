import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_stats_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloStatsService
    implements BackendStatsService, BackendListeningHistoryService, BackendDailyListeningService {
  AudioSiloStatsService({required this._client});

  static const List<String> _weekdayLabels = <String>[
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  final BackendDioClient _client;

  @override
  Future<ListeningStatsSummary> fetchListeningStats() async {
    final stats = await _fetchStats(range: '1y');

    final totals = stats.totals;
    final totalTimeSeconds = totals.listened ?? 0;
    final itemsFinishedCount = totals.finished ?? 0;
    final dailySeconds = _parseDailySeconds(stats.days);
    final weekdaySeconds = _parseWeekdaySeconds(stats.hourWeekday);
    final topItemsList = _parseTopBooks(stats.topBooks);
    final topItems = <String, ListeningStatItem>{for (final item in topItemsList) item.itemId: item};

    final now = DateTime.now();
    final todayKey =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';

    return ListeningStatsSummary(
      totalTimeSeconds: totalTimeSeconds,
      todaySeconds: dailySeconds[todayKey] ?? 0,
      itemsFinishedCount: itemsFinishedCount,
      dailySeconds: dailySeconds,
      weekdaySeconds: weekdaySeconds,
      topItems: topItems,
    );
  }

  @override
  Future<PagedResult<ListeningSessionRecord>> fetchListeningSessions({
    int page = 0,
    int limit = 50,
    String? cursor,
  }) async {
    final safeLimit = limit.clamp(1, 500);
    final response = await _client.requestObject<AudioSiloHistoryPageDto>(
      '/api/v1/me/history',
      method: 'GET',
      queryParameters: <String, dynamic>{'limit': safeLimit, if (cursor != null && cursor.isNotEmpty) 'cursor': cursor},
      fromJson: AudioSiloHistoryPageDto.fromJson,
      noCache: true,
    );

    final records = _parseHistoryRows(response.history);
    final nextCursor = response.nextCursor;
    return PagedResult<ListeningSessionRecord>(
      items: records,
      page: page,
      nextCursor: nextCursor,
      hasMore: nextCursor != null,
    );
  }

  @override
  Future<PagedResult<ListeningSessionRecord>> fetchItemListeningSessions(
    String itemId, {
    int page = 0,
    int limit = 50,
    String? cursor,
  }) async {
    final ref = AudioSiloIdCodec.tryDecode(itemId);
    if (ref == null) {
      return PagedResult<ListeningSessionRecord>(items: const <ListeningSessionRecord>[], page: page, hasMore: false);
    }

    final response = await _client.requestObject<AudioSiloHistoryPageDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/history',
      method: 'GET',
      queryParameters: <String, dynamic>{'path': ref.relPath, 'limit': limit.clamp(1, 500)},
      fromJson: AudioSiloHistoryPageDto.fromJson,
      noCache: true,
    );

    final records = _parseHistoryRows(response.history, fallbackItemId: itemId);
    return PagedResult<ListeningSessionRecord>(items: records, totalCount: records.length, page: page, hasMore: false);
  }

  @override
  Future<YearInReviewSummary> fetchYearInReview(int year) async {
    final stats = await _fetchStats(range: year.toString());

    final totals = stats.totals;
    final topAuthors = <String, double>{};
    for (final row in stats.topAuthors) {
      final name = row.name;
      if (name == null) {
        continue;
      }

      topAuthors[name] = row.listened ?? 0;
    }

    return YearInReviewSummary(
      year: year,
      totalTimeSeconds: totals.listened ?? 0,
      booksFinished: totals.finished ?? 0,
      topItems: _parseTopBooks(stats.topBooks),
      topAuthors: topAuthors,
      dailySeconds: _parseDailySeconds(stats.days),
      weekdaySeconds: _parseWeekdaySeconds(stats.hourWeekday),
    );
  }

  @override
  Future<void> deleteListeningSession(String sessionId) {
    throw UnsupportedError('AudioSilo does not support deleting listening sessions');
  }

  @override
  Future<ListeningGoalStatus> fetchListeningGoal() async {
    final response = await _client.requestObject<AudioSiloGoalStatusDto>(
      '/api/v1/me/goal',
      method: 'GET',
      fromJson: AudioSiloGoalStatusDto.fromJson,
      noCache: true,
    );

    return _parseGoalStatus(response);
  }

  @override
  Future<ListeningGoalStatus> setListeningGoal({required int targetBooksPerYear}) async {
    final response = await _client.requestObject<AudioSiloGoalStatusDto>(
      '/api/v1/me/goal',
      method: 'PUT',
      data: <String, dynamic>{'books_per_year': targetBooksPerYear},
      fromJson: AudioSiloGoalStatusDto.fromJson,
      noCache: true,
    );

    return _parseGoalStatus(response);
  }

  @override
  Future<void> deleteListeningGoal() async {
    await _client.request<dynamic>('/api/v1/me/goal', method: 'DELETE', noCache: true);
  }

  @override
  Future<DailyListeningRange> fetchDailyListening({String range = '30d'}) async {
    final response = await _client.requestObject<AudioSiloDailyListeningDto>(
      '/api/v1/me/listening',
      method: 'GET',
      queryParameters: <String, dynamic>{'range': range},
      fromJson: AudioSiloDailyListeningDto.fromJson,
      noCache: true,
    );

    final days = <DailyListeningDay>[];
    for (final row in response.days) {
      final date = row.date;
      if (date == null) {
        continue;
      }

      days.add(DailyListeningDay(date: date, listenedSeconds: row.listened ?? 0));
    }

    return DailyListeningRange(
      range: response.range ?? range,
      fromDate: response.from ?? '',
      toDate: response.to ?? '',
      timezone: response.timezone,
      utcOffsetSeconds: response.utcOffset,
      days: List<DailyListeningDay>.unmodifiable(days),
    );
  }

  Future<AudioSiloStatsDto> _fetchStats({required String range}) async {
    final response = await _client.requestObject<AudioSiloStatsResponseDto>(
      '/api/v1/me/stats',
      method: 'GET',
      queryParameters: <String, dynamic>{'range': range},
      fromJson: AudioSiloStatsResponseDto.fromJson,
      noCache: true,
    );

    return response.stats;
  }

  Map<String, double> _parseDailySeconds(List<AudioSiloDayDto> days) {
    final dailySeconds = <String, double>{};

    for (final row in days) {
      final dateKey = row.date;
      if (dateKey == null) {
        continue;
      }

      final seconds = row.listened ?? 0;
      if (seconds > 0) {
        dailySeconds[dateKey] = seconds;
      }
    }

    return dailySeconds;
  }

  Map<String, double> _parseWeekdaySeconds(List<List<double>> hoursByDay) {
    final weekdaySeconds = <String, double>{};

    final limit = hoursByDay.length < _weekdayLabels.length ? hoursByDay.length : _weekdayLabels.length;
    for (var dayIndex = 0; dayIndex < limit; dayIndex++) {
      final hours = hoursByDay[dayIndex];

      var sum = 0.0;
      for (final hourValue in hours) {
        sum += hourValue;
      }

      if (sum > 0) {
        weekdaySeconds[_weekdayLabels[dayIndex]] = sum;
      }
    }

    return weekdaySeconds;
  }

  List<ListeningStatItem> _parseTopBooks(List<AudioSiloTopBookDto> books) {
    final topItems = <ListeningStatItem>[];

    for (final row in books) {
      final libraryId = row.libraryId;
      final relPath = row.path;
      if (libraryId == null || relPath == null) {
        continue;
      }

      final itemId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath);
      topItems.add(
        ListeningStatItem(
          itemId: itemId,
          title: row.title ?? '',
          author: row.author,
          timeListeningSeconds: row.listened ?? 0,
        ),
      );
    }

    return List<ListeningStatItem>.unmodifiable(topItems);
  }

  List<ListeningSessionRecord> _parseHistoryRows(List<AudioSiloHistoryDto> history, {String? fallbackItemId}) {
    final records = <ListeningSessionRecord>[];

    for (final row in history) {
      final id = row.id;
      if (id == null || id.isEmpty) {
        continue;
      }

      final libraryId = row.libraryId;
      final relPath = row.path;
      final itemId = (libraryId != null && relPath != null)
          ? AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath)
          : fallbackItemId;
      if (itemId == null) {
        continue;
      }

      final book = row.book;
      final fromPos = row.fromPos ?? 0;
      final toPos = row.toPos ?? 0;
      final startedAtEpochMs = parseIsoEpochMs(row.startedAt);
      final endedAtEpochMs = parseIsoEpochMs(row.endedAt);

      double timeListeningSeconds = 0;
      if (startedAtEpochMs != null && endedAtEpochMs != null && endedAtEpochMs > startedAtEpochMs) {
        timeListeningSeconds = (endedAtEpochMs - startedAtEpochMs) / 1000.0;
      } else if (toPos > fromPos) {
        timeListeningSeconds = toPos - fromPos;
      }

      records.add(
        ListeningSessionRecord(
          id: id,
          itemId: itemId,
          title: book?.title ?? '',
          author: book?.author,
          startPositionSeconds: fromPos,
          endPositionSeconds: toPos,
          durationSeconds: book?.duration ?? 0,
          timeListeningSeconds: timeListeningSeconds,
          startedAtEpochMs: startedAtEpochMs,
          endedAtEpochMs: endedAtEpochMs,
          updatedAtEpochMs: endedAtEpochMs ?? startedAtEpochMs,
          isEditable: false,
        ),
      );
    }

    return List<ListeningSessionRecord>.unmodifiable(records);
  }

  ListeningGoalStatus _parseGoalStatus(AudioSiloGoalStatusDto response) {
    final year = response.year ?? DateTime.now().year;
    final goal = response.goal;

    return ListeningGoalStatus(
      year: year,
      targetBooksPerYear: goal?.booksPerYear,
      finishedCount: response.finished ?? 0,
      updatedAtEpochMs: parseIsoEpochMs(goal?.updatedAt),
    );
  }
}
