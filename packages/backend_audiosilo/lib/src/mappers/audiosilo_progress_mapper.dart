import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_progress_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

MediaProgressRecord mapAudioSiloProgressDto(AudioSiloProgressDto dto) {
  final libraryId = dto.libraryId ?? '';
  final relPath = dto.path ?? '';
  final itemId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath);
  return MediaProgressRecord(
    id: itemId,
    itemId: itemId,
    timed: TimedProgress(positionSeconds: dto.position, durationSeconds: dto.duration),
    isFinished: dto.finished,
    startedAtEpochMs: parseIsoEpochMs(dto.startedAt),
    finishedAtEpochMs: parseIsoEpochMs(dto.finishedAt),
    updatedAtEpochMs: parseIsoEpochMs(dto.updatedAt),
  );
}

Map<String, dynamic> mapProgressUpdateToAudioSiloPut({
  required double positionSeconds,
  required double durationSeconds,
  required bool finished,
  int version = 0,
  String? deviceId,
  int? updatedAtEpochMs,
}) {
  final timestamp = updatedAtEpochMs == null
      ? DateTime.now().toUtc().toIso8601String()
      : DateTime.fromMillisecondsSinceEpoch(updatedAtEpochMs, isUtc: true).toIso8601String();

  return <String, dynamic>{
    'position': positionSeconds,
    'duration': durationSeconds,
    'finished': finished,
    'version': version,
    'updated_at': timestamp,
    'device_id': ?deviceId,
  };
}
