import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/components/app/item/library_item_view_components.dart';
import 'package:yaabsa/components/common/loading_snackbar.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/models/internal_download.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/item/podcast/podcast_episode_utils.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class PodcastEpisodeDetailsPage extends StatelessWidget {
  const PodcastEpisodeDetailsPage({
    super.key,
    required this.item,
    required this.episode,
    required this.canDownload,
    required this.onPlayEpisode,
  });

  final LibraryItem item;
  final Episode episode;
  final bool canDownload;
  final VoidCallback onPlayEpisode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      primary: false,
      appBar: AppBar(primary: false, title: Text(context.l10n.headingEpisode)),
      body: SafeArea(
        top: false,
        child: PodcastEpisodeDetailsContent(
          item: item,
          episode: episode,
          canDownload: canDownload,
          onPlayEpisode: onPlayEpisode,
        ),
      ),
    );
  }
}

class PodcastEpisodeDetailsContent extends ConsumerStatefulWidget {
  const PodcastEpisodeDetailsContent({
    super.key,
    required this.item,
    required this.episode,
    required this.canDownload,
    required this.onPlayEpisode,
    this.showCloseButton = false,
  });

  final LibraryItem item;
  final Episode episode;
  final bool canDownload;
  final VoidCallback onPlayEpisode;
  final bool showCloseButton;

  @override
  ConsumerState<PodcastEpisodeDetailsContent> createState() => _PodcastEpisodeDetailsContentState();
}

class _PodcastEpisodeDetailsContentState extends ConsumerState<PodcastEpisodeDetailsContent> {
  bool _showFullSummary = false;

  @override
  void didUpdateWidget(covariant PodcastEpisodeDetailsContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.episode.id != widget.episode.id) {
      _showFullSummary = false;
    }
  }

  InternalDownload? _episodeDownloadFor(List<InternalDownload> downloads) {
    for (final download in downloads) {
      if (download.episode?.id == widget.episode.id) {
        return download;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final episode = widget.episode;
    final progress = ref.watch(mediaProgressByKeyProvider(mediaProgressKey(item.id, episode.id)));

    final progressStatus = podcastEpisodeCompleted(progress)
        ? context.l10n.statusComplete
        : podcastEpisodeInProgress(progress)
        ? context.l10n.statusInProgress
        : context.l10n.statusIncomplete;

    final progressValue = (progress?.progress ?? 0).clamp(0.0, 1.0).toDouble();
    final publishedLabel = podcastFormatEpisodeDate(episode, localeName: Localizations.localeOf(context).toString());
    final episodeDurationSeconds = episode.audioFile?.duration;
    final durationLabel = episodeDurationSeconds == null
        ? null
        : formatDurationShort(Duration(seconds: episodeDurationSeconds.round()));
    final fullDescription = podcastEpisodeDescriptionFullText(episode);

    final currentUser = ref.watch(currentUserProvider).value;
    final appDatabase = ref.watch(appDatabaseProvider);
    final storedDownloadsStream = currentUser == null
        ? Stream<List<InternalDownload>>.value(const <InternalDownload>[])
        : appDatabase.watchStoredDownloadsByUserForItem(currentUser.id, item.id, completedOnly: true);
    final currentUserId = currentUser?.id;

    return StreamBuilder<List<InternalDownload>>(
      stream: storedDownloadsStream,
      initialData: const <InternalDownload>[],
      builder: (context, storedSnapshot) {
        final downloads = storedSnapshot.data ?? const <InternalDownload>[];
        final episodeDownload = _episodeDownloadFor(downloads);
        final isDownloaded = episodeDownload?.isComplete ?? false;

        return StreamBuilder<PlayerQueueSnapshot>(
          stream: audioHandler.queueSnapshotStream,
          initialData: audioHandler.queueSnapshot,
          builder: (context, queueSnapshotBuilder) {
            final queueSnapshot = queueSnapshotBuilder.data ?? const PlayerQueueSnapshot();
            final isQueued = queueSnapshot.entries.any(
              (entry) => entry.item.itemId == item.id && entry.item.episodeId == episode.id,
            );

            return StreamBuilder<PlayerState>(
              stream: audioHandler.playerControlStateStream,
              initialData: audioHandler.playerControlState,
              builder: (context, playerStateBuilder) {
                final playerState = playerStateBuilder.data;
                final isCurrentEpisode =
                    audioHandler.currentMediaItem?.itemId == item.id &&
                    audioHandler.currentMediaItem?.episodeId == episode.id;
                final isPlayingCurrentEpisode = isCurrentEpisode && (playerState?.playing ?? false);

                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              podcastEpisodeTitle(episode) ?? context.l10n.untitledEpisode,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          if (widget.showCloseButton) ...[
                            const SizedBox(width: 8),
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.close_rounded),
                              tooltip: context.l10n.actionClose,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ],
                      ),
                      if (podcastEpisodeSubtitle(episode) != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Semantics(
                            button: true,
                            expanded: _showFullSummary,
                            child: InkWell(
                              onTap: () {
                                setState(() => _showFullSummary = !_showFullSummary);
                              },
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 2),
                                child: Text(
                                  podcastEpisodeSubtitle(episode)!,
                                  maxLines: _showFullSummary ? null : 3,
                                  overflow: _showFullSummary ? TextOverflow.visible : TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                                ),
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          if (publishedLabel != null) Text(publishedLabel),
                          if (durationLabel != null) Text(durationLabel),
                          Text(progressStatus),
                        ],
                      ),
                      if (progressValue > 0) ...[
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: YaabsaLinearProgressIndicator(value: progressValue, minHeight: 4),
                        ),
                      ],
                      const SizedBox(height: 12),
                      buildItemActionButtons(
                        hasAudio: true,
                        hasBook: false,
                        canDownload: widget.canDownload,
                        downloadItemId: item.id,
                        downloadEpisodeId: episode.id,
                        isDownloaded: isDownloaded,
                        isQueued: isQueued,
                        isCurrentItem: isCurrentEpisode,
                        isPlayingCurrentItem: isPlayingCurrentEpisode,
                        isLoadingCurrentItem: false,
                        queueEnabled: !isCurrentEpisode,
                        onPlay: () {
                          if (isCurrentEpisode) {
                            audioHandler.play();
                            return;
                          }
                          widget.onPlayEpisode();
                        },
                        onPause: audioHandler.pause,
                        onQueueToggle: () {
                          if (isQueued) {
                            audioHandler.removeFromQueueByItemId(item.id, episodeId: episode.id);
                            return;
                          }
                          audioHandler.addPodcastEpisodeToQueue(item, episode);
                        },
                        onRead: () {},
                        onDownload: () async {
                          try {
                            await downloadHandler.downloadFile(item.id, episodeId: episode.id);
                            if (!context.mounted) {
                              return;
                            }
                            ScaffoldMessenger.of(context)
                                .showSnackBar(SnackBar(content: Text(context.l10n.statusDownloadQueued)));
                          } catch (_) {
                            if (!context.mounted) {
                              return;
                            }
                            ScaffoldMessenger.of(context)
                                .showSnackBar(SnackBar(content: Text(context.l10n.errorDownloadStartFailed)));
                          }
                        },
                        onDeleteDownload: () async {
                          if (currentUserId == null || episodeDownload == null) {
                            return;
                          }
                          try {
                            final result = await runWithLoadingSnackBar(
                              context: context,
                              message: context.l10n.statusDeletingDownloadedFiles,
                              action: () =>
                                  downloadHandler.deleteDownloadedItem(episodeDownload, userId: currentUserId),
                            );
                            if (!context.mounted) {
                              return;
                            }
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  context.l10n.downloadFilesDeleteSummary(result.deletedFiles, result.failedFiles),
                                ),
                              ),
                            );
                          } catch (_) {
                            if (!context.mounted) {
                              return;
                            }
                            ScaffoldMessenger.of(context)
                                .showSnackBar(SnackBar(content: Text(context.l10n.errorDeleteDownload)));
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      Text(context.l10n.fieldDescription, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        fullDescription.isEmpty ? context.l10n.statusNoDescriptionAvailable : fullDescription,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
