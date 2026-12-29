import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/provider/item/item_engagement_providers.dart';
import 'package:yaabsa/util/l10n.dart';

class NextItemCard extends ConsumerWidget {
  const NextItemCard({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    if (!capabilities.featureGate(BackendFeature.nextItemRecommendation).isAllowed) {
      return const SizedBox.shrink();
    }

    final recommendationAsync = ref.watch(itemNextRecommendationProvider(itemId));
    final recommendation = recommendationAsync.value;
    if (recommendation == null) {
      return const SizedBox.shrink();
    }

    final nextItem = recommendation.item;
    final nextItemId = nextItem?.id ?? recommendation.itemId;
    if (nextItemId == null || nextItemId.isEmpty) {
      return const SizedBox.shrink();
    }

    final backend = ref.watch(activeBackendProvider);
    final cover = nextItem?.cover ?? backend?.resolveItemCover(nextItemId, width: 160);
    final title = nextItem?.title ?? recommendation.workTitle ?? nextItemId;
    final authors = nextItem?.creatorDisplay?.trim() ?? '';

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = context.l10n;
    final reasonLabel = recommendation.source == 'series' ? l10n.nextItemInSeries : l10n.nextItemInFolder;

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SizedBox(
        width: double.infinity,
        child: Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: colorScheme.surfaceContainerLow,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              context.push('/item/$nextItemId');
            },
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  SizedBox(
                    width: 56,
                    height: 56,
                    child: BackendCoverImage(
                      cover: cover,
                      cacheKey: 'next_$nextItemId',
                      requestWidth: 160,
                      borderRadius: 10,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.nextItemHeading,
                          style: theme.textTheme.labelMedium?.copyWith(color: colorScheme.primary),
                        ),
                        const SizedBox(height: 2),
                        Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleMedium),
                        if (authors.isNotEmpty)
                          Text(
                            authors,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        const SizedBox(height: 6),
                        Chip(
                          label: Text(reasonLabel),
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonalIcon(
                    onPressed: () {
                      context.push('/item/$nextItemId');
                    },
                    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                    label: Text(l10n.nextItemOpen),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
