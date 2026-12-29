import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:backend_abs/api/library/stats/year_in_review_stats.dart';
import 'package:yaabsa/ui/components/inputs/expressive_dropdown.dart';
import 'package:yaabsa/features/statistics/widgets/statistics_components.dart';
import 'package:yaabsa/features/statistics/widgets/stats_ranked_panel.dart';
import 'package:yaabsa/screens/main/stats/stats_formatters.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class StatsYearRewindSection extends StatelessWidget {
  const StatsYearRewindSection({
    super.key,
    required this.selectedYear,
    required this.availableYears,
    required this.onYearSelected,
    required this.onRefresh,
    required this.statsAsync,
  });

  final int selectedYear;
  final List<int> availableYears;
  final ValueChanged<int> onYearSelected;
  final VoidCallback onRefresh;
  final AsyncValue<YearInReviewStats?> statsAsync;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: YaabsaExpressiveDropdownField<int>(
                value: availableYears.contains(selectedYear) ? selectedYear : availableYears.first,
                decoration: InputDecoration(labelText: context.l10n.fieldYear, isDense: true),
                options: [
                  for (final year in availableYears) YaabsaDropdownOption<int>(value: year, label: year.toString()),
                ],
                onChanged: (value) {
                  if (value != null) {
                    onYearSelected(value);
                  }
                },
              ),
            ),
            const SizedBox(width: 10),
            IconButton(
              tooltip: context.l10n.actionRefresh,
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
        const SizedBox(height: 14),
        statsAsync.when(
          skipLoadingOnRefresh: true,
          skipLoadingOnReload: true,
          data: (stats) {
            if (stats == null) {
              return Text(context.l10n.statsYearUnavailable);
            }

            final totalSessions = stats.totalListeningSessions ?? stats.numListeningSessions ?? 0;
            final totalTime = stats.totalListeningTime ?? 0;
            final booksFinished = stats.numBooksFinished ?? 0;
            final booksListened = stats.numBooksListened ?? 0;
            final mostListenedMonth = _monthName(stats.mostListenedMonth?.month);
            final peakMonthListening = formatListeningSeconds(stats.mostListenedMonth?.time);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _YearSpotlightCard(
                  year: selectedYear,
                  totalTime: formatListeningSeconds(totalTime),
                  sessions: context.l10n.sessionCount(totalSessions),
                  peakMonth: mostListenedMonth == null ? null : '$mostListenedMonth • $peakMonthListening',
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _YearMetricChip(
                      icon: Icons.headset_rounded,
                      label: context.l10n.fieldSessions,
                      value: context.l10n.sessionCount(totalSessions),
                    ),
                    _YearMetricChip(
                      icon: Icons.schedule_rounded,
                      label: context.l10n.fieldListeningTime,
                      value: formatListeningSeconds(totalTime),
                    ),
                    _YearMetricChip(
                      icon: Icons.task_alt_rounded,
                      label: context.l10n.fieldBooksFinished,
                      value: context.l10n.bookCount(booksFinished),
                    ),
                    _YearMetricChip(
                      icon: Icons.menu_book_rounded,
                      label: context.l10n.fieldBooksListened,
                      value: context.l10n.bookCount(booksListened),
                    ),
                    if (mostListenedMonth != null)
                      _YearMetricChip(
                        icon: Icons.calendar_month_rounded,
                        label: context.l10n.fieldPeakMonth,
                        value: '$mostListenedMonth ($peakMonthListening)',
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                StatsRankedPanel(
                  title: context.l10n.headingTopAuthors,
                  icon: Icons.person_outline_rounded,
                  entries: [
                    for (final author in stats.topAuthors)
                      StatsRankedEntry(
                        label: author.name ?? context.l10n.unknownAuthor,
                        value: (author.time ?? 0).toDouble(),
                        trailing: formatListeningSeconds(author.time),
                      ),
                  ],
                  previewCount: 5,
                  emptyMessage: context.l10n.statsNoTopAuthorsYear,
                ),
                const SizedBox(height: 16),
                StatsRankedPanel(
                  title: context.l10n.headingTopGenres,
                  icon: Icons.local_offer_outlined,
                  entries: [
                    for (final genre in stats.topGenres)
                      StatsRankedEntry(
                        label: genre.genre ?? context.l10n.unknownGenre,
                        value: (genre.time ?? 0).toDouble(),
                        trailing: formatListeningSeconds(genre.time),
                      ),
                  ],
                  previewCount: 5,
                  emptyMessage: context.l10n.statsNoTopGenresYear,
                ),
                if (stats.topNarrators.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  StatsRankedPanel(
                    title: context.l10n.headingTopNarrators,
                    icon: Icons.record_voice_over_rounded,
                    entries: [
                      for (final narrator in stats.topNarrators)
                        StatsRankedEntry(
                          label: narrator.name ?? 'Unknown Narrator',
                          value: (narrator.time ?? 0).toDouble(),
                          trailing: formatListeningSeconds(narrator.time),
                        ),
                    ],
                    previewCount: 5,
                    emptyMessage: context.l10n.statsNoTopNarratorsYear,
                  ),
                ],
              ],
            );
          },
          loading: () => const Center(child: YaabsaCircularProgressIndicator()),
          error: (error, _) => _YearErrorView(error: error, onRefresh: onRefresh),
        ),
      ],
    );
  }

  String? _monthName(int? monthIndex) {
    if (monthIndex == null || monthIndex < 0 || monthIndex > 11) {
      return null;
    }

    return formatMonthName(DateTime(2024, monthIndex + 1));
  }
}

class _YearMetricChip extends StatelessWidget {
  const _YearMetricChip({required this.icon, required this.label, required this.value});

  final IconData icon;

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: theme.colorScheme.surfaceContainer,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 14, color: theme.colorScheme.primary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.labelSmall),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(value, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall),
          ],
        ),
      ),
    );
  }
}

class _YearSpotlightCard extends StatelessWidget {
  const _YearSpotlightCard({
    required this.year,
    required this.totalTime,
    required this.sessions,
    required this.peakMonth,
  });

  final int year;
  final String totalTime;
  final String sessions;
  final String? peakMonth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: theme.colorScheme.surfaceContainerHighest,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.headingYearRewind(year), style: theme.textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(totalTime, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(sessions, style: theme.textTheme.bodyMedium),
            if (peakMonth != null) ...[
              const SizedBox(height: 6),
              Text(
                context.l10n.statsPeakMonthValue(context.l10n.fieldPeakMonth, peakMonth!),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _YearErrorView extends StatelessWidget {
  const _YearErrorView({required this.error, required this.onRefresh});

  final Object error;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.statsYearLoadError, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 6),
        Text(
          error.toString(),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: onRefresh,
          icon: const Icon(Icons.refresh_rounded),
          label: Text(context.l10n.actionRetry),
        ),
      ],
    );
  }
}
