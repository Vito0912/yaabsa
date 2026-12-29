import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/player/session_provider.dart';
import 'package:yaabsa/util/audio_handler/playback_sync_service.dart';

void main() {
  test('a seek during a paused upload is still flushed when closing the session', () async {
    final sessions = _Sessions();
    final container = ProviderContainer(overrides: [
      sessionRepositoryProvider.overrideWithValue(sessions),
      settingsManagerProvider.overrideWith(_Settings.new),
      currentUserProvider.overrideWith((_) => Stream.value(null)),
    ]);
    addTearDown(container.dispose);
    var position = const Duration(seconds: 10);
    final service = PlaybackSyncService(
      container,
      playerStateStream: const Stream.empty(),
      position: () => position,
      recordSmartDownloads: false,
    );
    addTearDown(service.dispose);

    service.markProgressDirty();
    final upload = service.syncNow();
    await sessions.started.future;
    position = const Duration(seconds: 25);
    service.markProgressDirty();
    sessions.release.complete();
    expect(await upload, isTrue);
    expect(await service.flush(sessionClosing: true), isTrue);
    expect(sessions.positions, [10, 25]);
  });
}

class _Settings extends SettingsManager {
  @override
  Stream<int> build() => Stream.value(0);

  @override
  T getGlobalSetting<T>(String key, {T? defaultValue}) => false as T;
}

class _Sessions extends Fake implements SessionRepository {
  final started = Completer<void>();
  final release = Completer<void>();
  final positions = <double>[];

  @override
  final currentSessionBinding = PlaybackSessionBinding(
    session: PlaybackSession(id: 'session', userId: 'user', libraryItemId: 'book'),
    isLocal: false,
  );

  @override
  bool isCurrentSessionBinding(PlaybackSessionBinding binding) => binding == currentSessionBinding;

  @override
  Future<bool> syncSessionBinding(
    PlaybackSessionBinding binding,
    double currentTime,
    double timeListened, {
    required bool canReachServer,
    bool queuedForListeningSync = false,
    DateTime? recordedAt,
  }) async {
    positions.add(currentTime);
    if (!started.isCompleted) {
      started.complete();
      await release.future;
    }
    return true;
  }
}
