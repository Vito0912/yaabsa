import 'dart:async';
import 'dart:convert';

import 'package:yaabsa/features/library/library_facet_selection.dart';

import 'package:backend_core/backend_core.dart' show LibraryItemsQuery, MediaItem;
import 'package:dio/dio.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/util/lru_cache.dart';
import 'package:backend_abs/api/library/request/library_filter.dart';
import 'package:backend_abs/api/library/request/library_items_request.dart';
import 'package:backend_abs/api/library/request/library_sort.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/local_cover_path.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/provider/common/library_item_events.dart';

part 'library_item_provider.freezed.dart';
part 'library_item_provider.g.dart';
part 'library_item_details.dart';
part 'library_item_mutations.dart';

const int _itemsPerPage = 20;

typedef LibrarySortScope = ({String userId, String mediaType});

@freezed
abstract class LibraryItemState with _$LibraryItemState {
  const factory LibraryItemState({
    @Default([]) List<LibraryItem> items,
    required int currentPage,
    required bool hasNextPage,
    String? libraryId,
    String? sort,
    int? desc,
    String? filter,
    int? collapseseries,
    String? include,
    Object? error,
    StackTrace? stackTrace,
    @Default(false) bool isLoadingNextPage,
    @Default(0) int totalItems,
  }) = _LibraryItemState;
}

const defaultLibraryItemsRequest = LibraryItemsRequest(limit: _itemsPerPage, page: 0);
final Map<String, LibraryItem> _liveLibraryItemSnapshotById = LruCache<String, LibraryItem>();
final Set<String> _removedLibraryItemIds = <String>{};

LibraryItem? getLiveLibraryItemSnapshot(String itemId) {
  return _liveLibraryItemSnapshotById[itemId];
}

final class LibraryItemsRequestCancelled implements Exception {
  const LibraryItemsRequestCancelled();
}

@riverpod
class LibraryItemsNotifier extends _$LibraryItemsNotifier {
  bool _isEnsuringIndex = false;
  bool _replacingItems = false;
  bool _recordingMutations = false;
  int _requestGeneration = 0;
  CancelToken? _requestToken;
  LibraryItemState? _requestedState;
  LibrarySortSelection? _ordinarySort;
  final Map<String, LibraryItemMutation> _pendingMutations = {};

  void _cancelActiveRequest(String reason) {
    final token = _requestToken;
    _requestToken = null;
    if (token != null && !token.isCancelled) {
      token.cancel(reason);
    }
  }

  int _beginRequest() {
    _cancelActiveRequest('Library request superseded');
    _requestToken = CancelToken();
    _pendingMutations.clear();
    _recordingMutations = true;
    return ++_requestGeneration;
  }

  bool _isCurrentRequest(int generation) {
    return ref.mounted && generation == _requestGeneration;
  }

  LibraryItemState _resolvePendingMutations(LibraryItemState next) {
    _recordingMutations = false;
    final mutations = _pendingMutations.values.toList(growable: false);
    _pendingMutations.clear();
    var resolved = next;
    for (final mutation in mutations) {
      final result = _mutateLibraryItems(resolved, mutation, libraryId: libraryId);
      if (result.reload) {
        final operationRef = ref;
        Future.microtask(() {
          if (operationRef.mounted) {
            operationRef.invalidateSelf();
          }
        });
      }
      resolved = result.state ?? resolved;
    }
    return resolved;
  }

  void _publishItems(LibraryItemState next) {
    state = AsyncData(_resolvePendingMutations(next));
  }

  bool _isSortAccountCurrent(LibrarySortScope scope) {
    return ref.read(currentUserProvider).value?.id == scope.userId;
  }

  String get _sortSettingKey => 'library_sort:$libraryId';

  // series sequence applies only to the current filter
  LibrarySortSelection? _ordinarySortSelection(String sort, int desc, String mediaType) {
    final value = LibrarySortValueX.tryParse(sort);
    if ((desc != 0 && desc != 1) ||
        !getLibrarySortOptions(libraryMediaType: mediaType, activeFilter: null).contains(value)) {
      return null;
    }
    return LibrarySortSelection(sort: sort, desc: desc);
  }

  LibrarySortSelection? _readSort(SettingsManager settings, LibrarySortScope scope) {
    final raw = settings.getUserSetting<String>(scope.userId, _sortSettingKey, defaultValue: '');
    if (raw.isEmpty) {
      return null;
    }

    try {
      if (jsonDecode(raw) case {'sort': final String sort, 'desc': final int desc}) {
        return _ordinarySortSelection(sort, desc, scope.mediaType);
      }
    } on FormatException {
      return null;
    }
    return null;
  }

  Future<void> _saveSort(LibrarySortScope scope, LibrarySortSelection selection) async {
    final cache = ref.read(settingsCacheProvider);
    final key = _sortSettingKey;
    final previous = cache.get<String>(scope.userId, key);
    final encoded = jsonEncode({'sort': selection.sort, 'desc': selection.desc});
    try {
      await ref.read(settingsManagerProvider.notifier).setUserSetting(scope.userId, key, encoded);
    } catch (_) {
      // undo the failed optimistic cache update without replacing a newer choice
      if (cache.get<String>(scope.userId, key) == encoded) {
        cache.set<String>(scope.userId, previous, key);
      }
    }
  }

  String? _nextBackendCursor;

  Future<LibraryItemState> _fetchItems(
    String libraryId,
    int page, {
    String? sort,
    int? desc,
    String? filter,
    bool useCurrentFilterFallback = true,
    bool forceServer = false,
    int? collapseseries,
    String? include,
  }) async {
    final scope = sortScope;
    if (scope != null && !_isSortAccountCurrent(scope)) {
      throw const LibraryItemsRequestCancelled();
    }
    final absApi = ref.read(absApiProvider);
    final currentVal = state.asData?.value;
    final resolvedSort = sort ?? currentVal?.sort ?? defaultLibrarySortWireValue;
    final resolvedDesc = desc ?? currentVal?.desc ?? defaultLibrarySortDesc;
    final resolvedFilter = normalizeLibraryFilterQuery(
      useCurrentFilterFallback ? (filter ?? currentVal?.filter) : filter,
    );

    final backend = ref.read(activeBackendProvider);
    final requestToken = _requestToken;
    final resolvedInclude = include ?? currentVal?.include;
    if (backend != null && (resolvedInclude == null || resolvedInclude.isEmpty || absApi == null)) {
      if (page == 0) {
        _nextBackendCursor = null;
      }

      final facets = decodeLibraryFacets(resolvedFilter);
      final rules = decodeLibraryRules(resolvedFilter);
      final paged = await backend.libraries.listItems(
        LibraryItemsQuery(
          libraryId: libraryId,
          page: page,
          limit: _itemsPerPage,
          cursor: page == 0 ? null : _nextBackendCursor,
          sort: mapLegacySortToField(resolvedSort),
          descending: resolvedDesc != 0,
          rules: rules,
          filter: facets.isEmpty && rules == null ? mapLegacyFilterToBackend(resolvedFilter) : null,
          facets: facets,
          collapseSeries: (collapseseries ?? currentVal?.collapseseries) == 1,
        ),
        forceRefresh: forceServer || resolvedFilter == 'issues',
      );
      if (!ref.mounted || requestToken?.isCancelled == true || !identical(ref.read(activeBackendProvider), backend)) {
        throw const LibraryItemsRequestCancelled();
      }

      _nextBackendCursor = paged.nextCursor;
      final mappedItems = paged.items.map((item) => item.toLegacyLibraryItem()).toList(growable: false);
      final latestItems = state.asData?.value.items ?? currentVal?.items ?? const <LibraryItem>[];
      final List<LibraryItem> newItems = page == 0 ? mappedItems : <LibraryItem>[...latestItems, ...mappedItems];

      return LibraryItemState(
        items: newItems,
        currentPage: page,
        hasNextPage: paged.hasMore,
        libraryId: libraryId,
        sort: resolvedSort,
        desc: resolvedDesc,
        filter: resolvedFilter,
        collapseseries: collapseseries ?? currentVal?.collapseseries,
        include: include ?? currentVal?.include,
        totalItems: paged.totalCount ?? newItems.length,
        isLoadingNextPage: false,
      );
    }

    if (absApi == null) {
      throw StateError('Library service unavailable.');
    }

    final request = LibraryItemsRequest(
      limit: _itemsPerPage,
      page: page,
      sort: resolvedSort,
      desc: resolvedDesc,
      filter: normalizeLibraryFilterQuery(useCurrentFilterFallback ? (filter ?? currentVal?.filter) : filter),
      collapseseries: collapseseries ?? currentVal?.collapseseries,
      include: include ?? currentVal?.include,
    );

    try {
      final response = await absApi.getLibraryApi().getLibraryItems(
        libraryId,
        request,
        cancelToken: requestToken,
        extra: forceServer || request.filter == 'issues' ? const <String, dynamic>{'doNotCache': true} : null,
      );
      final cancellation = requestToken?.cancelError;
      if (cancellation != null) {
        throw cancellation;
      }
      final data = response.data;
      if (data == null) {
        throw Exception('No data received from API');
      }

      final totalResults = data.total ?? 0;
      final latestItems = state.asData?.value.items ?? currentVal?.items ?? <LibraryItem>[];
      final List<LibraryItem> newItems = page == 0
          ? List<LibraryItem>.from(data.results)
          : <LibraryItem>[...latestItems, ...data.results];

      return LibraryItemState(
        items: newItems,
        currentPage: page,
        hasNextPage: totalResults > newItems.length,
        libraryId: libraryId,
        sort: request.sort,
        desc: request.desc,
        filter: request.filter,
        collapseseries: request.collapseseries,
        include: request.include,
        totalItems: totalResults,
        isLoadingNextPage: false,
      );
    } catch (e, s) {
      if (scope != null && e is DioException && CancelToken.isCancel(e)) {
        throw const LibraryItemsRequestCancelled();
      }
      throw Exception('Failed to fetch library items: $e, Stack: $s');
    }
  }

  @override
  Future<LibraryItemState> build(
    String libraryId, {
    String? initialSort,
    int? initialDesc,
    String? initialFilter,
    int? initialCollapseSeries,
    String? initialInclude,
    LibrarySortScope? sortScope,
  }) async {
    _beginRequest();
    _replacingItems = false;
    _requestedState = null;
    _ordinarySort = null;

    final retention = ref.keepAlive();
    Timer? retentionTimer;
    ref.onCancel(() {
      retentionTimer = Timer(const Duration(minutes: 10), retention.close);
    });
    ref.onResume(() => retentionTimer?.cancel());
    ref.onDispose(() {
      retentionTimer?.cancel();
    });
    ref.onDispose(() {
      _requestGeneration++;
      _cancelActiveRequest('Library provider disposed');
    });
    ref.listen<LibraryItemMutation?>(libraryItemMutationProvider, (previous, next) {
      if (next == null) {
        return;
      }

      _applyLibraryItemMutation(next);
    });

    final generation = _requestGeneration;
    try {
      if (sortScope != null) {
        final settings = ref.read(settingsManagerProvider.notifier);
        try {
          if (!settings.isInitialized) {
            await settings.ensureInitialized();
          }
        } catch (error) {
          logger('Could not load library sorting: $error', tag: 'LibraryItemsNotifier', level: InfoLevel.warning);
        }
        if (!_isCurrentRequest(generation)) {
          throw const LibraryItemsRequestCancelled();
        }

        _ordinarySort = _readSort(settings, sortScope);
      }
      final initial = await _fetchItems(
        libraryId,
        0,
        sort: _ordinarySort?.sort ?? initialSort ?? defaultLibrarySortWireValue,
        desc: _ordinarySort?.desc ?? initialDesc ?? defaultLibrarySortDesc,
        filter: initialFilter,
        useCurrentFilterFallback: sortScope == null,
        collapseseries: initialCollapseSeries,
        include: initialInclude,
      );
      if (!_isCurrentRequest(generation)) {
        return initial;
      }
      return _resolvePendingMutations(initial);
    } finally {
      if (_isCurrentRequest(generation)) {
        _recordingMutations = false;
        _pendingMutations.clear();
      }
    }
  }

  Future<void> fetchNextPage() async {
    final currentState = state.value;
    if (_replacingItems ||
        currentState == null ||
        !currentState.hasNextPage ||
        currentState.isLoadingNextPage ||
        currentState.libraryId == null) {
      return;
    }

    final generation = _beginRequest();
    state = AsyncData(currentState.copyWith(isLoadingNextPage: true, error: null, stackTrace: null));

    try {
      final nextPageData = await _fetchItems(
        currentState.libraryId!,
        currentState.currentPage + 1,
        sort: currentState.sort,
        desc: currentState.desc,
        filter: currentState.filter,
        collapseseries: currentState.collapseseries,
        include: currentState.include,
      );
      if (_isCurrentRequest(generation)) {
        _publishItems(nextPageData);
      }
    } catch (e, s) {
      if (_isCurrentRequest(generation)) {
        _recordingMutations = false;
        _pendingMutations.clear();
        final latest = state.value ?? currentState;
        state = AsyncData(latest.copyWith(isLoadingNextPage: false, error: e, stackTrace: s));
      }
    }
  }

  Future<void> ensureLoadedForIndex(int index) async {
    if (index < 0 || _isEnsuringIndex) {
      return;
    }

    _isEnsuringIndex = true;
    try {
      while (ref.mounted) {
        final currentState = state.value;
        if (currentState == null ||
            currentState.error != null ||
            currentState.libraryId == null ||
            !currentState.hasNextPage ||
            currentState.isLoadingNextPage ||
            index < currentState.items.length) {
          break;
        }

        final previousPage = currentState.currentPage;
        final generation = _requestGeneration;
        await fetchNextPage();
        if (!ref.mounted) {
          break;
        }
        final next = state.value;
        if (next == null || next.error != null || next.currentPage <= previousPage) {
          break;
        }
        if (_replacingItems || _requestGeneration != generation + 1) {
          break;
        }
      }
    } finally {
      _isEnsuringIndex = false;
    }
  }

  void _applyLibraryItemMutation(LibraryItemMutation mutation) {
    if (_recordingMutations) {
      _pendingMutations[mutation.itemId] = mutation;
    }
    final current = state.asData?.value;
    if (current == null) {
      return;
    }

    final result = _mutateLibraryItems(current, mutation, libraryId: libraryId);
    if (result.reload) {
      ref.invalidateSelf();
      return;
    }
    final next = result.state;
    if (next != null) {
      state = AsyncData(next);
    }
  }

  Future<bool> _updateAndRefetch({
    String? sort,
    int? desc,
    String? filter,
    int? collapseseries,
    String? include,
    bool clearFilter = false,
    bool propagateFailure = false,
  }) async {
    final scope = sortScope;
    if (scope != null && !_isSortAccountCurrent(scope)) {
      return false;
    }

    final visibleState = state.asData?.value;
    final currentLoadedState = _requestedState ?? visibleState;
    final targetLibraryId = currentLoadedState?.libraryId ?? libraryId;

    final newFilter = clearFilter
        ? null
        : (filter ?? (currentLoadedState != null ? currentLoadedState.filter : initialFilter));
    var newSort = sort ?? currentLoadedState?.sort ?? _ordinarySort?.sort ?? initialSort ?? defaultLibrarySortWireValue;
    var newDesc = desc ?? currentLoadedState?.desc ?? _ordinarySort?.desc ?? initialDesc ?? defaultLibrarySortDesc;

    Future<void>? sortWrite;
    if (scope != null && sort != null) {
      final selected = _ordinarySortSelection(sort, newDesc, scope.mediaType);
      if (selected != null) {
        _ordinarySort = selected;
        sortWrite = _saveSort(scope, selected);
      }
    }

    // leaving a series returns to the last ordinary sort
    if (newSort == LibrarySortValue.sequence.wireValue && !_isSeriesFilterQuery(newFilter)) {
      newSort = _ordinarySort?.sort ?? defaultLibrarySortWireValue;
      newDesc = _ordinarySort?.desc ?? defaultLibrarySortDesc;
    }

    final newCollapseSeries =
        collapseseries ?? (currentLoadedState != null ? currentLoadedState.collapseseries : initialCollapseSeries);
    final newInclude = include ?? (currentLoadedState != null ? currentLoadedState.include : initialInclude);

    if (currentLoadedState == null) {
      state = const AsyncValue.loading();
    }

    final generation = _beginRequest();
    _replacingItems = true;
    _requestedState = (currentLoadedState ?? LibraryItemState(currentPage: 0, hasNextPage: false)).copyWith(
      libraryId: targetLibraryId,
      sort: newSort,
      desc: newDesc,
      filter: newFilter,
      collapseseries: newCollapseSeries,
      include: newInclude,
    );

    try {
      final newState = await _fetchItems(
        targetLibraryId,
        0,
        sort: newSort,
        desc: newDesc,
        filter: newFilter,
        useCurrentFilterFallback: false,
        collapseseries: newCollapseSeries,
        include: newInclude,
      );
      if (!_isCurrentRequest(generation)) {
        return false;
      }

      _publishItems(newState);
    } catch (e, s) {
      if (!_isCurrentRequest(generation)) {
        return false;
      }

      if (visibleState != null) {
        state = AsyncData(visibleState.copyWith(isLoadingNextPage: false, error: e, stackTrace: s));
      } else {
        state = AsyncError<LibraryItemState>(e, s);
      }

      if (propagateFailure) {
        rethrow;
      }
      return false;
    } finally {
      if (_isCurrentRequest(generation)) {
        _recordingMutations = false;
        _pendingMutations.clear();
        _replacingItems = false;
        _requestedState = null;
      }
      // let storage finish independently of the request outcome
      if (sortWrite != null) {
        await sortWrite;
      }
    }
    return _isCurrentRequest(generation);
  }

  Future<void> setSort(String newSort, {int? newDesc}) async {
    await _updateAndRefetch(sort: newSort, desc: newDesc);
  }

  Future<bool> setFilter(String newFilter, {bool propagateFailure = false}) {
    return _updateAndRefetch(filter: newFilter, propagateFailure: propagateFailure);
  }

  Future<void> clearFilter() async {
    await _updateAndRefetch(clearFilter: true);
  }

  Future<void> setCollapseSeries(int newCollapseSeries) async {
    await _updateAndRefetch(collapseseries: newCollapseSeries);
  }

  Future<void> setInclude(String newInclude) async {
    await _updateAndRefetch(include: newInclude);
  }

  Future<void> refresh() async {
    final visibleState = state.asData?.value;
    final currentLoadedState = _requestedState ?? visibleState;
    final targetLibraryId = currentLoadedState?.libraryId ?? libraryId;
    final refreshSort = currentLoadedState?.sort ?? _ordinarySort?.sort ?? initialSort ?? defaultLibrarySortWireValue;
    final refreshDesc = currentLoadedState?.desc ?? _ordinarySort?.desc ?? initialDesc ?? defaultLibrarySortDesc;
    final refreshFilter = currentLoadedState != null ? currentLoadedState.filter : initialFilter;
    final refreshCollapseSeries = currentLoadedState != null
        ? currentLoadedState.collapseseries
        : initialCollapseSeries;
    final refreshInclude = currentLoadedState != null ? currentLoadedState.include : initialInclude;

    if (currentLoadedState == null) {
      state = const AsyncValue.loading();
    }

    final generation = _beginRequest();
    _replacingItems = true;
    try {
      final newState = await _fetchItems(
        targetLibraryId,
        0,
        sort: refreshSort,
        desc: refreshDesc,
        filter: refreshFilter,
        useCurrentFilterFallback: false,
        collapseseries: refreshCollapseSeries,
        include: refreshInclude,
        forceServer: true,
      );
      if (!_isCurrentRequest(generation)) {
        return;
      }
      _publishItems(newState);
    } catch (e, s) {
      if (!_isCurrentRequest(generation)) {
        return;
      }
      if (visibleState != null) {
        state = AsyncData(visibleState.copyWith(isLoadingNextPage: false, error: e, stackTrace: s));
      } else {
        state = AsyncError(e, s);
      }
    } finally {
      if (_isCurrentRequest(generation)) {
        _recordingMutations = false;
        _pendingMutations.clear();
        _replacingItems = false;
        _requestedState = null;
      }
    }
  }
}

bool _isSeriesFilterQuery(String? filter) {
  final parsed = parseGroupedLibraryFilterQuery(filter);
  return parsed?.group == LibraryFilterGroup.series;
}
