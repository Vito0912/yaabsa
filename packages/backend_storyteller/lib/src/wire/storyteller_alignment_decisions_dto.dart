import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_alignment_decisions_dto.freezed.dart';
part 'storyteller_alignment_decisions_dto.g.dart';

enum StorytellerJudgment { excluded, included, approved }

@freezed
abstract class StorytellerAudioExclusionDto with _$StorytellerAudioExclusionDto {
  const factory StorytellerAudioExclusionDto({required String track, required double? start, required double? end}) =
      _StorytellerAudioExclusionDto;

  factory StorytellerAudioExclusionDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerAudioExclusionDtoFromJson(json);
}

@freezed
abstract class StorytellerAlignmentDecisionDto with _$StorytellerAlignmentDecisionDto {
  const factory StorytellerAlignmentDecisionDto({
    required Map<String, StorytellerJudgment> chapters,
    @JsonKey(toJson: _encodeAudio) required List<StorytellerAudioExclusionDto> audio,
  }) = _StorytellerAlignmentDecisionDto;

  factory StorytellerAlignmentDecisionDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerAlignmentDecisionDtoFromJson(json);
}

List<Map<String, dynamic>> _encodeAudio(List<StorytellerAudioExclusionDto> audio) {
  return [for (final range in audio) range.toJson()];
}
