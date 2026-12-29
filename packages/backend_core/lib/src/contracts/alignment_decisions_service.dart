import 'package:freezed_annotation/freezed_annotation.dart';

part 'alignment_decisions_service.freezed.dart';

@freezed
abstract class AlignmentDecisionItem with _$AlignmentDecisionItem {
  const factory AlignmentDecisionItem({
    required String id,
    required String label,
    required bool excluded,
    @Default(false) bool approved,
    @Default('') String kind,
  }) = _AlignmentDecisionItem;
}

@freezed
abstract class AlignmentAudioExclusion with _$AlignmentAudioExclusion {
  const factory AlignmentAudioExclusion({required String track, double? startSeconds, double? endSeconds}) =
      _AlignmentAudioExclusion;
}

@freezed
abstract class AlignmentDecisions with _$AlignmentDecisions {
  const factory AlignmentDecisions({
    @Default(<AlignmentDecisionItem>[]) List<AlignmentDecisionItem> chapters,
    @Default(<AlignmentAudioExclusion>[]) List<AlignmentAudioExclusion> audio,
  }) = _AlignmentDecisions;
}

abstract interface class BackendAlignmentDecisionsService {
  Future<AlignmentDecisions> getDecisions(String itemId);

  Future<void> saveDecisions({required String itemId, required AlignmentDecisions decisions});
}
