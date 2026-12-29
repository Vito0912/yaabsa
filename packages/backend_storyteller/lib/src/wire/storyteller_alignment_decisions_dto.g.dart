// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_alignment_decisions_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerAudioExclusionDto _$StorytellerAudioExclusionDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerAudioExclusionDto(
      track: json['track'] as String,
      start: (json['start'] as num?)?.toDouble(),
      end: (json['end'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$StorytellerAudioExclusionDtoToJson(_StorytellerAudioExclusionDto instance) => <String, dynamic>{
  'track': instance.track,
  'start': instance.start,
  'end': instance.end,
};

_StorytellerAlignmentDecisionDto _$StorytellerAlignmentDecisionDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerAlignmentDecisionDto(
      chapters: (json['chapters'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, $enumDecode(_$StorytellerJudgmentEnumMap, e)),
      ),
      audio: (json['audio'] as List<dynamic>)
          .map((e) => StorytellerAudioExclusionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StorytellerAlignmentDecisionDtoToJson(_StorytellerAlignmentDecisionDto instance) =>
    <String, dynamic>{
      'chapters': instance.chapters.map((k, e) => MapEntry(k, _$StorytellerJudgmentEnumMap[e]!)),
      'audio': _encodeAudio(instance.audio),
    };

const _$StorytellerJudgmentEnumMap = {
  StorytellerJudgment.excluded: 'excluded',
  StorytellerJudgment.included: 'included',
  StorytellerJudgment.approved: 'approved',
};
