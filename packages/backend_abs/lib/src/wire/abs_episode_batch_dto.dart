import 'package:backend_abs/api/library_items/episode.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'abs_episode_batch_dto.freezed.dart';
part 'abs_episode_batch_dto.g.dart';

@freezed
abstract class AbsEpisodeBatchDto with _$AbsEpisodeBatchDto {
  const factory AbsEpisodeBatchDto({required List<Episode> episodes}) = _AbsEpisodeBatchDto;

  factory AbsEpisodeBatchDto.fromJson(Map<String, dynamic> json) => _$AbsEpisodeBatchDtoFromJson(json);
}
