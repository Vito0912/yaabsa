import 'package:backend_core/src/models/playback_models.dart';

abstract interface class BackendPlaybackService {
  Map<String, String> get currentRequestHeaders;

  Future<PlaybackSessionHandle> startPlayback(PlaybackStartRequest request);

  Future<void> closePlayback(PlaybackSessionHandle handle);
}
