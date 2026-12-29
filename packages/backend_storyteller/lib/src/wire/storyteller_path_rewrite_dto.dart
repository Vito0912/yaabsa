import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_path_rewrite_dto.freezed.dart';
part 'storyteller_path_rewrite_dto.g.dart';

@freezed
abstract class StorytellerRewriteDto with _$StorytellerRewriteDto {
  const factory StorytellerRewriteDto({StorytellerPreviewDto? preview, StorytellerRewriteResultDto? result}) =
      _StorytellerRewriteDto;

  factory StorytellerRewriteDto.fromJson(Map<String, dynamic> json) => _$StorytellerRewriteDtoFromJson(json);
}

@freezed
abstract class StorytellerPreviewDto with _$StorytellerPreviewDto {
  const factory StorytellerPreviewDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? from,
    @JsonKey(fromJson: jsonNonEmptyString) String? to,
    @Default(<StorytellerColumnDto>[]) List<StorytellerColumnDto> columns,
    @JsonKey(fromJson: jsonIntFromDynamic) int? totalMatches,
  }) = _StorytellerPreviewDto;

  factory StorytellerPreviewDto.fromJson(Map<String, dynamic> json) => _$StorytellerPreviewDtoFromJson(json);
}

@freezed
abstract class StorytellerColumnDto with _$StorytellerColumnDto {
  const factory StorytellerColumnDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? table,
    @JsonKey(fromJson: jsonNonEmptyString) String? column,
    @JsonKey(fromJson: jsonIntFromDynamic) int? matchCount,
    @JsonKey(fromJson: jsonIntFromDynamic) int? checkedCount,
    @JsonKey(fromJson: jsonIntFromDynamic) int? existingCount,
    @Default(<StorytellerSampleDto>[]) List<StorytellerSampleDto> samples,
  }) = _StorytellerColumnDto;

  factory StorytellerColumnDto.fromJson(Map<String, dynamic> json) => _$StorytellerColumnDtoFromJson(json);
}

@freezed
abstract class StorytellerSampleDto with _$StorytellerSampleDto {
  const factory StorytellerSampleDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? before,
    @JsonKey(fromJson: jsonNonEmptyString) String? after,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? targetExists,
  }) = _StorytellerSampleDto;

  factory StorytellerSampleDto.fromJson(Map<String, dynamic> json) => _$StorytellerSampleDtoFromJson(json);
}

@freezed
abstract class StorytellerRewriteResultDto with _$StorytellerRewriteResultDto {
  const factory StorytellerRewriteResultDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? from,
    @JsonKey(fromJson: jsonNonEmptyString) String? to,
    @Default(<StorytellerUpdateDto>[]) List<StorytellerUpdateDto> updated,
    @JsonKey(fromJson: jsonIntFromDynamic) int? totalUpdated,
  }) = _StorytellerRewriteResultDto;

  factory StorytellerRewriteResultDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerRewriteResultDtoFromJson(json);
}

@freezed
abstract class StorytellerUpdateDto with _$StorytellerUpdateDto {
  const factory StorytellerUpdateDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? table,
    @JsonKey(fromJson: jsonNonEmptyString) String? column,
    @JsonKey(fromJson: jsonIntFromDynamic) int? count,
  }) = _StorytellerUpdateDto;

  factory StorytellerUpdateDto.fromJson(Map<String, dynamic> json) => _$StorytellerUpdateDtoFromJson(json);
}
