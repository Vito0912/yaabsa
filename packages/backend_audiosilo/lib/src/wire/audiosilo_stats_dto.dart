import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_stats_dto.freezed.dart';
part 'audiosilo_stats_dto.g.dart';

@freezed
abstract class AudioSiloHistoryPageDto with _$AudioSiloHistoryPageDto {
  const factory AudioSiloHistoryPageDto({
    @Default(<AudioSiloHistoryDto>[]) List<AudioSiloHistoryDto> history,
    @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor,
  }) = _AudioSiloHistoryPageDto;

  factory AudioSiloHistoryPageDto.fromJson(Map<String, dynamic> json) => _$AudioSiloHistoryPageDtoFromJson(json);
}

@freezed
abstract class AudioSiloHistoryDto with _$AudioSiloHistoryDto {
  const factory AudioSiloHistoryDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic) double? fromPos,
    @JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic) double? toPos,
    @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) String? startedAt,
    @JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString) String? endedAt,
    AudioSiloBookDto? book,
  }) = _AudioSiloHistoryDto;

  factory AudioSiloHistoryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloHistoryDtoFromJson(json);
}

@freezed
abstract class AudioSiloGoalStatusDto with _$AudioSiloGoalStatusDto {
  const factory AudioSiloGoalStatusDto({
    @JsonKey(fromJson: jsonIntFromDynamic) int? year,
    @JsonKey(fromJson: jsonIntFromDynamic) int? finished,
    AudioSiloGoalDto? goal,
  }) = _AudioSiloGoalStatusDto;

  factory AudioSiloGoalStatusDto.fromJson(Map<String, dynamic> json) => _$AudioSiloGoalStatusDtoFromJson(json);
}

@freezed
abstract class AudioSiloGoalDto with _$AudioSiloGoalDto {
  const factory AudioSiloGoalDto({
    @JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic) int? booksPerYear,
    @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,
  }) = _AudioSiloGoalDto;

  factory AudioSiloGoalDto.fromJson(Map<String, dynamic> json) => _$AudioSiloGoalDtoFromJson(json);
}

@freezed
abstract class AudioSiloStatsResponseDto with _$AudioSiloStatsResponseDto {
  const factory AudioSiloStatsResponseDto({required AudioSiloStatsDto stats}) = _AudioSiloStatsResponseDto;

  factory AudioSiloStatsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloStatsResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloStatsDto with _$AudioSiloStatsDto {
  const factory AudioSiloStatsDto({
    required AudioSiloTotalsDto totals,
    @Default(<AudioSiloDayDto>[]) List<AudioSiloDayDto> days,
    @JsonKey(name: 'hour_weekday') @Default(<List<double>>[]) List<List<double>> hourWeekday,
    @JsonKey(name: 'top_books') @Default(<AudioSiloTopBookDto>[]) List<AudioSiloTopBookDto> topBooks,
    @JsonKey(name: 'top_authors') @Default(<AudioSiloTopAuthorDto>[]) List<AudioSiloTopAuthorDto> topAuthors,
  }) = _AudioSiloStatsDto;

  factory AudioSiloStatsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloStatsDtoFromJson(json);
}

@freezed
abstract class AudioSiloTotalsDto with _$AudioSiloTotalsDto {
  const factory AudioSiloTotalsDto({
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? listened,
    @JsonKey(fromJson: jsonIntFromDynamic) int? finished,
  }) = _AudioSiloTotalsDto;

  factory AudioSiloTotalsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloTotalsDtoFromJson(json);
}

@freezed
abstract class AudioSiloDayDto with _$AudioSiloDayDto {
  const factory AudioSiloDayDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? date,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? listened,
  }) = _AudioSiloDayDto;

  factory AudioSiloDayDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDayDtoFromJson(json);
}

@freezed
abstract class AudioSiloTopBookDto with _$AudioSiloTopBookDto {
  const factory AudioSiloTopBookDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? author,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? listened,
  }) = _AudioSiloTopBookDto;

  factory AudioSiloTopBookDto.fromJson(Map<String, dynamic> json) => _$AudioSiloTopBookDtoFromJson(json);
}

@freezed
abstract class AudioSiloTopAuthorDto with _$AudioSiloTopAuthorDto {
  const factory AudioSiloTopAuthorDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? listened,
  }) = _AudioSiloTopAuthorDto;

  factory AudioSiloTopAuthorDto.fromJson(Map<String, dynamic> json) => _$AudioSiloTopAuthorDtoFromJson(json);
}

@freezed
abstract class AudioSiloDailyListeningDto with _$AudioSiloDailyListeningDto {
  const factory AudioSiloDailyListeningDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? range,
    @JsonKey(fromJson: jsonNonEmptyString) String? from,
    @JsonKey(fromJson: jsonNonEmptyString) String? to,
    @JsonKey(fromJson: jsonNonEmptyString) String? timezone,
    @JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic) int? utcOffset,
    @Default(<AudioSiloDayDto>[]) List<AudioSiloDayDto> days,
  }) = _AudioSiloDailyListeningDto;

  factory AudioSiloDailyListeningDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDailyListeningDtoFromJson(json);
}
