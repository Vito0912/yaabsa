import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/mappers/storyteller_item_mapper.dart';
import 'package:backend_storyteller/src/storyteller_library_service.dart';
import 'package:backend_storyteller/src/wire/storyteller_playback_dto.dart';

class StorytellerPlaybackService implements BackendPlaybackService {
  StorytellerPlaybackService({
    required this._client,
    required this._libraries,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
    required this._coverResolver,
  });

  final BackendDioClient _client;
  final StorytellerLibraryService _libraries;
  String? _manifestItemId;
  StorytellerAudioManifestDto? _manifest;

  Future<List<MediaTrack>> audioTracks(String itemId, {bool refresh = false}) async {
    final path = '/api/v2/books/${Uri.encodeComponent(itemId)}/listen';
    var manifest = _manifest;
    if (refresh || manifest == null || _manifestItemId != itemId) {
      manifest = await _client.requestObject<StorytellerAudioManifestDto>(
        '$path/manifest.json',
        method: 'GET',
        fromJson: StorytellerAudioManifestDto.fromJson,
        noCache: refresh,
      );
      _manifestItemId = itemId;
      _manifest = manifest;
    }

    final root = joinUrlPath(_baseUrlProvider(), path);
    final headers = currentRequestHeaders;
    final tracks = <MediaTrack>[];
    var offset = 0.0;
    for (final (index, link) in manifest.readingOrder.indexed) {
      final href = link.href;
      final duration = link.duration;
      if (href == null || duration == null || duration <= 0) {
        throw const BackendServerException('Invalid Storyteller audio link');
      }
      final uri = Uri.tryParse(href);
      if (uri == null ||
          uri.hasScheme ||
          uri.hasAuthority ||
          uri.path.startsWith('/') ||
          uri.pathSegments.any((segment) => segment == '..' || segment.contains('/'))) {
        throw const BackendServerException('Invalid Storyteller track path');
      }

      tracks.add(
        MediaTrack(
          index: index,
          title: link.title ?? 'Track ${index + 1}',
          streamUri: joinUrlPath(root, href),
          headers: headers,
          durationSeconds: duration,
          startOffsetSeconds: offset,
          mimeType: link.type,
          fileId: href,
        ),
      );
      offset += duration;
    }
    if (tracks.isEmpty) {
      throw const BackendNotFoundException('No Storyteller audio tracks');
    }
    return List.unmodifiable(tracks);
  }

  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;
  final StorytellerCoverResolver _coverResolver;

  @override
  Map<String, String> get currentRequestHeaders => _authHeadersProvider();

  @override
  Future<PlaybackSessionHandle> startPlayback(PlaybackStartRequest request) async {
    final dto = await _libraries.fetchBookDto(request.itemId);
    if (!dto.hasAudiobook) {
      throw const BackendUnsupportedException('Standalone audio playback requires an audiobook');
    }
    final tracks = await audioTracks(dto.uuid, refresh: true);
    final chapters = _chaptersFromTracks(tracks);
    final duration = tracks.last.startOffsetSeconds + tracks.last.durationSeconds;

    final authors = dto.authors.map((author) => author.name).join(', ');
    final playback = ResolvedPlayback(
      itemId: dto.uuid,
      libraryId: kStorytellerDefaultLibraryId,
      playMethod: PlayMethod.directPlay,
      tracks: tracks,
      chapters: chapters,
      durationSeconds: duration,
      cover: _coverResolver(dto.uuid, coverToken: dto.updatedAtEpochMs?.toString()),
      title: dto.title,
      author: authors.isEmpty ? null : authors,
    );

    return PlaybackSessionHandle(playback: playback);
  }

  List<MediaChapter> _chaptersFromTracks(List<MediaTrack> tracks) {
    if (tracks.length < 2) {
      return const <MediaChapter>[];
    }

    final chapters = <MediaChapter>[];
    for (final track in tracks) {
      final startSeconds = track.startOffsetSeconds;
      final durationSeconds = track.durationSeconds;
      if (!startSeconds.isFinite || !durationSeconds.isFinite) {
        continue;
      }

      if (startSeconds < 0 || durationSeconds <= 0) {
        continue;
      }

      chapters.add(
        MediaChapter(
          id: track.index,
          title: track.title,
          startSeconds: startSeconds,
          endSeconds: startSeconds + durationSeconds,
        ),
      );
    }

    return List.unmodifiable(chapters);
  }

  @override
  Future<void> closePlayback(PlaybackSessionHandle handle) async {}
}
