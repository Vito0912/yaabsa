// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListeningStatItem _$ListeningStatItemFromJson(Map<String, dynamic> json) => _ListeningStatItem(
  itemId: json['itemId'] as String,
  title: json['title'] as String? ?? '',
  author: json['author'] as String?,
  timeListeningSeconds: (json['timeListeningSeconds'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$ListeningStatItemToJson(_ListeningStatItem instance) => <String, dynamic>{
  'itemId': instance.itemId,
  'title': instance.title,
  'author': instance.author,
  'timeListeningSeconds': instance.timeListeningSeconds,
};

_ListeningStatsSummary _$ListeningStatsSummaryFromJson(Map<String, dynamic> json) => _ListeningStatsSummary(
  totalTimeSeconds: (json['totalTimeSeconds'] as num?)?.toDouble() ?? 0,
  todaySeconds: (json['todaySeconds'] as num?)?.toDouble() ?? 0,
  itemsFinishedCount: (json['itemsFinishedCount'] as num?)?.toInt() ?? 0,
  dailySeconds:
      (json['dailySeconds'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toDouble())) ??
      const <String, double>{},
  weekdaySeconds:
      (json['weekdaySeconds'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toDouble())) ??
      const <String, double>{},
  topItems:
      (json['topItems'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, ListeningStatItem.fromJson(e as Map<String, dynamic>)),
      ) ??
      const <String, ListeningStatItem>{},
);

Map<String, dynamic> _$ListeningStatsSummaryToJson(_ListeningStatsSummary instance) => <String, dynamic>{
  'totalTimeSeconds': instance.totalTimeSeconds,
  'todaySeconds': instance.todaySeconds,
  'itemsFinishedCount': instance.itemsFinishedCount,
  'dailySeconds': instance.dailySeconds,
  'weekdaySeconds': instance.weekdaySeconds,
  'topItems': instance.topItems,
};

_ListeningSessionRecord _$ListeningSessionRecordFromJson(Map<String, dynamic> json) => _ListeningSessionRecord(
  id: json['id'] as String,
  itemId: json['itemId'] as String,
  episodeId: json['episodeId'] as String?,
  title: json['title'] as String? ?? '',
  author: json['author'] as String?,
  startPositionSeconds: (json['startPositionSeconds'] as num?)?.toDouble() ?? 0,
  endPositionSeconds: (json['endPositionSeconds'] as num?)?.toDouble() ?? 0,
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble() ?? 0,
  timeListeningSeconds: (json['timeListeningSeconds'] as num?)?.toDouble() ?? 0,
  startedAtEpochMs: (json['startedAtEpochMs'] as num?)?.toInt(),
  endedAtEpochMs: (json['endedAtEpochMs'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
  deviceName: json['deviceName'] as String?,
  playMethod: json['playMethod'] as String?,
  isEditable: json['isEditable'] as bool? ?? false,
);

Map<String, dynamic> _$ListeningSessionRecordToJson(_ListeningSessionRecord instance) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'episodeId': instance.episodeId,
  'title': instance.title,
  'author': instance.author,
  'startPositionSeconds': instance.startPositionSeconds,
  'endPositionSeconds': instance.endPositionSeconds,
  'durationSeconds': instance.durationSeconds,
  'timeListeningSeconds': instance.timeListeningSeconds,
  'startedAtEpochMs': instance.startedAtEpochMs,
  'endedAtEpochMs': instance.endedAtEpochMs,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
  'deviceName': instance.deviceName,
  'playMethod': instance.playMethod,
  'isEditable': instance.isEditable,
};

_YearInReviewSummary _$YearInReviewSummaryFromJson(Map<String, dynamic> json) => _YearInReviewSummary(
  year: (json['year'] as num).toInt(),
  totalTimeSeconds: (json['totalTimeSeconds'] as num?)?.toDouble() ?? 0,
  booksFinished: (json['booksFinished'] as num?)?.toInt() ?? 0,
  topItems:
      (json['topItems'] as List<dynamic>?)
          ?.map((e) => ListeningStatItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ListeningStatItem>[],
  topAuthors:
      (json['topAuthors'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toDouble())) ??
      const <String, double>{},
  dailySeconds:
      (json['dailySeconds'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toDouble())) ??
      const <String, double>{},
  weekdaySeconds:
      (json['weekdaySeconds'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toDouble())) ??
      const <String, double>{},
);

Map<String, dynamic> _$YearInReviewSummaryToJson(_YearInReviewSummary instance) => <String, dynamic>{
  'year': instance.year,
  'totalTimeSeconds': instance.totalTimeSeconds,
  'booksFinished': instance.booksFinished,
  'topItems': instance.topItems,
  'topAuthors': instance.topAuthors,
  'dailySeconds': instance.dailySeconds,
  'weekdaySeconds': instance.weekdaySeconds,
};

_ListeningGoalStatus _$ListeningGoalStatusFromJson(Map<String, dynamic> json) => _ListeningGoalStatus(
  year: (json['year'] as num).toInt(),
  targetBooksPerYear: (json['targetBooksPerYear'] as num?)?.toInt(),
  finishedCount: (json['finishedCount'] as num?)?.toInt() ?? 0,
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$ListeningGoalStatusToJson(_ListeningGoalStatus instance) => <String, dynamic>{
  'year': instance.year,
  'targetBooksPerYear': instance.targetBooksPerYear,
  'finishedCount': instance.finishedCount,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
};

_DailyListeningDay _$DailyListeningDayFromJson(Map<String, dynamic> json) => _DailyListeningDay(
  date: json['date'] as String,
  listenedSeconds: (json['listenedSeconds'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$DailyListeningDayToJson(_DailyListeningDay instance) => <String, dynamic>{
  'date': instance.date,
  'listenedSeconds': instance.listenedSeconds,
};

_DailyListeningRange _$DailyListeningRangeFromJson(Map<String, dynamic> json) => _DailyListeningRange(
  range: json['range'] as String,
  fromDate: json['fromDate'] as String,
  toDate: json['toDate'] as String,
  timezone: json['timezone'] as String?,
  utcOffsetSeconds: (json['utcOffsetSeconds'] as num?)?.toInt(),
  days:
      (json['days'] as List<dynamic>?)?.map((e) => DailyListeningDay.fromJson(e as Map<String, dynamic>)).toList() ??
      const <DailyListeningDay>[],
);

Map<String, dynamic> _$DailyListeningRangeToJson(_DailyListeningRange instance) => <String, dynamic>{
  'range': instance.range,
  'fromDate': instance.fromDate,
  'toDate': instance.toDate,
  'timezone': instance.timezone,
  'utcOffsetSeconds': instance.utcOffsetSeconds,
  'days': instance.days,
};
