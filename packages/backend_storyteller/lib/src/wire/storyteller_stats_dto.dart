import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_stats_dto.freezed.dart';
part 'storyteller_stats_dto.g.dart';

@freezed
abstract class StorytellerStatsDto with _$StorytellerStatsDto {
  const factory StorytellerStatsDto({
    @JsonKey(fromJson: jsonIntFromDynamic) int? inLibrary,
    @JsonKey(fromJson: jsonIntFromDynamic) int? authors,
    @JsonKey(fromJson: jsonIntFromDynamic) int? tags,
    @JsonKey(fromJson: jsonIntFromDynamic) int? inProgress,
    @JsonKey(fromJson: jsonIntFromDynamic) int? finishedThisYear,
  }) = _StorytellerStatsDto;

  factory StorytellerStatsDto.fromJson(Map<String, dynamic> json) => _$StorytellerStatsDtoFromJson(json);
}
