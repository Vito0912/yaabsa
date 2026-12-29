import 'package:backend_core/src/models/cover_asset.dart';
import 'package:backend_core/src/models/media_track.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'playback_models.freezed.dart';
part 'playback_models.g.dart';

enum PlayMethod { directPlay, directStream, transcode, local }

enum PreferredPlayMode { auto, directPlay, transcode }

@freezed
abstract class RemotePlaybackSession with _$RemotePlaybackSession {
  const factory RemotePlaybackSession({required String sessionId}) = _RemotePlaybackSession;

  factory RemotePlaybackSession.fromJson(Map<String, dynamic> json) => _$RemotePlaybackSessionFromJson(json);
}

@freezed
abstract class PlaybackStartRequest with _$PlaybackStartRequest {
  const factory PlaybackStartRequest({
    required String itemId,
    String? episodeId,
    @Default(PreferredPlayMode.auto) PreferredPlayMode preferredPlayMode,
    @Default(<String>[]) List<String> supportedMimeTypes,
    String? deviceDisplayName,
    String? deviceId,
    String? clientName,
    String? clientVersion,
    String? manufacturer,
    String? deviceModel,
    String? sdkVersion,
    String? mediaPlayer,
  }) = _PlaybackStartRequest;

  factory PlaybackStartRequest.fromJson(Map<String, dynamic> json) => _$PlaybackStartRequestFromJson(json);
}

@freezed
abstract class ResolvedPlayback with _$ResolvedPlayback {
  const factory ResolvedPlayback({
    required String itemId,
    String? libraryId,
    String? episodeId,
    required PlayMethod playMethod,
    @Default(<MediaTrack>[]) List<MediaTrack> tracks,
    @Default(<MediaChapter>[]) List<MediaChapter> chapters,
    @Default(0) double durationSeconds,
    @Default(0) double startPositionSeconds,
    CoverAsset? cover,
    String? title,
    String? author,
  }) = _ResolvedPlayback;

  factory ResolvedPlayback.fromJson(Map<String, dynamic> json) => _$ResolvedPlaybackFromJson(json);
}

@freezed
abstract class PlaybackSessionHandle with _$PlaybackSessionHandle {
  const PlaybackSessionHandle._();

  const factory PlaybackSessionHandle({required ResolvedPlayback playback, RemotePlaybackSession? remoteSession}) =
      _PlaybackSessionHandle;

  factory PlaybackSessionHandle.fromJson(Map<String, dynamic> json) => _$PlaybackSessionHandleFromJson(json);

  String? get sessionId => remoteSession?.sessionId;
  bool get isStatefulServerSession => remoteSession != null;
  String get itemId => playback.itemId;
  String? get libraryId => playback.libraryId;
  String? get episodeId => playback.episodeId;
  PlayMethod get playMethod => playback.playMethod;
  List<MediaTrack> get tracks => playback.tracks;
  List<MediaChapter> get chapters => playback.chapters;
  double get durationSeconds => playback.durationSeconds;
  double get startPositionSeconds => playback.startPositionSeconds;
  CoverAsset? get cover => playback.cover;
  String? get title => playback.title;
  String? get author => playback.author;
}
