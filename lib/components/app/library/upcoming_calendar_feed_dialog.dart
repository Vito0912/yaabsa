import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> showUpcomingCalendarFeedDialog(BuildContext context) {
  return showDialog<void>(context: context, builder: (_) => const UpcomingCalendarFeedDialog());
}

class UpcomingCalendarFeedDialog extends ConsumerStatefulWidget {
  const UpcomingCalendarFeedDialog({super.key});

  @override
  ConsumerState<UpcomingCalendarFeedDialog> createState() => _UpcomingCalendarFeedDialogState();
}

class _UpcomingCalendarFeedDialogState extends ConsumerState<UpcomingCalendarFeedDialog> {
  bool _isBusy = false;

  String? _resolveFeedUrl(MediaBackend? backend, CalendarFeedStatus? status) {
    final rawPath = status?.feedPath?.trim();
    if (rawPath == null || rawPath.isEmpty) {
      return null;
    }

    final parsed = Uri.tryParse(rawPath);
    if (parsed != null && parsed.hasScheme && parsed.host.isNotEmpty) {
      return parsed.toString();
    }

    final baseUrl = backend?.baseUrl.trim();
    if (baseUrl == null || baseUrl.isEmpty) {
      return rawPath;
    }

    final baseUri = Uri.tryParse(baseUrl);
    if (baseUri == null) {
      return rawPath;
    }

    return baseUri.resolve(rawPath).toString();
  }

  Future<void> _copyUrl(String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.upcomingCalendarFeedCopied)));
  }

  Future<void> _mintFeed() async {
    if (_isBusy) {
      return;
    }

    setState(() {
      _isBusy = true;
    });

    try {
      final status = await ref.read(upcomingCalendarFeedProvider.notifier).mint();
      final backend = ref.read(activeBackendProvider);
      final url = _resolveFeedUrl(backend, status);
      if (url != null && mounted) {
        await _copyUrl(url);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorUnableToLoadContent)));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  Future<void> _revokeFeed() async {
    if (_isBusy) {
      return;
    }

    setState(() {
      _isBusy = true;
    });

    try {
      await ref.read(upcomingCalendarFeedProvider.notifier).revoke();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorUnableToLoadContent)));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusAsync = ref.watch(upcomingCalendarFeedProvider);
    final backend = ref.watch(activeBackendProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      icon: const Icon(Icons.calendar_month_rounded),
      title: Text(context.l10n.upcomingCalendarFeedTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: statusAsync.when(
          loading: () => const SizedBox(height: 72, child: Center(child: YaabsaCircularProgressIndicator())),
          error: (_, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(context.l10n.errorUnableToLoadContent, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: () {
                  ref.invalidate(upcomingCalendarFeedProvider);
                },
                icon: const Icon(Icons.refresh_rounded),
                label: Text(context.l10n.actionRetry),
              ),
            ],
          ),
          data: (status) {
            final isActive = status?.active ?? false;
            final feedUrl = _resolveFeedUrl(backend, status);

            if (!isActive) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton.icon(
                    onPressed: _isBusy ? null : _mintFeed,
                    icon: const Icon(Icons.link_rounded),
                    label: Text(context.l10n.upcomingCalendarFeedEnable),
                  ),
                ],
              );
            }

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(Icons.check_circle_rounded, size: 18, color: colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        context.l10n.upcomingCalendarFeedActive,
                        style: textTheme.titleSmall?.copyWith(color: colorScheme.primary),
                      ),
                    ),
                  ],
                ),
                if (feedUrl != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: SelectableText(feedUrl, style: textTheme.bodySmall),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.tonalIcon(
                    onPressed: _isBusy
                        ? null
                        : () {
                            unawaited(_copyUrl(feedUrl));
                          },
                    icon: const Icon(Icons.copy_rounded),
                    label: Text(context.l10n.actionCopy),
                  ),
                ],
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _isBusy ? null : _mintFeed,
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(context.l10n.upcomingCalendarFeedEnable),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: _isBusy ? null : _revokeFeed,
                  style: TextButton.styleFrom(foregroundColor: colorScheme.error),
                  icon: const Icon(Icons.link_off_rounded),
                  label: Text(context.l10n.upcomingCalendarFeedRevoke),
                ),
              ],
            );
          },
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.l10n.actionClose))],
    );
  }
}
