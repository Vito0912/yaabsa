import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/library_item_widget.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';

class PlayQueueShelf extends HookWidget {
  const PlayQueueShelf({super.key, required this.api, required this.libraryTileWidth, required this.viewportWidth});

  final ABSApi? api;
  final double libraryTileWidth;
  final double viewportWidth;

  @override
  Widget build(BuildContext context) {
    final scrollController = useScrollController();

    useEffect(() {
      audioHandler.refreshServerQueue();
      return null;
    }, const []);

    return StreamBuilder<PlayerQueueSnapshot>(
      stream: audioHandler.queueSnapshotStream,
      initialData: audioHandler.queueSnapshot,
      builder: (context, snapshot) {
        final entries = snapshot.data?.entries ?? const <PlayerQueueEntry>[];
        if (entries.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, right: 4, bottom: 8),
                  child: Text(context.l10n.headingQueue, style: Theme.of(context).textTheme.titleMedium),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: IconButton(
                        onPressed: () {
                          scrollController.animateTo(
                            scrollController.offset - (viewportWidth * 0.8),
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
                        splashRadius: 1,
                        padding: EdgeInsets.zero,
                      ),
                    ),
                    const SizedBox(width: 4),
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: IconButton(
                        onPressed: () {
                          scrollController.animateTo(
                            scrollController.offset + (viewportWidth * 0.8),
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                        splashRadius: 1,
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              controller: scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var index = 0; index < entries.length; index++) ...[
                    _QueueShelfTile(
                      key: ValueKey(entries[index].id),
                      entry: entries[index],
                      api: api,
                      width: libraryTileWidth,
                    ),
                    if (index < entries.length - 1) const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _QueueShelfTile extends StatefulWidget {
  const _QueueShelfTile({super.key, required this.entry, required this.api, required this.width});

  final PlayerQueueEntry entry;
  final ABSApi? api;
  final double width;

  @override
  State<_QueueShelfTile> createState() => _QueueShelfTileState();
}

class _QueueShelfTileState extends State<_QueueShelfTile> {
  late Future<LibraryItem?> _itemFuture;

  @override
  void initState() {
    super.initState();
    _itemFuture = audioHandler.resolveQueueLibraryItem(widget.entry.item.itemId);
  }

  @override
  void didUpdateWidget(covariant _QueueShelfTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entry.item.itemId != widget.entry.item.itemId) {
      _itemFuture = audioHandler.resolveQueueLibraryItem(widget.entry.item.itemId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<LibraryItem?>(
      future: _itemFuture,
      builder: (context, snapshot) {
        final item = snapshot.data;
        if (item == null) {
          return SizedBox(width: widget.width);
        }

        return SizedBox(
          width: widget.width,
          child: LibraryItemWidget(
            item,
            widget.api,
            showProgress: true,
            compact: true,
            squareCover: true,
            episodeIdToReveal: widget.entry.item.episodeId,
            onRemoveFromQueue: () => audioHandler.removeQueueEntry(widget.entry.id),
          ),
        );
      },
    );
  }
}
