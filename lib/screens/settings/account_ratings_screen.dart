import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/app/item/rating_axes.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:yaabsa/screens/settings/settings_page_scaffold.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class AccountRatingsScreen extends ConsumerStatefulWidget {
  const AccountRatingsScreen({super.key});

  static const String routeName = '/settings/account/ratings';

  @override
  ConsumerState<AccountRatingsScreen> createState() => _AccountRatingsScreenState();
}

typedef _RatingPage = ({List<ItemRating> items, Map<String, String> labels});

class _AccountRatingsScreenState extends ConsumerState<AccountRatingsScreen> {
  MediaBackend? _loadedBackend;
  Future<_RatingPage>? _ratingsFuture;

  Future<_RatingPage> _fetchRatings(MediaBackend? backend) async {
    final service = backend?.ratings;
    if (service == null) {
      return (items: const <ItemRating>[], labels: const <String, String>{});
    }
    final page = await service.listRatings();
    final labels = <String, String>{};
    if (service is BackendDimensionRatings && page.items.any((rating) => rating.dimensions.isNotEmpty)) {
      try {
        final axes = await (service as BackendDimensionRatings).axes();
        for (final axis in axes) {
          labels[axis.id] = axis.label;
        }
      } on BackendException {
        return (items: page.items, labels: const <String, String>{});
      }
    }
    return (items: page.items, labels: labels);
  }

  Future<void> _refresh() async {
    final backend = ref.read(activeBackendProvider);
    final nextFuture = _fetchRatings(backend);

    setState(() {
      _loadedBackend = backend;
      _ratingsFuture = nextFuture;
    });

    try {
      await nextFuture;
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final backend = ref.watch(activeBackendProvider);
    final service = backend?.ratings;

    if (!identical(backend, _loadedBackend)) {
      _loadedBackend = backend;
      _ratingsFuture = _fetchRatings(backend);
    }

    return ScreenRefreshIndicator(
      enabled: service != null,
      onRefresh: _refresh,
      child: SettingsPageScaffold(
        title: l10n.facetRatings,
        embedded: true,
        showEmbeddedBackButton: true,
        actions: [
          IconButton(
            tooltip: l10n.actionRefresh,
            icon: const Icon(Icons.refresh_rounded),
            onPressed: service == null ? null : () => unawaited(_refresh()),
          ),
        ],
        children: [
          FutureBuilder<_RatingPage>(
            future: _ratingsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: YaabsaCircularProgressIndicator()),
                );
              }

              if (snapshot.hasError) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        l10n.errorOperationFailed(l10n.facetRatings, snapshot.error.toString()),
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () => unawaited(_refresh()),
                        icon: const Icon(Icons.refresh_rounded),
                        label: Text(l10n.actionRetry),
                      ),
                    ],
                  ),
                );
              }

              final ratings = snapshot.data?.items ?? const <ItemRating>[];
              if (ratings.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
                  child: Center(
                    child: Text(
                      l10n.accountRatingsEmpty,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    for (final rating in ratings)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _AccountRatingCard(
                          rating: rating,
                          labels: snapshot.requireData.labels,
                          onTap: () => context.push('/item/${Uri.encodeComponent(rating.itemId)}'),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AccountRatingCard extends StatelessWidget {
  const _AccountRatingCard({required this.rating, required this.labels, required this.onTap});

  final ItemRating rating;
  final Map<String, String> labels;
  final VoidCallback onTap;

  String _formatMetadata(BuildContext context) {
    final parts = <String>[];
    final creatorDisplay = rating.item?.creatorDisplay?.trim();
    if (creatorDisplay != null && creatorDisplay.isNotEmpty) {
      parts.add(creatorDisplay);
    }

    final timestampMs = rating.updatedAtEpochMs ?? rating.createdAtEpochMs;
    if (timestampMs != null) {
      final date = DateTime.fromMillisecondsSinceEpoch(timestampMs).toLocal();
      final formatted = MaterialLocalizations.of(context).formatShortDate(date);
      parts.add(formatted);
    }

    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final itemTitle = rating.item?.title.trim();
    final title = itemTitle != null && itemTitle.isNotEmpty && itemTitle != rating.itemId
        ? itemTitle
        : l10n.unknownMediaItem;
    final metadata = _formatMetadata(context);
    final score = rating.displayScore;
    final note = rating.note?.trim() ?? '';

    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                        if (metadata.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            metadata,
                            style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        score != null ? Icons.star_rounded : Icons.star_border_rounded,
                        size: 18,
                        color: score != null ? colorScheme.primary : colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        score != null ? '${ratingText(score)} / ${rating.maxRating}' : l10n.toolsOff,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: score != null ? colorScheme.primary : colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (rating.dimensions.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final entry in rating.dimensions.entries)
                      Chip(
                        label: Text('${labels[entry.key] ?? l10n.toolsRating}: ${ratingText(entry.value)}'),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
              ],
              if (note.isNotEmpty) ...[const SizedBox(height: 8), Text(note, style: theme.textTheme.bodyMedium)],
            ],
          ),
        ),
      ),
    );
  }
}
