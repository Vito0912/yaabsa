import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_progress_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_progress_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloProgressEditService implements BackendProgressEditService {
  AudioSiloProgressEditService({required this._client});

  final BackendDioClient _client;

  @override
  Future<MediaProgressRecord> editProgress({
    required String itemId,
    String? episodeId,
    double? positionSeconds,
    double? durationSeconds,
    bool? isFinished,
    bool? hideFromContinueListening,
  }) async {
    final ref = requireAudioSiloRef(itemId);
    final body = <String, dynamic>{'finished': ?isFinished, 'position': ?positionSeconds};

    final response = await _client.requestObject<AudioSiloProgressSingleResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/progress',
      method: 'PATCH',
      fromJson: AudioSiloProgressSingleResponseDto.fromJson,
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: body,
      noCache: true,
    );

    final dto = response.progress;
    if (dto == null) {
      throw const BackendServerException('AudioSilo progress edit response missing progress');
    }

    return mapAudioSiloProgressDto(dto);
  }

  @override
  Future<void> deleteProgress({required String itemId, String? episodeId}) {
    throw UnsupportedError('AudioSilo does not support deleting progress records');
  }
}
