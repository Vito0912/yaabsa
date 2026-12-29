import 'package:backend_core/backend_core.dart' show CoverAsset;
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:backend_abs/api/library/author_details.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/app/library/author_detail_content.dart';
import 'package:yaabsa/components/common/author_card.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/provider/common/library_author_provider.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class AuthorDetailView extends ConsumerWidget {
  const AuthorDetailView({super.key, required this.authorId});

  final String authorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final api = ref.watch(absApiProvider);
    final backend = ref.watch(activeBackendProvider);
    if (api == null && backend == null) {
      return ConnectionIssueView.offline();
    }

    final authorDetailsAsync = ref.watch(libraryAuthorDetailsProvider(authorId));
    return authorDetailsAsync.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      data: (author) {
        final resolvedImage = ref.read(libraryAuthorDetailsProvider(authorId).notifier).resolvedImage;
        return _AuthorDetailLoadedView(author: author, api: api, resolvedImage: resolvedImage);
      },
      loading: () => Column(
        children: [
          _AuthorTopSection(
            authorId: authorId,
            imagePath: null,
            title: authorId,
            subtitle: null,
            description: null,
            isLoadingDetails: true,
          ),
          const Expanded(child: Center(child: YaabsaCircularProgressIndicator())),
        ],
      ),
      error: (error, stackTrace) => ConnectionIssueView.requestFailed(
        error: error,
        title: context.l10n.errorLoadingNamedContent(context.l10n.navAuthors),
        onRetry: () async {
          ref.invalidate(libraryAuthorDetailsProvider(authorId));
          await ref.read(libraryAuthorDetailsProvider(authorId).future);
        },
      ),
    );
  }
}

class _AuthorDetailLoadedView extends ConsumerWidget {
  const _AuthorDetailLoadedView({required this.author, required this.api, this.resolvedImage});

  final AuthorDetails author;
  final ABSApi? api;
  final CoverAsset? resolvedImage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = author.libraryItems;
    final numBooks = items.length;
    final subtitle = numBooks <= 0 ? null : context.l10n.bookCount(numBooks);

    ref.watch(mediaProgressProvider);
    final progressStore = ref.read(mediaProgressStoreProvider);

    var derivedDuration = 0.0;
    var hasAnyDuration = false;
    var derivedFinished = 0;
    var derivedListened = 0.0;
    var hasAnyProgress = false;

    for (final item in items) {
      final itemDuration = item.media?.bookMedia?.duration ?? 0.0;
      if (itemDuration > 0) {
        derivedDuration += itemDuration;
        hasAnyDuration = true;
      }

      final progressEntries = progressStore.progressByLibraryItemId[item.id]?.values;
      if (progressEntries == null || progressEntries.isEmpty) {
        continue;
      }

      hasAnyProgress = true;
      for (final progress in progressEntries) {
        if (progress.isFinished) {
          derivedFinished++;
          derivedListened += itemDuration > 0 ? itemDuration : progress.currentTime;
        } else {
          final currentTime = progress.currentTime;
          if (currentTime > 0) {
            derivedListened += currentTime;
          }
        }
      }
    }

    final totalDurationSeconds = author.totalDurationSeconds ?? (hasAnyDuration ? derivedDuration : null);
    final finishedItemCount = author.finishedItemCount ?? (hasAnyProgress ? derivedFinished : null);
    final listenedDurationSeconds =
        author.listenedDurationSeconds ?? (hasAnyProgress && derivedListened > 0 ? derivedListened : null);

    return Column(
      children: [
        _AuthorTopSection(
          authorId: author.id,
          imagePath: author.imagePath,
          resolvedImage: resolvedImage,
          title: author.name,
          subtitle: subtitle,
          description: author.description,
          isLoadingDetails: false,
          totalDurationSeconds: totalDurationSeconds,
          finishedItemCount: finishedItemCount,
          listenedDurationSeconds: listenedDurationSeconds,
        ),
        Expanded(
          child: AuthorDetailContent(author: author, api: api),
        ),
      ],
    );
  }
}

class _AuthorTopSection extends ConsumerWidget {
  const _AuthorTopSection({
    required this.authorId,
    required this.imagePath,
    this.resolvedImage,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.isLoadingDetails,
    this.totalDurationSeconds,
    this.finishedItemCount,
    this.listenedDurationSeconds,
  });

  final String authorId;
  final String? imagePath;
  final CoverAsset? resolvedImage;
  final String title;
  final String? subtitle;
  final String? description;
  final bool isLoadingDetails;
  final double? totalDurationSeconds;
  final int? finishedItemCount;
  final double? listenedDurationSeconds;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imageSize = context.isDesktop
        ? 112.0
        : context.isTablet
        ? 98.0
        : 80.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                    return;
                  }

                  context.go('/?tab=authors&intent=${DateTime.now().microsecondsSinceEpoch}');
                },
                icon: const Icon(Icons.arrow_back_rounded),
                tooltip: context.l10n.actionBack,
              ),
              const SizedBox(width: 6),
              AuthorImage(
                image:
                    resolvedImage ??
                    (imagePath?.trim().isNotEmpty == true
                        ? ref.watch(activeBackendProvider)?.resolveAuthorImage(authorId)
                        : null),
                width: imageSize,
                height: imageSize,
                borderRadius: 14,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle!,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                      ),
                    ],
                    if (totalDurationSeconds != null ||
                        finishedItemCount != null ||
                        listenedDurationSeconds != null) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          if (totalDurationSeconds != null && totalDurationSeconds! > 0)
                            _AuthorStatChip(
                              icon: Icons.schedule_rounded,
                              label: formatDurationLong(
                                Duration(seconds: totalDurationSeconds!.round()),
                                localizations: context.l10n,
                              ),
                            ),
                          if (finishedItemCount != null)
                            _AuthorStatChip(
                              icon: Icons.check_circle_outline_rounded,
                              label: context.l10n.authorStatFinishedCount(finishedItemCount!),
                            ),
                          if (listenedDurationSeconds != null && listenedDurationSeconds! > 0)
                            _AuthorStatChip(
                              icon: Icons.headphones_rounded,
                              label: context.l10n.authorStatListenedDuration(
                                formatDurationLong(
                                  Duration(seconds: listenedDurationSeconds!.round()),
                                  localizations: context.l10n,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                    if (description != null && description!.trim().isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        description!.trim(),
                        style: Theme.of(context).textTheme.bodyMedium,
                        maxLines: context.isMobile ? 4 : 6,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ] else if (isLoadingDetails) ...[
                      const SizedBox(height: 8),
                      const SizedBox(width: 20, height: 20, child: YaabsaCircularProgressIndicator(strokeWidth: 2.2)),
                    ],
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

class _AuthorStatChip extends StatelessWidget {
  const _AuthorStatChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
