import 'dart:math' as math;

import 'package:backend_core/backend_core.dart' show MediaItem;
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/components/app/library/library_grid_layout_builder.dart';
import 'package:yaabsa/components/common/cover_loading_placeholder.dart';
import 'package:yaabsa/components/common/library_item_widget.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';
import 'package:yaabsa/util/layout_sizes.dart';
import 'package:yaabsa/util/library_view_subtitles.dart';
import 'package:yaabsa/components/common/pinned_scroll_header.dart';

const int _libraryPrefetchThreshold = 8;
const int _libraryApproxScrollPastCount = 24;

typedef LibraryGridSelectionCallback = void Function(String itemId, int index);
typedef LibraryGridContextMenuCallback = void Function(LibraryItem item, int index, Offset position);

class LibraryItemsGrid extends StatelessWidget {
  const LibraryItemsGrid({
    super.key,
    required this.scrollController,
    required this.items,
    required this.totalItems,
    required this.hasNextPage,
    required this.api,
    required this.onEnsureLoadedForIndex,
    this.bottomInset = 0,
    this.header,
    this.mediaItemsById = const {},
    this.selectionMode = false,
    this.selectedItemIds = const <String>{},
    this.onToggleSelection,
    this.onEnterSelectionMode,
    this.onPlayItem,
    this.onOpenItem,
    this.playbackStateHandler,
    this.subtitleBuilder,
    this.canEditItems = false,
    this.onEditItem,
    this.onItemContextMenu,
  });

  final ScrollController scrollController;
  final List<LibraryItem> items;
  final Map<String, MediaItem> mediaItemsById;
  final int totalItems;
  final bool hasNextPage;
  final ABSApi? api;
  final ValueChanged<int> onEnsureLoadedForIndex;
  final double bottomInset;
  final Widget? header;
  final bool selectionMode;
  final Set<String> selectedItemIds;
  final LibraryGridSelectionCallback? onToggleSelection;
  final LibraryGridSelectionCallback? onEnterSelectionMode;
  final void Function(LibraryItem item, int index)? onPlayItem;
  final void Function(LibraryItem item, int index)? onOpenItem;
  final BGAudioHandler? playbackStateHandler;
  final LibraryViewSubtitle? Function(LibraryItem item)? subtitleBuilder;
  final bool canEditItems;
  final void Function(LibraryItem item, int index)? onEditItem;
  final LibraryGridContextMenuCallback? onItemContextMenu;

  @override
  Widget build(BuildContext context) {
    return LibraryGridLayoutBuilder(
      builder: (context, gridLayout, tileWidth, _) {
        final loadedCount = items.length;
        final coverCacheSize = libraryGridCoverCacheSize(
          tileWidth: tileWidth,
          devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
        );
        final estimatedItemCount = estimateLibraryItemCount(
          loadedCount: loadedCount,
          totalItems: totalItems,
          hasNextPage: hasNextPage,
        );
        int? pendingPrefetchIndex;
        void schedulePrefetch(int targetIndex) {
          if (pendingPrefetchIndex != null) {
            pendingPrefetchIndex = math.max(pendingPrefetchIndex!, targetIndex);
            return;
          }
          pendingPrefetchIndex = targetIndex;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final indexToLoad = pendingPrefetchIndex;
            pendingPrefetchIndex = null;
            if (indexToLoad != null) {
              onEnsureLoadedForIndex(indexToLoad);
            }
          });
        }

        return CustomScrollView(
          controller: scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          semanticChildCount: estimatedItemCount,
          slivers: [
            if (header case final header?) PinnedScrollHeader(child: header),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                gridLayout.horizontalPadding,
                8,
                gridLayout.horizontalPadding,
                16 + bottomInset,
              ),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: gridLayout.crossAxisCount,
                  mainAxisSpacing: appGridSpacing,
                  crossAxisSpacing: appGridSpacing,
                  mainAxisExtent: libraryGridTileExtent(
                    context: context,
                    coverHeight: (tileWidth - 16).clamp(1.0, tileWidth),
                    hasSubtitle: subtitleBuilder != null,
                  ),
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (index >= loadedCount - _libraryPrefetchThreshold) {
                      schedulePrefetch(index + _libraryPrefetchThreshold);
                    }

                    if (index >= loadedCount) {
                      return const _LibraryGridPlaceholderTile();
                    }

                    final item = items[index];

                    return LibraryItemWidget(
                      item,
                      api,
                      mediaItem: mediaItemsById[item.id],
                      showProgress: true,
                      squareCover: true,
                      coverCacheSize: coverCacheSize,
                      subtitle: subtitleBuilder?.call(item),
                      enableHoverSelection: onEnterSelectionMode != null || onToggleSelection != null,
                      playbackStateHandler: playbackStateHandler,
                      onPlay: onPlayItem == null ? null : () => onPlayItem!(item, index),
                      canEdit: canEditItems,
                      onEdit: onEditItem == null ? null : () => onEditItem!(item, index),
                      onContextMenu: onItemContextMenu == null
                          ? null
                          : (position) => onItemContextMenu!(item, index, position),
                      selectionMode: selectionMode,
                      isSelected: selectedItemIds.contains(item.id),
                      onToggleSelection: onToggleSelection == null ? null : () => onToggleSelection!(item.id, index),
                      onEnterSelectionMode: onEnterSelectionMode == null
                          ? null
                          : () => onEnterSelectionMode!(item.id, index),
                      onActivate: onOpenItem == null ? null : () => onOpenItem!(item, index),
                    );
                  },
                  childCount: estimatedItemCount,
                  addAutomaticKeepAlives: false,
                  addRepaintBoundaries: true,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

int libraryGridCoverCacheSize({required double tileWidth, required double devicePixelRatio}) {
  const horizontalCardPadding = 16.0;
  final logicalCoverSize = (tileWidth - horizontalCardPadding).clamp(1.0, tileWidth);
  return (logicalCoverSize * devicePixelRatio).ceil();
}

int estimateLibraryItemCount({required int loadedCount, required int totalItems, required bool hasNextPage}) {
  if (totalItems > loadedCount) {
    return totalItems;
  }

  if (hasNextPage) {
    return loadedCount + _libraryApproxScrollPastCount;
  }

  return loadedCount;
}

class _LibraryGridPlaceholderTile extends StatelessWidget {
  const _LibraryGridPlaceholderTile();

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
            widthFactor: 0.62,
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
