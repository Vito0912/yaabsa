import 'package:backend_core/backend_core.dart';
import 'package:backend_storyteller/src/wire/storyteller_position_dto.dart';

MediaProgressRecord mapStorytellerPositionToMediaProgress({
  required String itemId,
  required StorytellerPositionDto dto,
  String? statusName,
}) {
  final locator = dto.locator.toCore();
  final totalProgression = (locator.locations?.totalProgression ?? locator.locations?.progression ?? 0).clamp(0.0, 1.0);
  final locationString = _extractLocationString(locator);

  final normalizedStatus = statusName?.trim().toLowerCase() ?? '';
  final isFinished = normalizedStatus == 'read' || normalizedStatus == 'finished' || totalProgression >= 0.999;

  return MediaProgressRecord(
    itemId: itemId,
    document: DocumentProgress(location: locationString, fraction: totalProgression),
    isFinished: isFinished,
    updatedAtEpochMs: dto.timestampMs,
  );
}

String _extractLocationString(DocumentLocator locator) {
  final fragments = locator.locations?.fragments;
  if (fragments != null) {
    for (final fragment in fragments) {
      if (fragment.startsWith('epubcfi(')) {
        return fragment;
      }
    }
  }

  return locator.href;
}
