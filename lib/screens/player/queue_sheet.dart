import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/screens/player/queue.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> showPlayerQueueSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => const _QueueBottomSheet(),
  );
}

class _QueueBottomSheet extends StatelessWidget {
  const _QueueBottomSheet();

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height * 0.85;

    return SafeArea(
      child: SizedBox(
        height: maxHeight,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 2, 8, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: [
                  Expanded(child: Text(context.l10n.headingQueue, style: Theme.of(context).textTheme.titleLarge)),
                  IconButton(
                    tooltip: context.l10n.actionClearQueue,
                    onPressed: () async {
                      final shouldClear = await showDialog<bool>(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: Text(dialogContext.l10n.confirmClearQueue),
                          content: Text(dialogContext.l10n.confirmClearPlaybackQueue),
                          actions: [
                            TextButton(
                              onPressed: () => dialogContext.pop(false),
                              child: Text(dialogContext.l10n.actionCancel),
                            ),
                            FilledButton(
                              onPressed: () => dialogContext.pop(true),
                              child: Text(dialogContext.l10n.actionClearQueue),
                            ),
                          ],
                        ),
                      );

                      if (shouldClear == true && context.mounted) {
                        audioHandler.clearQueue();
                      }
                    },
                    icon: const Icon(Icons.clear_all_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Expanded(child: PlayerQueueView(showEmptyIcon: false)),
            ],
          ),
        ),
      ),
    );
  }
}
