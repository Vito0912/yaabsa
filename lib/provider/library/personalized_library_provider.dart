import 'package:backend_core/backend_core.dart'
    show DynamicShelf, BackendUpcomingReleasesService, CalendarFeedStatus, MediaBackend, UpcomingRelease;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:async';

import 'package:yaabsa/util/lru_cache.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:backend_abs/api/library/personalized_library.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/series.dart';
import 'package:yaabsa/provider/common/library_item_events.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:dio/dio.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/models/internal_download.dart';

part 'personalized_library_provider.g.dart';

final Map<String, PersonalizedLibrary> _personalizedLibraryCacheByUserLibraryKey =
    LruCache<String, PersonalizedLibrary>();

String _personalizedCacheKey({required String libraryId, required String? userId}) {
  return '${userId ?? ''}:$libraryId';
}

@Riverpod(keepAlive: true)
class PersonalizedLibraryNotifier extends _$PersonalizedLibraryNotifier {
  CancelToken? _activeRequestToken;
  int _refreshGeneration = 0;

  Future<PersonalizedLibrary?> _fetchPersonalizedLibrary(
    String libraryId, {
    required String? userId,
    required MediaBackend? backend,
    bool bypassCache = false,
  }) async {
    final api = ref.read(absApiProvider);
    final cacheKey = _personalizedCacheKey(libraryId: libraryId, userId: userId);
    final cachedLibrary = _personalizedLibraryCacheByUserLibraryKey[cacheKey];

    if (!ref.read(serverReachabilityProvider)) {
      return cachedLibrary;
    }

    if (api == null) {
      final shelvesService = backend?.shelves;
      if (shelvesService != null) {
        final sections = await shelvesService.fetchShelves(libraryId, forceRefresh: bypassCache);
        ShelfEntry<LibraryItem>? recentlyAdded;
        ShelfEntry<Series>? recentSeries;
        final extraLibraryShelves = <ShelfEntry<LibraryItem>>[];

        final l10n = currentAppLocalizations();
        for (final section in sections) {
          if (section.type == 'book' && section.items.isNotEmpty) {
            final legacyItems = section.items.map((item) => item.toLegacyLibraryItem()).toList(growable: false);
            final label = section.id == 'recently-added' ? l10n.shelfRecentlyAdded : section.label;
            final entry = ShelfEntry<LibraryItem>(
              id: section.id,
              label: label,
              labelStringKey: '',
              type: ShelfType.book,
              total: legacyItems.length,
              entities: legacyItems,
            );
            if (section.id == 'recently-added') {
              recentlyAdded = entry;
            } else {
              extraLibraryShelves.add(entry);
            }
          } else if (section.type == 'series' && section.entities.isNotEmpty) {
            final label = section.id == 'upcoming-in-series' ? l10n.shelfComingUpInSeries : section.label;
            final seriesList = section.entities
                .map(
                  (entity) => Series(
                    id: entity.id,
                    name: entity.name,
                    description: entity.description,
                    addedAt: entity.addedAtEpochMs ?? 0,
                  ),
                )
                .toList(growable: false);
            recentSeries = ShelfEntry<Series>(
              id: section.id,
              label: label,
              labelStringKey: '',
              type: ShelfType.series,
              total: seriesList.length,
              entities: seriesList,
            );
          }
        }

        final mapped = PersonalizedLibrary(
          recentlyAdded: recentlyAdded,
          recentSeries: recentSeries,
          extraLibraryShelves: extraLibraryShelves,
        );
        _personalizedLibraryCacheByUserLibraryKey[cacheKey] = mapped;
        return mapped;
      }

      if (cachedLibrary != null) {
        logger(
          'PersonalizedLibraryNotifier: ABSApi is null, using cached personalized data for $libraryId.',
          tag: 'PersonalizedLibraryNotifier',
          level: InfoLevel.warning,
        );
        return cachedLibrary;
      }
      throw StateError('No server connection available.');
    }

    _activeRequestToken?.cancel('Superseded by a newer personalized request');
    final cancelToken = CancelToken();
    _activeRequestToken = cancelToken;

    try {
      final response = await api.getLibraryApi().getPersonalized(
        libraryId,
        cancelToken: cancelToken,
        extra: bypassCache ? const <String, dynamic>{'noCache': true} : null,
      );
      final data = response.data;
      if (data != null &&
          !cancelToken.isCancelled &&
          ref.mounted &&
          ref.read(currentUserProvider).value?.id == userId) {
        _personalizedLibraryCacheByUserLibraryKey[cacheKey] = data;
      }
      return data;
    } on DioException catch (e, s) {
      if (CancelToken.isCancel(e)) {
        rethrow;
      }

      if (cachedLibrary != null) {
        logger(
          'Error fetching personalized library, serving cached data for $libraryId: $e',
          tag: 'PersonalizedLibraryNotifier',
          level: InfoLevel.warning,
        );
        return cachedLibrary;
      }

      logger('Error fetching personalized library: $e\n$s', tag: 'PersonalizedLibraryNotifier', level: InfoLevel.error);
      rethrow;
    } catch (e, s) {
      if (cachedLibrary != null) {
        logger(
          'Unexpected error fetching personalized library, serving cached data for $libraryId: $e',
          tag: 'PersonalizedLibraryNotifier',
          level: InfoLevel.warning,
        );
        return cachedLibrary;
      }

      logger('Error fetching personalized library: $e\n$s', tag: 'PersonalizedLibraryNotifier', level: InfoLevel.error);
      rethrow;
    } finally {
      if (identical(_activeRequestToken, cancelToken)) {
        _activeRequestToken = null;
      }
    }
  }

  @override
  Future<PersonalizedLibrary?> build(String libraryId) async {
    ref.listen<bool>(serverReachabilityProvider, (previous, next) {
      if (previous != next && next) {
        Future.microtask(ref.invalidateSelf);
      }
    });

    ref.listen<LibraryItemMutation?>(libraryItemMutationProvider, (previous, next) {
      if (next == null) {
        return;
      }

      _applyLibraryItemMutation(next, libraryId: libraryId);
    });

    final activeUserId = ref.watch(currentUserProvider.select((user) => user.value?.id));
    final activeBackend = ref.watch(activeBackendProvider);
    final cacheKey = _personalizedCacheKey(libraryId: libraryId, userId: activeUserId);
    final cachedLibrary = _personalizedLibraryCacheByUserLibraryKey[cacheKey];

    ref.onDispose(() {
      _refreshGeneration++;
      _activeRequestToken?.cancel('Personalized provider disposed');
      _activeRequestToken = null;
    });

    if (cachedLibrary != null) {
      unawaited(
        Future<void>(() async {
          if (ref.mounted) {
            await refresh(libraryId);
          }
        }),
      );
      return cachedLibrary;
    }
    return _fetchPersonalizedLibrary(libraryId, userId: activeUserId, backend: activeBackend);
  }

  Future<void> refresh(String libraryId, {bool withLoading = false, bool bypassCache = false}) async {
    final activeUserId = ref.read(currentUserProvider).value?.id;
    final activeBackend = ref.read(activeBackendProvider);
    final cacheKey = _personalizedCacheKey(libraryId: libraryId, userId: activeUserId);

    final generation = ++_refreshGeneration;
    if (withLoading) {
      state = const AsyncValue.loading();
    }

    final fallbackData = state.value ?? _personalizedLibraryCacheByUserLibraryKey[cacheKey];
    final nextState = await AsyncValue.guard(
      () =>
          _fetchPersonalizedLibrary(libraryId, userId: activeUserId, backend: activeBackend, bypassCache: bypassCache),
    );

    if (!ref.mounted || generation != _refreshGeneration || ref.read(currentUserProvider).value?.id != activeUserId) {
      return;
    }

    if (nextState.hasError && fallbackData != null) {
      state = AsyncValue.data(fallbackData);
      return;
    }

    state = nextState;
  }

  void _applyLibraryItemMutation(LibraryItemMutation mutation, {required String libraryId}) {
    final currentLibrary = state.asData?.value;
    if (currentLibrary == null) {
      return;
    }

    final mutationLibraryId = mutation.libraryId?.trim();
    final hasLibraryMismatch =
        mutationLibraryId != null && mutationLibraryId.isNotEmpty && mutationLibraryId != libraryId;
    final itemExistsInShelves = _containsLibraryItem(currentLibrary, mutation.itemId);

    if (hasLibraryMismatch && !itemExistsInShelves) {
      return;
    }

    final nextLibrary = _mutatePersonalizedLibrary(
      currentLibrary,
      mutation: mutation,
      itemExistsInShelves: itemExistsInShelves,
    );
    if (identical(nextLibrary, currentLibrary)) {
      return;
    }

    state = AsyncValue.data(nextLibrary);

    final activeUserId = ref.read(currentUserProvider).value?.id;
    final cacheKey = _personalizedCacheKey(libraryId: libraryId, userId: activeUserId);
    _personalizedLibraryCacheByUserLibraryKey[cacheKey] = nextLibrary;
  }
}

PersonalizedLibrary _mutatePersonalizedLibrary(
  PersonalizedLibrary current, {
  required LibraryItemMutation mutation,
  required bool itemExistsInShelves,
}) {
  ShelfEntry<LibraryItem>? mutateShelf(ShelfEntry<LibraryItem>? shelf) {
    return switch (mutation.type) {
      LibraryItemMutationType.added =>
        itemExistsInShelves
            ? _replaceLibraryItemInShelf(shelf, mutation.item)
            : _prependLibraryItemToShelf(shelf, mutation.item),
      LibraryItemMutationType.updated => _replaceLibraryItemInShelf(shelf, mutation.item),
      LibraryItemMutationType.removed => _removeLibraryItemFromShelf(shelf, mutation.itemId),
    };
  }

  final nextContinueListening = mutateShelf(current.continueListening);
  final nextRecentlyAdded = mutateShelf(current.recentlyAdded);
  final nextDiscover = mutateShelf(current.discover);
  final nextListenAgain = mutateShelf(current.listenAgain);
  final nextContinueSeries = mutateShelf(current.continueSeries);

  var extraShelvesChanged = false;
  final nextExtraLibraryShelves = <ShelfEntry<LibraryItem>>[];
  for (final shelf in current.extraLibraryShelves) {
    final nextShelf = mutateShelf(shelf);
    if (!identical(nextShelf, shelf)) {
      extraShelvesChanged = true;
    }
    nextExtraLibraryShelves.add(nextShelf ?? shelf);
  }

  final changed =
      !identical(nextContinueListening, current.continueListening) ||
      !identical(nextRecentlyAdded, current.recentlyAdded) ||
      !identical(nextDiscover, current.discover) ||
      !identical(nextListenAgain, current.listenAgain) ||
      !identical(nextContinueSeries, current.continueSeries) ||
      extraShelvesChanged;

  if (!changed) {
    return current;
  }

  return current.copyWith(
    continueListening: nextContinueListening,
    recentlyAdded: nextRecentlyAdded,
    discover: nextDiscover,
    listenAgain: nextListenAgain,
    continueSeries: nextContinueSeries,
    extraLibraryShelves: extraShelvesChanged ? nextExtraLibraryShelves : current.extraLibraryShelves,
  );
}

bool _containsLibraryItem(PersonalizedLibrary library, String itemId) {
  bool containsInShelf(ShelfEntry<LibraryItem>? shelf) {
    if (shelf == null) {
      return false;
    }

    return shelf.entities.any((item) => item.id == itemId);
  }

  if (containsInShelf(library.continueListening) ||
      containsInShelf(library.recentlyAdded) ||
      containsInShelf(library.discover) ||
      containsInShelf(library.listenAgain) ||
      containsInShelf(library.continueSeries)) {
    return true;
  }

  for (final shelf in library.extraLibraryShelves) {
    if (containsInShelf(shelf)) {
      return true;
    }
  }

  return false;
}

ShelfEntry<LibraryItem>? _replaceLibraryItemInShelf(ShelfEntry<LibraryItem>? shelf, LibraryItem? item) {
  if (shelf == null || item == null) {
    return shelf;
  }

  final index = shelf.entities.indexWhere((entity) => entity.id == item.id);
  if (index == -1) {
    return shelf;
  }

  final nextEntities = List<LibraryItem>.from(shelf.entities);
  nextEntities[index] = item;
  return shelf.copyWith(entities: nextEntities);
}

ShelfEntry<LibraryItem>? _prependLibraryItemToShelf(ShelfEntry<LibraryItem>? shelf, LibraryItem? item) {
  if (shelf == null || item == null) {
    return shelf;
  }

  if (shelf.id != 'recently-added') {
    return shelf;
  }

  final existingIndex = shelf.entities.indexWhere((entity) => entity.id == item.id);
  final nextEntities = List<LibraryItem>.from(shelf.entities);
  if (existingIndex >= 0) {
    nextEntities[existingIndex] = item;
    return shelf.copyWith(entities: nextEntities);
  }

  nextEntities.insert(0, item);
  return shelf.copyWith(entities: nextEntities, total: shelf.total + 1);
}

ShelfEntry<LibraryItem>? _removeLibraryItemFromShelf(ShelfEntry<LibraryItem>? shelf, String itemId) {
  if (shelf == null) {
    return shelf;
  }

  final existingIndex = shelf.entities.indexWhere((entity) => entity.id == itemId);
  if (existingIndex == -1) {
    return shelf;
  }

  final nextEntities = List<LibraryItem>.from(shelf.entities)..removeAt(existingIndex);
  final nextTotal = shelf.total > 0 ? shelf.total - 1 : nextEntities.length;
  return shelf.copyWith(entities: nextEntities, total: nextTotal);
}

@riverpod
Stream<List<InternalDownload>> libraryDownloads(Ref ref, String libraryId) {
  final userId = ref.watch(currentUserProvider.select((user) => user.value?.id));
  if (userId == null) {
    return Stream.value(const <InternalDownload>[]);
  }
  final db = ref.watch(appDatabaseProvider);
  return db.watchStoredDownloadsForLibrary(userId, libraryId);
}

BackendUpcomingReleasesService? _upcomingServiceFor(MediaBackend? backend) {
  if (backend == null) {
    return null;
  }

  if (!backend.capabilities.browse.supportsUpcomingReleases) {
    return null;
  }

  return backend.upcomingReleases;
}

@riverpod
Future<List<UpcomingRelease>> upcomingReleases(Ref ref, String? libraryId) async {
  final backend = ref.watch(activeBackendProvider);
  final service = _upcomingServiceFor(backend);
  if (service == null) {
    return const <UpcomingRelease>[];
  }

  return service.listUpcoming(libraryId: libraryId);
}

@riverpod
class UpcomingCalendarFeed extends _$UpcomingCalendarFeed {
  @override
  Future<CalendarFeedStatus?> build() async {
    final backend = ref.watch(activeBackendProvider);
    final service = _upcomingServiceFor(backend);
    if (service == null) {
      return null;
    }

    return service.getCalendarFeedStatus();
  }

  Future<CalendarFeedStatus?> mint() async {
    final backend = ref.read(activeBackendProvider);
    final service = _upcomingServiceFor(backend);
    if (service == null) {
      return null;
    }

    final status = await service.mintCalendarFeed();
    if (ref.mounted) {
      state = AsyncData(status);
    }

    return status;
  }

  Future<void> revoke() async {
    final backend = ref.read(activeBackendProvider);
    final service = _upcomingServiceFor(backend);
    if (service == null) {
      return;
    }

    await service.revokeCalendarFeed();
    if (ref.mounted) {
      state = const AsyncData(CalendarFeedStatus(active: false));
    }
  }
}

@riverpod
Future<List<DynamicShelf>> navigationShelves(Ref ref) async {
  final enabled = ref.watch(effectiveCapabilitiesProvider).backend.browse.supportsDynamicShelves;
  if (!enabled || !ref.watch(serverReachabilityProvider)) {
    return const [];
  }

  final service = ref.watch(activeBackendProvider)?.dynamicShelves;
  if (service == null) {
    return const [];
  }
  return service.listShelves();
}

void refreshCustomShelves(WidgetRef ref) {
  ref.invalidate(navigationShelvesProvider);
  ref.invalidate(personalizedLibraryProvider);
}
