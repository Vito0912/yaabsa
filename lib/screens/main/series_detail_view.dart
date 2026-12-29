import 'package:backend_core/backend_core.dart' show BackendFeature;
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library/request/library_filter.dart';
import 'package:backend_abs/api/library/request/library_sort.dart';
import 'package:backend_abs/api/library_items/series.dart';
import 'package:yaabsa/components/app/item/editor/library_item_edit_overlay.dart';
import 'package:yaabsa/components/app/library/library_grid_layout_builder.dart';
import 'package:yaabsa/components/app/library/library_multi_select_host.dart';
import 'package:yaabsa/components/app/library/library_sort_sheet.dart';
import 'package:yaabsa/components/app/series/series_book_grid_item.dart';
import 'package:yaabsa/components/app/series/series_detail_header.dart';
import 'package:yaabsa/components/app/series/series_rename_dialog.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/cover_loading_placeholder.dart';
import 'package:yaabsa/components/common/multi_book_entry_widget.dart';
import 'package:yaabsa/components/common/scroll_to_top_button.dart';
import 'package:yaabsa/features/settings/model/setting_definition.dart';
import 'package:yaabsa/features/settings/model/setting_definitions.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/series_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/layout_sizes.dart';
import 'package:yaabsa/util/server_management_preferences.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/menus/yaabsa_context_menu_button.dart';

const int _seriesBooksPrefetchThreshold = 8;
const int _seriesBooksApproxScrollPastCount = 24;

class SeriesDetailView extends HookConsumerWidget {
  const SeriesDetailView({required this.seriesId, super.key, this.initialEntry});

  final String seriesId;
  final MultiBookEntryData? initialEntry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final sortUpdateInFlight = useState(false);
    final editingItemId = useState<String?>(null);
    final renamedTitle = useState<String?>(null);
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    final currentUser = ref.watch(currentUserProvider).value;
    final serverReachable = ref.watch(serverStatusProvider).value ?? false;
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    final managementPreferences = readServerManagementPreferences(ref, currentUser?.id);
    final renameSeriesEnabled = watchSettingDefinition(ref, AppSettingDefs.toolsRenameSeries, userId: currentUser?.id);
    final canRenameSeries = renameSeriesEnabled && capabilities.canRenameSeries;
    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    if (selectedLibrary.legacyMediaType != 'book') {
      return Center(child: Text(context.l10n.errorBookLibrariesOnly));
    }

    final api = ref.watch(absApiProvider);
    final backend = ref.watch(activeBackendProvider);
    if (api == null && backend == null) {
      return ConnectionIssueView.offline();
    }

    final libraryId = selectedLibrary.id;
    final allSeriesAsync = ref.watch(seriesProvider(libraryId));
    final resolvedEntry = _resolveEntry(seriesId, initialEntry, allSeriesAsync.value?.items);
    final seriesDetailsAsync = resolvedEntry == null
        ? ref.watch(seriesByIdProvider(seriesId))
        : const AsyncValue<Series>.loading();
    final resolvedSeries = seriesDetailsAsync.value;
    final seriesTitle = renamedTitle.value ?? resolvedEntry?.title ?? resolvedSeries?.name;
    final seriesSubtitle = resolvedEntry?.subtitle?.text ?? _seriesSubtitleFromSeries(resolvedSeries, context.l10n);

    final booksArgs = SeriesBooksArgs(libraryId: libraryId, seriesId: seriesId);
    final currentBooksProvider = seriesBooksProvider(booksArgs);
    final booksStateAsync = ref.watch(currentBooksProvider);
    final seriesFilterQuery = LibraryFilter.grouped(LibraryFilterGroup.series, seriesId).queryValue;

    return booksStateAsync.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      data: (state) {
        final sortLabel = buildLibrarySortLabel(
          libraryMediaType: selectedLibrary.legacyMediaType,
          activeFilter: seriesFilterQuery,
          activeSort: state.sort,
          activeDesc: state.desc,
        );

        Future<void> openSortSheet() async {
          if (sortUpdateInFlight.value) {
            return;
          }

          final sortSelection = await showModalBottomSheet<LibrarySortSelection>(
            context: context,
            showDragHandle: true,
            builder: (context) => LibrarySortSheet(
              libraryMediaType: selectedLibrary.legacyMediaType,
              activeFilter: seriesFilterQuery,
              activeSort: state.sort,
              activeSortDesc: state.desc,
            ),
          );

          if (sortSelection == null || !context.mounted) {
            return;
          }

          if (sortSelection.sort == state.sort && sortSelection.desc == state.desc) {
            return;
          }

          sortUpdateInFlight.value = true;
          try {
            await ref.read(currentBooksProvider.notifier).setSort(sortSelection.sort, newDesc: sortSelection.desc);
          } finally {
            if (context.mounted) {
              sortUpdateInFlight.value = false;
            }
          }
        }

        final canManageBooks = selectedLibrary.legacyMediaType == 'book';
        final canEditItems = capabilities.canEditMetadata && managementPreferences.editItemsEnabled;
        final canQuickMatchItems =
            canManageBooks &&
            canEditItems &&
            capabilities.featureGate(BackendFeature.metadataMatch).isAllowed &&
            managementPreferences.allowMatchesQuickMatchesEnabled;

        final editableItemIds = state.items
            .where((item) => item.collapsedSeries == null)
            .map((item) => item.id)
            .toList(growable: false);

        if (editingItemId.value != null && !editableItemIds.contains(editingItemId.value)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            editingItemId.value = null;
          });
        }

        return LibraryMultiSelectHost(
          scopeKey: 'series:$seriesId',
          libraryId: libraryId,
          visibleItems: state.items,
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
          onAfterDelete: () => ref.read(seriesBooksProvider(booksArgs).notifier).refresh(),
          builder: (context, selection) {
            return LibraryGridLayoutBuilder(
              builder: (context, gridLayout, _, _) {
                final horizontalPadding = gridLayout.horizontalPadding;
                final loadedCount = state.items.length;
                final estimatedItemCount = _estimatedItemCount(
                  loadedCount: loadedCount,
                  totalItems: state.totalItems,
                  hasNextPage: state.hasNextPage,
                );

                return Stack(
                  children: [
                    Positioned.fill(
                      child: Column(
                        children: [
                          SeriesDetailHeader(
                            title: seriesTitle,
                            subtitle: seriesSubtitle,
                            sortLabel: sortLabel,
                            isTitleLoading: seriesDetailsAsync.isLoading,
                            hasTitleError: seriesDetailsAsync.hasError,
                            isSortBusy: sortUpdateInFlight.value,
                            onBack: () => context.pop(),
                            onSortPressed: openSortSheet,
                            actions: [
                              if (canRenameSeries && seriesTitle != null && seriesTitle.trim().isNotEmpty)
                                YaabsaContextMenuButton<_SeriesDetailAction>(
                                  tooltip: context.l10n.actionMore,
                                  onSelected: (action) async {
                                    if (action == _SeriesDetailAction.rename) {
                                      final updatedName = await showRenameSeriesDialog(
                                        context,
                                        ref,
                                        libraryId: libraryId,
                                        seriesId: seriesId,
                                        currentName: seriesTitle,
                                      );
                                      if (updatedName != null && context.mounted) {
                                        renamedTitle.value = updatedName;
                                      }
                                    }
                                  },
                                  itemBuilder: (context) => [
                                    PopupMenuItem<_SeriesDetailAction>(
                                      value: _SeriesDetailAction.rename,
                                      child: Text(context.l10n.actionRenameSeries),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                          if (state.items.isEmpty && !state.hasNextPage && !state.isLoadingNextPage)
                            Expanded(child: Center(child: Text(context.l10n.statusNoBooksInSeries)))
                          else
                            Expanded(
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: ScreenRefreshIndicator(
                                      onRefresh: () =>
                                          ref.read(seriesBooksProvider(booksArgs).notifier).refresh(withLoading: false),
                                      child: AlignedGridView.count(
                                        controller: scrollController,
                                        physics: const AlwaysScrollableScrollPhysics(),
                                        padding: EdgeInsets.fromLTRB(
                                          horizontalPadding,
                                          0,
                                          horizontalPadding,
                                          16 + MediaQuery.paddingOf(context).bottom,
                                        ),
                                        crossAxisCount: gridLayout.crossAxisCount,
                                        mainAxisSpacing: appGridSpacing,
                                        crossAxisSpacing: appGridSpacing,
                                        itemCount: estimatedItemCount,
                                        itemBuilder: (context, index) {
                                          if (index >= loadedCount - _seriesBooksPrefetchThreshold) {
                                            WidgetsBinding.instance.addPostFrameCallback((_) {
                                              ref.read(currentBooksProvider.notifier).ensureLoadedForIndex(index);
                                            });
                                          }

                                          if (index >= loadedCount) return const _SeriesBooksPlaceholderTile();

                                          final item = state.items[index];

                                          return SeriesBookGridItem(
                                            item: item,
                                            api: api,
                                            seriesId: seriesId,
                                            onPlay: () {
                                              audioHandler.playLibraryItem(
                                                item,
                                                autoQueueStart: AutoQueueStart(
                                                  type: AutoQueueStartType.series,
                                                  sourceId: seriesId,
                                                  globalIndex: index,
                                                ),
                                              );
                                            },
                                            selectionMode: selection.selectionMode,
                                            isSelected: selection.selectedItemIds.contains(item.id),
                                            enableHoverSelection: true,
                                            onToggleSelection: () => selection.toggleSelectionById(item.id),
                                            onEnterSelectionMode: () => selection.enterSelectionById(item.id),
                                            canEdit: canEditItems,
                                            onEdit: () {
                                              if (selection.selectionMode || item.collapsedSeries != null) {
                                                return;
                                              }
                                              editingItemId.value = item.id;
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  ScrollToTopButton(controller: scrollController),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (editingItemId.value != null && editableItemIds.contains(editingItemId.value))
                      LibraryItemEditOverlay(
                        orderedItemIds: editableItemIds,
                        currentItemId: editingItemId.value!,
                        filterData: null,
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
        );
      },
      loading: () => const Center(child: YaabsaCircularProgressIndicator()),
      error: (error, stackTrace) {
        if (!serverReachable) {
          return ConnectionIssueView.offline(
            onRetry: () => ref.read(seriesBooksProvider(booksArgs).notifier).refresh(withLoading: true),
          );
        }

        return ConnectionIssueView.requestFailed(
          error: error,
          title: context.l10n.errorLoadingNamedContent(context.l10n.navSeries),
          onRetry: () => ref.read(seriesBooksProvider(booksArgs).notifier).refresh(withLoading: true),
        );
      },
    );
  }
}

String? _seriesSubtitleFromSeries(Series? series, AppLocalizations l10n) {
  final numBooks = series?.numBooks;
  if (numBooks == null) {
    return null;
  }

  return l10n.bookCount(numBooks);
}

int _estimatedItemCount({required int loadedCount, required int totalItems, required bool hasNextPage}) {
  if (totalItems > loadedCount) return totalItems;
  if (hasNextPage) return loadedCount + _seriesBooksApproxScrollPastCount;
  return loadedCount;
}

class _SeriesBooksPlaceholderTile extends StatelessWidget {
  const _SeriesBooksPlaceholderTile();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AspectRatio(aspectRatio: 1, child: CoverLoadingPlaceholder(borderRadius: 16)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            height: 14,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(height: 6),
          FractionallySizedBox(
            widthFactor: 0.6,
            child: Container(
              height: 12,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

MultiBookEntryData? _resolveEntry(String seriesId, MultiBookEntryData? initialEntry, List<Series>? allSeries) {
  if (initialEntry != null && initialEntry.id == seriesId) {
    return initialEntry;
  }

  if (allSeries != null) {
    for (final series in allSeries) {
      if (series.id == seriesId) {
        return MultiBookEntryData.fromSeries(series);
      }
    }
  }

  return initialEntry;
}

enum _SeriesDetailAction { rename }
