import 'package:backend_core/backend_core.dart' show MediaBackend;
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';

import 'dart:async';

import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/library_item_api_cover_widget.dart';
import 'package:yaabsa/components/common/library_item_overlay_play_button.dart';
import 'package:yaabsa/components/common/loading_view.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/library/latest_episodes_provider.dart';
import 'package:yaabsa/screens/item/podcast/podcast_episode_utils.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class LatestEpisodesView extends HookConsumerWidget {
  const LatestEpisodesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }
    if (selectedLibrary.legacyMediaType != 'podcast') {
      return Center(child: Text(context.l10n.errorPodcastLibraryRequired));
    }

    final api = ref.watch(absApiProvider);
    if (api == null) {
      final backend = ref.watch(activeBackendProvider);
      final capabilities = ref.watch(effectiveCapabilitiesProvider);
      if (backend != null && capabilities.backend.browse.supportsLatestEpisodes && backend.podcasts != null) {
        return _BackendLatestEpisodesView(libraryId: selectedLibrary.id, backend: backend);
      }

      return ConnectionIssueView.offline(
        onRetry: () => ref.read(latestEpisodesProvider(selectedLibrary.id).notifier).refresh(),
      );
    }

    final provider = latestEpisodesProvider(selectedLibrary.id);
    final latestEpisodes = ref.watch(provider);
    final scrollController = useScrollController();
    final pendingEpisodeIds = useState(<String>{});
    final playbackState = useStream(audioHandler.playbackState);

    useEffect(() {
      void loadMoreWhenNeeded() {
        if (!scrollController.hasClients || scrollController.position.extentAfter > 480) {
          return;
        }
        unawaited(ref.read(provider.notifier).loadNextPage());
      }

      scrollController.addListener(loadMoreWhenNeeded);
      return () => scrollController.removeListener(loadMoreWhenNeeded);
    }, [scrollController, provider]);

    Future<void> playEpisode(Episode episode) async {
      final current = audioHandler.currentMediaItem;
      final isCurrent = current?.itemId == episode.libraryItemId && current?.episodeId == episode.id;
      if (isCurrent) {
        if (playbackState.data?.playing ?? false) {
          await audioHandler.pause();
        } else {
          await audioHandler.play();
        }
        return;
      }

      pendingEpisodeIds.value = {...pendingEpisodeIds.value, episode.id};
      try {
        final item = await ref.read(libraryItemProvider(episode.libraryItemId, episodeId: episode.id).future);
        final itemEpisodes = item.media?.podcastMedia?.episodes;
        Episode resolvedEpisode = episode;
        if (itemEpisodes != null) {
          for (final candidate in itemEpisodes) {
            if (candidate.id == episode.id) {
              resolvedEpisode = candidate;
              break;
            }
          }
        }
        audioHandler.playPodcastEpisode(item, resolvedEpisode);
      } catch (error) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorMediaCannotPlay)));
        }
      } finally {
        pendingEpisodeIds.value = {...pendingEpisodeIds.value}..remove(episode.id);
      }
    }

    return latestEpisodes.when(
      skipLoadingOnRefresh: false,
      data: (state) {
        if (state.episodes.isEmpty) {
          return ScreenRefreshIndicator(
            onRefresh: () => ref.read(provider.notifier).refresh(),
            child: ListView(
              controller: scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 160),
                const Icon(Icons.podcasts_rounded, size: 48),
                const SizedBox(height: 16),
                Center(child: Text(context.l10n.statusNoRecentEpisodes)),
              ],
            ),
          );
        }

        return ScreenRefreshIndicator(
          onRefresh: () => ref.read(provider.notifier).refresh(),
          child: ListView.builder(
            controller: scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            addAutomaticKeepAlives: false,
            padding: EdgeInsets.fromLTRB(
              context.isMobile ? 12 : 24,
              20,
              context.isMobile ? 12 : 24,
              32 + MediaQuery.paddingOf(context).bottom,
            ),
            itemCount: state.episodes.length + 2,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 960),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(context.l10n.shelfLatestEpisodes, style: Theme.of(context).textTheme.headlineSmall),
                      ),
                    ),
                  ),
                );
              }

              if (index == state.episodes.length + 1) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: state.isLoadingNextPage
                      ? const Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(child: YaabsaCircularProgressIndicator()),
                        )
                      : const SizedBox(height: 8),
                );
              }

              final episode = state.episodes[index - 1];
              final current = audioHandler.currentMediaItem;
              final isCurrent = current?.itemId == episode.libraryItemId && current?.episodeId == episode.id;

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _LatestEpisodeCard(
                      episode: episode,
                      cover: api.getLibraryItemApi().getLibraryItemCover(
                        episode.libraryItemId,
                        width: context.isMobile ? 72 : 88,
                        height: context.isMobile ? 72 : 88,
                      ),
                      isCurrent: isCurrent,
                      isPlaying: isCurrent && (playbackState.data?.playing ?? false),
                      isLoading: pendingEpisodeIds.value.contains(episode.id),
                      onOpen: () => context.push(
                        Uri(
                          path: '/item/${episode.libraryItemId}',
                          queryParameters: <String, String>{'episodeId': episode.id},
                        ).toString(),
                      ),
                      onPlay: () => playEpisode(episode),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
      loading: () => const LoadingView(showDownloadsShortcut: false),
      error: (error, stackTrace) => ConnectionIssueView.requestFailed(
        error: error,
        title: context.l10n.errorLoadingNamedContent(context.l10n.shelfLatestEpisodes),
        onRetry: () => ref.read(provider.notifier).refresh(),
        showDownloadsShortcut: false,
      ),
    );
  }
}

class _BackendLatestEpisodesView extends ConsumerStatefulWidget {
  const _BackendLatestEpisodesView({required this.libraryId, required this.backend});

  final String libraryId;
  final MediaBackend backend;

  @override
  ConsumerState<_BackendLatestEpisodesView> createState() => _BackendLatestEpisodesViewState();
}

class _BackendLatestEpisodesViewState extends ConsumerState<_BackendLatestEpisodesView> {
  List<Episode> _episodes = const <Episode>[];
  Object? _error;
  bool _isLoading = true;
  final Set<String> _pendingEpisodeIds = <String>{};

  @override
  void initState() {
    super.initState();
    unawaited(_loadEpisodes());
  }

  @override
  void didUpdateWidget(covariant _BackendLatestEpisodesView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.libraryId != widget.libraryId || !identical(oldWidget.backend, widget.backend)) {
      unawaited(_loadEpisodes());
    }
  }

  Future<void> _loadEpisodes() async {
    final podcastsService = widget.backend.podcasts;
    if (podcastsService == null) {
      if (mounted) {
        setState(() {
          _episodes = const <Episode>[];
          _error = null;
          _isLoading = false;
        });
      }
      return;
    }

    if (mounted) {
      setState(() {
        _isLoading = _episodes.isEmpty;
        _error = null;
      });
    }

    try {
      final fetched = await podcastsService.fetchLatestEpisodes(widget.libraryId);
      if (!mounted) {
        return;
      }

      setState(() {
        _episodes = fetched.map((episode) => episode.toLegacyEpisode()).toList(growable: false);
        _error = null;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = error;
        _isLoading = false;
      });
    }
  }

  Future<void> _playEpisode(Episode episode, bool isPlaying) async {
    final current = audioHandler.currentMediaItem;
    final isCurrent = current?.itemId == episode.libraryItemId && current?.episodeId == episode.id;
    if (isCurrent) {
      if (isPlaying) {
        await audioHandler.pause();
      } else {
        await audioHandler.play();
      }
      return;
    }

    setState(() {
      _pendingEpisodeIds.add(episode.id);
    });

    try {
      final item = await ref.read(libraryItemProvider(episode.libraryItemId, episodeId: episode.id).future);
      final itemEpisodes = item.media?.podcastMedia?.episodes;
      var resolvedEpisode = episode;
      if (itemEpisodes != null) {
        for (final candidate in itemEpisodes) {
          if (candidate.id == episode.id) {
            resolvedEpisode = candidate;
            break;
          }
        }
      }

      audioHandler.playPodcastEpisode(item, resolvedEpisode);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorMediaCannotPlay)));
      }
    } finally {
      if (mounted) {
        setState(() {
          _pendingEpisodeIds.remove(episode.id);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const LoadingView(showDownloadsShortcut: false);
    }

    if (_error != null && _episodes.isEmpty) {
      return ConnectionIssueView.requestFailed(
        error: _error!,
        title: context.l10n.errorLoadingNamedContent(context.l10n.shelfLatestEpisodes),
        onRetry: _loadEpisodes,
        showDownloadsShortcut: false,
      );
    }

    if (_episodes.isEmpty) {
      return ScreenRefreshIndicator(
        onRefresh: _loadEpisodes,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            const SizedBox(height: 160),
            const Icon(Icons.podcasts_rounded, size: 48),
            const SizedBox(height: 16),
            Center(child: Text(context.l10n.statusNoRecentEpisodes)),
          ],
        ),
      );
    }

    final coverSize = context.isMobile ? 72 : 88;
    return StreamBuilder(
      stream: audioHandler.playbackState,
      builder: (context, snapshot) {
        final playing = snapshot.data?.playing ?? false;
        return ScreenRefreshIndicator(
          onRefresh: _loadEpisodes,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            addAutomaticKeepAlives: false,
            padding: EdgeInsets.fromLTRB(
              context.isMobile ? 12 : 24,
              20,
              context.isMobile ? 12 : 24,
              32 + MediaQuery.paddingOf(context).bottom,
            ),
            itemCount: _episodes.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 960),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(context.l10n.shelfLatestEpisodes, style: Theme.of(context).textTheme.headlineSmall),
                      ),
                    ),
                  ),
                );
              }

              final episode = _episodes[index - 1];
              final current = audioHandler.currentMediaItem;
              final isCurrent = current?.itemId == episode.libraryItemId && current?.episodeId == episode.id;
              final coverAsset = widget.backend.resolveItemCover(
                episode.libraryItemId,
                width: coverSize,
                height: coverSize,
              );

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _LatestEpisodeCard(
                      episode: episode,
                      cover: BackendCoverImage(
                        cover: coverAsset,
                        width: coverSize.toDouble(),
                        height: coverSize.toDouble(),
                        requestWidth: coverSize,
                        requestHeight: coverSize,
                        borderRadius: 12,
                      ),
                      isCurrent: isCurrent,
                      isPlaying: isCurrent && playing,
                      isLoading: _pendingEpisodeIds.contains(episode.id),
                      onOpen: () => context.push(
                        Uri(
                          path: '/item/${episode.libraryItemId}',
                          queryParameters: <String, String>{'episodeId': episode.id},
                        ).toString(),
                      ),
                      onPlay: () {
                        unawaited(_playEpisode(episode, playing));
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _LatestEpisodeCard extends ConsumerWidget {
  const _LatestEpisodeCard({
    required this.episode,
    required this.cover,
    required this.isCurrent,
    required this.isPlaying,
    required this.isLoading,
    required this.onOpen,
    required this.onPlay,
  });

  final Episode episode;
  final Widget cover;
  final bool isCurrent;
  final bool isPlaying;
  final bool isLoading;
  final VoidCallback onOpen;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(mediaProgressByKeyProvider(mediaProgressKey(episode.libraryItemId, episode.id)));
    final colorScheme = Theme.of(context).colorScheme;
    final podcastTitle = episode.podcast?.metadata.title?.trim();
    final podcastAuthor = episode.podcast?.metadata.author?.trim();
    final publishedLabel = podcastFormatEpisodeDate(episode, localeName: Localizations.localeOf(context).toString());
    final durationSeconds = episode.audioFile?.duration ?? episode.audioTrack?.duration ?? episode.duration;
    final durationLabel = durationSeconds == null
        ? null
        : formatDurationShort(Duration(seconds: durationSeconds.round()));
    final description = podcastEpisodeDescriptionPreview(episode);
    final progressValue = (progress?.progress ?? 0).clamp(0.0, 1.0).toDouble();
    final isFinished = progress?.isFinished ?? progressValue >= 0.999;
    final coverSize = context.isMobile ? 72.0 : 88.0;

    return Material(
      color: isCurrent ? colorScheme.primaryContainer.withValues(alpha: 0.24) : colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(width: coverSize, height: coverSize, child: cover),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      podcastEpisodeTitle(episode) ?? context.l10n.untitledEpisode,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (podcastTitle != null && podcastTitle.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        podcastAuthor == null || podcastAuthor.isEmpty
                            ? podcastTitle
                            : '$podcastTitle · $podcastAuthor',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.primary),
                      ),
                    ],
                    if (description != null && !context.isMobile) ...[
                      const SizedBox(height: 5),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    ],
                    const SizedBox(height: 7),
                    Wrap(
                      spacing: 10,
                      children: [
                        if (publishedLabel != null) Text(publishedLabel),
                        if (durationLabel != null) Text(durationLabel),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 48,
                height: 48,
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isFinished ? colorScheme.primary : colorScheme.surfaceContainerHighest,
                      border: Border.all(color: isCurrent ? colorScheme.primary : colorScheme.outlineVariant),
                    ),
                    child: Center(
                      child: LibraryItemOverlayPlayButton(
                        libraryItemId: episode.libraryItemId,
                        shelfEpisode: episode,
                        showProgressRing: progressValue > 0,
                        progressValue: progressValue,
                        isFinished: isFinished,
                        isCurrentItem: isCurrent,
                        isPlayingCurrentItem: isPlaying,
                        isEbook: false,
                        isLoading: isLoading,
                        onPlay: onPlay,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
