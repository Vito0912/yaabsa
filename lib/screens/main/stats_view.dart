import 'dart:async';

import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/sessions/long_listening_sessions_dialog.dart';
import 'package:yaabsa/features/settings/model/setting_definition.dart';
import 'package:yaabsa/features/settings/model/setting_definitions.dart';
import 'package:yaabsa/features/statistics/widgets/statistics_components.dart';
import 'package:yaabsa/models/advanced_listening_analytics_state.dart';
import 'package:yaabsa/models/advanced_listening_stats.dart';
import 'package:yaabsa/provider/common/library_stats_summary_provider.dart';
import 'package:yaabsa/provider/common/stats_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/features/statistics/widgets/library_stats_summary_section.dart';
import 'package:yaabsa/features/statistics/widgets/stats_activity_section.dart';
import 'package:yaabsa/features/statistics/widgets/stats_activity_totals_card.dart';
import 'package:yaabsa/features/statistics/widgets/stats_achievements_section.dart';
import 'package:yaabsa/features/statistics/widgets/stats_advanced_dashboard.dart';
import 'package:yaabsa/features/statistics/widgets/stats_recent_sessions_list.dart';
import 'package:yaabsa/features/statistics/widgets/stats_summary_grid.dart';
import 'package:yaabsa/features/statistics/widgets/stats_weekday_breakdown.dart';
import 'package:yaabsa/features/statistics/widgets/stats_year_rewind_section.dart';
import 'package:yaabsa/screens/main/stats/listening_goal_card.dart';
import 'package:yaabsa/screens/main/user_listening_sessions_view.dart';
import 'package:yaabsa/ui/components/buttons/yaabsa_button.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class StatsView extends ConsumerStatefulWidget {
  const StatsView({super.key});

  @override
  ConsumerState<StatsView> createState() => _StatsViewState();
}

class _StatsViewState extends ConsumerState<StatsView> {
  late int _selectedYear;
  bool _advancedModeEnabled = false;
  bool _yearInRewindExpanded = false;
  bool _achievementsExpanded = false;
  bool _advancedExpanded = false;

  @override
  void initState() {
    super.initState();
    _selectedYear = DateTime.now().year;
  }

  Future<void> _refreshAll() async {
    final capabilities = ref.read(effectiveCapabilitiesProvider);
    if (capabilities.canShowLibraryStats) {
      ref.invalidate(libraryStatsSummaryProvider);
    }

    if (!capabilities.canShowStats) {
      return;
    }

    ref.invalidate(listeningStatsProvider);
    ref.invalidate(listeningActivityStatsProvider);
    final supportsGoals = capabilities.backend.playback.supportsListeningGoals;
    if (supportsGoals) {
      ref.invalidate(listeningGoalProvider);
    }
    final analytics = ref.read(advancedListeningAnalyticsProvider);
    if (_achievementsExpanded || (_advancedExpanded && _advancedModeEnabled) || analytics.stats != null) {
      unawaited(ref.read(advancedListeningAnalyticsProvider.notifier).load());
    }
    if (_yearInRewindExpanded) {
      ref.invalidate(yearInReviewStatsProvider(_selectedYear));
    }
  }

  void _setYearExpanded(bool expanded) {
    setState(() => _yearInRewindExpanded = expanded);
    if (expanded) {
      ref.invalidate(yearInReviewStatsProvider(_selectedYear));
    }
  }

  void _setAdvancedExpanded(bool expanded) {
    setState(() => _advancedExpanded = expanded);
    if (expanded && _advancedModeEnabled) {
      ref.read(advancedListeningAnalyticsProvider.notifier).load();
    }
  }

  Future<void> _enableAdvancedMode() async {
    if (_advancedModeEnabled) {
      return;
    }

    final shouldLoad = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(context.l10n.statsLoadAdvancedPrompt),
          content: Text(context.l10n.statsAdvancedLoadDescription),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.l10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(context.l10n.actionLoad)),
          ],
        );
      },
    );

    if (shouldLoad != true || !mounted) {
      return;
    }

    setState(() => _advancedModeEnabled = true);
    await ref.read(advancedListeningAnalyticsProvider.notifier).load();
  }

  void _setAchievementsExpanded(bool expanded) {
    setState(() => _achievementsExpanded = expanded);
    if (expanded) {
      ref.read(advancedListeningAnalyticsProvider.notifier).load();
    }
  }

  AsyncValue<AdvancedListeningStats> _advancedAsyncValue(AdvancedListeningAnalyticsState state) {
    if (state.stats != null) return AsyncValue.data(state.stats!);
    if (state.errorMessage case final message? when message.isNotEmpty) {
      return AsyncValue.error(message, StackTrace.empty);
    }
    return const AsyncValue.loading();
  }

  @override
  Widget build(BuildContext context) {
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    final canShowStats = capabilities.canShowStats;
    final canShowLibraryStats = capabilities.canShowLibraryStats;
    final libraryStatsAsync = canShowLibraryStats ? ref.watch(libraryStatsSummaryProvider) : null;
    final listeningStatsAsync = canShowStats ? ref.watch(listeningStatsProvider) : null;
    final activityAsync = canShowStats ? ref.watch(listeningActivityStatsProvider) : null;
    final yearStatsAsync = canShowStats && _yearInRewindExpanded
        ? ref.watch(yearInReviewStatsProvider(_selectedYear))
        : null;
    final currentUser = ref.watch(currentUserProvider).value;
    final playbackCapabilities = capabilities.backend.playback;
    final supportsSessionsHistory = canShowStats && playbackCapabilities.supportsListeningSessionsHistory;
    final supportsDeleteSession = canShowStats && playbackCapabilities.supportsDeleteListeningSession;
    final supportsListeningGoals = canShowStats && playbackCapabilities.supportsListeningGoals;
    final supportsYearInReview = canShowStats && playbackCapabilities.supportsYearInReview;
    final deleteLongSessionsEnabled = watchSettingDefinition(
      ref,
      AppSettingDefs.toolsDeleteLongListeningSessions,
      userId: currentUser?.id,
    );
    final showFindLongSessions =
        supportsDeleteSession && supportsSessionsHistory && deleteLongSessionsEnabled && currentUser != null;
    final horizontalPadding = context.isMobile ? 12.0 : 24.0;

    return ScreenRefreshIndicator(
      onRefresh: _refreshAll,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          18,
          horizontalPadding,
          40 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1280),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (libraryStatsAsync != null) ...[
                    LibraryStatsSummarySection(
                      statsAsync: libraryStatsAsync,
                      onRefresh: () => ref.invalidate(libraryStatsSummaryProvider),
                    ),
                    if (listeningStatsAsync != null) const SizedBox(height: 16),
                  ],
                  if (listeningStatsAsync != null && activityAsync != null)
                    listeningStatsAsync.when(
                      skipLoadingOnRefresh: true,
                      skipLoadingOnReload: true,
                      data: (stats) {
                        final recentSessions = stats.recentSessions ?? const <PlaybackSession>[];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            StatsSection(
                              title: context.l10n.headingYourListening,
                              icon: Icons.insights_rounded,
                              trailing: IconButton(
                                tooltip: context.l10n.actionRefresh,
                                onPressed: _refreshAll,
                                icon: const Icon(Icons.refresh_rounded),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  StatsSummaryGrid(stats: stats),
                                  const SizedBox(height: 20),
                                  Text(context.l10n.headingRecentPace, style: Theme.of(context).textTheme.titleMedium),
                                  const SizedBox(height: 10),
                                  StatsActivityTotalsCard(
                                    activityAsync: activityAsync,
                                    onRefresh: () => ref.invalidate(listeningActivityStatsProvider),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (supportsListeningGoals) ...<Widget>[
                              const ListeningGoalCard(),
                              const SizedBox(height: 16),
                            ],
                            StatsSection(
                              title: context.l10n.headingActivity,
                              icon: Icons.stacked_line_chart_rounded,
                              trailing: IconButton(
                                tooltip: context.l10n.actionRefresh,
                                onPressed: () => ref.invalidate(listeningActivityStatsProvider),
                                icon: const Icon(Icons.refresh_rounded),
                              ),
                              child: StatsActivitySection(
                                activityAsync: activityAsync,
                                onRefresh: () => ref.invalidate(listeningActivityStatsProvider),
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (supportsSessionsHistory)
                              _ResponsiveOverviewPair(
                                first: StatsSection(
                                  title: context.l10n.headingWeekdayRhythm,
                                  icon: Icons.view_week_rounded,
                                  child: StatsWeekdayBreakdown(dayOfWeek: stats.dayOfWeek),
                                ),
                                second: StatsSection(
                                  title: context.l10n.headingRecentSessions,
                                  icon: Icons.history_rounded,
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (showFindLongSessions) ...[
                                        if (context.isMobile)
                                          YaabsaButton.iconSmall(
                                            variant: YaabsaButtonVariant.outlined,
                                            icon: const Icon(Icons.cleaning_services_outlined),
                                            tooltip: context.l10n.actionFindLongSessions,
                                            onPressed: () async {
                                              final deleted = await showLongListeningSessionsDialog(context, ref);
                                              if (deleted && mounted) {
                                                await _refreshAll();
                                              }
                                            },
                                          )
                                        else
                                          YaabsaButton.small(
                                            variant: YaabsaButtonVariant.outlined,
                                            icon: const Icon(Icons.cleaning_services_outlined),
                                            label: Text(context.l10n.actionFindLongSessions),
                                            onPressed: () async {
                                              final deleted = await showLongListeningSessionsDialog(context, ref);
                                              if (deleted && mounted) {
                                                await _refreshAll();
                                              }
                                            },
                                          ),
                                        const SizedBox(width: 4),
                                      ],
                                      TextButton(
                                        onPressed: () => context.push(UserListeningSessionsView.routeName),
                                        child: Text(context.l10n.actionViewAll),
                                      ),
                                    ],
                                  ),
                                  child: StatsRecentSessionsList(
                                    sessions: recentSessions,
                                    maxItems: 5,
                                    onSessionTap: (session) {
                                      if (session.libraryItemId.isNotEmpty) {
                                        context.push(
                                          Uri(
                                            path: '/item/${session.libraryItemId}',
                                            queryParameters: session.episodeId == null
                                                ? null
                                                : <String, String>{'episodeId': session.episodeId!},
                                          ).toString(),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              )
                            else
                              StatsSection(
                                title: context.l10n.headingWeekdayRhythm,
                                icon: Icons.view_week_rounded,
                                child: StatsWeekdayBreakdown(dayOfWeek: stats.dayOfWeek),
                              ),
                            if (supportsSessionsHistory) ...[
                              const SizedBox(height: 16),
                              StatsSection(
                                title: context.l10n.headingAchievements,
                                icon: Icons.emoji_events_rounded,
                                trailing: IconButton(
                                  tooltip: _achievementsExpanded
                                      ? context.l10n.actionCollapse
                                      : context.l10n.actionExpand,
                                  onPressed: () => _setAchievementsExpanded(!_achievementsExpanded),
                                  icon: Icon(
                                    _achievementsExpanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                                  ),
                                ),
                                compact: !_achievementsExpanded,
                                child: Consumer(
                                  builder: (context, ref, _) {
                                    final sessionAnalytics = ref.watch(advancedListeningAnalyticsProvider);
                                    return StatsAchievementsSection(
                                      stats: stats,
                                      sessionAnalytics: sessionAnalytics,
                                      onRetrySessionAnalytics: () {
                                        unawaited(ref.read(advancedListeningAnalyticsProvider.notifier).load());
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                      loading: () => const Padding(
                        padding: EdgeInsets.symmetric(vertical: 80),
                        child: Center(child: YaabsaCircularProgressIndicator()),
                      ),
                      error: (error, _) => ConnectionIssueView.requestFailed(
                        error: error,
                        title: context.l10n.statsListeningUnavailable,
                        showDownloadsShortcut: false,
                        onRetry: () async {
                          ref.invalidate(listeningStatsProvider);
                          ref.invalidate(listeningActivityStatsProvider);
                        },
                      ),
                    ),
                  if (supportsYearInReview) ...[
                    const SizedBox(height: 16),
                    StatsSection(
                      title: context.l10n.headingYearInRewind,
                      icon: Icons.auto_awesome_rounded,
                      trailing: IconButton(
                        tooltip: _yearInRewindExpanded ? context.l10n.actionCollapse : context.l10n.actionExpand,
                        onPressed: () => _setYearExpanded(!_yearInRewindExpanded),
                        icon: Icon(_yearInRewindExpanded ? Icons.expand_less_rounded : Icons.expand_more_rounded),
                      ),
                      compact: !_yearInRewindExpanded,
                      child: _yearInRewindExpanded
                          ? StatsYearRewindSection(
                              selectedYear: _selectedYear,
                              availableYears: List<int>.generate(25, (index) => DateTime.now().year - index),
                              onYearSelected: (year) {
                                if (_selectedYear == year) {
                                  return;
                                }
                                setState(() => _selectedYear = year);
                              },
                              onRefresh: () => ref.invalidate(yearInReviewStatsProvider(_selectedYear)),
                              statsAsync: yearStatsAsync!,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                  if (supportsSessionsHistory) ...[
                    const SizedBox(height: 16),
                    StatsSection(
                      title: context.l10n.headingAdvancedAnalytics,
                      icon: Icons.analytics_rounded,
                      trailing: IconButton(
                        tooltip: _advancedExpanded ? context.l10n.actionCollapse : context.l10n.actionExpand,
                        onPressed: () => _setAdvancedExpanded(!_advancedExpanded),
                        icon: Icon(_advancedExpanded ? Icons.expand_less_rounded : Icons.expand_more_rounded),
                      ),
                      compact: !_advancedExpanded,
                      child: !_advancedExpanded
                          ? const SizedBox.shrink()
                          : !_advancedModeEnabled
                          ? Align(
                              alignment: Alignment.centerLeft,
                              child: OutlinedButton.icon(
                                onPressed: _enableAdvancedMode,
                                icon: const Icon(Icons.analytics_outlined),
                                label: Text(context.l10n.statsLoadAdvancedAnalytics),
                              ),
                            )
                          : Consumer(
                              builder: (context, ref, _) {
                                final advancedState = ref.watch(advancedListeningAnalyticsProvider);
                                return StatsAdvancedDashboard(
                                  statsAsync: _advancedAsyncValue(advancedState),
                                  onRefresh: () => ref.read(advancedListeningAnalyticsProvider.notifier).load(),
                                  loadingProgress: advancedState.progress,
                                );
                              },
                            ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResponsiveOverviewPair extends StatelessWidget {
  const _ResponsiveOverviewPair({required this.first, required this.second});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return Column(children: [first, const SizedBox(height: 16), second]);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: first),
        const SizedBox(width: 16),
        Expanded(child: second),
      ],
    );
  }
}
