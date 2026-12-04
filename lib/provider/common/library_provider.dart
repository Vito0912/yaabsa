import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show FutureProvider, Notifier, NotifierProvider, Provider;
import 'package:yaabsa/api/library/library.dart';
import 'package:yaabsa/api/me/user.dart';
import 'package:yaabsa/api/routes/abs_api.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/network/dio_factory.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'library_provider.g.dart';

final Map<String, Library> _selectedLibraryCacheByUserId = {};
final Map<String, List<Library>> _userLibrariesCacheByUserId = {};
final Set<String> _selectedLibrarySnapshotHydratedUserIds = <String>{};

const String _selectedLibrarySnapshotSettingKey = 'selectedLibrarySnapshot';

// let a new picker choice supersede earlier shortcut work in this container
final librarySelectionIntentProvider = Provider<Object>((_) => Object());

final launcherCatalogEnabledProvider = NotifierProvider<LauncherCatalogEnabled, bool>(LauncherCatalogEnabled.new);

class LauncherCatalogEnabled extends Notifier<bool> {
  // wait for handset startup before using live results in the picker
  @override
  bool build() => false;

  // enable the shared catalog for this app session
  void enable() => state = true;
}

// bind the account to its configured server rather than its current network alias
String? shortcutLibraryScope(User user) {
  final server = user.server;
  return server == null ? null : sha256.convert(utf8.encode(jsonEncode([user.id, server.externalUrl]))).toString();
}

// never use a profile retained across an account change or reload
final launcherCatalogUserProvider = Provider<User?>((ref) {
  final active = ref.watch(activeUserIdProvider);
  final profile = ref.watch(currentUserProvider);
  final user = profile.asData?.value;
  return !active.isLoading && !profile.isLoading && user?.id == active.asData?.value ? user : null;
});

// fetch live membership without using the UI cache or ambient account retries
final launcherLibraryCatalogProvider = FutureProvider.autoDispose<({String scope, List<Library> libraries})?>((
  ref,
) async {
  final user = ref.watch(launcherCatalogUserProvider);
  final scope = user == null ? null : shortcutLibraryScope(user);
  final token = user?.preferredAuthToken;
  // membership requires a usable account connection
  if (user == null || user.isLocked == true || scope == null || token == null || token.isEmpty) return null;

  ref.listen(serverReachabilityProvider, (previous, next) {
    // check again once the server is reachable
    if (previous == false && next) ref.invalidateSelf();
  });
  final db = ref.read(appDatabaseProvider);
  final server = user.server!;
  final dio = createNativeDio(
    options: BaseOptions(
      baseUrl: server.url,
      headers: {...?server.headers},
      followRedirects: false,
      connectTimeout: const Duration(seconds: 3),
      receiveTimeout: const Duration(seconds: 4),
    ),
  );
  final cancel = CancelToken();
  ref.onDispose(cancel.cancel);
  try {
    final api = ABSApi(dio: dio, user: user)..setBearerAuth('BearerAuth', token);
    final response = await api.getLibraryApi().getLibraries(cancelToken: cancel);
    final activeId = (await db.getGlobalSetting('activeUserId'))?.value;
    final libraries = response.data?.libraries;
    // ignore completions from retired provider instances or accounts
    if (cancel.isCancelled || activeId != user.id || libraries == null) return null;
    return (scope: scope, libraries: List<Library>.unmodifiable(libraries));
  } finally {
    dio.close(force: true);
  }
}, retry: (_, _) => null);

@riverpod
Stream<String?> userLibrariesOrder(Ref ref, String userId) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchUserSetting(userId, 'libraries_order').map((e) => e?.value);
}

/// Provider to fetch all libraries for the current user.
@riverpod
Future<List<Library>> userLibraries(Ref ref) async {
  final userId = ref.watch(currentUserProvider).value?.id;
  final order = userId == null ? null : ref.watch(userLibrariesOrderProvider(userId)).value;
  final cached = ref.watch(cachedUserLibrariesProvider.future);
  // overlay live membership without replacing the offline cache path
  if (ref.watch(launcherCatalogEnabledProvider)) {
    final user = ref.watch(launcherCatalogUserProvider);
    // keep the last same-scope list while verification refreshes
    final verified = ref.watch(launcherLibraryCatalogProvider).value;
    // don't project a list from another account or configured server
    if (user != null && verified != null && verified.scope == shortcutLibraryScope(user)) {
      return orderUserLibraries(verified.libraries, order);
    }
  }

  return orderUserLibraries(await cached, order);
}

// keep the standard cache-backed request active even when live data is available
final cachedUserLibrariesProvider = FutureProvider.autoDispose<List<Library>>((ref) async {
  final activeUserId = ref.watch(currentUserProvider).value?.id;
  ref.listen<bool>(serverReachabilityProvider, (previous, next) {
    // refresh the offline cache on reconnect
    if (previous != next && next) Future.microtask(ref.invalidateSelf);
  });

  final api = ref.watch(absApiProvider);
  List<Library> fetchedLibraries = [];

  // look up the same user's last list when no client is available
  if (api == null) {
    // don't consult a cache without an active account
    if (activeUserId != null) {
      final cachedLibraries = _userLibrariesCacheByUserId[activeUserId];
      // serve the in-memory offline list
      if (cachedLibraries != null) {
        logger(
          'UserLibrariesProvider: ABSApi is null, using ${cachedLibraries.length} cached libraries for user $activeUserId.',
          tag: 'UserLibrariesProvider',
          level: InfoLevel.warning,
        );
        fetchedLibraries = cachedLibraries;
      }
    }
  } else {
    try {
      final librariesResponse = await api.getLibraryApi().getLibraries();
      // persist only a decoded server response
      if (librariesResponse.data != null) {
        final libraries = List<Library>.unmodifiable(librariesResponse.data!.libraries);
        // scope the in-memory result to its request user
        if (activeUserId != null) {
          _userLibrariesCacheByUserId[activeUserId] = libraries;
        }
        fetchedLibraries = libraries;
      }
    } catch (e, s) {
      logger('Error fetching libraries: $e\\n$s', tag: 'UserLibrariesProvider');

      // use only the failing account's existing cache
      if (activeUserId != null) {
        final cachedLibraries = _userLibrariesCacheByUserId[activeUserId];
        // preserve the ordinary offline fallback
        if (cachedLibraries != null) {
          logger(
            'UserLibrariesProvider: Using ${cachedLibraries.length} cached libraries after fetch error for user $activeUserId.',
            tag: 'UserLibrariesProvider',
            level: InfoLevel.warning,
          );
          fetchedLibraries = cachedLibraries;
        }
      }
    }
  }

  return fetchedLibraries;
});

// use one saved order for the picker and the launcher
List<Library> orderUserLibraries(List<Library> libraries, String? customOrderRaw) {
  // use server order without a saved preference
  if (customOrderRaw == null || customOrderRaw.trim().isEmpty || libraries.isEmpty) return libraries;

  try {
    final order = jsonDecode(customOrderRaw) as List<dynamic>;
    final remaining = {for (final library in libraries) library.id: library};
    final ordered = <Library>[];
    // skip duplicate or removed saved ids
    for (final id in order) {
      final library = remaining.remove(id.toString());
      // keep only libraries in the current catalog
      if (library != null) ordered.add(library);
    }
    return List<Library>.unmodifiable([...ordered, ...remaining.values]);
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
    final userId = ref.watch(currentUserProvider).value?.id;
    final librariesAsync = ref.watch(userLibrariesProvider);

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

    if (librariesAsync.hasValue && !librariesAsync.isLoading) {
      final libraries = librariesAsync.value ?? const <Library>[];
      unawaited(
        Future<void>(() async {
          await _ensureSelectionForLibraries(userId: userId, libraries: libraries);
        }),
      );
    }

    logger('SelectedLibraryIdProvider: Watching selected library ID for user $userId.', tag: 'SelectedLibraryId');
    return stream;
  }

  // serialize automatic fallback with explicit shortcut selection
  Future<void> _ensureSelectionForLibraries({required String userId, required List<Library> libraries}) async {
    // an older provider instance can have already been disposed
    if (!ref.mounted) return;
    final db = ref.read(appDatabaseProvider);
    await db.transaction(() async {
      final currentSelectedId = (await db.getUserSetting(userId, 'selectedLibraryId'))?.value;

      // do not apply fallback decisions from a retired catalog
      if (!ref.mounted ||
          ref.read(currentUserProvider).value?.id != userId ||
          !identical(ref.read(userLibrariesProvider).asData?.value, libraries)) {
        return;
      }

      // nothing can be selected without a library
      if (libraries.isEmpty) {
        return;
      }

      final hasValidSelection =
          currentSelectedId != null && libraries.any((library) => library.id == currentSelectedId);
      // a cached picker list cannot prove that a saved shortcut target was removed
      if (!hasValidSelection && currentSelectedId != null && ref.read(launcherCatalogEnabledProvider)) {
        final user = ref.read(launcherCatalogUserProvider);
        final live = ref.read(launcherLibraryCatalogProvider).value;
        // wait for a catalog for this account and server before replacing the selection
        if (user == null || live == null || live.scope != shortcutLibraryScope(user)) return;
      }

      final resolvedLibrary = hasValidSelection
          ? libraries.firstWhere((library) => library.id == currentSelectedId)
          : libraries.first;

      _selectedLibraryCacheByUserId[userId] = resolvedLibrary;
      await _persistSelectedLibrarySnapshot(userId: userId, library: resolvedLibrary);

      // a valid explicit selection wins over fallback
      if (hasValidSelection) {
        return;
      }

      final fallbackLibraryId = resolvedLibrary.id;

      // distinguish first use from a removed library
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

  // warm the offline snapshot without overriding a newer selection
  Future<void> _hydrateSelectedLibraryCache({required String userId}) async {
    final db = ref.read(appDatabaseProvider);

    try {
      final rawSnapshot = (await db.getUserSetting(userId, _selectedLibrarySnapshotSettingKey))?.value;
      // ignore an absent snapshot
      if (rawSnapshot == null || rawSnapshot.trim().isEmpty) {
        return;
      }

      final decoded = jsonDecode(rawSnapshot);
      // only stored library objects hydrate the cache
      if (decoded is! Map) {
        return;
      }

      final library = Library.fromJson(Map<String, dynamic>.from(decoded));
      // don't restore a snapshot after the account or cache has changed
      if (!ref.mounted || ref.read(currentUserProvider).value?.id != userId) return;
      _selectedLibraryCacheByUserId.putIfAbsent(userId, () => library);
      Future.microtask(() {
        // only refresh the profile still mounted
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

  Future<void> _persistSelectedLibrarySnapshot({required String userId, required Library library}) async {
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

  // persist the verified library for the account that authorized the shortcut
  Future<bool> selectFromShortcut(String userId, Library library, bool Function() isCurrent) async {
    final db = ref.read(appDatabaseProvider);
    final retired = Object();
    try {
      final committed = await db.transaction(() async {
        final active = (await db.getGlobalSetting('activeUserId'))?.value;
        // verify persisted account and departure guard before writing
        if (active != userId || !isCurrent()) return false;
        await db.setUserSetting(userId, 'selectedLibraryId', library.id);
        await db.setUserSetting(userId, _selectedLibrarySnapshotSettingKey, jsonEncode(library.toJson()));
        // roll back both writes if the tap retired during the transaction
        if (!isCurrent()) throw retired;
        return true;
      });
      // don't promote an obsolete selection to the current cache
      if (!committed || !isCurrent()) return false;
      _selectedLibraryCacheByUserId[userId] = library;
      return true;
    } catch (error) {
      // propagate database failures rather than treating them as cancellation
      if (!identical(error, retired)) rethrow;
      return false;
    }
  }

  // write an explicit picker selection
  Future<void> set(String? libraryId) async {
    final db = ref.read(appDatabaseProvider);
    final userId = ref.read(currentUserProvider).value?.id;
    // skip incomplete picker choices
    if (userId == null || libraryId == null) return;
    ref.invalidate(librarySelectionIntentProvider);
    logger(
      'SelectedLibraryIdNotifier: Setting selected library ID to $libraryId for user $userId.',
      tag: 'SelectedLibraryId',
    );
    await db.setUserSetting(userId, 'selectedLibraryId', libraryId);

    final libraries = ref.read(userLibrariesProvider).value ?? const <Library>[];
    // update the snapshot only for the chosen library
    for (final library in libraries) {
      // keep the persisted id and offline snapshot in sync
      if (library.id == libraryId) {
        _selectedLibraryCacheByUserId[userId] = library;
        await _persistSelectedLibrarySnapshot(userId: userId, library: library);
        break;
      }
    }
  }
}

@Riverpod(keepAlive: true)
Library? selectedLibrary(Ref ref) {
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
