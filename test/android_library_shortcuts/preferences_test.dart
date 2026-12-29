import 'package:yaabsa/backend/backend_model_adapters.dart';

import 'dart:convert';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/common/library_shortcuts_provider.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';
import 'package:yaabsa/util/library_shortcut_preferences.dart';

void main() {
  final libraries = previewShortcutLibraries().map((library) => library.toMediaLibrary(backendType: 'abs')).toList();

  test('defaults follow picker order and never publish more than three', () {
    expect(selectShortcutLibraries(libraries, null), libraries.take(3));
    final reordered = libraries.reversed.toList();
    expect(selectShortcutLibraries(reordered, null), reordered.take(3));
    expect(selectShortcutLibraries(libraries, ['stories', 'books']), [libraries.first, libraries.last]);
    expect(selectShortcutLibraries(libraries, []), isEmpty);
    expect(selectShortcutLibraries(libraries, ['removed']), isEmpty);
  });

  test('invalid preferences restore defaults while explicit empty stays empty', () {
    for (final raw in [null, '', '{}', '[1]', 'broken']) {
      expect(decodeLibraryShortcutIds(raw), isNull);
    }
    expect(decodeLibraryShortcutIds('[]'), isEmpty);
  });

  test('choices are account scoped and bounded', () async {
    final db = AppDatabase.connect(DatabaseConnection(NativeDatabase.memory()));
    final container = ProviderContainer(overrides: [appDatabaseProvider.overrideWithValue(db)]);
    addTearDown(() async {
      container.dispose();
      await db.close();
    });
    container.listen(libraryShortcutIdsProvider('first'), (_, _) {});
    final preferences = container.read(libraryShortcutIdsProvider('first').notifier);
    await container.read(libraryShortcutIdsProvider('first').future);

    await preferences.toggle(libraryId: 'stories', libraries: libraries);
    expect(await db.getUserSetting('first', libraryShortcutIdsKey), isNull);

    await preferences.toggle(libraryId: 'books', libraries: libraries);
    await preferences.toggle(libraryId: 'stories', libraries: libraries);
    final saved = await db.getUserSetting('first', libraryShortcutIdsKey);
    expect(jsonDecode(saved!.value), ['podcasts', 'music', 'stories']);
    expect(await db.getUserSetting('second', libraryShortcutIdsKey), isNull);
  });
}
