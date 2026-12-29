import 'package:backend_abs/src/wire/abs_progress_dto.dart';
import 'package:backend_core/backend_core.dart';

MediaProgressRecord mapAbsMediaProgressDto(AbsMediaProgressDto dto) {
  return MediaProgressRecord(
    id: dto.id,
    itemId: dto.libraryItemId ?? dto.itemId ?? '',
    episodeId: dto.episodeId,
    reportedFraction: dto.progress,
    timed: (dto.currentTime > 0 || dto.duration > 0)
        ? TimedProgress(positionSeconds: dto.currentTime, durationSeconds: dto.duration)
        : null,
    document: (dto.ebookLocation != null || (dto.ebookProgress != null && dto.ebookProgress! > 0))
        ? DocumentProgress(location: dto.ebookLocation, fraction: dto.ebookProgress ?? 0)
        : null,
    isFinished: dto.isFinished,
    hideFromContinueListening: dto.hideFromContinueListening,
    startedAtEpochMs: dto.startedAt,
    finishedAtEpochMs: dto.finishedAt,
    updatedAtEpochMs: dto.lastUpdate ?? dto.updatedAt,
  );
}

Map<String, dynamic> mapProgressUpdateToAbsPatch(ProgressUpdateRequest update) {
  final payload = <String, dynamic>{};

  if (update.timed != null) {
    payload['currentTime'] = update.timed!.positionSeconds;
    payload['duration'] = update.timed!.durationSeconds;
    payload['progress'] = update.timed!.fraction;
  }

  if (update.isFinished != null) {
    payload['isFinished'] = update.isFinished;
  }

  if (update.hideFromContinueListening != null) {
    payload['hideFromContinueListening'] = update.hideFromContinueListening;
  }

  if (update.document != null) {
    if (update.document!.location != null) {
      payload['ebookLocation'] = update.document!.location;
    }
    payload['ebookProgress'] = update.document!.fraction;
  }

  return payload;
}

Map<String, dynamic> mapProgressUpdateToAbsSessionSync(ProgressUpdateRequest update) {
  return <String, dynamic>{
    'currentTime': update.timed?.positionSeconds ?? 0,
    'timeListened': update.timeListenedDeltaSeconds ?? 0,
    'duration': update.timed?.durationSeconds ?? 0,
  };
}
