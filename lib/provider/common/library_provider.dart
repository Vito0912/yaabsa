import 'dart:async';
import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:crypto/crypto.dart';
import 'package:backend_abs/api/library/library.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'library_provider.g.dart';

final Map<String, MediaLibrary> _selectedLibraryCacheByUserId = {};
final Map<String, List<MediaLibrary>> _userLibrariesCacheByUserId = {};
final Set<String> _selectedLibrarySnapshotHydratedUserIds = <String>{};

const String _selectedLibrarySnapshotSettingKey = 'selectedLibrarySnapshot';

@Riverpod(keepAlive: true)
Object librarySelectionIntent(Ref ref) => Object();

String? shortcutLibraryScope(User user) {
  final server = user.server;
  if (server == null) {
    return null;
  }

  final identity = jsonEncode([user.id, server.externalUrl]);
  return sha256.convert(utf8.encode(identity)).toString();
}

@riverpod
User? launcherCatalogUser(Ref ref) {
  final active = ref.watch(activeUserIdProvider);
  final profile = ref.watch(currentUserProvider);
  final user = profile.asData?.value;
  if (active.isLoading || profile.isLoading || user?.id != active.asData?.value) {
    return null;
  }

  return user;
}

@riverpod
Stream<String?> userLibrariesOrder(Ref ref, String userId) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchUserSetting(userId, 'libraries_order').map((e) => e?.value);
}

@riverpod
Future<List<MediaLibrary>> userLibraries(Ref ref) async {
  final userId = ref.watch(currentUserProvider).value?.id;
  final order = userId == null ? null : ref.watch(userLibrariesOrderProvider(userId)).value;
  final libraries = await ref.watch(cachedUserLibrariesProvider.future);
  return orderUserLibraries(libraries ?? const [], order);
}

@riverpod
class CachedUserLibraries extends _$CachedUserLibraries {
  bool _hasVerifiedCatalog = false;

  bool get hasVerifiedCatalog => _hasVerifiedCatalog;

  @override
  Future<List<MediaLibrary>?> build() async {
    _hasVerifiedCatalog = false;
    final requestRef = ref;
    final activeUserId = ref.watch(activeUserIdProvider).value;
    final userId = ref.watch(currentUserProvider).value?.id;
    final backend = ref.watch(activeBackendProvider);
    ref.listen<bool>(serverReachabilityProvider, (previous, next) {
      if (previous == false && next) {
        Future.microtask(ref.invalidateSelf);
      }
    });

    if (userId == null || (activeUserId != null && activeUserId != userId)) {
      return null;
    }

    if (backend != null) {
      try {
        final libraries = await backend.libraries.listLibraries();
        if (!requestRef.mounted) {
          return null;
        }

        final snapshot = List<MediaLibrary>.unmodifiable(libraries);
        _hasVerifiedCatalog = ref.read(serverReachabilityProvider);
        _userLibrariesCacheByUserId[userId] = snapshot;
        return snapshot;
      } catch (error, stack) {
        if (!requestRef.mounted) {
          return null;
        }

        logger('Error fetching libraries: $error\n$stack', tag: 'UserLibrariesProvider');

        if (error is BackendException && error.statusCode == 403) {
          _hasVerifiedCatalog = true;
          _userLibrariesCacheByUserId.remove(userId);
          return const [];
        }
      }
    }

    return _userLibrariesCacheByUserId[userId];
  }

  bool acceptVerified({required String userId, required List<MediaLibrary> libraries}) {
    if (!ref.mounted || ref.read(currentUserProvider).value?.id != userId) {
      return false;
    }

    final snapshot = List<MediaLibrary>.unmodifiable(libraries);
    _hasVerifiedCatalog = true;
    _userLibrariesCacheByUserId[userId] = snapshot;
    state = AsyncData(snapshot);
    return true;
  }
}

List<MediaLibrary> orderUserLibraries(List<MediaLibrary> libraries, String? customOrderRaw) {
  if (customOrderRaw == null || customOrderRaw.trim().isEmpty || libraries.isEmpty) {
    return libraries;
  }

  try {
    final order = jsonDecode(customOrderRaw) as List<dynamic>;
    final remaining = {for (final library in libraries) library.id: library};
    final ordered = <MediaLibrary>[];
    for (final id in order) {
      final library = remaining.remove(id.toString());
      if (library != null) {
        ordered.add(library);
      }
    }
    return List<MediaLibrary>.unmodifiable([...ordered, ...remaining.values]);
  } catch (e, s) {
    logger('Error applying custom library order: $e\n$s', tag: 'UserLibrariesProvider', level: InfoLevel.warning);
    return libraries;
  }
}

@riverpod
class SelectedLibraryId extends _$SelectedLibraryId {
  @override
  Stream<String?> build() {
    final db = ref.watch(appDatabaseProvider);
    final userId = ref.watch(currentUserProvider.select((user) => user.value?.id));

    if (userId == null) {
      _selectedLibraryCacheByUserId.clear();
      _selectedLibrarySnapshotHydratedUserIds.clear();
      logger('SelectedLibraryIdProvider: No active user, returning null stream.', tag: 'SelectedLibraryId');
      return Stream.value(null);
    }

    if (_selectedLibrarySnapshotHydratedUserIds.add(userId)) {
      unawaited(_hydrateSelectedLibraryCache(userId: userId));
    }

    final stream = db.watchUserSetting(userId, 'selectedLibraryId').map((e) => e?.value);

    final selectionZone = Zone.current;
    ref.listen<AsyncValue<List<MediaLibrary>?>>(userLibrariesProvider, (previous, next) {
      if (next.hasValue && !next.isLoading) {
        final libraries = next.value ?? const <MediaLibrary>[];
        selectionZone.scheduleMicrotask(() {
          unawaited(_ensureSelectionForLibraries(userId: userId, libraries: libraries));
        });
      }
    }, fireImmediately: true);

    logger('SelectedLibraryIdProvider: Watching selected library ID for user $userId.', tag: 'SelectedLibraryId');
    return stream;
  }

  Future<void> _ensureSelectionForLibraries({required String userId, required List<MediaLibrary> libraries}) async {
    if (!ref.mounted) {
      return;
    }
    final db = ref.read(appDatabaseProvider);
    await db.transaction(() async {
      final currentSelectedId = (await db.getUserSetting(userId, 'selectedLibraryId'))?.value;

      if (!ref.mounted ||
          ref.read(currentUserProvider).value?.id != userId ||
          !identical(ref.read(userLibrariesProvider).asData?.value, libraries)) {
        return;
      }

      if (libraries.isEmpty) {
        return;
      }

      final hasValidSelection =
          currentSelectedId != null && libraries.any((library) => library.id == currentSelectedId);
      final hasVerifiedCatalog = ref.read(cachedUserLibrariesProvider.notifier).hasVerifiedCatalog;
      if (!hasValidSelection && currentSelectedId != null && !hasVerifiedCatalog) {
        return;
      }

      final resolvedLibrary = hasValidSelection
          ? libraries.firstWhere((library) => library.id == currentSelectedId)
          : libraries.first;

      _selectedLibraryCacheByUserId[userId] = resolvedLibrary;
      await _persistSelectedLibrarySnapshot(userId: userId, library: resolvedLibrary);

      if (hasValidSelection) {
        return;
      }

      final fallbackLibraryId = resolvedLibrary.id;

      if (currentSelectedId == null) {
        logger(
          'SelectedLibraryIdProvider: No library selected for user $userId. Auto-selecting first library: $fallbackLibraryId.',
          tag: 'SelectedLibraryId',
        );
      } else {
        logger(
          'SelectedLibraryIdProvider: Selected library "$currentSelectedId" is unavailable for user $userId. Falling back to first library: $fallbackLibraryId.',
          tag: 'SelectedLibraryId',
          level: InfoLevel.warning,
        );
      }

      await db.setUserSetting(userId, 'selectedLibraryId', fallbackLibraryId);
    });
  }

  Future<void> _hydrateSelectedLibraryCache({required String userId}) async {
    final db = ref.read(appDatabaseProvider);

    try {
      final rawSnapshot = (await db.getUserSetting(userId, _selectedLibrarySnapshotSettingKey))?.value;
      if (rawSnapshot == null || rawSnapshot.trim().isEmpty) {
        return;
      }

      final decoded = jsonDecode(rawSnapshot);
      if (decoded is! Map) {
        return;
      }

      final json = Map<String, dynamic>.from(decoded);
      final library = restoreLibrarySnapshot(json);
      if (!ref.mounted || ref.read(currentUserProvider).value?.id != userId) {
        return;
      }
      _selectedLibraryCacheByUserId.putIfAbsent(userId, () => library);
      Future.microtask(() {
        if (ref.mounted && ref.read(currentUserProvider).value?.id == userId) {
          ref.invalidateSelf();
        }
      });
    } catch (e, s) {
      logger(
        'SelectedLibraryIdProvider: Failed to hydrate selected library snapshot for user $userId: $e\n$s',
        tag: 'SelectedLibraryId',
        level: InfoLevel.warning,
      );
    }
  }

  Future<void> _persistSelectedLibrarySnapshot({required String userId, required MediaLibrary library}) async {
    final db = ref.read(appDatabaseProvider);
    final encodedSnapshot = jsonEncode(library.toJson());

    try {
      final existingSnapshot = (await db.getUserSetting(userId, _selectedLibrarySnapshotSettingKey))?.value;
      if (existingSnapshot == encodedSnapshot) {
        return;
      }

      await db.setUserSetting(userId, _selectedLibrarySnapshotSettingKey, encodedSnapshot);
    } catch (e, s) {
      logger(
        'SelectedLibraryIdProvider: Failed to persist selected library snapshot for user $userId: $e\n$s',
        tag: 'SelectedLibraryId',
        level: InfoLevel.warning,
      );
    }
  }

  Future<bool> selectFromShortcut(String userId, MediaLibrary library, bool Function() isCurrent) async {
    final db = ref.read(appDatabaseProvider);
    final retired = Object();
    try {
      final committed = await db.transaction(() async {
        final active = (await db.getGlobalSetting('activeUserId'))?.value;
        if (active != userId || !isCurrent()) {
          return false;
        }
        await db.setUserSetting(userId, 'selectedLibraryId', library.id);
        await db.setUserSetting(userId, _selectedLibrarySnapshotSettingKey, jsonEncode(library.toJson()));
        if (!isCurrent()) {
          throw retired;
        }
        return true;
      });
      if (!committed || !isCurrent()) {
        return false;
      }
      _selectedLibraryCacheByUserId[userId] = library;
      return true;
    } catch (error) {
      if (!identical(error, retired)) {
        rethrow;
      }
      return false;
    }
  }

  Future<void> set(String? libraryId) async {
    final db = ref.read(appDatabaseProvider);
    final userId = ref.read(currentUserProvider).value?.id;
    if (userId == null || libraryId == null) {
      return;
    }
    ref.invalidate(librarySelectionIntentProvider);
    logger(
      'SelectedLibraryIdNotifier: Setting selected library ID to $libraryId for user $userId.',
      tag: 'SelectedLibraryId',
    );
    await db.setUserSetting(userId, 'selectedLibraryId', libraryId);

    final libraries = ref.read(userLibrariesProvider).value ?? const <MediaLibrary>[];
    for (final library in libraries) {
      if (library.id == libraryId) {
        _selectedLibraryCacheByUserId[userId] = library;
        await _persistSelectedLibrarySnapshot(userId: userId, library: library);
        break;
      }
    }
  }
}

@Riverpod(keepAlive: true)
MediaLibrary? selectedLibrary(Ref ref) {
  final activeUserId = ref.watch(currentUserProvider).value?.id;
  if (activeUserId == null) {
    _selectedLibraryCacheByUserId.clear();
    _selectedLibrarySnapshotHydratedUserIds.clear();
    return null;
  }

  final cachedLibrary = _selectedLibraryCacheByUserId[activeUserId];
  final librariesAsync = ref.watch(userLibrariesProvider);
  final selectedIdAsync = ref.watch(selectedLibraryIdProvider);

  final libraries = librariesAsync.value;
  final selectedId = selectedIdAsync.value;

  final isLibrariesPending = librariesAsync.isLoading || !librariesAsync.hasValue;
  final isSelectedIdPending = selectedIdAsync.isLoading || !selectedIdAsync.hasValue;
  final hasTransientFailure = librariesAsync.hasError || selectedIdAsync.hasError;

  if (isLibrariesPending || isSelectedIdPending || hasTransientFailure) {
    return cachedLibrary;
  }

  if (libraries == null || libraries.isEmpty) {
    if (cachedLibrary != null) {
      logger(
        'SelectedLibraryProvider: Libraries unavailable, using cached selected library ${cachedLibrary.id}.',
        tag: 'SelectedLibrary',
        level: InfoLevel.debug,
      );
      return cachedLibrary;
    }

    _selectedLibraryCacheByUserId.remove(activeUserId);
    logger(
      'SelectedLibraryProvider: Libraries unavailable and no cache. Libraries: ${libraries?.length}',
      tag: 'SelectedLibrary',
    );
    return null;
  }

  if (selectedId == null) {
    if (cachedLibrary != null) {
      logger(
        'SelectedLibraryProvider: Selected library ID unavailable, using cached selected library ${cachedLibrary.id}.',
        tag: 'SelectedLibrary',
        level: InfoLevel.debug,
      );
      return cachedLibrary;
    }

    _selectedLibraryCacheByUserId.remove(activeUserId);
    logger('SelectedLibraryProvider: Selected library ID is null and no cache exists.', tag: 'SelectedLibrary');
    return null;
  }

  try {
    final library = libraries.firstWhere((lib) => lib.id == selectedId);
    _selectedLibraryCacheByUserId[activeUserId] = library;
    logger(
      'SelectedLibraryProvider: Found selected library: ${library.name} (ID: ${library.id})',
      tag: 'SelectedLibrary',
    );
    return library;
  } catch (e) {
    if (librariesAsync.isLoading || selectedIdAsync.isLoading) {
      return cachedLibrary;
    }

    if (cachedLibrary != null) {
      logger(
        'SelectedLibraryProvider: Selected library ID "$selectedId" not found in fetched libraries. Using cached selected library ${cachedLibrary.id}.',
        tag: 'SelectedLibrary',
        level: InfoLevel.warning,
      );
      return cachedLibrary;
    }

    _selectedLibraryCacheByUserId.remove(activeUserId);
    logger(
      'SelectedLibraryProvider: Selected library ID "$selectedId" not found in user libraries. Error: $e',
      tag: 'SelectedLibrary',
    );
    return null;
  }
}

@riverpod
Library? selectedAbsLibrary(Ref ref) {
  if (ref.watch(absApiProvider) == null) {
    return null;
  }

  return ref.watch(selectedLibraryProvider)?.toLegacyLibrary();
}
