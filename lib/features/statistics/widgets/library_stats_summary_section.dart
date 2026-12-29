import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/features/statistics/widgets/statistics_components.dart';
import 'package:yaabsa/screens/main/stats/stats_formatters.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryStatsSummarySection extends StatelessWidget {
  const LibraryStatsSummarySection({super.key, required this.statsAsync, required this.onRefresh});

  final AsyncValue<LibraryStatsSummary?> statsAsync;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return StatsSection(
      title: l10n.navLibraryStats,
      icon: Icons.library_books_rounded,
      trailing: IconButton(tooltip: l10n.actionRefresh, onPressed: onRefresh, icon: const Icon(Icons.refresh_rounded)),
      child: statsAsync.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: true,
        data: (summary) {
          if (summary == null) {
            return Text(l10n.statusNoStatsAvailable);
          }

          final metrics = <StatsMetric>[
            if (summary.inProgressCount case final inProgress?)
              StatsMetric(
                icon: Icons.auto_stories_rounded,
                label: l10n.statsInProgress,
                value: formatNumber(inProgress),
                emphasized: true,
              ),
            if (summary.finishedThisYearCount case final finishedThisYear?)
              StatsMetric(
                icon: Icons.check_circle_outline_rounded,
                label: l10n.statsFinishedThisYear,
                value: formatNumber(finishedThisYear),
                emphasized: true,
              ),
            if (summary.totalItems case final totalItems?)
              StatsMetric(icon: Icons.menu_book_rounded, label: l10n.fieldBooks, value: formatNumber(totalItems)),
            if (summary.totalAuthors case final totalAuthors?)
              StatsMetric(
                icon: Icons.person_outline_rounded,
                label: l10n.fieldAuthors,
                value: formatNumber(totalAuthors),
              ),
            if (summary.totalTags case final totalTags?)
              StatsMetric(icon: Icons.label_outline_rounded, label: l10n.fieldTags, value: formatNumber(totalTags)),
          ];

          if (metrics.isEmpty) {
            return Text(l10n.statusNoStatsAvailable);
          }

          return StatsMetricGrid(minimumTileWidth: 148, metrics: metrics);
        },
        loading: () => const Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: Center(child: YaabsaCircularProgressIndicator()),
        ),
        error: (error, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.errorOperationFailed(l10n.operationLoadLibraryStats, error.toString()),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 8),
            TextButton(onPressed: onRefresh, child: Text(l10n.actionRetry)),
          ],
        ),
      ),
    );
  }
}
