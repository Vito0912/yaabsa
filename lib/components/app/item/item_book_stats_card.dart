import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:dio/dio.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:backend_abs/api/me/media_progress.dart';
import 'package:yaabsa/components/common/expressive_expandable_card.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class ItemBookStatsCard extends StatefulWidget {
  const ItemBookStatsCard({
    super.key,
    required this.api,
    required this.item,
    required this.isItemFinished,
    required this.progressValue,
    this.itemProgress,
  });

  final ABSApi api;
  final LibraryItem item;
  final bool isItemFinished;
  final double progressValue;
  final MediaProgress? itemProgress;

  @override
  State<ItemBookStatsCard> createState() => _ItemBookStatsCardState();
}

class _ItemBookStatsCardState extends State<ItemBookStatsCard> {
  bool _isLoading = false;
  bool _hasLoaded = false;
  bool _hasStatsEndpoint = false;
  String? _errorMessage;
  List<DateTime> _pastFinishDates = [];
  DateTime? _firstStarted;
  DateTime? _lastStarted;
  Duration _accumulatedListening = Duration.zero;
  int? _totalSessions;

  @override
  void initState() {
    super.initState();
    unawaited(_checkStatsEndpoint());
  }

  Future<void> _checkStatsEndpoint() async {
    try {
      final result = await widget.api.getMeApi().getMeItemListeningSessions(widget.item.id, page: 0, itemsPerPage: 1);
      final history = result.data;
      if (mounted && history != null) {
        setState(() {
          _hasStatsEndpoint = true;
          _totalSessions = history.total ?? (history.sessions.isEmpty ? 0 : null);
        });
      }
    } catch (error, stack) {
      if (!_isUnsupportedStatsError(error)) {
        logger('Could not check book listening history: $error\n$stack', level: InfoLevel.debug);
      }
    }
  }

  bool _isUnsupportedStatsError(Object error) {
    return error is DioException && const {403, 404, 405, 501}.contains(error.response?.statusCode);
  }

  Future<void> _loadStatsAndFinishes() async {
    final api = widget.api;
    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final libraryId = widget.item.libraryId;
      if (libraryId == null) {
        throw Exception('Library ID is null');
      }

      final libraryDetailsResponse = await api.getLibraryApi().getLibraryDetails(libraryId);
      final library = libraryDetailsResponse.data?.library;
      final markAsFinishedPercentComplete = library?.settings.markAsFinishedPercentComplete ?? 1.0;
      final markAsFinishedTimeRemaining = library?.settings.markAsFinishedTimeRemaining ?? 0;

      final allSessions = <PlaybackSession>[];
      int page = 0;
      int numPages = 1;
      const itemsPerPage = 100;
      int? totalSessions;

      while (page < numPages && allSessions.length < 500) {
        final response = await api.getMeApi().getMeItemListeningSessions(
          widget.item.id,
          page: page,
          itemsPerPage: itemsPerPage,
        );

        final pageData = response.data;
        if (pageData == null) {
          break;
        }

        totalSessions ??= pageData.total;

        allSessions.addAll(pageData.sessions);
        numPages = pageData.numPages ?? 1;
        page++;
      }

      final sortedSessions = allSessions.toList()
        ..sort((a, b) {
          final aTime = a.startedAt ?? a.updatedAt ?? 0;
          final bTime = b.startedAt ?? b.updatedAt ?? 0;
          return aTime.compareTo(bTime);
        });

      final double totalSeconds = sortedSessions.fold<double>(0.0, (sum, s) => sum + (s.timeListening ?? 0.0));

      final validTimeSessions = sortedSessions.where((s) => (s.startedAt ?? s.updatedAt ?? 0) > 0).toList();
      final firstSession = validTimeSessions.firstOrNull;
      final lastSession = validTimeSessions.lastOrNull;

      final firstStarted = firstSession != null
          ? DateTime.fromMillisecondsSinceEpoch(firstSession.startedAt ?? firstSession.updatedAt!)
          : null;
      final lastStarted = lastSession != null
          ? DateTime.fromMillisecondsSinceEpoch(lastSession.startedAt ?? lastSession.updatedAt!)
          : null;

      final finishes = <DateTime>[];
      bool wasFinished = false;

      for (final session in sortedSessions) {
        final duration = session.duration ?? widget.item.media?.duration() ?? 0;
        final currentTime = session.currentTime ?? 0;

        if (duration <= 0) continue;

        final isSessionFinished =
            (duration - currentTime <= markAsFinishedTimeRemaining) ||
            ((currentTime / duration) >= markAsFinishedPercentComplete);

        if (isSessionFinished && !wasFinished) {
          final updatedAt = session.updatedAt ?? session.startedAt;
          if (updatedAt != null) {
            finishes.add(DateTime.fromMillisecondsSinceEpoch(updatedAt));
          }
        }

        wasFinished = isSessionFinished;
      }

      // If the book is currently finished, remove the most recent finish if it matches the current finishedAt
      if (widget.isItemFinished && finishes.isNotEmpty && widget.itemProgress?.finishedAt != null) {
        final currentFinishedDate = DateTime.fromMillisecondsSinceEpoch(widget.itemProgress!.finishedAt!);
        // If the last finish is within a day of the current finishedAt, it's likely the same finish
        if (finishes.last.difference(currentFinishedDate).abs().inDays < 1) {
          finishes.removeLast();
        }
      }

      if (mounted) {
        setState(() {
          _pastFinishDates = finishes.reversed.toList();
          _firstStarted = firstStarted;
          _lastStarted = lastStarted;
          _accumulatedListening = Duration(seconds: totalSeconds.round());
          _totalSessions = totalSessions ?? (allSessions.isEmpty ? 0 : null);
          _hasLoaded = true;
          _isLoading = false;
        });
      }
    } catch (e, stack) {
      if (_isUnsupportedStatsError(e)) {
        if (mounted) {
          setState(() {
            _hasStatsEndpoint = false;
            _isLoading = false;
          });
        }
        return;
      }

      logger('Failed to load book stats: $e\n$stack', level: InfoLevel.error);
      if (mounted) {
        setState(() {
          _errorMessage = context.l10n.statsBookLoadError;
          _isLoading = false;
        });
      }
    }
  }

  String _formatDate(BuildContext context, DateTime date) {
    return DateFormat.yMd(context.l10n.localeName).format(date);
  }

  Widget _buildStatCard({
    required BuildContext context,
    required String label,
    required String value,
    String? subtitle,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(color: colorScheme.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: colorScheme.onSurface),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                fontSize: 11,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasStatsEndpoint) {
      return const SizedBox.shrink();
    }

    final l10n = context.l10n;
    final progressPercent = (NumberFormat.percentPattern(
      l10n.localeName,
    )..maximumFractionDigits = 1).format(widget.progressValue);
    final hasStarted =
        widget.progressValue > 0 || (widget.itemProgress?.currentTime ?? 0) > 0 || (_totalSessions ?? 0) > 0;
    final status = switch ((widget.isItemFinished, hasStarted)) {
      (true, _) => l10n.statusFinished,
      (false, true) => l10n.statusInProgress,
      (false, false) => l10n.statusNotStarted,
    };
    final allFinishes = <DateTime>[];
    if (widget.isItemFinished && widget.itemProgress?.finishedAt != null) {
      allFinishes.add(DateTime.fromMillisecondsSinceEpoch(widget.itemProgress!.finishedAt!));
    }
    allFinishes.addAll(_pastFinishDates);

    return ExpressiveExpandableCard(
      title: l10n.headingBookStats,
      initiallyExpanded: false,
      onExpansionChanged: (expanded) {
        if (expanded && !_hasLoaded && !_isLoading) {
          _loadStatsAndFinishes();
        }
      },
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      childrenCrossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_isLoading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: YaabsaCircularProgressIndicator()),
          )
        else if (_errorMessage != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              children: [
                Icon(Icons.error_outline_rounded, color: Theme.of(context).colorScheme.error, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(_errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ),
              ],
            ),
          )
        else if (_hasLoaded) ...[
          LayoutBuilder(
            builder: (context, constraints) {
              final parentWidth = constraints.maxWidth;
              final isWide = context.isDesktop;
              final columns = isWide ? 5 : (context.isTablet ? 3 : 2);
              const spacing = 4.0;
              final cardWidth = (parentWidth - (spacing * (columns - 1))) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  SizedBox(
                    width: cardWidth,
                    child: _buildStatCard(
                      context: context,
                      label: l10n.fieldTotalListening,
                      value: formatDurationLong(_accumulatedListening, localizations: l10n),
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: _buildStatCard(
                      context: context,
                      label: l10n.fieldTimesStarted,
                      value: _totalSessions == null
                          ? l10n.statusNotAvailable
                          : NumberFormat.decimalPattern(l10n.localeName).format(_totalSessions),
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: _buildStatCard(
                      context: context,
                      label: l10n.fieldStatus,
                      value: status,
                      subtitle: widget.isItemFinished && widget.itemProgress?.finishedAt != null
                          ? _formatDate(context, DateTime.fromMillisecondsSinceEpoch(widget.itemProgress!.finishedAt!))
                          : (!widget.isItemFinished && hasStarted ? progressPercent : null),
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: _buildStatCard(
                      context: context,
                      label: l10n.fieldFirstStarted,
                      value: _firstStarted != null ? _formatDate(context, _firstStarted!) : l10n.statusNotAvailable,
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: _buildStatCard(
                      context: context,
                      label: l10n.fieldLastStarted,
                      value: _lastStarted != null ? _formatDate(context, _lastStarted!) : l10n.statusNotAvailable,
                    ),
                  ),
                ],
              );
            },
          ),
          if (allFinishes.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              l10n.headingFinishHistory,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            ...allFinishes.asMap().entries.map((entry) {
              final index = entry.key;
              final date = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        NumberFormat.decimalPattern(l10n.localeName).format(allFinishes.length - index),
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.statusFinished,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          _formatDate(context, date),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ],
        ] else ...[
          const SizedBox(height: 8),
          Text(
            hasStarted && !widget.isItemFinished ? l10n.statusCurrentProgress(progressPercent) : status,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ],
    );
  }
}
