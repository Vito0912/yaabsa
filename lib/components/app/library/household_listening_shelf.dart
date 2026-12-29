import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/provider/account/account_features_providers.dart';
import 'package:yaabsa/util/l10n.dart';

class HouseholdListeningShelf extends ConsumerWidget {
  const HouseholdListeningShelf({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overviewAsync = ref.watch(householdListeningProvider);
    final entries = overviewAsync.value?.entries ?? const <HouseholdListeningEntry>[];
    if (entries.isEmpty) {
      return const SizedBox.shrink();
    }

    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, right: 4, bottom: 8),
          child: Text(
            context.l10n.householdListeningNowTitle,
            style: textTheme.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            itemCount: entries.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) => _HouseholdListeningCard(entry: entries[index]),
          ),
        ),
      ],
    );
  }
}

class _HouseholdListeningCard extends StatelessWidget {
  const _HouseholdListeningCard({required this.entry});

  final HouseholdListeningEntry entry;

  double? _progressFraction() {
    final duration = entry.durationSeconds;
    if (duration == null || duration <= 0) {
      return null;
    }

    return (entry.positionSeconds / duration).clamp(0.0, 1.0).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final canOpenItem = entry.itemId != null && entry.itemId!.isNotEmpty && !entry.outsideGrant;
    final progress = _progressFraction();
    final isPlaying = entry.state.toLowerCase() == 'playing';

    return SizedBox(
      width: 280,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: isPlaying
                ? colorScheme.primary.withValues(alpha: 0.45)
                : colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: canOpenItem
              ? () {
                  context.push('/item/${Uri.encodeComponent(entry.itemId!)}');
                }
              : null,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                SizedBox(
                  width: 64,
                  height: 64,
                  child: BackendCoverImage(
                    cover: entry.cover,
                    width: 64,
                    height: 64,
                    requestWidth: 128,
                    requestHeight: 128,
                    borderRadius: 12,
                    failurePlaceholder: ColoredBox(
                      color: colorScheme.primaryContainer,
                      child: Icon(Icons.headphones_rounded, color: colorScheme.onPrimaryContainer),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Icon(
                            isPlaying ? Icons.graphic_eq_rounded : Icons.person_rounded,
                            size: 14,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              entry.username,
                              style: textTheme.labelMedium?.copyWith(color: colorScheme.primary),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(entry.title, style: textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      if (entry.author != null && entry.author!.trim().isNotEmpty)
                        Text(
                          entry.author!,
                          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (progress != null) ...[
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 4,
                            backgroundColor: colorScheme.surfaceContainerHighest,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
