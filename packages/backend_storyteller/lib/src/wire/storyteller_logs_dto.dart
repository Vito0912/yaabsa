import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_logs_dto.freezed.dart';
part 'storyteller_logs_dto.g.dart';

List<String> _parseLogLines(Object? rawLines) {
  if (rawLines is! List) {
    return const <String>[];
  }

  return List<String>.unmodifiable(rawLines.whereType<String>().toList(growable: false));
}

List<String> _parseAvailableDates(Object? rawDates) {
  if (rawDates is! List) {
    return const <String>[];
  }

  return List<String>.unmodifiable(rawDates.map(jsonNonEmptyString).whereType<String>().toList(growable: false));
}

@freezed
abstract class StorytellerLogsResponseDto with _$StorytellerLogsResponseDto {
  const factory StorytellerLogsResponseDto({
    @JsonKey(fromJson: _parseLogLines) @Default(<String>[]) List<String> lines,
    @JsonKey(fromJson: jsonNonEmptyString) String? date,
    @JsonKey(fromJson: _parseAvailableDates) @Default(<String>[]) List<String> availableDates,
    @JsonKey(fromJson: jsonIntFromDynamic) int? totalBytes,
  }) = _StorytellerLogsResponseDto;

  factory StorytellerLogsResponseDto.fromJson(Map<String, dynamic> json) => _$StorytellerLogsResponseDtoFromJson(json);
}
