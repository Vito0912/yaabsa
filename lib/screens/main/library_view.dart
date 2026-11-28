import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/api/library_items/episode.dart';
import 'package:yaabsa/components/app/item/editor/library_item_edit_overlay.dart';
import 'package:yaabsa/components/app/library/library_filter_toolbar.dart';
import 'package:yaabsa/components/app/library/library_item_context_menu.dart';
import 'package:yaabsa/components/app/library/library_items_grid.dart';
import 'package:yaabsa/components/app/library/library_multi_select_host.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:yaabsa/components/common/scroll_to_top_button.dart';
import 'package:yaabsa/components/common/loading_view.dart';
import 'package:yaabsa/database/app_database.dart';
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

class LibraryView extends HookConsumerWidget {
  // keep reuse sites unscoped unless explicitly enabled
  const LibraryView({super.key, this.initialFilter, this.toolbarTitle, this.onToolbarBack, this.persistSort = false});

  final String? initialFilter;
  final String? toolbarTitle;
  final VoidCallback? onToolbarBack;
  final bool persistSort;

  @override
  // resolve the primary or secondary item query
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final editingItemId = useState<String?>(null);
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    final serverReachable = ref.watch(serverStatusProvider).value ?? false;

    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    final appDatabase = ref.watch(appDatabaseProvider);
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
    final useSavedSort = persistSort && currentUser != null;
    final primaryQuery = useSavedSort ? ref.watch(primaryLibraryItemsQueryProvider) : null;
    final collapseSeriesFallback = useSavedSort || currentUser == null
        ? false
        : ref
              .read(settingsManagerProvider.notifier)
              .getUserSetting<bool>(currentUser.id, SettingKeys.collapseSeries, defaultValue: false);

    final String libraryId = selectedLibrary.id;
    final filterDataAsync = ref.watch(libraryFilterDataProvider(libraryId));

    final api = ref.watch(absApiProvider);
    if (api == null) {
      return ConnectionIssueView.offline();
    }

    // keep secondary views on their existing collapse settings path
    final collapseSeriesStream = useMemoized(
      () => useSavedSort || currentUser == null
          ? null
          : appDatabase.watchUserSetting(currentUser.id, SettingKeys.collapseSeries),
      [appDatabase, currentUser?.id, useSavedSort],
    );

    return StreamBuilder<UserSettingEntry?>(
      stream: collapseSeriesStream,
      // wait for the primary query before requesting items
      builder: (context, snapshot) {
        // discard a previous account's query while the new one loads
        if (primaryQuery != null) {
          // expose failures rather than silently loading the wrong list
          if (primaryQuery.hasError) {
            return ConnectionIssueView.requestFailed(
              error: primaryQuery.error!,
              title: context.l10n.errorLoadingNamedContent(context.l10n.libraryItems),
              // retry reading the shared query
              onRetry: () async {
                ref.invalidate(primaryLibraryItemsQueryProvider);
                await ref.read(primaryLibraryItemsQueryProvider.future);
              },
            );
          }
          // do not build an unscoped query as a loading fallback
          if (primaryQuery.isLoading || primaryQuery.value == null) return const LoadingView();
        }
        final collapseSeriesEnabled = SettingsParser.decodeValue<bool>(snapshot.data?.value, collapseSeriesFallback);
        final initialCollapseSeries =
            initialFilter != 'issues' && selectedLibrary.mediaType == 'book' && collapseSeriesEnabled ? 1 : 0;
        final itemsProvider =
            primaryQuery?.value ??
            libraryItemsProvider(libraryId, initialFilter: initialFilter, initialCollapseSeries: initialCollapseSeries);
        final libraryItemsStateAsync = ref.watch(itemsProvider);

        final content = libraryItemsStateAsync.when(
          skipLoadingOnRefresh: true,
          skipLoadingOnReload: true,
          data: (state) {
            final items = state.items;
            final canManageBooks = selectedLibrary.mediaType == 'book';
            final hasUpdatePermission = currentUser?.permissions.update ?? false;
            final hasDeletePermission = currentUser?.permissions.delete ?? false;
            final canEditItems = hasUpdatePermission && managementPreferences.editItemsEnabled;
            final canQuickMatchItems =
                canManageBooks && canEditItems && managementPreferences.allowMatchesQuickMatchesEnabled;
            final subtitleResolver = LibraryViewSubtitleResolver(
              preferences: subtitlePreferences,
              view: LibraryViewSubtitleView.library,
              activeSort: state.sort,
            );
            final editableItemIds = items
                .where((item) => item.collapsedSeries == null)
                .map((item) => item.id)
                .toList(growable: false);

            if (editingItemId.value != null && !editableItemIds.contains(editingItemId.value)) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                editingItemId.value = null;
              });
            }

            return LibraryMultiSelectHost(
              scopeKey: 'library:$libraryId:${initialFilter ?? ''}',
              libraryId: libraryId,
              visibleItems: items,
              enableShiftRange: true,
              canAddToPlaylist: canManageBooks && currentUser != null,
              canAddToCollection: canManageBooks && hasUpdatePermission && managementPreferences.collectionsEnabled,
              canQuickMatchItems: canQuickMatchItems,
              canDeleteItems: canManageBooks && hasDeletePermission && managementPreferences.deleteItemsEnabled,
              currentUserId: currentUser?.id,
              onAfterDelete: () => ref.read(itemsProvider.notifier).refresh(),
              builder: (context, selection) {
                return Stack(
                  children: [
                    Positioned.fill(
                      child: Column(
                        children: [
                          LibraryFilterToolbar(
                            libraryMediaType: selectedLibrary.mediaType,
                            activeFilter: state.filter,
                            activeSort: state.sort,
                            activeSortDesc: state.desc,
                            filterDataAsync: filterDataAsync,
                            onFilterSelected: (filterQuery) => ref.read(itemsProvider.notifier).setFilter(filterQuery),
                            onSortSelected: (sortSelection) => ref
                                .read(itemsProvider.notifier)
                                .setSort(sortSelection.sort, newDesc: sortSelection.desc),
                            onClearFilter: () => ref.read(itemsProvider.notifier).clearFilter(),
                            title: toolbarTitle,
                            onBack: onToolbarBack,
                          ),
                          Expanded(
                            child: items.isEmpty && !state.hasNextPage && !state.isLoadingNextPage
                                ? ListView(
                                    physics: const AlwaysScrollableScrollPhysics(),
                                    children: [
                                      SizedBox(
                                        height: 200,
                                        child: Center(
                                          child: Text(
                                            state.filter == 'issues'
                                                ? context.l10n.statusNoMissingOrIncompleteItems
                                                : context.l10n.statusNoItemsInLibrary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : LibraryItemsGrid(
                                    scrollController: scrollController,
                                    items: items,
                                    totalItems: state.totalItems,
                                    hasNextPage: state.hasNextPage,
                                    api: api,
                                    subtitleBuilder: subtitleResolver.forLibraryItem,
                                    onPlayItem: (item, _) async {
                                      if (item.mediaType == 'podcast' || item.media?.podcastMedia != null) {
                                        try {
                                          final resolvedItem =
                                              (await api.getLibraryItemApi().getLibraryItem(itemId: item.id)).data ??
                                              item;
                                          final episodes =
                                              (resolvedItem.media?.podcastMedia?.episodes ?? const <Episode>[])
                                                  .where((episode) => episode.audioFile != null)
                                                  .toList(growable: false);
                                          final episode = episodes.firstOrNull;
                                          if (episode == null) {
                                            if (context.mounted) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(content: Text(context.l10n.statusPodcastNoPlayableEpisodes)),
                                              );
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
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(SnackBar(content: Text(context.l10n.errorMediaCannotPlay)));
                                          }
                                        }
                                        return;
                                      }

                                      audioHandler.playLibraryItem(
                                        item,
                                        sort: state.sort,
                                        desc: state.desc,
                                        filter: state.filter,
                                      );
                                    },
                                    onEnsureLoadedForIndex: (index) {
                                      ref.read(itemsProvider.notifier).ensureLoadedForIndex(index);
                                    },
                                    selectionMode: selection.selectionMode,
                                    selectedItemIds: selection.selectedItemIds,
                                    onToggleSelection: (_, index) => selection.toggleSelectionByIndex(index),
                                    onEnterSelectionMode: (_, index) => selection.enterSelectionByIndex(index),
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
                                            canManageBooks &&
                                            hasDeletePermission &&
                                            managementPreferences.deleteItemsEnabled,
                                        canAddToCollection:
                                            canManageBooks &&
                                            hasUpdatePermission &&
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
                                  ),
                          ),
                        ],
                      ),
                    ),
                    ScrollToTopButton(controller: scrollController),
                    if (editingItemId.value != null && editableItemIds.contains(editingItemId.value))
                      LibraryItemEditOverlay(
                        orderedItemIds: editableItemIds,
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
      },
    );
  }
}
