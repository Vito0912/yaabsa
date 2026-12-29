import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/library/upcoming_calendar_feed_dialog.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';
import 'package:yaabsa/util/l10n.dart';

class UpcomingReleasesShelf extends ConsumerWidget {
  const UpcomingReleasesShelf({super.key, this.libraryId});

  final String? libraryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final releasesAsync = ref.watch(upcomingReleasesProvider(libraryId));
    final releases = releasesAsync.value;
    if (releases == null || releases.isEmpty) {
      return const SizedBox.shrink();
    }

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 4, right: 8),
                child: Text(
                  context.l10n.upcomingReleasesTitle,
                  style: textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            IconButton(
              tooltip: context.l10n.upcomingCalendarFeedTitle,
              onPressed: () {
                unawaited(showUpcomingCalendarFeedDialog(context));
              },
              icon: Icon(Icons.calendar_month_rounded, size: 20, color: colorScheme.primary),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 126,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            itemCount: releases.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) => _UpcomingReleaseCard(release: releases[index]),
          ),
        ),
      ],
    );
  }
}

class _UpcomingReleaseCard extends StatelessWidget {
  const _UpcomingReleaseCard({required this.release});

  final UpcomingRelease release;

  String _formatSeries() {
    final name = release.seriesName?.trim() ?? '';
    if (name.isEmpty) {
      return '';
    }

    final position = release.seriesPosition?.trim() ?? '';
    if (position.isEmpty) {
      return name;
    }

    return '$name #$position';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final authorLabel = release.authors.where((name) => name.trim().isNotEmpty).join(', ');
    final seriesLabel = _formatSeries();
    final dateText = release.releaseDate?.trim();
    final releaseLabel = (dateText != null && dateText.isNotEmpty) ? dateText : context.l10n.upcomingReleaseDateUnknown;

    return SizedBox(
      width: 288,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: colorScheme.outlineVariant.withValues(alpha: 0.6)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              SizedBox(
                width: 72,
                height: 104,
                child: BackendCoverImage(
                  cover: release.cover,
                  width: 72,
                  height: 104,
                  requestWidth: 160,
                  requestHeight: 224,
                  borderRadius: 12,
                  failurePlaceholder: ColoredBox(
                    color: colorScheme.secondaryContainer,
                    child: Icon(Icons.auto_stories_rounded, color: colorScheme.onSecondaryContainer),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(release.title, style: textTheme.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                    if (authorLabel.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        authorLabel,
                        style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (seriesLabel.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        seriesLabel,
                        style: textTheme.labelSmall?.copyWith(color: colorScheme.primary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.event_rounded, size: 13, color: colorScheme.onSecondaryContainer),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              releaseLabel,
                              style: textTheme.labelSmall?.copyWith(color: colorScheme.onSecondaryContainer),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
