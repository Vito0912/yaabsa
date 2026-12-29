import 'dart:async';

import 'package:backend_core/backend_core.dart' show MediaBookmark;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/player/user_bookmarks_provider.dart';
import 'package:yaabsa/screens/player/components/bookmark_add_button.dart';
import 'package:yaabsa/screens/player/components/bookmark_card.dart';
import 'package:yaabsa/screens/player/components/bookmark_title_dialog.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/extensions.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';

class PlayerBookmarksSheet extends ConsumerStatefulWidget {
  const PlayerBookmarksSheet({super.key, required this.itemId, required this.itemTitle, this.embedded = false});

  final String itemId;
  final String itemTitle;
  final bool embedded;

  @override
  ConsumerState<PlayerBookmarksSheet> createState() => _PlayerBookmarksSheetState();
}

class _PlayerBookmarksSheetState extends ConsumerState<PlayerBookmarksSheet> {
  bool _isBulkDeleting = false;
  final Set<String> _busyKeys = <String>{};
  final Set<String> _selectedKeys = <String>{};

  @override
  void initState() {
    super.initState();
    unawaited(ref.read(userBookmarksProvider.notifier).refresh());
  }

  String _bookmarkKey(MediaBookmark bookmark) {
    final id = bookmark.id;
    if (id != null && id.isNotEmpty) {
      return 'id:$id';
    }

    final clientId = bookmark.clientId;
    if (clientId != null && clientId.isNotEmpty) {
      return 'cid:$clientId';
    }

    return 'time:${bookmark.itemId}:${bookmark.timeSeconds}';
  }

  List<MediaBookmark> _bookmarksForCurrentItem(List<MediaBookmark> bookmarks) {
    final filtered = bookmarks.where((bookmark) => bookmark.itemId == widget.itemId).toList(growable: false);
    filtered.sort((left, right) {
      final leftTime = left.timeSeconds > 0 ? left.timeSeconds : double.infinity;
      final rightTime = right.timeSeconds > 0 ? right.timeSeconds : double.infinity;
      return leftTime.compareTo(rightTime);
    });
    return filtered;
  }

  Future<void> _editBookmark(MediaBookmark bookmark) async {
    final bookmarkTime = bookmark.timeSeconds > 0
        ? Duration(milliseconds: (bookmark.timeSeconds * 1000).round())
        : null;
    final showLabelPicker =
        bookmark.supportsLabels && ref.read(effectiveCapabilitiesProvider).backend.playback.supportsBookmarkLabels;
    final result = await BookmarkTitleDialog.show(
      context,
      bookmarkTime: bookmarkTime,
      initialText: bookmark.title,
      initialLabel: bookmark.label,
      showLabelPicker: showLabelPicker,
    );
    if (!mounted || result == null) {
      return;
    }

    final titleUnchanged = result.title.trim() == bookmark.title.trim();
    final labelUnchanged = !result.clearLabel && (result.label ?? '') == (bookmark.label?.trim().toLowerCase() ?? '');
    if (titleUnchanged && labelUnchanged) {
      return;
    }

    await _saveEditedBookmark(
      bookmark: bookmark,
      title: result.title,
      label: result.label,
      clearLabel: result.clearLabel,
    );
  }

  Future<void> _saveEditedBookmark({
    required MediaBookmark bookmark,
    required String title,
    String? label,
    bool clearLabel = false,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final key = _bookmarkKey(bookmark);

    setState(() {
      _busyKeys.add(key);
    });

    try {
      final savedBookmark = await ref
          .read(userBookmarksProvider.notifier)
          .updateBookmark(bookmark: bookmark, title: title, label: label, clearLabel: clearLabel);

      if (!mounted) {
        return;
      }

      if (savedBookmark == null) {
        messenger.showSnackBar(SnackBar(content: Text(context.l10n.errorBookmarkUpdateFailed)));
        return;
      }

      messenger.showSnackBar(SnackBar(content: Text(context.l10n.statusBookmarkUpdated)));
    } catch (_) {
      if (!mounted) {
        return;
      }
      messenger.showSnackBar(SnackBar(content: Text(context.l10n.errorBookmarkUpdateFailed)));
    } finally {
      if (mounted) {
        setState(() {
          _busyKeys.remove(key);
        });
      }
    }
  }

  Future<void> _deleteBookmark(MediaBookmark bookmark) async {
    final displayTime = Duration(seconds: bookmark.timeSeconds.round()).toHhMmString();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.delete_outline_rounded),
          title: Text(context.l10n.confirmDeleteBookmarks(1)),
          content: bookmark.timeSeconds > 0 ? Text(context.l10n.confirmDeleteBookmarkAt(displayTime)) : null,
          actions: <Widget>[
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(context.l10n.actionCancel)),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(backgroundColor: Theme.of(dialogContext).colorScheme.error),
              child: Text(context.l10n.actionDelete),
            ),
          ],
        );
      },
    );
    if (!mounted || confirmed != true) {
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    final key = _bookmarkKey(bookmark);

    setState(() {
      _busyKeys.add(key);
    });

    try {
      final deleted = await ref.read(userBookmarksProvider.notifier).deleteBookmark(bookmark);

      if (!mounted) {
        return;
      }

      if (!deleted) {
        messenger.showSnackBar(SnackBar(content: Text(context.l10n.errorBookmarkDeleteFailed)));
        return;
      }

      messenger.showSnackBar(SnackBar(content: Text(context.l10n.statusBookmarkDeleted)));
    } catch (_) {
      if (!mounted) {
        return;
      }
      messenger.showSnackBar(SnackBar(content: Text(context.l10n.errorBookmarkDeleteFailed)));
    } finally {
      if (mounted) {
        setState(() {
          _busyKeys.remove(key);
        });
      }
    }
  }

  void _startSelection(String key) {
    setState(() {
      _selectedKeys.add(key);
    });
  }

  void _toggleSelection(String key) {
    setState(() {
      if (!_selectedKeys.remove(key)) {
        _selectedKeys.add(key);
      }
    });
  }

  void _clearSelection() {
    setState(_selectedKeys.clear);
  }

  Future<void> _deleteSelectedBookmarks(List<MediaBookmark> bookmarks) async {
    final selectedBookmarks = bookmarks
        .where((bookmark) => _selectedKeys.contains(_bookmarkKey(bookmark)))
        .toList(growable: false);
    if (selectedBookmarks.isEmpty || _isBulkDeleting) {
      return;
    }

    final count = selectedBookmarks.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.delete_outline_rounded),
          title: Text(context.l10n.confirmDeleteBookmarks(count)),
          actions: <Widget>[
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(context.l10n.actionCancel)),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(backgroundColor: Theme.of(dialogContext).colorScheme.error),
              child: Text(context.l10n.actionDelete),
            ),
          ],
        );
      },
    );
    if (!mounted || confirmed != true) {
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    setState(() {
      _isBulkDeleting = true;
      _busyKeys.addAll(_selectedKeys);
    });

    var deletedCount = 0;
    try {
      for (final bookmark in selectedBookmarks) {
        final deleted = await ref.read(userBookmarksProvider.notifier).deleteBookmark(bookmark);
        if (deleted) {
          deletedCount++;
        }
      }

      if (!mounted) {
        return;
      }
      messenger.showSnackBar(SnackBar(content: Text(context.l10n.statusBookmarksDeleted(deletedCount))));
    } catch (_) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(context.l10n.errorBookmarkDeleteFailed)));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBulkDeleting = false;
          _busyKeys.clear();
          _selectedKeys.clear();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookmarksState = ref.watch(userBookmarksProvider);
    final allBookmarks = bookmarksState.value ?? const <MediaBookmark>[];
    final bookmarks = _bookmarksForCurrentItem(allBookmarks);
    final colorScheme = Theme.of(context).colorScheme;
    final maxHeight = MediaQuery.of(context).size.height * 0.8;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final horizontalPadding = context.isMobile ? 16.0 : 20.0;
    final selectionMode = _selectedKeys.isNotEmpty;

    final content = Padding(
      padding: EdgeInsets.fromLTRB(horizontalPadding, 4, horizontalPadding, 16 + bottomInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (!widget.embedded) ...<Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.bookmarks_rounded, color: colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(child: Text(context.l10n.navBookmarks, style: Theme.of(context).textTheme.headlineSmall)),
                BookmarkAddButton(itemId: widget.itemId),
              ],
            ),
            const SizedBox(height: 6),
          ],
          Text(
            widget.itemTitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          if (selectionMode)
            Row(
              children: <Widget>[
                IconButton(onPressed: _isBulkDeleting ? null : _clearSelection, icon: const Icon(Icons.close_rounded)),
                Expanded(child: Text(context.l10n.selectedCount(_selectedKeys.length))),
                FilledButton.icon(
                  onPressed: _isBulkDeleting ? null : () => _deleteSelectedBookmarks(bookmarks),
                  style: FilledButton.styleFrom(backgroundColor: colorScheme.error),
                  icon: _isBulkDeleting
                      ? const SizedBox.square(dimension: 18, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.delete_outline_rounded),
                  label: Text(context.l10n.actionDelete),
                ),
              ],
            ),
          if (selectionMode) const SizedBox(height: 16),
          Expanded(
            child: bookmarksState.isLoading && bookmarks.isEmpty
                ? const Center(child: YaabsaCircularProgressIndicator())
                : bookmarks.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(Icons.bookmark_add_outlined, size: 48, color: colorScheme.onSurfaceVariant),
                          const SizedBox(height: 12),
                          Text(context.l10n.statusNoBookmarksYet, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text(
                            context.l10n.hintSaveBookmarkToFindAgain,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: bookmarks.length,
                    padding: const EdgeInsets.only(bottom: 4),
                    separatorBuilder: (context, index) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final bookmark = bookmarks[index];
                      final key = _bookmarkKey(bookmark);
                      final seekTarget = Duration(milliseconds: (bookmark.timeSeconds * 1000).round());
                      return BookmarkCard(
                        bookmark: bookmark,
                        isBusy: _busyKeys.contains(key),
                        onSeek: bookmark.timeSeconds > 0 ? () => audioHandler.seekAbsolute(seekTarget) : null,
                        onEdit: () => _editBookmark(bookmark),
                        onDelete: () => _deleteBookmark(bookmark),
                        selectionMode: selectionMode,
                        isSelected: _selectedKeys.contains(key),
                        onSelect: () => _toggleSelection(key),
                        onLongPress: () => _startSelection(key),
                      );
                    },
                  ),
          ),
        ],
      ),
    );

    if (widget.embedded) {
      return content;
    }

    return SafeArea(
      child: SizedBox(height: maxHeight, child: content),
    );
  }
}
