import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_progress_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloListeningSyncService implements BackendListeningSyncService {
  AudioSiloListeningSyncService({required this._client, this._serverCapabilitiesProvider});

  final BackendDioClient _client;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;

  @override
  Future<ListeningSyncBatchResult> syncEvents({
    required String deviceId,
    required List<ListeningSyncEvent> events,
    String? sentAtIso,
    double? clockOffsetSeconds,
  }) async {
    final eventPayloads = <Map<String, dynamic>>[];
    for (final event in events) {
      final ref = requireAudioSiloRef(event.itemId);
      eventPayloads.add(<String, dynamic>{
        'id': event.id,
        'kind': event.kind,
        'library_id': libraryIdForBody(ref.libraryId),
        'path': ref.relPath,
        if (event.fromPositionSeconds != null) 'from_pos': event.fromPositionSeconds,
        if (event.toPositionSeconds != null) 'to_pos': event.toPositionSeconds,
        if (event.durationSeconds != null) 'duration': event.durationSeconds,
        if (event.playbackSpeed != null) 'playback_speed': event.playbackSpeed,
        if (event.startedAtIso != null) 'started_at': event.startedAtIso,
        if (event.endedAtIso != null) 'ended_at': event.endedAtIso,
        if (event.atIso != null) 'at': event.atIso,
        if (event.startReason != null &&
            !(event.startReason == 'stay' && _serverCapabilitiesProvider?.call()?.listeningStay == false))
          'start': event.startReason,
        if (event.baseVersion != null) 'base_version': event.baseVersion,
      });
    }

    final body = <String, dynamic>{'device_id': deviceId, 'events': eventPayloads};
    if (clockOffsetSeconds != null) {
      body['clock_offset'] = clockOffsetSeconds;
    } else {
      body['sent_at'] = jsonNonEmptyString(sentAtIso) ?? DateTime.now().toUtc().toIso8601String();
    }

    final response = await _client.requestObject<AudioSiloSyncResponseDto>(
      '/api/v1/me/listening/sync',
      method: 'POST',
      data: body,
      fromJson: AudioSiloSyncResponseDto.fromJson,
      noCache: true,
    );

    final results = <ListeningSyncResultItem>[];
    for (final result in response.results) {
      final id = result.id;
      final status = result.status;
      if (id == null || status == null) {
        throw const BackendServerException('Missing listening sync result identity or status');
      }

      final acknowledged = const {'applied', 'duplicate', 'diverged', 'not_applied'}.contains(status);
      results.add(ListeningSyncResultItem(id: id, status: status, acknowledged: acknowledged, error: result.reason));
    }

    return ListeningSyncBatchResult(serverTimeIso: response.serverTime, results: results);
  }
}
