import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/expressive_tab_view.dart';
import 'package:yaabsa/components/common/desktop_page_shortcuts.dart';
import 'package:yaabsa/components/sessions/library_item_listening_sessions_tab.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/player/play_history_local_tab.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class PlayHistoryView extends ConsumerWidget {
  const PlayHistoryView({super.key, this.itemId, this.episodeId, this.itemTitle});

  static const routeName = '/play-history';

  final String? itemId;
  final String? episodeId;
  final String? itemTitle;

  static String location({required String itemId, String? episodeId, String? itemTitle}) {
    final query = <String, String>{'itemId': itemId};
    if (episodeId != null && episodeId.trim().isNotEmpty) {
      query['episodeId'] = episodeId;
    }
    if (itemTitle != null && itemTitle.trim().isNotEmpty) {
      query['itemTitle'] = itemTitle;
    }

    return Uri(path: routeName, queryParameters: query).toString();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider).value;
    final currentMedia = audioHandler.currentMediaItem;
    final resolvedItemId = itemId ?? currentMedia?.itemId;
    final resolvedEpisodeId = episodeId ?? currentMedia?.episodeId;
    final resolvedTitle = (itemTitle?.trim().isNotEmpty ?? false) ? itemTitle!.trim() : currentMedia?.title;

    if (user == null || resolvedItemId == null) {
      return const _PlayHistoryUnavailableView();
    }

    final horizontalPadding = context.isMobile ? 12.0 : 24.0;
    final supportsSessionsHistory = ref
        .watch(effectiveCapabilitiesProvider)
        .backend
        .playback
        .supportsListeningSessionsHistory;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.navPlayHistory)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Padding(
              padding: EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (resolvedTitle != null && resolvedTitle.isNotEmpty) ...[
                    Text(
                      resolvedTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                  ],
                  Expanded(
                    child: supportsSessionsHistory
                        ? ExpressiveTabView(
                            tabBarScrollable: false,
                            tabBarPadding: EdgeInsets.zero,
                            tabs: [
                              ExpressiveTabViewItem(
                                id: 'activity',
                                label: context.l10n.headingActivity,
                                child: PlayHistoryLocalTab(itemId: resolvedItemId, episodeId: resolvedEpisodeId),
                              ),
                              ExpressiveTabViewItem(
                                id: 'sessions',
                                label: context.l10n.fieldSessions,
                                child: _PlayHistorySessionsTab(itemId: resolvedItemId, episodeId: resolvedEpisodeId),
                              ),
                            ],
                          )
                        : PlayHistoryLocalTab(itemId: resolvedItemId, episodeId: resolvedEpisodeId),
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

class _PlayHistoryUnavailableView extends StatelessWidget {
  const _PlayHistoryUnavailableView();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.navPlayHistory)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.history_rounded, size: 40, color: colorScheme.onSurfaceVariant),
              const SizedBox(height: 12),
              Text(context.l10n.statusNothingToShowYet, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                context.l10n.hintOpenHistoryAfterPlayback,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayHistorySessionsTab extends ConsumerWidget {
  const _PlayHistorySessionsTab({required this.itemId, required this.episodeId});

  final String itemId;
  final String? episodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemProvider = libraryItemProvider(itemId);
    final itemAsync = ref.watch(itemProvider);

    final content = itemAsync.when(
      data: (item) => LibraryItemListeningSessionsTab(item: item, initialEpisodeId: episodeId),
      loading: () => const Center(child: YaabsaCircularProgressIndicator()),
      error: (_, _) => const _SessionLoadError(),
    );
    return DesktopPageShortcuts(
      onRefresh: () async {
        ref.invalidate(itemProvider);
        await ref.read(itemProvider.future);
      },
      child: content,
    );
  }
}

class _SessionLoadError extends StatelessWidget {
  const _SessionLoadError();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, size: 36, color: colorScheme.onSurfaceVariant),
            const SizedBox(height: 12),
            Text(context.l10n.errorRetryCheckConnection, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}
