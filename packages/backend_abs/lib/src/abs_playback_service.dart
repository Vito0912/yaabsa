import 'package:backend_abs/src/mappers/abs_item_mapper.dart';
import 'package:backend_abs/src/wire/abs_playback_session_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsPlaybackService implements BackendPlaybackService {
  AbsPlaybackService({
    required this._client,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
    required this._coverResolver,
  });

  final BackendDioClient _client;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;
  final AbsCoverResolver _coverResolver;

  @override
  Map<String, String> get currentRequestHeaders => _authHeadersProvider();

  @override
  Future<PlaybackSessionHandle> startPlayback(PlaybackStartRequest request) async {
    final route = request.episodeId != null && request.episodeId!.isNotEmpty
        ? '/api/items/${request.itemId}/play/${request.episodeId}'
        : '/api/items/${request.itemId}/play';

    final bodyData = <String, dynamic>{
      'deviceInfo': <String, dynamic>{
        'deviceId': ?request.deviceId,
        'clientName': ?request.clientName,
        'clientVersion': ?request.clientVersion,
        'manufacturer': ?request.manufacturer,
        'model': ?(request.deviceModel ?? request.deviceDisplayName),
        'sdkVersion': ?request.sdkVersion,
      },
      'forceDirectPlay': request.preferredPlayMode == PreferredPlayMode.directPlay,
      'forceTranscode': request.preferredPlayMode == PreferredPlayMode.transcode,
      'supportedMimeTypes': request.supportedMimeTypes,
      'mediaPlayer': request.mediaPlayer ?? 'yaabsa just_audio',
    };

    final dto = await _client.requestObject<AbsPlaybackSessionDto>(
      route,
      method: 'POST',
      fromJson: AbsPlaybackSessionDto.fromJson,
      data: bodyData,
      noCache: true,
    );

    final sessionId = dto.id ?? '';
    final itemId = dto.libraryItemId ?? request.itemId;
    final episodeId = dto.episodeId ?? request.episodeId;
    final baseUrl = _baseUrlProvider();
    final headers = currentRequestHeaders;

    final tracks = dto.audioTracks.indexed
        .map(
          (entry) => mapAbsAudioTrackDto(
            entry.$2,
            baseUrl: baseUrl,
            sessionId: sessionId,
            fallbackIndex: entry.$1,
            headers: headers,
          ),
        )
        .toList(growable: false);

    return PlaybackSessionHandle(
      playback: ResolvedPlayback(
        itemId: itemId,
        libraryId: dto.libraryId,
        episodeId: episodeId,
        playMethod: _mapPlayMethod(dto.playMethod),
        tracks: tracks,
        chapters: mapAbsChapterDtos(dto.chapters),
        durationSeconds: dto.duration,
        startPositionSeconds: dto.currentTime,
        cover: _coverResolver(itemId),
        title: dto.displayTitle,
        author: dto.displayAuthor,
      ),
      remoteSession: sessionId.isNotEmpty ? RemotePlaybackSession(sessionId: sessionId) : null,
    );
  }

  @override
  Future<void> closePlayback(PlaybackSessionHandle handle) async {
    final sessionId = handle.sessionId;
    if (!handle.isStatefulServerSession || sessionId == null || sessionId.isEmpty) {
      return;
    }

    await _client.request<dynamic>(
      '/api/session/$sessionId/close',
      method: 'POST',
      data: const <String, dynamic>{},
      noCache: true,
    );
  }

  PlayMethod _mapPlayMethod(int? rawPlayMethod) {
    switch (rawPlayMethod) {
      case 0:
        return PlayMethod.directPlay;
      case 1:
        return PlayMethod.directStream;
      case 2:
        return PlayMethod.transcode;
      case 3:
        return PlayMethod.local;
      default:
        return PlayMethod.directPlay;
    }
  }
}
