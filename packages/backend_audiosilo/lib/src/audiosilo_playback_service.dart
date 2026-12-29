import 'package:backend_audiosilo/src/audiosilo_library_service.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_core/backend_core.dart';

class AudioSiloPlaybackService implements BackendPlaybackService {
  AudioSiloPlaybackService({
    required this._libraries,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
    required this._coverResolver,
  });

  final AudioSiloLibraryService _libraries;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;
  final AudioSiloCoverResolver _coverResolver;

  @override
  Map<String, String> get currentRequestHeaders => _authHeadersProvider();

  @override
  Future<PlaybackSessionHandle> startPlayback(PlaybackStartRequest request) async {
    final ref = requireAudioSiloRef(request.itemId);
    final item = await _libraries.getItemDetails(request.itemId);
    final chaptersResponse = await _libraries.fetchChapters(ref);
    final headers = currentRequestHeaders;

    final useTranscode = switch (request.preferredPlayMode) {
      PreferredPlayMode.transcode => true,
      PreferredPlayMode.directPlay => false,
      PreferredPlayMode.auto => chaptersResponse.directPlayable == false,
    };

    final tracks = buildAudioSiloTracks(
      libraryId: ref.libraryId,
      files: chaptersResponse.files,
      baseUrl: _baseUrlProvider(),
      headers: headers,
      fallbackCodec: chaptersResponse.codec,
      transcode: useTranscode,
    );

    final chapters = mapAudioSiloChapterDtos(chaptersResponse.chapters);
    final durationSeconds = chaptersResponse.duration ?? item.durationSeconds ?? 0;

    return PlaybackSessionHandle(
      playback: ResolvedPlayback(
        itemId: request.itemId,
        libraryId: ref.libraryId,
        episodeId: request.episodeId,
        playMethod: useTranscode ? PlayMethod.transcode : PlayMethod.directPlay,
        tracks: tracks,
        chapters: chapters,
        durationSeconds: durationSeconds,
        startPositionSeconds: 0,
        cover: _coverResolver(request.itemId, coverToken: item.coverVersion),
        title: item.title,
        author: item.creatorDisplay,
      ),
      remoteSession: null,
    );
  }

  @override
  Future<void> closePlayback(PlaybackSessionHandle handle) async {}
}
