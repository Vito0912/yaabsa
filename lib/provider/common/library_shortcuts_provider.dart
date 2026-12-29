import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/library_shortcut_preferences.dart';
import 'package:yaabsa/util/library_icons.dart';

part 'library_shortcuts_provider.g.dart';

typedef LibraryShortcutLabel = ({String id, String name, String icon});
typedef LibraryShortcutUpdate = ({String? account, String? scope, List<LibraryShortcutLabel>? libraries});

@riverpod
class LibraryShortcutIds extends _$LibraryShortcutIds {
  @override
  Stream<List<String>?> build(String userId) {
    final db = ref.watch(appDatabaseProvider);
    return db.watchUserSetting(userId, libraryShortcutIdsKey).map((entry) => decodeLibraryShortcutIds(entry?.value));
  }

  Future<void> toggle({required String libraryId, required List<MediaLibrary> libraries}) async {
    final db = ref.read(appDatabaseProvider);
    await db.transaction(() async {
      final entry = await db.getUserSetting(userId, libraryShortcutIdsKey);
      final saved = decodeLibraryShortcutIds(entry?.value);
      final selection = selectShortcutLibraries(libraries, saved).map((library) => library.id).toSet();
      if (!selection.remove(libraryId)) {
        final available = libraries.any((library) => library.id == libraryId && library.name.trim().isNotEmpty);
        if (!available || selection.length >= libraryShortcutLimit) {
          return;
        }
        selection.add(libraryId);
      }

      await db.setUserSetting(userId, libraryShortcutIdsKey, jsonEncode(selection.toList()));
    });
  }
}

@riverpod
LibraryShortcutUpdate? libraryShortcutPublication(Ref ref) {
  final active = ref.watch(activeUserIdProvider).asData;
  if (active == null) {
    return null;
  }

  final id = active.value;
  final user = ref.watch(launcherCatalogUserProvider);
  final scope = user == null ? null : shortcutLibraryScope(user);
  if (id == null || user?.isLocked == true) {
    return (account: id, scope: scope, libraries: const []);
  }
  if (scope == null) {
    return (account: id, scope: null, libraries: null);
  }

  final preferences = ref.watch(libraryShortcutIdsProvider(id));
  final catalog = ref.watch(cachedUserLibrariesProvider);
  final ordered = ref.watch(userLibrariesProvider);
  if (preferences.isLoading || !preferences.hasValue || catalog.value == null || ordered.isLoading) {
    return (account: id, scope: scope, libraries: null);
  }

  final libraries = selectShortcutLibraries(ordered.value ?? const <MediaLibrary>[], preferences.value);
  final labels = libraries.map((library) {
    return (
      id: library.id,
      name: library.name.trim(),
      icon: libraryIconResourceName(library.iconHint ?? 'audiobookshelf'),
    );
  }).toList();
  return (account: id, scope: scope, libraries: labels);
}
