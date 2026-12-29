// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloHistoryPageDto _$AudioSiloHistoryPageDtoFromJson(Map<String, dynamic> json) => _AudioSiloHistoryPageDto(
  history:
      (json['history'] as List<dynamic>?)
          ?.map((e) => AudioSiloHistoryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloHistoryDto>[],
  nextCursor: jsonNonEmptyString(json['next_cursor']),
);

Map<String, dynamic> _$AudioSiloHistoryPageDtoToJson(_AudioSiloHistoryPageDto instance) => <String, dynamic>{
  'history': instance.history,
  'next_cursor': instance.nextCursor,
};

_AudioSiloHistoryDto _$AudioSiloHistoryDtoFromJson(Map<String, dynamic> json) => _AudioSiloHistoryDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  id: jsonStringFromDynamic(json['id']),
  fromPos: jsonDoubleFromDynamic(json['from_pos']),
  toPos: jsonDoubleFromDynamic(json['to_pos']),
  startedAt: jsonNonEmptyString(json['started_at']),
  endedAt: jsonNonEmptyString(json['ended_at']),
  book: json['book'] == null ? null : AudioSiloBookDto.fromJson(json['book'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloHistoryDtoToJson(_AudioSiloHistoryDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'id': instance.id,
  'from_pos': instance.fromPos,
  'to_pos': instance.toPos,
  'started_at': instance.startedAt,
  'ended_at': instance.endedAt,
  'book': instance.book,
};

_AudioSiloGoalStatusDto _$AudioSiloGoalStatusDtoFromJson(Map<String, dynamic> json) => _AudioSiloGoalStatusDto(
  year: jsonIntFromDynamic(json['year']),
  finished: jsonIntFromDynamic(json['finished']),
  goal: json['goal'] == null ? null : AudioSiloGoalDto.fromJson(json['goal'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloGoalStatusDtoToJson(_AudioSiloGoalStatusDto instance) => <String, dynamic>{
  'year': instance.year,
  'finished': instance.finished,
  'goal': instance.goal,
};

_AudioSiloGoalDto _$AudioSiloGoalDtoFromJson(Map<String, dynamic> json) => _AudioSiloGoalDto(
  booksPerYear: jsonIntFromDynamic(json['books_per_year']),
  updatedAt: jsonNonEmptyString(json['updated_at']),
);

Map<String, dynamic> _$AudioSiloGoalDtoToJson(_AudioSiloGoalDto instance) => <String, dynamic>{
  'books_per_year': instance.booksPerYear,
  'updated_at': instance.updatedAt,
};

_AudioSiloStatsResponseDto _$AudioSiloStatsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloStatsResponseDto(stats: AudioSiloStatsDto.fromJson(json['stats'] as Map<String, dynamic>));

Map<String, dynamic> _$AudioSiloStatsResponseDtoToJson(_AudioSiloStatsResponseDto instance) => <String, dynamic>{
  'stats': instance.stats,
};

_AudioSiloStatsDto _$AudioSiloStatsDtoFromJson(Map<String, dynamic> json) => _AudioSiloStatsDto(
  totals: AudioSiloTotalsDto.fromJson(json['totals'] as Map<String, dynamic>),
  days:
      (json['days'] as List<dynamic>?)?.map((e) => AudioSiloDayDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AudioSiloDayDto>[],
  hourWeekday:
      (json['hour_weekday'] as List<dynamic>?)
          ?.map((e) => (e as List<dynamic>).map((e) => (e as num).toDouble()).toList())
          .toList() ??
      const <List<double>>[],
  topBooks:
      (json['top_books'] as List<dynamic>?)
          ?.map((e) => AudioSiloTopBookDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloTopBookDto>[],
  topAuthors:
      (json['top_authors'] as List<dynamic>?)
          ?.map((e) => AudioSiloTopAuthorDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloTopAuthorDto>[],
);

Map<String, dynamic> _$AudioSiloStatsDtoToJson(_AudioSiloStatsDto instance) => <String, dynamic>{
  'totals': instance.totals,
  'days': instance.days,
  'hour_weekday': instance.hourWeekday,
  'top_books': instance.topBooks,
  'top_authors': instance.topAuthors,
};

_AudioSiloTotalsDto _$AudioSiloTotalsDtoFromJson(Map<String, dynamic> json) => _AudioSiloTotalsDto(
  listened: jsonDoubleFromDynamic(json['listened']),
  finished: jsonIntFromDynamic(json['finished']),
);

Map<String, dynamic> _$AudioSiloTotalsDtoToJson(_AudioSiloTotalsDto instance) => <String, dynamic>{
  'listened': instance.listened,
  'finished': instance.finished,
};

_AudioSiloDayDto _$AudioSiloDayDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloDayDto(date: jsonNonEmptyString(json['date']), listened: jsonDoubleFromDynamic(json['listened']));

Map<String, dynamic> _$AudioSiloDayDtoToJson(_AudioSiloDayDto instance) => <String, dynamic>{
  'date': instance.date,
  'listened': instance.listened,
};

_AudioSiloTopBookDto _$AudioSiloTopBookDtoFromJson(Map<String, dynamic> json) => _AudioSiloTopBookDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  title: jsonNonEmptyString(json['title']),
  author: jsonNonEmptyString(json['author']),
  listened: jsonDoubleFromDynamic(json['listened']),
);

Map<String, dynamic> _$AudioSiloTopBookDtoToJson(_AudioSiloTopBookDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'title': instance.title,
  'author': instance.author,
  'listened': instance.listened,
};

_AudioSiloTopAuthorDto _$AudioSiloTopAuthorDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloTopAuthorDto(name: jsonNonEmptyString(json['name']), listened: jsonDoubleFromDynamic(json['listened']));

Map<String, dynamic> _$AudioSiloTopAuthorDtoToJson(_AudioSiloTopAuthorDto instance) => <String, dynamic>{
  'name': instance.name,
  'listened': instance.listened,
};

_AudioSiloDailyListeningDto _$AudioSiloDailyListeningDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloDailyListeningDto(
      range: jsonNonEmptyString(json['range']),
      from: jsonNonEmptyString(json['from']),
      to: jsonNonEmptyString(json['to']),
      timezone: jsonNonEmptyString(json['timezone']),
      utcOffset: jsonIntFromDynamic(json['utc_offset']),
      days:
          (json['days'] as List<dynamic>?)?.map((e) => AudioSiloDayDto.fromJson(e as Map<String, dynamic>)).toList() ??
          const <AudioSiloDayDto>[],
    );

Map<String, dynamic> _$AudioSiloDailyListeningDtoToJson(_AudioSiloDailyListeningDto instance) => <String, dynamic>{
  'range': instance.range,
  'from': instance.from,
  'to': instance.to,
  'timezone': instance.timezone,
  'utc_offset': instance.utcOffset,
  'days': instance.days,
};
