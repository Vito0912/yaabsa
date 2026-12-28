import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/api/library_items/playback_session.dart';
import 'package:yaabsa/api/routes/abs_api.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/player/session_provider.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';

void main() {
  test('an initially reachable server drains five offline days and retries only a failed day', () async {
    final user = previewAdminUser();
    final db = _OfflineDatabase();
    for (final day in [5, 3, 4, 1, 2]) {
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
    db.pending.add(db.pending.first.copyWith(userId: 'other', sessionId: 'other-session'));
    final sessions = _Sessions(db, user.id);
    final container = ProviderContainer(overrides: [
      appDatabaseProvider.overrideWithValue(db),
      absApiProvider.overrideWithValue(ABSApi(dio: Dio(), user: user)),
      sessionRepositoryProvider.overrideWithValue(sessions),
    ]);
    addTearDown(container.dispose);

    await Future.wait([
      confirmServerReachable(container, reason: 'startup'),
      confirmServerReachable(container, reason: 'concurrent'),
    ]);
    expect(sessions.attempts, ['session-1', 'session-2', 'session-3', 'session-4', 'session-5']);
    expect(db.pending.map((row) => row.sessionId), ['session-3', 'other-session']);

    await confirmServerReachable(container, reason: 'periodic');
    expect(sessions.attempts.last, 'session-3');
    expect(sessions.attempts, hasLength(6));
    expect(db.pending.single.userId, 'other');
  });
}

class _OfflineDatabase extends Fake implements AppDatabase {
  final pending = <StoredSyncEntry>[];

  @override
  Future<List<StoredSyncEntry>> getAllSyncsByUser(String userId) async {
    return pending.where((row) => row.userId == userId).toList();
  }
}

class _Sessions extends Fake implements SessionRepository {
  _Sessions(this.db, this.userId);

  final _OfflineDatabase db;
  final String userId;
  final attempts = <String>[];

  @override
  PlaybackSession get currentSession => PlaybackSession(id: 'session-5', userId: userId, libraryItemId: 'book');

  @override
  Future<bool> replayStoredSync(StoredSyncEntry storedSync) async {
    final id = storedSync.sessionId;
    final firstAttempt = !attempts.contains(id);
    attempts.add(id);
    if (id == 'session-3' && firstAttempt) {
      return false;
    }

    return db.pending.remove(storedSync);
  }
}
