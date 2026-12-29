import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:backend_core/backend_core.dart' show BackendFeature, BackendLibraryFacetsService, MediaItem;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:yaabsa/components/app/item/editor/library_item_edit_overlay.dart';
import 'package:yaabsa/components/app/library/library_filter_toolbar.dart';
import 'package:yaabsa/components/app/library/library_item_context_menu.dart';
import 'package:yaabsa/components/app/library/library_items_grid.dart';
import 'package:yaabsa/components/app/library/library_multi_select_host.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:yaabsa/components/common/scroll_to_top_button.dart';
import 'package:yaabsa/components/common/loading_view.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/primary_library_items_query.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/server_management_preferences.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:yaabsa/util/library_view_subtitle_preferences.dart';
import 'package:yaabsa/util/library_view_subtitles.dart';
import 'package:yaabsa/components/common/pinned_scroll_header.dart';

class LibraryView extends HookConsumerWidget {
  const LibraryView({
    super.key,
    this.initialFilter,
    this.toolbarTitle,
    this.onToolbarBack,
    this.usePrimaryQuery = false,
  });

  final String? initialFilter;
  final String? toolbarTitle;
  final VoidCallback? onToolbarBack;
  final bool usePrimaryQuery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final editingItemId = useState<String?>(null);
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    final serverReachable = ref.watch(serverStatusProvider).value ?? false;

    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    final currentUser = ref.watch(currentUserProvider).value;
    final rawSubtitlePreferences = watchUserSetting<String>(
      ref,
      currentUser?.id,
      LibraryViewSubtitleView.library.settingKey,
      defaultValue: LibraryViewSubtitlePreferencesCodec.defaultEncodedFor(LibraryViewSubtitleView.library),
    );
    final subtitlePreferences = LibraryViewSubtitlePreferencesCodec.decode(
      rawSubtitlePreferences,
      LibraryViewSubtitleView.library,
    );
    final managementPreferences = readServerManagementPreferences(ref, currentUser?.id);
    final String libraryId = selectedLibrary.id;
    final filterDataAsync = ref.watch(libraryFilterDataProvider(libraryId));

    final api = ref.watch(absApiProvider);
    final backend = ref.watch(activeBackendProvider);
    if (api == null && backend == null) {
      return ConnectionIssueView.offline();
    }

    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    if (!capabilities.mediaGate(selectedLibrary.primaryKind).isAllowed) {
      return Center(child: Text(context.l10n.errorBookLibrariesOnly));
    }

    final primaryQuery = usePrimaryQuery ? ref.watch(primaryLibraryItemsQueryProvider)?.itemsProvider : null;
    final collapseSeriesEnabled =
        primaryQuery == null &&
        initialFilter != 'issues' &&
        selectedLibrary.legacyMediaType == 'book' &&
        capabilities.canShowSeries &&
        watchUserSetting<bool>(ref, currentUser?.id, SettingKeys.collapseSeries);
    final itemsProvider =
        primaryQuery ??
        libraryItemsProvider(
          libraryId,
          initialFilter: initialFilter,
          initialCollapseSeries: collapseSeriesEnabled ? 1 : 0,
        );
    final libraryItemsStateAsync = ref.watch(itemsProvider);
    final loadedItems = libraryItemsStateAsync.asData?.value.items;
    final backendTypeId = backend?.typeId.value ?? '';
    final mediaItemCacheRef = useRef<Map<String, ({int? updatedAt, MediaItem mediaItem})>>(
      <String, ({int? updatedAt, MediaItem mediaItem})>{},
    );
    final mediaItemCacheScopeRef = useRef<Object?>(null);
    final cacheScope = (libraryId, backendTypeId, backend);
    if (mediaItemCacheScopeRef.value != cacheScope) {
      mediaItemCacheScopeRef.value = cacheScope;
      mediaItemCacheRef.value = <String, ({int? updatedAt, MediaItem mediaItem})>{};
    }

    final mediaItems = <String, MediaItem>{};
    if (loadedItems != null) {
      final cache = mediaItemCacheRef.value;
      for (final item in loadedItems) {
        final cached = cache[item.id];
        if (cached != null && cached.updatedAt == item.updatedAt) {
          mediaItems[item.id] = cached.mediaItem;
        } else {
          final converted = item.toMediaItem(
            backendType: backendTypeId,
            cover: item.hasCover ? backend?.resolveItemCover(item.id, coverToken: item.updatedAt?.toString()) : null,
          );
          cache[item.id] = (updatedAt: item.updatedAt, mediaItem: converted);
          mediaItems[item.id] = converted;
        }
      }
    }

    final content = libraryItemsStateAsync.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      data: (state) {
        final items = state.items;
        final canManageBooks = selectedLibrary.legacyMediaType == 'book';
        final canEditItems = capabilities.canEditMetadata && managementPreferences.editItemsEnabled;
        final canQuickMatchItems =
            canManageBooks &&
            canEditItems &&
            capabilities.featureGate(BackendFeature.metadataMatch).isAllowed &&
            managementPreferences.allowMatchesQuickMatchesEnabled;
        final subtitleResolver = LibraryViewSubtitleResolver(
          preferences: subtitlePreferences,
          view: LibraryViewSubtitleView.library,
          activeSort: state.sort,
        );
        final canSelect =
            capabilities.canDownload ||
            capabilities.backend.playback.supportsProgressSync ||
            canQuickMatchItems ||
            capabilities.canDeleteItems ||
            capabilities.backend.browse.supportsPlaylistManagement ||
            capabilities.backend.browse.supportsCollectionManagement;
        if (editingItemId.value != null &&
            !items.any((item) => item.id == editingItemId.value && item.collapsedSeries == null)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            editingItemId.value = null;
          });
        }

        return LibraryMultiSelectHost(
          scopeKey: 'library:$libraryId:${initialFilter ?? ''}',
          libraryId: libraryId,
          visibleItems: items,
          enableShiftRange: true,
          canAddToPlaylist: canManageBooks && capabilities.canShowPlaylists && currentUser != null,
          canAddToCollection:
              canManageBooks &&
              capabilities.canShowCollections &&
              capabilities.canEditMetadata &&
              managementPreferences.collectionsEnabled,
          canQuickMatchItems: canQuickMatchItems,
          canDeleteItems: canManageBooks && capabilities.canDeleteItems && managementPreferences.deleteItemsEnabled,
          currentUserId: currentUser?.id,
          onAfterDelete: () => ref.read(itemsProvider.notifier).refresh(),
          builder: (context, selection) {
            final bottomInset = MediaQuery.paddingOf(context).bottom;

            final catalog = backend?.catalogEntities;
            final header = LibraryFilterToolbar(
              facetService:
                  capabilities.backend.browse.supportedFacets.isNotEmpty && catalog is BackendLibraryFacetsService
                  ? catalog as BackendLibraryFacetsService
                  : null,
              browseCapabilities: capabilities.backend.browse,
              libraryMediaType: selectedLibrary.legacyMediaType,
              activeFilter: state.filter,
              activeSort: state.sort,
              activeSortDesc: state.desc,
              filterDataAsync: filterDataAsync,
              onFilterSelected: (filterQuery) => ref.read(itemsProvider.notifier).setFilter(filterQuery),
              onSortSelected: (sortSelection) =>
                  ref.read(itemsProvider.notifier).setSort(sortSelection.sort, newDesc: sortSelection.desc),
              onClearFilter: () => ref.read(itemsProvider.notifier).clearFilter(),
              title: toolbarTitle,
              onBack: onToolbarBack,
            );

            final scrollHeader = toolbarTitle == null ? header : null;
            final scrollContent = items.isEmpty && !state.hasNextPage && !state.isLoadingNextPage
                ? CustomScrollView(
                    controller: scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      if (scrollHeader != null) PinnedScrollHeader(child: scrollHeader),
                      SliverPadding(
                        padding: EdgeInsets.only(bottom: bottomInset),
                        sliver: SliverToBoxAdapter(
                          child: SizedBox(
                            height: 200,
                            child: Center(
                              child: Text(
                                state.filter == 'issues'
                                    ? context.l10n.statusNoMissingOrIncompleteItems
                                    : context.l10n.statusNoItemsInLibrary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : LibraryItemsGrid(
                    scrollController: scrollController,
                    bottomInset: bottomInset,
                    header: scrollHeader,
                    items: items,
                    mediaItemsById: mediaItems,
                    totalItems: state.totalItems,
                    hasNextPage: state.hasNextPage,
                    api: api,
                    subtitleBuilder: (item) => subtitleResolver.forMediaItem(mediaItems[item.id]!),
                    onPlayItem: (item, _) async {
                      if (item.mediaType == 'podcast' || item.media?.podcastMedia != null) {
                        try {
                          final resolvedItem =
                              (await api?.getLibraryItemApi().getLibraryItem(itemId: item.id))?.data ?? item;
                          final episodes = (resolvedItem.media?.podcastMedia?.episodes ?? const <Episode>[])
                              .where((episode) => episode.audioFile != null)
                              .toList(growable: false);
                          final episode = episodes.firstOrNull;
                          if (episode == null) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(content: Text(context.l10n.statusPodcastNoPlayableEpisodes)));
                            }
                            return;
                          }

                          await audioHandler.playPodcastEpisode(
                            resolvedItem,
                            episode,
                            episodeIndex: 0,
                            orderedEpisodes: episodes,
                          );
                        } catch (error) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(SnackBar(content: Text(context.l10n.errorMediaCannotPlay)));
                          }
                        }
                        return;
                      }

                      audioHandler.playLibraryItem(item, sort: state.sort, desc: state.desc, filter: state.filter);
                    },
                    onEnsureLoadedForIndex: (index) {
                      ref.read(itemsProvider.notifier).ensureLoadedForIndex(index);
                    },
                    selectionMode: selection.selectionMode,
                    selectedItemIds: selection.selectedItemIds,
                    onToggleSelection: canSelect ? (_, index) => selection.toggleSelectionByIndex(index) : null,
                    onEnterSelectionMode: canSelect ? (_, index) => selection.enterSelectionByIndex(index) : null,
                    canEditItems: canEditItems,
                    onEditItem: (item, _) {
                      if (selection.selectionMode || item.collapsedSeries != null) {
                        return;
                      }
                      editingItemId.value = item.id;
                    },
                    onItemContextMenu: (item, _, position) async {
                      await showLibraryItemContextMenu(
                        context: context,
                        ref: ref,
                        item: item,
                        position: position,
                        canEdit: canEditItems && item.collapsedSeries == null,
                        canQuickMatch: canQuickMatchItems,
                        canDelete:
                            canManageBooks && capabilities.canDeleteItems && managementPreferences.deleteItemsEnabled,
                        canAddToCollection:
                            canManageBooks &&
                            capabilities.canShowCollections &&
                            capabilities.canEditMetadata &&
                            managementPreferences.collectionsEnabled,
                        currentUserId: currentUser?.id,
                        filterData: filterDataAsync.asData?.value,
                        onEdit: () {
                          if (!selection.selectionMode && item.collapsedSeries == null) {
                            editingItemId.value = item.id;
                          }
                        },
                        onAfterDelete: () => ref.read(itemsProvider.notifier).refresh(),
                      );
                    },
                  );

            return Stack(
              children: [
                Positioned.fill(
                  child: scrollHeader != null
                      ? scrollContent
                      : Column(
                          children: [
                            header,
                            Expanded(child: scrollContent),
                          ],
                        ),
                ),
                ScrollToTopButton(controller: scrollController),
                if (editingItemId.value != null &&
                    items.any((item) => item.id == editingItemId.value && item.collapsedSeries == null))
                  LibraryItemEditOverlay(
                    orderedItemIds: items
                        .where((item) => item.collapsedSeries == null)
                        .map((item) => item.id)
                        .toList(growable: false),
                    currentItemId: editingItemId.value!,
                    filterData: filterDataAsync.asData?.value,
                    onSelectItem: (itemId) {
                      editingItemId.value = itemId;
                    },
                    onClose: () {
                      editingItemId.value = null;
                    },
                    onItemSaved: (_, _) async {},
                  ),
              ],
            );
          },
        );
      },
      loading: () => const LoadingView(),
      error: (err, stack) {
        if (!serverReachable) {
          return ConnectionIssueView.offline(
            onRetry: () async {
              ref.invalidate(itemsProvider);
              await ref.read(itemsProvider.future);
            },
          );
        }

        return ConnectionIssueView.requestFailed(
          error: err,
          title: context.l10n.errorLoadingNamedContent(context.l10n.libraryItems),
          onRetry: () async {
            ref.invalidate(itemsProvider);
            await ref.read(itemsProvider.future);
          },
        );
      },
    );
    return ScreenRefreshIndicator(
      enabled: editingItemId.value == null,
      onRefresh: () async {
        ref.invalidate(libraryFilterDataProvider(libraryId));
        await ref.read(itemsProvider.notifier).refresh();
      },
      child: content,
    );
  }
}
