import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_alignment_decisions_dto.dart';

class StorytellerAlignmentDecisionsService implements BackendAlignmentDecisionsService {
  StorytellerAlignmentDecisionsService({required this._client});

  final BackendDioClient _client;

  String _path(String id) => '/api/v2/books/${Uri.encodeComponent(id)}/alignment-decisions';

  @override
  Future<AlignmentDecisions> getDecisions(String itemId) async {
    final dto = await _client.requestObject<StorytellerAlignmentDecisionDto>(
      _path(itemId),
      method: 'GET',
      noCache: true,
      fromJson: StorytellerAlignmentDecisionDto.fromJson,
    );

    return AlignmentDecisions(
      chapters: [
        for (final entry in dto.chapters.entries)
          AlignmentDecisionItem(
            id: entry.key,
            label: entry.key.split('/').last,
            excluded: entry.value == StorytellerJudgment.excluded,
            approved: entry.value == StorytellerJudgment.approved,
          ),
      ],
      audio: [
        for (final range in dto.audio)
          AlignmentAudioExclusion(track: range.track, startSeconds: range.start, endSeconds: range.end),
      ],
    );
  }

  StorytellerJudgment _judgment(AlignmentDecisionItem item) {
    if (item.excluded) {
      return StorytellerJudgment.excluded;
    }
    return item.approved ? StorytellerJudgment.approved : StorytellerJudgment.included;
  }

  @override
  Future<void> saveDecisions({required String itemId, required AlignmentDecisions decisions}) async {
    final dto = StorytellerAlignmentDecisionDto(
      chapters: {for (final item in decisions.chapters) item.id: _judgment(item)},
      audio: [
        for (final range in decisions.audio)
          StorytellerAudioExclusionDto(track: range.track, start: range.startSeconds, end: range.endSeconds),
      ],
    );

    await _client.requestObject<StorytellerAlignmentDecisionDto>(
      _path(itemId),
      method: 'PUT',
      data: dto.toJson(),
      fromJson: StorytellerAlignmentDecisionDto.fromJson,
      noCache: true,
    );
  }
}
