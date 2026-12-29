import 'package:backend_abs/src/abs_capabilities_builder.dart';
import 'package:backend_abs/src/mappers/abs_progress_mapper.dart';
import 'package:backend_abs/src/wire/abs_progress_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsProgressSyncService implements BackendProgressSyncService, BackendProgressEditService {
  AbsProgressSyncService({required this._client, required this._serverVersionProvider});

  final BackendDioClient _client;
  final String? Function() _serverVersionProvider;

  @override
  Future<List<MediaProgressRecord>> fetchAllProgress() async {
    final useDedicatedRoute = supportsMediaProgressAndBookmarkRoutes(_serverVersionProvider());
    final route = useDedicatedRoute ? '/api/me/progress' : '/api/me';

    final dto = await _client.requestObject<AbsMediaProgressResponseDto>(
      route,
      method: 'GET',
      fromJson: AbsMediaProgressResponseDto.fromJson,
      noCache: true,
    );

    return dto.mediaProgress.map(mapAbsMediaProgressDto).toList(growable: false);
  }

  String _progressRoute({required String itemId, String? episodeId}) {
    final encodedItemId = Uri.encodeComponent(itemId);
    if (episodeId != null && episodeId.isNotEmpty) {
      return '/api/me/progress/$encodedItemId/${Uri.encodeComponent(episodeId)}';
    }

    return '/api/me/progress/$encodedItemId';
  }

  @override
  Future<MediaProgressRecord?> fetchItemProgress({required String itemId, String? episodeId}) async {
    final route = _progressRoute(itemId: itemId, episodeId: episodeId);

    try {
      final dto = await _client.requestObject<AbsMediaProgressDto>(
        route,
        method: 'GET',
        fromJson: AbsMediaProgressDto.fromJson,
        noCache: true,
      );

      return mapAbsMediaProgressDto(dto);
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<void> pushProgress(ProgressUpdateRequest update) async {
    if (update.sessionId != null && update.sessionId!.isNotEmpty) {
      await _client.request<dynamic>(
        '/api/session/${update.sessionId}/sync',
        method: 'POST',
        data: mapProgressUpdateToAbsSessionSync(update),
        noCache: true,
      );
      return;
    }

    final route = _progressRoute(itemId: update.itemId, episodeId: update.episodeId);

    await _client.request<dynamic>(route, method: 'PATCH', data: mapProgressUpdateToAbsPatch(update), noCache: true);
  }

  @override
  Future<void> setFinished({required String itemId, String? episodeId, required bool isFinished}) async {
    final route = _progressRoute(itemId: itemId, episodeId: episodeId);

    await _client.request<dynamic>(
      route,
      method: 'PATCH',
      data: <String, dynamic>{'isFinished': isFinished},
      noCache: true,
    );
  }

  @override
  Future<MediaProgressRecord> editProgress({
    required String itemId,
    String? episodeId,
    double? positionSeconds,
    double? durationSeconds,
    bool? isFinished,
    bool? hideFromContinueListening,
  }) async {
    final route = _progressRoute(itemId: itemId, episodeId: episodeId);

    final payload = <String, dynamic>{};
    if (positionSeconds != null) {
      payload['currentTime'] = positionSeconds;
    }
    if (durationSeconds != null) {
      payload['duration'] = durationSeconds;
    }
    if (positionSeconds != null && durationSeconds != null && durationSeconds > 0) {
      payload['progress'] = (positionSeconds / durationSeconds).clamp(0.0, 1.0);
    }
    if (isFinished != null) {
      payload['isFinished'] = isFinished;
    }
    if (hideFromContinueListening != null) {
      payload['hideFromContinueListening'] = hideFromContinueListening;
    }

    await _client.request<dynamic>(route, method: 'PATCH', data: payload, noCache: true);

    final refreshed = await fetchItemProgress(itemId: itemId, episodeId: episodeId);
    if (refreshed != null) {
      return refreshed;
    }

    return MediaProgressRecord(
      itemId: itemId,
      episodeId: episodeId,
      timed: (positionSeconds != null || durationSeconds != null)
          ? TimedProgress(positionSeconds: positionSeconds ?? 0, durationSeconds: durationSeconds ?? 0)
          : null,
      isFinished: isFinished ?? false,
      hideFromContinueListening: hideFromContinueListening ?? false,
    );
  }

  @override
  Future<void> deleteProgress({required String itemId, String? episodeId}) async {
    final existing = await fetchItemProgress(itemId: itemId, episodeId: episodeId);
    final progressId = existing?.id;
    if (progressId == null || progressId.isEmpty) {
      return;
    }

    await _client.request<dynamic>(
      '/api/me/progress/${Uri.encodeComponent(progressId)}',
      method: 'DELETE',
      noCache: true,
    );
  }
}
