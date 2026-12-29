import 'dart:collection';

import 'package:backend_abs/api/library/stats/days_of_week.dart';
import 'package:backend_abs/api/library/stats/items_listened_to.dart';
import 'package:backend_abs/api/library/stats/listening_sessions_page.dart';
import 'package:backend_abs/api/library/stats/user_listening_stats.dart';
import 'package:backend_abs/api/library/stats/year_in_review_stats.dart';
import 'package:backend_abs/api/library_items/media_metadata.dart';
import 'package:backend_abs/api/library_items/metadata.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:backend_core/backend_core.dart'
    show BackendListeningHistoryService, ListeningGoalStatus, ListeningSessionRecord, YearInReviewSummary;
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show compute;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/models/advanced_listening_analytics_state.dart';
import 'package:yaabsa/models/advanced_listening_stats.dart';
import 'package:yaabsa/models/advanced_loading_progress_info.dart';
import 'package:yaabsa/models/listening_activity_stats.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/logger.dart';

part 'stats_provider.g.dart';
part 'stats_calculation.dart';
part 'stats_session_summary.dart';

const int _advancedSessionsPageSize = 100;
const int _maxAdvancedAnalyticsPages = 10000;

const List<String> _weekdayLabels = <String>[
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

@riverpod
Future<UserListeningStats> listeningStats(Ref ref) async {
  final api = ref.watch(absApiProvider);
  final currentUser = ref.watch(currentUserProvider).value;

  if (api == null) {
    final backendStats = ref.watch(activeBackendProvider)?.stats;
    if (backendStats == null) {
      return const UserListeningStats();
    }

    final summary = await backendStats.fetchListeningStats();
    final weekday = summary.weekdaySeconds;
    final items = summary.topItems.isEmpty
        ? null
        : summary.topItems.map(
            (itemId, entry) => MapEntry(
              itemId,
              ItemsListenedTo(
                id: entry.itemId,
                timeListening: entry.timeListeningSeconds,
                mediaMetadata: Metadata(
                  bookMetadata: MediaMetadata(title: entry.title, authorName: entry.author),
                ),
              ),
            ),
          );

    return UserListeningStats(
      totalTime: summary.totalTimeSeconds,
      today: summary.todaySeconds,
      items: items,
      days: summary.dailySeconds.isEmpty ? null : summary.dailySeconds,
      dayOfWeek: weekday.isEmpty
          ? null
          : DaysOfWeek(
              monday: weekday['Monday'],
              tuesday: weekday['Tuesday'],
              wednesday: weekday['Wednesday'],
              thursday: weekday['Thursday'],
              friday: weekday['Friday'],
              saturday: weekday['Saturday'],
              sunday: weekday['Sunday'],
            ),
    );
  }

  if (currentUser == null) {
    return const UserListeningStats();
  }

  try {
    final response = await api.getMeApi().getMeListeningStats();
    return response.data ?? const UserListeningStats();
  } on DioException catch (error) {
    final statusCode = error.response?.statusCode;
    if (statusCode == 404 || statusCode == 405) {
      logger(
        'Fallback to /api/users/:id/listening-stats due to unsupported /api/me/listening-stats endpoint.',
        tag: 'StatsProvider',
        level: InfoLevel.warning,
      );
      final fallbackResponse = await api.getMeApi().getListeningStats(currentUser.id);
      return fallbackResponse.data ?? const UserListeningStats();
    }
    rethrow;
  }
}

YearInReviewStats _mapYearInReviewSummary(YearInReviewSummary summary) {
  final sortedAuthors = summary.topAuthors.entries.toList(growable: false)
    ..sort((left, right) => right.value.compareTo(left.value));
  final topAuthors = sortedAuthors
      .map((entry) => YearInReviewNamedStat(name: entry.key, time: entry.value.round()))
      .toList(growable: false);

  final monthTotals = <int, double>{};
  for (final entry in summary.dailySeconds.entries) {
    final parsed = DateTime.tryParse(entry.key);
    if (parsed == null) {
      continue;
    }

    final safeSeconds = _safeListeningTime(entry.value);
    if (safeSeconds <= 0) {
      continue;
    }

    monthTotals[parsed.month] = (monthTotals[parsed.month] ?? 0) + safeSeconds;
  }

  YearInReviewMonthStat? peakMonth;
  var bestMonthSeconds = 0.0;
  for (final entry in monthTotals.entries) {
    if (entry.value > bestMonthSeconds) {
      bestMonthSeconds = entry.value;
      peakMonth = YearInReviewMonthStat(month: entry.key, time: entry.value.round());
    }
  }

  final totalSeconds = _safeListeningTime(summary.totalTimeSeconds).round();
  return YearInReviewStats(
    totalListeningTime: totalSeconds,
    totalBookListeningTime: totalSeconds,
    numBooksFinished: summary.booksFinished,
    numBooksListened: summary.topItems.length,
    topAuthors: topAuthors,
    mostListenedMonth: peakMonth,
  );
}

@riverpod
Future<YearInReviewStats?> yearInReviewStats(Ref ref, int year) async {
  final api = ref.watch(absApiProvider);
  if (api == null) {
    final capabilities = ref.watch(effectiveCapabilitiesProvider).backend.playback;
    final history = ref.watch(activeBackendProvider)?.listeningHistory;
    if (!capabilities.supportsYearInReview || history == null) {
      return null;
    }

    final summary = await history.fetchYearInReview(year);
    return _mapYearInReviewSummary(summary);
  }

  try {
    final response = await api.getMeApi().getMeStatsForYear(year);
    return response.data;
  } on DioException catch (error) {
    final statusCode = error.response?.statusCode;
    if (statusCode == 403 || statusCode == 404 || statusCode == 405) {
      logger(
        'Fallback to /api/stats/year/:year for year-in-review stats.',
        tag: 'StatsProvider',
        level: InfoLevel.warning,
      );
      final fallbackResponse = await api.getMeApi().getAdminStatsForYear(year);
      return fallbackResponse.data;
    }
    rethrow;
  }
}

@riverpod
Future<ListeningActivityStats> listeningActivityStats(Ref ref) async {
  final stats = await ref.watch(listeningStatsProvider.future);
  final dailyMap = stats.days;
  if (dailyMap == null || dailyMap.isEmpty) {
    return const ListeningActivityStats.empty();
  }

  final dayTotals = <int, double>{};
  for (final entry in dailyMap.entries) {
    final parsedDate = DateTime.tryParse(entry.key);
    if (parsedDate == null) {
      continue;
    }

    dayTotals[dayKeyFromDate(parsedDate)] = _safeListeningTime(entry.value);
  }

  return ListeningActivityStats(dailyListeningSeconds: dayTotals, loadedPages: 1, loadedSessions: dayTotals.length);
}

@riverpod
class ListeningGoalNotifier extends _$ListeningGoalNotifier {
  @override
  Future<ListeningGoalStatus?> build() async {
    final capabilities = ref.watch(effectiveCapabilitiesProvider).backend.playback;
    final history = ref.watch(activeBackendProvider)?.listeningHistory;
    final userId = ref.watch(currentUserProvider.select((user) => user.value?.id));
    if (userId == null || !capabilities.supportsListeningGoals || history == null) {
      return null;
    }

    return history.fetchListeningGoal();
  }

  Future<ListeningGoalStatus?> setGoal(int targetBooksPerYear) async {
    final history = ref.read(activeBackendProvider)?.listeningHistory;
    final supportsGoals = ref.read(effectiveCapabilitiesProvider).backend.playback.supportsListeningGoals;
    if (history == null || !supportsGoals || targetBooksPerYear <= 0) {
      return null;
    }

    final updated = await history.setListeningGoal(targetBooksPerYear: targetBooksPerYear);
    if (ref.mounted) {
      state = AsyncData(updated);
    }
    return updated;
  }

  Future<void> clearGoal() async {
    final history = ref.read(activeBackendProvider)?.listeningHistory;
    final supportsGoals = ref.read(effectiveCapabilitiesProvider).backend.playback.supportsListeningGoals;
    if (history == null || !supportsGoals) {
      return;
    }

    await history.deleteListeningGoal();
    if (!ref.mounted) {
      return;
    }

    final current = state.asData?.value;
    if (current != null) {
      state = AsyncData(
        ListeningGoalStatus(
          year: current.year,
          targetBooksPerYear: null,
          finishedCount: current.finishedCount,
          updatedAtEpochMs: null,
        ),
      );
    } else {
      ref.invalidateSelf();
    }
  }
}

@Riverpod(keepAlive: true)
class AdvancedListeningAnalytics extends _$AdvancedListeningAnalytics {
  CancelToken? _loadToken;
  int _loadGeneration = 0;

  @override
  AdvancedListeningAnalyticsState build() {
    ref.watch(currentUserProvider.select((user) => user.value?.id));
    ref.onDispose(_cancelLoad);
    ref.onCancel(() {
      _cancelLoad();
      if (ref.mounted && state.isLoading) {
        state = AdvancedListeningAnalyticsState(stats: state.stats);
      }
    });
    return const AdvancedListeningAnalyticsState();
  }

  void _cancelLoad() {
    _loadGeneration++;
    _loadToken?.cancel('Analytics load canceled');
    _loadToken = null;
  }

  Future<void> load() async {
    if (state.isLoading) {
      return;
    }

    final api = ref.read(absApiProvider);
    final history = ref.read(activeBackendProvider)?.listeningHistory;
    final currentUser = ref.read(currentUserProvider).value;
    final previousStats = state.stats;

    if (currentUser == null || (api == null && history == null)) {
      state = AdvancedListeningAnalyticsState(
        stats: previousStats,
        errorMessage: 'User not authenticated or API not available.',
      );
      return;
    }

    state = AdvancedListeningAnalyticsState(
      isLoading: true,
      stats: previousStats,
      progress: const AdvancedLoadingProgressInfo(loadedPages: 0, loadedSessions: 0),
    );

    final generation = ++_loadGeneration;
    final cancelToken = CancelToken();
    _loadToken = cancelToken;

    bool isCurrent() {
      return ref.mounted && generation == _loadGeneration && ref.read(currentUserProvider).value?.id == currentUser.id;
    }

    try {
      final result = api != null
          ? await _loadFromAbs(api: api, userId: currentUser.id, cancelToken: cancelToken, isCurrent: isCurrent)
          : await _loadFromHistory(history: history!, isCurrent: isCurrent);

      if (result == null || !isCurrent()) {
        return;
      }

      final computed = await compute(_computeAdvancedStats, result);
      if (!isCurrent()) {
        return;
      }

      state = AdvancedListeningAnalyticsState(stats: computed);
    } catch (error) {
      if (!isCurrent() || (error is DioException && CancelToken.isCancel(error))) {
        return;
      }
      logger('Failed to compute advanced analytics: $error', tag: 'StatsProvider', level: InfoLevel.error);
      state = AdvancedListeningAnalyticsState(stats: previousStats, errorMessage: error.toString());
    }
  }

  Future<({List<_AnalyticsSession> sessions, int loadedPages, int totalAvailableSessions})?> _loadFromAbs({
    required ABSApi api,
    required String userId,
    required CancelToken cancelToken,
    required bool Function() isCurrent,
  }) async {
    final pages = _ListeningSessionPages(api: api, userId: userId, cancelToken: cancelToken);
    final sessions = <_AnalyticsSession>[];
    var loadedPages = 0;
    var totalAvailableSessions = 0;
    var page = 0;
    var numPages = 1;

    while (page < numPages && page < _maxAdvancedAnalyticsPages) {
      final pageResponse = await pages.fetch(page: page, itemsPerPage: _advancedSessionsPageSize);
      if (!isCurrent()) {
        return null;
      }

      final pageData = pageResponse.data ?? const ListeningSessionsPage();
      sessions.addAll(pageData.sessions.map(_AnalyticsSession.fromSession));
      loadedPages++;

      if (pageData.total != null) {
        totalAvailableSessions = pageData.total!;
      }

      if (pageData.numPages != null && pageData.numPages! > 0) {
        numPages = pageData.numPages!;
      } else if (totalAvailableSessions > 0) {
        numPages = (totalAvailableSessions / _advancedSessionsPageSize).ceil();
      } else {
        final hasMore = pageData.sessions.length == _advancedSessionsPageSize;
        numPages = hasMore ? page + 2 : page + 1;
      }

      state = AdvancedListeningAnalyticsState(
        isLoading: true,
        stats: state.stats,
        progress: AdvancedLoadingProgressInfo(
          loadedPages: loadedPages,
          loadedSessions: sessions.length,
          totalPages: numPages > 0 ? numPages : null,
          totalSessions: totalAvailableSessions > 0 ? totalAvailableSessions : null,
        ),
      );

      page++;
    }

    final resolvedTotal = totalAvailableSessions > 0 ? totalAvailableSessions : sessions.length;
    return (sessions: sessions, loadedPages: loadedPages, totalAvailableSessions: resolvedTotal);
  }

  Future<({List<_AnalyticsSession> sessions, int loadedPages, int totalAvailableSessions})?> _loadFromHistory({
    required BackendListeningHistoryService history,
    required bool Function() isCurrent,
  }) async {
    final sessions = <_AnalyticsSession>[];
    final seenCursors = <String>{};
    var loadedPages = 0;
    var totalAvailableSessions = 0;
    var page = 0;
    String? cursor;

    while (page < _maxAdvancedAnalyticsPages) {
      final paged = await history.fetchListeningSessions(page: page, limit: _advancedSessionsPageSize, cursor: cursor);
      if (!isCurrent()) {
        return null;
      }

      sessions.addAll(paged.items.map(_AnalyticsSession.fromRecord));
      loadedPages++;
      if (paged.totalCount != null && paged.totalCount! > totalAvailableSessions) {
        totalAvailableSessions = paged.totalCount!;
      }

      final totalPages = totalAvailableSessions > 0
          ? (totalAvailableSessions / _advancedSessionsPageSize).ceil()
          : null;
      state = AdvancedListeningAnalyticsState(
        isLoading: true,
        stats: state.stats,
        progress: AdvancedLoadingProgressInfo(
          loadedPages: loadedPages,
          loadedSessions: sessions.length,
          totalPages: totalPages,
          totalSessions: totalAvailableSessions > 0 ? totalAvailableSessions : null,
        ),
      );

      final nextCursor = paged.nextCursor;
      if (!paged.hasMore || paged.items.isEmpty) {
        break;
      }

      if (nextCursor != null && nextCursor.isNotEmpty) {
        if (!seenCursors.add(nextCursor)) {
          break;
        }
        cursor = nextCursor;
      } else {
        cursor = null;
      }

      page++;
    }

    final resolvedTotal = totalAvailableSessions > 0 ? totalAvailableSessions : sessions.length;
    return (sessions: sessions, loadedPages: loadedPages, totalAvailableSessions: resolvedTotal);
  }

  void clear() {
    _cancelLoad();
    state = const AdvancedListeningAnalyticsState();
  }
}

class _ListeningSessionPages {
  _ListeningSessionPages({required this.api, required this.userId, required this.cancelToken});

  final ABSApi api;
  final String userId;
  final CancelToken cancelToken;
  bool _useUserEndpoint = false;

  Future<Response<ListeningSessionsPage>> fetch({required int page, required int itemsPerPage}) async {
    if (!_useUserEndpoint) {
      try {
        return await api.getMeApi().getMeListeningSessions(
          page: page,
          itemsPerPage: itemsPerPage,
          cancelToken: cancelToken,
        );
      } on DioException catch (error) {
        final statusCode = error.response?.statusCode;
        if (statusCode != 404 && statusCode != 405) {
          rethrow;
        }
        _useUserEndpoint = true;
      }
    }

    return api.getMeApi().getUserListeningSessions(
      userId,
      page: page,
      itemsPerPage: itemsPerPage,
      cancelToken: cancelToken,
    );
  }
}
