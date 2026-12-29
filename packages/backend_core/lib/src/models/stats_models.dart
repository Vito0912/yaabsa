import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_models.freezed.dart';
part 'stats_models.g.dart';

@freezed
abstract class ListeningStatItem with _$ListeningStatItem {
  const factory ListeningStatItem({
    required String itemId,
    @Default('') String title,
    String? author,
    @Default(0) double timeListeningSeconds,
  }) = _ListeningStatItem;

  factory ListeningStatItem.fromJson(Map<String, dynamic> json) => _$ListeningStatItemFromJson(json);
}

@freezed
abstract class ListeningStatsSummary with _$ListeningStatsSummary {
  const factory ListeningStatsSummary({
    @Default(0) double totalTimeSeconds,
    @Default(0) double todaySeconds,
    @Default(0) int itemsFinishedCount,
    @Default(<String, double>{}) Map<String, double> dailySeconds,
    @Default(<String, double>{}) Map<String, double> weekdaySeconds,
    @Default(<String, ListeningStatItem>{}) Map<String, ListeningStatItem> topItems,
  }) = _ListeningStatsSummary;

  factory ListeningStatsSummary.fromJson(Map<String, dynamic> json) => _$ListeningStatsSummaryFromJson(json);
}

@freezed
abstract class ListeningSessionRecord with _$ListeningSessionRecord {
  const factory ListeningSessionRecord({
    required String id,
    required String itemId,
    String? episodeId,
    @Default('') String title,
    String? author,
    @Default(0) double startPositionSeconds,
    @Default(0) double endPositionSeconds,
    @Default(0) double durationSeconds,
    @Default(0) double timeListeningSeconds,
    int? startedAtEpochMs,
    int? endedAtEpochMs,
    int? updatedAtEpochMs,
    String? deviceName,
    String? playMethod,
    @Default(false) bool isEditable,
  }) = _ListeningSessionRecord;

  factory ListeningSessionRecord.fromJson(Map<String, dynamic> json) => _$ListeningSessionRecordFromJson(json);
}

@freezed
abstract class YearInReviewSummary with _$YearInReviewSummary {
  const factory YearInReviewSummary({
    required int year,
    @Default(0) double totalTimeSeconds,
    @Default(0) int booksFinished,
    @Default(<ListeningStatItem>[]) List<ListeningStatItem> topItems,
    @Default(<String, double>{}) Map<String, double> topAuthors,
    @Default(<String, double>{}) Map<String, double> dailySeconds,
    @Default(<String, double>{}) Map<String, double> weekdaySeconds,
  }) = _YearInReviewSummary;

  factory YearInReviewSummary.fromJson(Map<String, dynamic> json) => _$YearInReviewSummaryFromJson(json);
}

@freezed
abstract class ListeningGoalStatus with _$ListeningGoalStatus {
  const factory ListeningGoalStatus({
    required int year,
    int? targetBooksPerYear,
    @Default(0) int finishedCount,
    int? updatedAtEpochMs,
  }) = _ListeningGoalStatus;

  factory ListeningGoalStatus.fromJson(Map<String, dynamic> json) => _$ListeningGoalStatusFromJson(json);
}

@freezed
abstract class DailyListeningDay with _$DailyListeningDay {
  const factory DailyListeningDay({required String date, @Default(0) double listenedSeconds}) = _DailyListeningDay;

  factory DailyListeningDay.fromJson(Map<String, dynamic> json) => _$DailyListeningDayFromJson(json);
}

@freezed
abstract class DailyListeningRange with _$DailyListeningRange {
  const factory DailyListeningRange({
    required String range,
    required String fromDate,
    required String toDate,
    String? timezone,
    int? utcOffsetSeconds,
    @Default(<DailyListeningDay>[]) List<DailyListeningDay> days,
  }) = _DailyListeningRange;

  factory DailyListeningRange.fromJson(Map<String, dynamic> json) => _$DailyListeningRangeFromJson(json);
}
