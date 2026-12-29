import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/backend/account_record.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/player/session_provider.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';

void main() {
  test('an initially reachable server drains five offline days and retries only a failed day', () async {
    final (container, db, sessions) = _fixture(days: [5, 3, 4, 1, 2]);
    db.pending.add(db.pending.first.copyWith(userId: 'other', sessionId: 'other-session'));

    await confirmServerReachable(container, reason: 'startup');
    expect(sessions.attempts, ['session-1', 'session-2', 'session-3', 'session-4', 'session-5']);
    expect(db.pending.map((row) => row.sessionId), ['session-3', 'other-session']);

    await confirmServerReachable(container, reason: 'periodic');
    expect(sessions.attempts.last, 'session-3');
    expect(sessions.attempts, hasLength(6));
    expect(db.pending.single.userId, 'other');
  });

  test('reconnects during an upload share one follow-up pass', () async {
    final (container, db, sessions) = _fixture();
    final started = Completer<void>();
    final release = Completer<void>();
    sessions.onAttempt = () async {
      if (!started.isCompleted) {
        started.complete();
        await release.future;
      }
    };

    final first = confirmServerReachable(container, reason: 'startup');
    await started.future;
    final reachability = container.read(serverReachabilityProvider.notifier);
    reachability.setUnreachable();
    reachability.setReachable();
    final retries = List.generate(4, (_) => replayPendingOfflineSyncs(container, includeBookmarks: false));
    expect(sessions.attempts, ['session-3']);
    release.complete();
    await Future.wait([first, ...retries]);

    expect(db.reads, 2);
    expect(sessions.attempts, ['session-3', 'session-5', 'session-3']);
    expect(db.pending, isEmpty);
  });

  test('disconnect stops the backlog and a periodic check retries the paused open session', () async {
    final (container, db, sessions) = _fixture();
    db.pending.last = db.pending.last.copyWith(sessionLocal: false);
    final reachability = container.read(serverReachabilityProvider.notifier);
    sessions.onAttempt = () async {
      reachability.setUnreachable();
    };

    await confirmServerReachable(container, reason: 'startup');
    expect(sessions.attempts, ['session-3']);
    expect(db.pending, hasLength(2));

    sessions.onAttempt = null;
    reachability.setReachable();
    await replayPendingOfflineSyncs(container, includeBookmarks: false);
    expect(db.pending.single.sessionId, 'session-5');

    await confirmServerReachable(container, reason: 'periodic');
    expect(sessions.attempts, ['session-3', 'session-3', 'session-5']);
    expect(db.pending, isEmpty);
  });

  test('only an explicit forced flush attempts an upload while offline', () async {
    final (container, db, sessions) = _fixture();
    container.read(serverReachabilityProvider.notifier).setUnreachable();
    await replayPendingOfflineSyncs(container, includeBookmarks: false);
    expect(sessions.attempts, isEmpty);

    await replayPendingOfflineSyncs(container, includeBookmarks: false, attemptRemoteEvenIfUnreachable: true);
    expect(sessions.attempts, ['session-3']);
    expect(db.pending, hasLength(2));
  });
}

(ProviderContainer, _OfflineDatabase, _Sessions) _fixture({List<int> days = const [3, 5]}) {
  final user = previewAdminUser();
  final db = _OfflineDatabase();
  for (final day in days) {
    db.pending.add(StoredSyncEntry(
      sessionId: 'session-$day',
      itemId: 'book',
      userId: user.id,
      currentTime: day * 600.0,
      timeListened: 600,
      duration: 7200,
      sessionLocal: true,
      lastUpdated: DateTime.utc(2026, 12, day, 15),
      mediaProgress: '{}',
    ));
  }
  final sessions = _Sessions(db, user.id);
  final account = LocalAccountRecord.fromStoredUser(user: user, rawBackendType: BackendTypeId.abs.value);
  const capabilities = EffectiveCapabilities(
    backend: BackendCapabilities(
      playback: PlaybackCapabilities(supportsProgressSync: true, supportsBookmarks: true),
    ),
    permissions: AccountPermissions(),
    device: AppDeviceCapabilities(
      isWeb: false,
      supportsCamera: false,
      supportsCast: false,
      supportsCustomDownloadLocation: false,
      supportsShakeActions: false,
    ),
    isSignedIn: true,
  );
  final container = ProviderContainer(
    overrides: [
      appDatabaseProvider.overrideWithValue(db),
      activeAccountProvider.overrideWith((ref) async => account),
      effectiveCapabilitiesProvider.overrideWithValue(capabilities),
      activeBackendProvider.overrideWithValue(null),
      absApiProvider.overrideWithValue(ABSApi(dio: Dio(), user: user)),
      sessionRepositoryProvider.overrideWithValue(sessions),
    ],
  );
  addTearDown(container.dispose);
  return (container, db, sessions);
}

class _OfflineDatabase extends Fake implements AppDatabase {
  int reads = 0;
  final pending = <StoredSyncEntry>[];

  @override
  Future<List<StoredSyncEntry>> getAllSyncsByUser(String userId) async {
    reads++;
    return pending.where((row) => row.userId == userId).toList();
  }
}

class _Sessions extends Fake implements SessionRepository {
  _Sessions(this.db, this.userId);

  final _OfflineDatabase db;
  final String userId;
  Future<void> Function()? onAttempt;
  final attempts = <String>[];

  @override
  PlaybackSession get currentSession => PlaybackSession(id: 'session-5', userId: userId, libraryItemId: 'book');

  @override
  Future<bool> replayStoredSync(StoredSyncEntry storedSync) async {
    final id = storedSync.sessionId;
    final firstAttempt = !attempts.contains(id);
    attempts.add(id);
    await onAttempt?.call();
    if (id == 'session-3' && firstAttempt) {
      return false;
    }

    return db.pending.remove(storedSync);
  }
}
