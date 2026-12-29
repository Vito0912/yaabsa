import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_progress_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_progress_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloProgressSyncService implements BackendProgressSyncService {
  AudioSiloProgressSyncService({required this._client});

  static const Duration _progressCacheTtl = Duration(seconds: 3);

  final BackendDioClient _client;
  List<AudioSiloProgressDto>? _cachedProgress;
  DateTime? _cachedProgressAt;
  Future<List<AudioSiloProgressDto>>? _inFlightProgress;

  void clearCache() {
    _cachedProgress = null;
    _cachedProgressAt = null;
  }

  Future<List<AudioSiloProgressDto>> fetchProgressDtos({bool forceRefresh = false, Future<void>? cancelled}) {
    if (cancelled != null) {
      return _fetchProgressFromServer(cancelled: cancelled);
    }

    final now = DateTime.now();
    if (!forceRefresh &&
        _cachedProgress != null &&
        _cachedProgressAt != null &&
        now.difference(_cachedProgressAt!) < _progressCacheTtl) {
      return Future<List<AudioSiloProgressDto>>.value(_cachedProgress!);
    }

    final existing = _inFlightProgress;
    if (!forceRefresh && existing != null) {
      return existing;
    }

    final request = _fetchProgressFromServer();
    _inFlightProgress = request;
    return request.whenComplete(() {
      if (identical(_inFlightProgress, request)) {
        _inFlightProgress = null;
      }
    });
  }

  Future<List<AudioSiloProgressDto>> _fetchProgressFromServer({Future<void>? cancelled}) async {
    final response = await _client.requestObject<AudioSiloProgressListResponseDto>(
      '/api/v1/me/progress',
      method: 'GET',
      fromJson: AudioSiloProgressListResponseDto.fromJson,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      noCache: true,
    );
    final result = List<AudioSiloProgressDto>.unmodifiable(response.progress);
    _cachedProgress = result;
    _cachedProgressAt = DateTime.now();
    return result;
  }

  @override
  Future<List<MediaProgressRecord>> fetchAllProgress() async {
    final progress = await fetchProgressDtos(forceRefresh: true);
    return progress.map(mapAudioSiloProgressDto).toList(growable: false);
  }

  @override
  Future<MediaProgressRecord?> fetchItemProgress({required String itemId, String? episodeId}) async {
    final ref = AudioSiloIdCodec.tryDecode(itemId);
    if (ref == null) {
      return null;
    }

    try {
      final response = await _client.requestObject<AudioSiloProgressSingleResponseDto>(
        '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/progress',
        method: 'GET',
        fromJson: AudioSiloProgressSingleResponseDto.fromJson,
        queryParameters: <String, dynamic>{'path': ref.relPath},
        noCache: true,
      );

      final dto = response.progress;
      if (dto == null) {
        return null;
      }

      return mapAudioSiloProgressDto(dto);
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<void> pushProgress(ProgressUpdateRequest update) async {
    final ref = AudioSiloIdCodec.tryDecode(update.itemId);
    if (ref == null) {
      return;
    }

    final durationSeconds = update.timed?.durationSeconds ?? 0;
    final positionSeconds = update.timed?.positionSeconds ?? 0;
    final isFinished = update.isFinished ?? (durationSeconds > 0 && positionSeconds >= durationSeconds);

    await _client.requestObject<AudioSiloProgressSingleResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/progress',
      method: 'PUT',
      fromJson: AudioSiloProgressSingleResponseDto.fromJson,
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: mapProgressUpdateToAudioSiloPut(
        positionSeconds: positionSeconds,
        durationSeconds: durationSeconds,
        finished: isFinished,
        updatedAtEpochMs: update.updatedAtEpochMs,
      ),
      noCache: true,
    );
    clearCache();
  }

  @override
  Future<void> setFinished({required String itemId, String? episodeId, required bool isFinished}) async {
    final ref = AudioSiloIdCodec.tryDecode(itemId);
    if (ref == null) {
      return;
    }

    final existing = await fetchItemProgress(itemId: itemId, episodeId: episodeId);
    final durationSeconds = existing?.durationSeconds ?? 0;
    final positionSeconds = isFinished ? durationSeconds : 0.0;

    await _client.requestObject<AudioSiloProgressSingleResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/progress',
      method: 'PUT',
      fromJson: AudioSiloProgressSingleResponseDto.fromJson,
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: mapProgressUpdateToAudioSiloPut(
        positionSeconds: positionSeconds,
        durationSeconds: durationSeconds,
        finished: isFinished,
      ),
      noCache: true,
    );
    clearCache();
  }
}
