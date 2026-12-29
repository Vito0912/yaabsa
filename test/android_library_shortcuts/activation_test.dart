import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';

import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:backend_abs/api/library/library.dart';
import 'package:backend_abs/api/library/library_settings.dart';
import 'package:backend_abs/api/me/permissions.dart';
import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/library_shortcuts.dart';

// builds one identifiable shortcut target
MediaLibrary _library(String id) {
  return Library(
    id: id,
    name: 'Library $id',
    displayOrder: 0,
    icon: 'database',
    mediaType: 'book',
    provider: 'audible',
    createdAt: 0,
    settings: const LibrarySettings(),
  ).toMediaLibrary(backendType: 'abs');
}

// locks the platform-independent activation contract
void main() {
  final user = User(
    id: 'active',
    username: 'active',
    email: null,
    type: 'user',
    token: null,
    permissions: const Permissions(
      download: false,
      update: false,
      delete: false,
      upload: false,
      accessAllLibraries: true,
      accessAllTags: true,
      accessExplicitContent: true,
    ),
    server: Server.fromExternalAddress(externalAddress: 'https://example.invalid'),
  );
  final activeScope = shortcutLibraryScope(user)!;
  final otherAccount = shortcutLibraryScope(user.copyWith(id: 'other'))!;
  final oldServer = shortcutLibraryScope(
    user.copyWith(server: Server.fromExternalAddress(externalAddress: 'https://old.example.invalid')),
  )!;
  final selected = _library('selected');
  final target = _library('target');

  test('previous ABS snapshots remain readable during the core migration', () {
    final snapshot = jsonDecode(jsonEncode(selected.toLegacyLibrary())) as Map<String, dynamic>;
    final restored = restoreLibrarySnapshot(snapshot);
    expect(restored.id, selected.id);
    expect(restored.backendTypeId, BackendTypeId.abs);
    expect(restored.name, selected.name);
  });

  // names and membership come from the server, only the order is local
  test('applies picker order without duplicating or hiding libraries', () {
    final third = _library('third');
    final libraries = [selected, target, third];

    final domainLibraries = libraries;
    expect(orderUserLibraries(domainLibraries, '["target","missing","target","selected"]'), [
      domainLibraries[1],
      domainLibraries[0],
      domainLibraries[2],
    ]);
    expect(orderUserLibraries(domainLibraries, null), domainLibraries);
    expect(orderUserLibraries(domainLibraries, '{}'), domainLibraries);
  });

  // scope binds the account and configured server even when the library id matches
  for (final (reason, type, scope) in [
    ('unrelated action', 'other_action', null),
    ('missing library id', '["scope"]', null),
    ('empty library id', libraryShortcutType(activeScope, ''), null),
    ('wrong account', libraryShortcutType(otherAccount, target.id), activeScope),
    ('obsolete server', libraryShortcutType(oldServer, target.id), activeScope),
  ]) {
    // malformed types do not even need to resolve the active scope
    test('rejects $reason before fetching libraries', () async {
      final accepted = await activateLibraryShortcut(
        type,
        readScope: () async => scope ?? fail('scope must not be read'),
        fetchLibraries: () => fail('libraries must not be fetched'),
        selectLibrary: (_, _) => fail('selection must not run'),
        canActivate: () => true,
      );
      expect(accepted, isFalse);
    });
  }

  // fails closed when membership cannot be verified
  test('rejects unavailable and missing libraries', () async {
    final payload = libraryShortcutType(activeScope, target.id);

    final unavailable = await activateLibraryShortcut(
      payload,
      readScope: () async => activeScope,
      fetchLibraries: () async => null,
      selectLibrary: (_, _) => fail('selection must not run'),
      canActivate: () => true,
    );
    final missing = await activateLibraryShortcut(
      payload,
      readScope: () async => activeScope,
      fetchLibraries: () async => [selected],
      selectLibrary: (_, _) => fail('selection must not run'),
      canActivate: () => true,
    );

    expect(unavailable, isFalse);
    expect(missing, isFalse);
  });

  // retires a request when the account changes during verification
  test('rejects an account switch while libraries load', () async {
    var currentScope = activeScope;
    final fetchStarted = Completer<void>();
    final libraries = Completer<List<MediaLibrary>?>();

    final activation = activateLibraryShortcut(
      libraryShortcutType(activeScope, target.id),
      readScope: () async => currentScope,
      fetchLibraries: () {
        fetchStarted.complete();
        return libraries.future;
      },
      selectLibrary: (_, _) => fail('selection must not run'),
      canActivate: () => true,
    );

    await fetchStarted.future;
    currentScope = otherAccount;
    libraries.complete([selected, target]);

    expect(await activation, isFalse);
  });

  // a later tap can retire earlier verification within the same account
  test('rejects a superseded activation for the same account', () async {
    var current = true;
    final accepted = await activateLibraryShortcut(
      libraryShortcutType(activeScope, target.id),
      readScope: () async => activeScope,
      fetchLibraries: () async {
        current = false;
        return [target];
      },
      selectLibrary: (_, _) => fail('selection must not run'),
      canActivate: () => current,
    );

    expect(accepted, isFalse);
  });

  // respects the caller's departure guard before selection
  test('rejects activation when the current screen cannot leave', () async {
    final accepted = await activateLibraryShortcut(
      libraryShortcutType(activeScope, target.id),
      readScope: () async => activeScope,
      fetchLibraries: () async => [selected, target],
      selectLibrary: (_, _) => fail('selection must not run'),
      canActivate: () => false,
    );

    expect(accepted, isFalse);
  });

  // commits the exact verified library through the selection owner
  test('accepts a current verified library after selection commits', () async {
    final target = _library('target/书:"');
    MediaLibrary? committed;
    bool? currentAtCommit;

    final accepted = await activateLibraryShortcut(
      libraryShortcutType(activeScope, target.id),
      readScope: () async => activeScope,
      fetchLibraries: () async => [selected, target],
      selectLibrary: (library, isCurrent) async {
        committed = library;
        currentAtCommit = isCurrent();
        return true;
      },
      canActivate: () => true,
    );

    expect(accepted, isTrue);
    expect(committed, same(target));
    expect(currentAtCommit, isTrue);
  });

  // propagates a cancelled or failed selection commit
  test('rejects a selection that does not commit', () async {
    final accepted = await activateLibraryShortcut(
      libraryShortcutType(activeScope, target.id),
      readScope: () async => activeScope,
      fetchLibraries: () async => [target],
      selectLibrary: (_, isCurrent) async {
        expect(isCurrent(), isTrue);
        return false;
      },
      canActivate: () => true,
    );

    expect(accepted, isFalse);
  });

  // persist active-account id and snapshot through the real selection owner
  test('writes both selection settings only for the authorized account', () async {
    final db = AppDatabase.connect(DatabaseConnection(NativeDatabase.memory()));
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        currentUserProvider.overrideWith((_) => Stream.value(null)),
        userLibrariesProvider.overrideWith((_) async => [selected, target]),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await db.close();
    });
    container.listen(selectedLibraryIdProvider, (_, _) {});
    final selection = container.read(selectedLibraryIdProvider.notifier);

    await db.setGlobalSetting('activeUserId', 'other');
    expect(await selection.selectFromShortcut('active', target, () => true), isFalse);
    expect(await db.getUserSetting('active', 'selectedLibraryId'), isNull);
    expect(await db.getUserSetting('other', 'selectedLibraryId'), isNull);

    await db.setGlobalSetting('activeUserId', 'active');
    expect(await selection.selectFromShortcut('active', target, () => false), isFalse);
    expect(await db.getUserSetting('active', 'selectedLibrarySnapshot'), isNull);

    var guardChecks = 0;
    expect(await selection.selectFromShortcut('active', target, () => ++guardChecks == 1), isFalse);
    expect(await db.getUserSetting('active', 'selectedLibraryId'), isNull);
    expect(await db.getUserSetting('active', 'selectedLibrarySnapshot'), isNull);

    expect(await selection.selectFromShortcut('active', target, () => true), isTrue);
    expect((await db.getUserSetting('active', 'selectedLibraryId'))?.value, target.id);
    final snapshot = (await db.getUserSetting('active', 'selectedLibrarySnapshot'))?.value;
    expect(MediaLibrary.fromJson(jsonDecode(snapshot!) as Map<String, dynamic>), target);

    for (final type in [BackendTypeId.audiosilo, BackendTypeId.storyteller]) {
      final library = target.copyWith(id: 'library-${type.value}', backendType: type.value);
      expect(await selection.selectFromShortcut('active', library, () => true), isTrue);
      final saved = (await db.getUserSetting('active', 'selectedLibrarySnapshot'))?.value;
      expect(restoreLibrarySnapshot(jsonDecode(saved!) as Map<String, dynamic>), library);
    }
  });

  // retain the later explicit choice even when earlier shortcut verification finishes
  test('a picker choice retires a pending shortcut selection', () async {
    final db = AppDatabase.connect(DatabaseConnection(NativeDatabase.memory()));
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        currentUserProvider.overrideWith((_) => Stream.value(user)),
        userLibrariesProvider.overrideWith((_) async => [selected, target]),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await db.close();
    });
    await db.setGlobalSetting('activeUserId', user.id);
    await db.setUserSetting(user.id, 'selectedLibraryId', target.id);
    container.listen(selectedLibraryIdProvider, (_, _) {});
    await container.read(currentUserProvider.future).timeout(const Duration(seconds: 2));
    await container.read(userLibrariesProvider.future).timeout(const Duration(seconds: 2));
    final intent = container.read(librarySelectionIntentProvider);
    final selection = container.read(selectedLibraryIdProvider.notifier);

    await selection.set(selected.id);
    // a retired shortcut must not change either setting
    bool isCurrent() => identical(container.read(librarySelectionIntentProvider), intent);
    expect(await selection.selectFromShortcut(user.id, target, isCurrent), isFalse);
    expect((await db.getUserSetting(user.id, 'selectedLibraryId'))?.value, selected.id);
    final snapshot = (await db.getUserSetting(user.id, 'selectedLibrarySnapshot'))?.value;
    expect(MediaLibrary.fromJson(jsonDecode(snapshot!) as Map<String, dynamic>), selected);
  });

  test('offline membership preserves the saved selection until verified removal', () async {
    final db = AppDatabase.connect(DatabaseConnection(NativeDatabase.memory()));
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        currentUserProvider.overrideWith((_) => Stream.value(user)),
        cachedUserLibrariesProvider.overrideWith(_OfflineLibraries.new),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await db.close();
    });
    await db.setGlobalSetting('activeUserId', user.id);
    await db.setUserSetting(user.id, 'selectedLibraryId', target.id);
    container.listen(selectedLibraryIdProvider, (_, _) {});

    await container.read(currentUserProvider.future);
    await container.read(userLibrariesProvider.future);
    await Future<void>(() {});
    expect((await db.getUserSetting(user.id, 'selectedLibraryId'))?.value, target.id);

    final fallback = db
        .watchUserSetting(user.id, 'selectedLibraryId')
        .firstWhere((entry) => entry?.value == selected.id);
    container.read(cachedUserLibrariesProvider.notifier).acceptVerified(userId: user.id, libraries: [selected]);
    expect((await fallback.timeout(const Duration(seconds: 2)))?.value, selected.id);
  });

  test('verified membership replaces the shared catalog used by the picker', () async {
    final container = ProviderContainer(
      overrides: [
        currentUserProvider.overrideWith((_) => Stream.value(user)),
        cachedUserLibrariesProvider.overrideWith(_CachedLibraries.new),
        userLibrariesOrderProvider(user.id).overrideWith((_) => Stream.value('["target","selected"]')),
      ],
    );
    addTearDown(container.dispose);
    final subscription = container.listen(userLibrariesProvider, (_, _) {});
    addTearDown(subscription.close);
    await container.read(currentUserProvider.future);
    await container.read(userLibrariesOrderProvider(user.id).future);
    await container.read(cachedUserLibrariesProvider.future);

    container.read(cachedUserLibrariesProvider.notifier).acceptVerified(userId: user.id, libraries: [selected, target]);
    final libraries = await container.read(userLibrariesProvider.future);
    expect(libraries.map((library) => library.id), [target.id, selected.id]);
  });
}

class _CachedLibraries extends CachedUserLibraries {
  @override
  Future<List<MediaLibrary>?> build() async => [];
}

class _OfflineLibraries extends CachedUserLibraries {
  @override
  Future<List<MediaLibrary>?> build() async => [_library('selected')];
}
