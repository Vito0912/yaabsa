import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/reader/reader_progress_sync.dart';
import 'package:yaabsa/util/setting_key.dart';

void main() {
  test('save and flush escape a transient Drift transaction zone', () async {
    final db = AppDatabase.connect(DatabaseConnection(NativeDatabase.memory()));
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        activeBackendProvider.overrideWithValue(null),
        currentUserProvider.overrideWithValue(const AsyncData(null)),
        serverReachabilityProvider.overrideWith(_OfflineServerReachabilityNotifier.new),
      ],
    );
    final sync = ReaderProgressSync(container);

    addTearDown(() async {
      await sync.dispose();
      container.dispose();
      await db.close();
    });

    Future<void>? pendingSave;
    Future<void>? deferredFlush;
    await db.transaction(() async {
      pendingSave = sync.save(userId: 'user-1', itemId: 'item-1', location: 'epubcfi(/6/2)', progress: 0.42);
      deferredFlush = sync.flush();
    });

    await pendingSave;
    await deferredFlush;

    final pending = await sync.pendingLocation('user-1', 'item-1');
    expect(pending, 'epubcfi(/6/2)');

    final stored = await db.getUserSetting('user-1', SettingKeys.readerPendingProgress);
    expect(stored?.value, contains('epubcfi(/6/2)'));
  });
}

class _OfflineServerReachabilityNotifier extends ServerReachabilityNotifier {
  @override
  bool build() => false;
}
