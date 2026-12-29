import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_processing_dto.freezed.dart';
part 'storyteller_processing_dto.g.dart';

@freezed
abstract class StorytellerProcessingDto with _$StorytellerProcessingDto {
  const factory StorytellerProcessingDto({
    @JsonKey(fromJson: jsonIntFromDynamic) int? enqueued,
    @JsonKey(fromJson: jsonIntFromDynamic) int? skipped,
  }) = _StorytellerProcessingDto;

  factory StorytellerProcessingDto.fromJson(Map<String, dynamic> json) => _$StorytellerProcessingDtoFromJson(json);
}
