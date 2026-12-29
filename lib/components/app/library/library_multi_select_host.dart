import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:yaabsa/components/app/item/item_delete_actions.dart';
import 'package:yaabsa/components/app/item/item_progress_actions.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/app/library/library_multi_select_actions.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/common/download_task_provider.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/core/multi_select_app_bar_provider.dart';
import 'package:yaabsa/provider/core/socket_provider.dart';
import 'package:yaabsa/components/app/downloads/download_helper.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryMultiSelectBindings {
  const LibraryMultiSelectBindings({
    required this.selectionMode,
    required this.selectedItemIds,
    required this.isBusy,
    required this.clearSelection,
    required this.enterSelectionById,
    required this.toggleSelectionById,
    required this.enterSelectionByIndex,
    required this.toggleSelectionByIndex,
  });

  final bool selectionMode;
  final Set<String> selectedItemIds;
  final bool isBusy;
  final VoidCallback clearSelection;
  final ValueChanged<String> enterSelectionById;
  final ValueChanged<String> toggleSelectionById;
  final ValueChanged<int> enterSelectionByIndex;
  final ValueChanged<int> toggleSelectionByIndex;
}

typedef LibraryMultiSelectViewBuilder = Widget Function(BuildContext context, LibraryMultiSelectBindings selection);

class LibraryMultiSelectHost extends HookConsumerWidget {
  const LibraryMultiSelectHost({
    required this.scopeKey,
    required this.libraryId,
    required this.visibleItems,
    required this.canAddToPlaylist,
    required this.canAddToCollection,
    required this.canQuickMatchItems,
    required this.canDeleteItems,
    required this.currentUserId,
    required this.builder,
    this.onAfterDelete,
    this.enableShiftRange = false,
    super.key,
  });

  final String scopeKey;
  final String libraryId;
  final List<LibraryItem> visibleItems;
  final bool canAddToPlaylist;
  final bool canAddToCollection;
  final bool canQuickMatchItems;
  final bool canDeleteItems;
  final String? currentUserId;
  final Future<void> Function()? onAfterDelete;
  final bool enableShiftRange;
  final LibraryMultiSelectViewBuilder builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<SocketBatchQuickMatchComplete?>(socketBatchQuickMatchCompleteProvider, (previous, next) {
      if (next == null) {
        return;
      }

      if (previous?.timestamp == next.timestamp || !context.mounted) {
        return;
      }

      final message = next.success && next.updates > 0
          ? context.l10n.statusQuickMatchBatchCompleted(next.updates)
          : context.l10n.statusQuickMatchBatchCompletedWithoutUpdates;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    });

    final selectionMode = useState(false);
    final selectedItemIds = useState<Set<String>>(<String>{});
    final selectionAnchorIndex = useState<int?>(null);
    final selectionBusy = useState(false);

    final focusNode = useFocusNode(debugLabel: 'multi-select-esc');

    final canDownload = ref.watch(effectiveCapabilitiesProvider).canDownload;
    final activeBackend = ref.watch(activeBackendProvider);
    final canMergeItems =
        activeBackend?.itemMerge != null &&
        ref.watch(effectiveCapabilitiesProvider).backend.management.supportsMergeItems;
    final canSetReadingStatus = activeBackend?.itemStatuses != null;
    final canBulkEditTags = activeBackend?.catalogBulk != null;

    useEffect(() {
      if (selectionMode.value) {
        focusNode.requestFocus();
      }
      return null;
    }, [selectionMode.value]);

    void clearSelection() {
      selectionMode.value = false;
      selectionBusy.value = false;
      selectedItemIds.value = <String>{};
      selectionAnchorIndex.value = null;
    }

    useEffect(() {
      clearSelection();
      return null;
    }, <Object?>[scopeKey]);

    final itemIndexById = useMemoized(
      () => <String, int>{for (var i = 0; i < visibleItems.length; i++) libraryItemSelectionKey(visibleItems[i]): i},
      <Object?>[visibleItems],
    );
    final effectiveSelectedItemIds = selectedItemIds.value.isEmpty
        ? const <String>{}
        : selectedItemIds.value.where(itemIndexById.containsKey).toSet();

    if (effectiveSelectedItemIds.length != selectedItemIds.value.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        selectedItemIds.value = effectiveSelectedItemIds;
        if (effectiveSelectedItemIds.isEmpty) {
          selectionMode.value = false;
          selectionAnchorIndex.value = null;
        }
      });
    }

    int? resolveIndexForId(String itemId) => itemIndexById[itemId];

    void enterSelectionByIndex(int index) {
      if (index < 0 || index >= visibleItems.length || !isBulkSelectableLibraryItem(visibleItems[index])) {
        return;
      }

      final next = Set<String>.from(effectiveSelectedItemIds)..add(libraryItemSelectionKey(visibleItems[index]));
      selectedItemIds.value = next;
      selectionMode.value = true;
      selectionAnchorIndex.value = index;
    }

    void toggleSelectionByIndex(int index) {
      if (index < 0 || index >= visibleItems.length || !isBulkSelectableLibraryItem(visibleItems[index])) {
        return;
      }

      final next = Set<String>.from(effectiveSelectedItemIds);
      final shiftPressed =
          enableShiftRange &&
          (HardwareKeyboard.instance.logicalKeysPressed.contains(LogicalKeyboardKey.shiftLeft) ||
              HardwareKeyboard.instance.logicalKeysPressed.contains(LogicalKeyboardKey.shiftRight));

      if (shiftPressed && selectionAnchorIndex.value != null) {
        final start = math.min(selectionAnchorIndex.value!, index);
        final end = math.max(selectionAnchorIndex.value!, index);

        for (var currentIndex = start; currentIndex <= end && currentIndex < visibleItems.length; currentIndex++) {
          final item = visibleItems[currentIndex];
          if (!isBulkSelectableLibraryItem(item)) {
            continue;
          }
          next.add(libraryItemSelectionKey(item));
        }
      } else {
        final itemId = libraryItemSelectionKey(visibleItems[index]);
        if (next.contains(itemId)) {
          next.remove(itemId);
        } else {
          next.add(itemId);
        }
      }

      if (next.isEmpty) {
        clearSelection();
        return;
      }

      selectedItemIds.value = next;
      selectionMode.value = true;
      selectionAnchorIndex.value = index;
    }

    void enterSelectionById(String itemId) {
      final index = resolveIndexForId(itemId);
      if (index == null) {
        return;
      }
      enterSelectionByIndex(index);
    }

    void toggleSelectionById(String itemId) {
      final index = resolveIndexForId(itemId);
      if (index == null) {
        return;
      }
      toggleSelectionByIndex(index);
    }

    final orderedSelectedBookIds = <String>[];
    final seen = <String>{};
    for (final item in visibleItems) {
      if (!effectiveSelectedItemIds.contains(libraryItemSelectionKey(item)) ||
          !seen.add(libraryItemSelectionKey(item))) {
        continue;
      }
      orderedSelectedBookIds.add(libraryItemSelectionKey(item));
    }
    final selectedIdsSignature = orderedSelectedBookIds.join(',');
    final selectedItems = visibleItems
        .where((item) => effectiveSelectedItemIds.contains(libraryItemSelectionKey(item)))
        .toList(growable: false);
    final allSelectedFinished =
        selectedItems.isNotEmpty &&
        selectedItems.every(
          (item) => ref.watch(mediaProgressByKeyProvider(libraryItemSelectionKey(item)))?.isFinished ?? false,
        );
    final hasDeletableSelectedItems = selectedItems.any(isAudiobookLibraryItem);
    final uniqueSelectedCount = selectedItems.map((item) => item.id).toSet().length;

    final downloadedItemIds = <String>{};
    final downloadingItemIds = <String>{};
    for (final item in selectedItems) {
      if (ref.watch(completedDownloadForItemProvider(item.id, episodeId: selectablePodcastEpisode(item)?.id))) {
        downloadedItemIds.add(libraryItemSelectionKey(item));
      }
      if (ref.watch(downloadInProgressForItemProvider(item.id, episodeId: selectablePodcastEpisode(item)?.id))) {
        downloadingItemIds.add(libraryItemSelectionKey(item));
      }
    }

    final downloadableSelectedItems = selectedItems
        .where(
          (item) =>
              (isAudiobookLibraryItem(item) || selectablePodcastEpisode(item)?.audioFile != null) &&
              !downloadedItemIds.contains(libraryItemSelectionKey(item)) &&
              !downloadingItemIds.contains(libraryItemSelectionKey(item)),
        )
        .toList();

    Future<void> runAction(Future<void> Function() action) async {
      if (selectionBusy.value) {
        return;
      }
      selectionBusy.value = true;
      try {
        await action();
      } finally {
        if (context.mounted) {
          selectionBusy.value = false;
        }
      }
    }

    final actions = <MultiSelectAppBarAction>[
      if (canDownload)
        MultiSelectAppBarAction(
          icon: Icons.download_rounded,
          tooltip: context.l10n.actionDownloadSelectedItems,
          enabled: !selectionBusy.value && downloadableSelectedItems.isNotEmpty,
          onPressed: () {
            runAction(() async {
              await triggerMultiLibraryItemDownload(context, ref, downloadableSelectedItems);
              clearSelection();
            });
          },
        ),
      if (canAddToPlaylist)
        MultiSelectAppBarAction(
          icon: Icons.playlist_add_rounded,
          tooltip: context.l10n.actionAddToPlaylist,
          enabled: !selectionBusy.value,
          onPressed: () {
            runAction(
              () => addSelectedLibraryItemsToPlaylist(
                context: context,
                ref: ref,
                libraryId: libraryId,
                currentUserId: currentUserId,
                items: selectedItems,
                onSuccess: clearSelection,
              ),
            );
          },
        ),
      if (canAddToCollection)
        MultiSelectAppBarAction(
          icon: Icons.collections_bookmark_outlined,
          tooltip: context.l10n.actionAddToCollection,
          enabled: !selectionBusy.value,
          onPressed: () {
            runAction(
              () => addSelectedBooksToCollection(
                context: context,
                ref: ref,
                libraryId: libraryId,
                selectedBookIds: orderedSelectedBookIds,
                onSuccess: clearSelection,
              ),
            );
          },
        ),
      if (canQuickMatchItems)
        MultiSelectAppBarAction(
          icon: Icons.auto_fix_high_rounded,
          tooltip: context.l10n.actionQuickMatch,
          enabled: !selectionBusy.value,
          onPressed: () {
            runAction(
              () => quickMatchSelectedBooks(
                context: context,
                ref: ref,
                libraryId: libraryId,
                selectedItems: selectedItems,
                onSuccess: clearSelection,
              ),
            );
          },
        ),
      if (canSetReadingStatus && uniqueSelectedCount >= 1)
        MultiSelectAppBarAction(
          icon: Icons.bookmark_outline_rounded,
          tooltip: context.l10n.fieldReadingStatus,
          enabled: !selectionBusy.value,
          onPressed: () {
            runAction(
              () => setSelectedLibraryItemsStatus(
                context: context,
                ref: ref,
                selectedItems: selectedItems,
                onSuccess: clearSelection,
              ),
            );
          },
        ),
      if (canBulkEditTags && uniqueSelectedCount >= 1)
        MultiSelectAppBarAction(
          icon: Icons.label_outline_rounded,
          tooltip: context.l10n.fieldTags,
          enabled: !selectionBusy.value,
          onPressed: () {
            runAction(
              () => editSelectedLibraryItemsTags(
                context: context,
                ref: ref,
                selectedItems: selectedItems,
                onSuccess: clearSelection,
              ),
            );
          },
        ),
      if (canMergeItems && uniqueSelectedCount >= 2)
        MultiSelectAppBarAction(
          icon: Icons.merge_rounded,
          tooltip: context.l10n.actionMergeItems,
          enabled: !selectionBusy.value,
          onPressed: () {
            runAction(
              () => mergeSelectedLibraryItems(
                context: context,
                ref: ref,
                selectedItems: selectedItems,
                onSuccess: clearSelection,
              ),
            );
          },
        ),
      MultiSelectAppBarAction(
        icon: allSelectedFinished ? Icons.remove_done_rounded : Icons.task_alt_rounded,
        tooltip: allSelectedFinished ? context.l10n.actionMarkAsUnfinished : context.l10n.actionMarkAsFinished,
        enabled: !selectionBusy.value,
        onPressed: () {
          runAction(() {
            if (allSelectedFinished) {
              return markLibraryItemsAsUnfinished(
                context: context,
                ref: ref,
                items: selectedItems,
                onSuccess: clearSelection,
              );
            }

            return markLibraryItemsAsFinished(
              context: context,
              ref: ref,
              items: selectedItems,
              onSuccess: clearSelection,
            );
          });
        },
      ),
      if (canDeleteItems)
        MultiSelectAppBarAction(
          icon: Icons.delete_outline_rounded,
          tooltip: hasDeletableSelectedItems
              ? context.l10n.actionDeleteSelectedAudiobooks
              : context.l10n.statusNoSelectedAudiobooksCanBeDeleted,
          enabled: !selectionBusy.value && hasDeletableSelectedItems,
          onPressed: () {
            runAction(() async {
              final deleted = await deleteAudiobooksInBulkWithConfirmation(
                context: context,
                ref: ref,
                selectedItems: selectedItems,
              );
              if (!deleted) {
                return;
              }

              clearSelection();
              if (onAfterDelete != null) {
                await onAfterDelete!();
              }
            });
          },
        ),
    ];

    final appBarNotifier = ref.read(multiSelectAppBarProvider.notifier);

    void scheduleAppBarSync() {
      Future<void>(() {
        if (!context.mounted) {
          return;
        }

        if (selectionMode.value && effectiveSelectedItemIds.isNotEmpty) {
          appBarNotifier.update(
            MultiSelectAppBarState(
              ownerKey: scopeKey,
              selectedCount: effectiveSelectedItemIds.length,
              actions: actions,
              isBusy: selectionBusy.value,
              onClearSelection: clearSelection,
            ),
          );
        } else {
          appBarNotifier.clearIfOwner(scopeKey);
        }
      });
    }

    void scheduleAppBarClearForScope() {
      appBarNotifier.clearIfOwner(scopeKey);
    }

    useEffect(
      () {
        scheduleAppBarSync();

        return null;
      },
      <Object?>[
        scopeKey,
        selectionMode.value,
        selectionBusy.value,
        selectedIdsSignature,
        allSelectedFinished,
        downloadableSelectedItems.map(libraryItemSelectionKey).join(','),
        canDownload,
        canMergeItems,
        canSetReadingStatus,
        uniqueSelectedCount,
        actions.length,
        canAddToPlaylist,
        canAddToCollection,
        canQuickMatchItems,
        currentUserId,
      ],
    );

    useEffect(() {
      return () {
        scheduleAppBarClearForScope();
      };
    }, <Object?>[scopeKey]);

    final bindings = LibraryMultiSelectBindings(
      selectionMode: selectionMode.value,
      selectedItemIds: effectiveSelectedItemIds,
      isBusy: selectionBusy.value,
      clearSelection: clearSelection,
      enterSelectionById: enterSelectionById,
      toggleSelectionById: toggleSelectionById,
      enterSelectionByIndex: enterSelectionByIndex,
      toggleSelectionByIndex: toggleSelectionByIndex,
    );

    return Focus(
      focusNode: focusNode,
      onKeyEvent: (node, event) {
        if (selectionMode.value && event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.escape) {
          clearSelection();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: builder(context, bindings),
    );
  }
}
