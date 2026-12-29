// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_episode_batch_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsEpisodeBatchDto _$AbsEpisodeBatchDtoFromJson(Map<String, dynamic> json) => _AbsEpisodeBatchDto(
  episodes: (json['episodes'] as List<dynamic>).map((e) => Episode.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$AbsEpisodeBatchDtoToJson(_AbsEpisodeBatchDto instance) => <String, dynamic>{
  'episodes': instance.episodes,
};
