import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show mapEquals;

import 'package:background_downloader/background_downloader.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_data.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/me/media_progress.dart';
import 'package:backend_abs/api/podcast/podcast_feed.dart';
import 'package:yaabsa/components/common/library_item_api_cover_widget.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/app/item/editor/open_library_item_editor_dialog.dart';
import 'package:yaabsa/components/app/item/item_more_actions_button.dart';
import 'package:yaabsa/components/app/item/item_progress_actions.dart';
import 'package:yaabsa/components/app/item/pinned_shelf_snackbar.dart';
import 'package:yaabsa/components/app/library/library_multi_select_actions.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/loading_snackbar.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/models/internal_download.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/library/pinned_shelf_provider.dart';
import 'package:yaabsa/screens/item/podcast/podcast_find_episodes_dialog.dart';
import 'package:yaabsa/screens/item/podcast/podcast_episode_details.dart';
import 'package:yaabsa/screens/item/podcast/podcast_episode_sliver_list.dart';
import 'package:yaabsa/screens/item/podcast/podcast_episode_tile.dart';
import 'package:yaabsa/screens/item/podcast/podcast_episode_utils.dart';
import 'package:yaabsa/screens/item/podcast/podcast_episodes_header_card.dart';
import 'package:yaabsa/screens/item/podcast/podcast_header_card.dart';
import 'package:yaabsa/screens/player/play_history_view.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/home_navigation_preferences.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';
import 'package:yaabsa/util/random_playback.dart';
import 'package:yaabsa/util/server_management_preferences.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryItemPodcastView extends ConsumerStatefulWidget {
  const LibraryItemPodcastView({super.key, required this.item, required this.canDownload, this.initialEpisodeId});

  final LibraryItem item;
  final bool canDownload;
  final String? initialEpisodeId;

  @override
  ConsumerState<LibraryItemPodcastView> createState() => _LibraryItemPodcastViewState();
}

class _LibraryItemPodcastViewState extends ConsumerState<LibraryItemPodcastView> {
  PodcastEpisodeProgressFilter _progressFilter = PodcastEpisodeProgressFilter.all;
  PodcastEpisodeSortMode _sortMode = PodcastEpisodeSortMode.newestFirst;
  bool _showFullDescription = false;
  bool _isFetchingPodcastFeed = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _selectionMode = false;
  final Set<String> _selectedEpisodeIds = <String>{};
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _targetEpisodeKey = GlobalKey();
  Timer? _targetRevealRetryTimer;
  Timer? _highlightTimer;
  String? _pendingEpisodeId;
  String? _highlightedEpisodeId;
  bool _targetRevealScheduled = false;
  bool _attemptedTargetPreScroll = false;
  int _targetRevealRetryCount = 0;
  late Stream<List<TaskRecord>> _activeTasksStream;
  Stream<List<InternalDownload>>? _storedDownloadsStream;
  String? _storedDownloadsUserId;

  @override
  void initState() {
    super.initState();

    _pendingEpisodeId = _normalizedEpisodeId(widget.initialEpisodeId);

    _activeTasksStream = downloadHandler
        .taskQueueStreamForItemAndEpisodes(widget.item.id)
        .distinct(_samePodcastTaskState);

    final currentUserId = ref.read(currentUserProvider).value?.id;
    final settingsManager = ref.read(settingsManagerProvider.notifier);
    final savedFilterValue = settingsManager.getUserSetting<String>(
      currentUserId,
      SettingKeys.podcastEpisodeProgressFilter,
      defaultValue: PodcastEpisodeProgressFilter.all.name,
    );
    _progressFilter = _pendingEpisodeId == null
        ? _progressFilterFromSettingValue(savedFilterValue)
        : PodcastEpisodeProgressFilter.all;
    final savedSortModeValue = settingsManager.getUserSetting<String>(
      currentUserId,
      SettingKeys.podcastEpisodeSortMode,
      defaultValue: PodcastEpisodeSortMode.newestFirst.name,
    );
    _sortMode = _sortModeFromSettingValue(savedSortModeValue);
  }

  @override
  void didUpdateWidget(covariant LibraryItemPodcastView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id) {
      _activeTasksStream = downloadHandler
          .taskQueueStreamForItemAndEpisodes(widget.item.id)
          .distinct(_samePodcastTaskState);
      _storedDownloadsStream = null;
    }

    if (oldWidget.item.id != widget.item.id || oldWidget.initialEpisodeId != widget.initialEpisodeId) {
      _targetRevealRetryTimer?.cancel();
      _highlightTimer?.cancel();
      _pendingEpisodeId = _normalizedEpisodeId(widget.initialEpisodeId);
      _highlightedEpisodeId = null;
      _targetRevealScheduled = false;
      _attemptedTargetPreScroll = false;
      _targetRevealRetryCount = 0;
      if (_pendingEpisodeId != null) {
        _searchController.clear();
        _searchQuery = '';
        _progressFilter = PodcastEpisodeProgressFilter.all;
      }
    }
  }

  @override
  void dispose() {
    _targetRevealRetryTimer?.cancel();
    _highlightTimer?.cancel();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  String? _normalizedEpisodeId(String? value) {
    final normalized = value?.trim();
    return normalized == null || normalized.isEmpty ? null : normalized;
  }

  void _scheduleTargetEpisodeReveal({required int targetEpisodeIndex, required int episodeCount}) {
    if (_pendingEpisodeId == null || _targetRevealScheduled) {
      return;
    }

    _targetRevealScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _targetRevealScheduled = false;
      _revealTargetEpisode(targetEpisodeIndex: targetEpisodeIndex, episodeCount: episodeCount);
    });
  }

  void _revealTargetEpisode({required int targetEpisodeIndex, required int episodeCount}) {
    if (!mounted) {
      return;
    }

    final episodeId = _pendingEpisodeId;
    if (episodeId == null) {
      return;
    }

    final targetContext = _targetEpisodeKey.currentContext;
    if (targetContext != null) {
      _pendingEpisodeId = null;
      _targetRevealRetryCount = 0;
      setState(() => _highlightedEpisodeId = episodeId);
      unawaited(
        Scrollable.ensureVisible(
          targetContext,
          alignment: 0.5,
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
        ).whenComplete(() {
          if (!mounted) {
            return;
          }
          _highlightTimer?.cancel();
          _highlightTimer = Timer(const Duration(milliseconds: 1100), () {
            if (mounted && _highlightedEpisodeId == episodeId) {
              setState(() => _highlightedEpisodeId = null);
            }
          });
        }),
      );
      return;
    }

    if (!_attemptedTargetPreScroll && _scrollController.hasClients && episodeCount > 1) {
      final ratio = targetEpisodeIndex / (episodeCount - 1);
      final maxExtent = _scrollController.position.maxScrollExtent;
      _attemptedTargetPreScroll = true;
      unawaited(
        _scrollController.animateTo(
          (ratio * maxExtent).clamp(0.0, maxExtent),
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
        ),
      );
    }

    if (_targetRevealRetryCount >= 12) {
      _pendingEpisodeId = null;
      _targetRevealRetryCount = 0;
      return;
    }

    _targetRevealRetryCount += 1;
    _targetRevealRetryTimer?.cancel();
    _targetRevealRetryTimer = Timer(const Duration(milliseconds: 50), () {
      _revealTargetEpisode(targetEpisodeIndex: targetEpisodeIndex, episodeCount: episodeCount);
    });
  }

  @override
  Widget build(BuildContext context) {
    final api = ref.watch(absApiProvider);
    if (api == null) {
      return ConnectionIssueView.offline();
    }

    final podcastMedia = widget.item.media?.podcastMedia;
    if (podcastMedia == null) {
      return Center(child: Text(context.l10n.statusPodcastMetadataUnavailable));
    }

    final allEpisodes = podcastMedia.episodes ?? const <Episode>[];
    final itemProgress = ref.watch(mediaProgressForLibraryItemProvider(widget.item.id));
    final progressMap = <String, MediaProgress>{
      for (final progress in itemProgress) mediaProgressKey(progress.libraryItemId, progress.episodeId): progress,
    };
    final visibleEpisodes = _buildVisibleEpisodes(allEpisodes, progressMap);
    final targetEpisodeIndex = _pendingEpisodeId == null
        ? -1
        : visibleEpisodes.indexWhere((episode) => episode.id == _pendingEpisodeId);
    if (targetEpisodeIndex >= 0) {
      _scheduleTargetEpisodeReveal(targetEpisodeIndex: targetEpisodeIndex, episodeCount: visibleEpisodes.length);
    }
    final firstPlayableEpisode = visibleEpisodes.where((episode) => episode.audioFile != null).firstOrNull;

    final horizontalPadding = context.isMobile
        ? 8.0
        : context.isTablet
        ? 16.0
        : 24.0;
    final maxWidth = context.isDesktop
        ? 1120.0
        : context.isTablet
        ? 940.0
        : double.infinity;

    final totalDurationSeconds = widget.item.media?.duration() ?? 0;
    final totalDuration = totalDurationSeconds <= 0 ? null : Duration(seconds: totalDurationSeconds.round());

    final currentUser = ref.watch(currentUserProvider).value;
    final libraryId = widget.item.libraryId;
    final isPodcastPinned =
        currentUser != null &&
        libraryId != null &&
        ref.watch(pinnedShelfContainsProvider(libraryId: libraryId, itemId: widget.item.id));
    ref.watch(userSettingsWatcherProvider);
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    final managementPreferences = readServerManagementPreferences(ref, currentUser?.id);
    final canEditItems = capabilities.canEditMetadata && managementPreferences.editItemsEnabled;
    final showShuffleButton =
        currentUser != null &&
        ref
            .read(settingsManagerProvider.notifier)
            .getUserSetting<bool>(currentUser.id, SettingKeys.showShuffleButton, defaultValue: false);
    final LibraryFilterData? filterData = widget.item.libraryId == null
        ? null
        : ref.watch(libraryFilterDataProvider(widget.item.libraryId!)).value;
    final appDatabase = ref.watch(appDatabaseProvider);
    final storedDownloadsStream = _storedDownloadsFor(currentUser?.id, appDatabase);

    Future<void> handlePodcastMoreAction(ItemMoreAction action) async {
      switch (action) {
        case ItemMoreAction.togglePin:
          if (libraryId == null) {
            return;
          }
          try {
            final undo = await ref
                .read(pinnedShelfControllerProvider.notifier)
                .toggle(libraryId: libraryId, mediaType: HomeLibraryMediaType.podcast, itemId: widget.item.id);
            if (!context.mounted) {
              return;
            }
            showPinnedShelfSnackBar(context: context, undo: undo);
          } catch (error) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorUpdatePinned)));
            }
          }
          return;
        case ItemMoreAction.playHistory:
          if (context.mounted) {
            context.push(PlayHistoryView.location(itemId: widget.item.id, itemTitle: widget.item.title));
          }
          return;
        case ItemMoreAction.editItem:
        case ItemMoreAction.quickMatch:
        case ItemMoreAction.manualMatch:
        case ItemMoreAction.alignReadAloud:
        case ItemMoreAction.matchWorkCompanion:
        case ItemMoreAction.sendToEreader:
        case ItemMoreAction.markAsFinished:
        case ItemMoreAction.markAsUnfinished:
        case ItemMoreAction.setProgress:
        case ItemMoreAction.addToPlaylist:
        case ItemMoreAction.addToCollection:
        case ItemMoreAction.deleteItem:
        case ItemMoreAction.toggleFavourite:
        case ItemMoreAction.select:
          return;
      }
    }

    return StreamBuilder<List<TaskRecord>>(
      stream: _activeTasksStream,
      initialData: const <TaskRecord>[],
      builder: (context, taskSnapshot) {
        final activeTasks = taskSnapshot.data ?? const <TaskRecord>[];
        final activePodcastTasks = activeTasks;
        final downloadingEpisodeIds = <String>{};
        final unknownTasks = <TaskRecord>[];
        for (final task in activeTasks) {
          try {
            final metadata = jsonDecode(task.task.metaData) as Map<String, dynamic>;
            final episodeId = metadata['episodeId'];
            if (metadata['itemId'] == widget.item.id && episodeId is String) {
              downloadingEpisodeIds.add(episodeId);
            } else {
              unknownTasks.add(task);
            }
          } catch (_) {
            unknownTasks.add(task);
          }
        }
        if (unknownTasks.isNotEmpty) {
          for (final episode in visibleEpisodes) {
            if (unknownTasks.any(
              (task) => downloadHandler.taskBelongsToItem(task, widget.item.id, episodeId: episode.id),
            )) {
              downloadingEpisodeIds.add(episode.id);
            }
          }
        }

        return StreamBuilder<List<InternalDownload>>(
          stream: storedDownloadsStream,
          initialData: const <InternalDownload>[],
          builder: (context, storedSnapshot) {
            final storedDownloads = storedSnapshot.data ?? const <InternalDownload>[];
            final downloadsByEpisodeId = <String, InternalDownload>{
              for (final download in storedDownloads)
                if (download.episode case final episode?) episode.id: download,
            };
            final notStartedEpisodes = <Episode>[];
            final unfinishedEpisodes = <Episode>[];

            for (final episode in visibleEpisodes) {
              final isDownloaded = downloadsByEpisodeId[episode.id]?.isComplete ?? false;
              if (isDownloaded || downloadingEpisodeIds.contains(episode.id)) {
                continue;
              }

              final progress = progressMap[mediaProgressKey(widget.item.id, episode.id)];
              final isFinished = progress != null && progress.isFinished;
              if (isFinished) {
                continue;
              }

              unfinishedEpisodes.add(episode);
              final isNotStarted = progress == null || progress.progress == 0;
              if (isNotStarted) {
                notStartedEpisodes.add(episode);
              }
            }

            return StreamBuilder<PlayerQueueSnapshot>(
              stream: audioHandler.queueSnapshotStream,
              initialData: audioHandler.queueSnapshot,
              builder: (context, queueSnapshotBuilder) {
                final queueSnapshot = queueSnapshotBuilder.data ?? const PlayerQueueSnapshot();
                final queuedEpisodeIds = queueSnapshot.entries
                    .where((entry) => entry.item.itemId == widget.item.id)
                    .map((entry) => entry.item.episodeId)
                    .whereType<String>()
                    .toSet();

                return StreamBuilder<PlayerState>(
                  stream: audioHandler.playerControlStateStream,
                  initialData: audioHandler.playerControlState,
                  builder: (context, playerStateBuilder) {
                    final playerState = playerStateBuilder.data;
                    final latestEpisodeId = firstPlayableEpisode?.id;
                    final isCurrentLatestEpisode =
                        latestEpisodeId != null &&
                        audioHandler.currentMediaItem?.itemId == widget.item.id &&
                        audioHandler.currentMediaItem?.episodeId == latestEpisodeId;
                    final isPlayingCurrentLatestEpisode = isCurrentLatestEpisode && (playerState?.playing ?? false);

                    return StreamBuilder<bool>(
                      stream: audioHandler.queueTransitionLoadingStream,
                      initialData: audioHandler.queueTransitionLoading,
                      builder: (context, queueTransitionSnapshot) {
                        final isQueueTransitionLoading =
                            queueTransitionSnapshot.data ?? audioHandler.queueTransitionLoading;
                        final isLoadingCurrentLatestEpisode =
                            latestEpisodeId != null &&
                            isQueueTransitionLoading &&
                            audioHandler.isQueueTransitionForItem(widget.item.id, episodeId: latestEpisodeId);

                        return CustomScrollView(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          slivers: [
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 10),
                                child: Center(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(maxWidth: maxWidth),
                                    child: PodcastHeaderCard(
                                      item: widget.item,
                                      cover: api.getLibraryItemApi().getLibraryItemCover(
                                        widget.item.id,
                                        item: widget.item,
                                      ),
                                      totalEpisodes: allEpisodes.length,
                                      visibleEpisodes: visibleEpisodes.length,
                                      duration: totalDuration,
                                      showFullDescription: _showFullDescription,
                                      isCurrentPlayableEpisode: isCurrentLatestEpisode,
                                      isPlayingCurrentPlayableEpisode: isPlayingCurrentLatestEpisode,
                                      isLoadingCurrentPlayableEpisode: isLoadingCurrentLatestEpisode,
                                      isFindingEpisodes: _isFetchingPodcastFeed,
                                      isPinned: isPodcastPinned,
                                      onMoreActionSelected: currentUser != null && libraryId != null
                                          ? handlePodcastMoreAction
                                          : null,
                                      onShuffle: showShuffleButton && hasRandomPlaybackTarget([widget.item])
                                          ? () => unawaited(playRandomLibraryItemOrEpisode([widget.item]))
                                          : null,
                                      onBack: () => context.pop(),
                                      onPlayLatest:
                                          firstPlayableEpisode == null ||
                                              (widget.item.hasIssue &&
                                                  !(downloadsByEpisodeId[firstPlayableEpisode.id]?.isComplete ?? false))
                                          ? null
                                          : () {
                                              final episodeToPlay = firstPlayableEpisode;

                                              if (isCurrentLatestEpisode) {
                                                audioHandler.play();
                                                return;
                                              }

                                              _playEpisode(episodeToPlay, visibleEpisodes);
                                            },
                                      onPauseLatest: isCurrentLatestEpisode
                                          ? () {
                                              audioHandler.pause();
                                            }
                                          : null,
                                      onFindEpisodes: canEditItems ? _findEpisodes : null,
                                      onEditPodcast: canEditItems
                                          ? () => openSingleLibraryItemEditorDialog(
                                              context: context,
                                              item: widget.item,
                                              filterData: filterData,
                                            )
                                          : null,
                                      onDownloadPress: widget.canDownload
                                          ? () => _showDownloadOptionsDialog(
                                              notStartedEpisodes: notStartedEpisodes,
                                              unfinishedEpisodes: unfinishedEpisodes,
                                              activePodcastTasks: activePodcastTasks,
                                            )
                                          : null,
                                      onToggleDescription: () {
                                        setState(() {
                                          _showFullDescription = !_showFullDescription;
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(
                                  horizontalPadding,
                                  0,
                                  horizontalPadding,
                                  visibleEpisodes.isEmpty ? 16 : 0,
                                ),
                                child: Center(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(maxWidth: maxWidth),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).colorScheme.surfaceContainerLow,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                          PodcastEpisodesHeaderCard(
                                            totalEpisodeCount: allEpisodes.length,
                                            visibleEpisodeCount: visibleEpisodes.length,
                                            searchQuery: _searchQuery,
                                            searchController: _searchController,
                                            progressFilter: _progressFilter,
                                            sortMode: _sortMode,
                                            onSearchChanged: (value) {
                                              setState(() {
                                                _searchQuery = value;
                                              });
                                            },
                                            onClearSearch: () {
                                              _searchController.clear();
                                              setState(() {
                                                _searchQuery = '';
                                              });
                                            },
                                            onFilterChanged: (filter) {
                                              setState(() {
                                                _progressFilter = filter;
                                              });

                                              final currentUserId = ref.read(currentUserProvider).value?.id;
                                              unawaited(
                                                ref
                                                    .read(settingsManagerProvider.notifier)
                                                    .setUserSetting<String>(
                                                      currentUserId,
                                                      SettingKeys.podcastEpisodeProgressFilter,
                                                      filter.name,
                                                    ),
                                              );
                                            },
                                            onSortChanged: (sortMode) {
                                              setState(() {
                                                _sortMode = sortMode;
                                              });

                                              final currentUserId = ref.read(currentUserProvider).value?.id;
                                              unawaited(
                                                ref
                                                    .read(settingsManagerProvider.notifier)
                                                    .setUserSetting<String>(
                                                      currentUserId,
                                                      SettingKeys.podcastEpisodeSortMode,
                                                      sortMode.name,
                                                    ),
                                              );
                                            },
                                            selectionMode: _selectionMode,
                                            selectedCount: _selectedEpisodeIds.length,
                                            onClearSelection: () {
                                              setState(() {
                                                _selectionMode = false;
                                                _selectedEpisodeIds.clear();
                                              });
                                            },
                                            onSelectAll: () {
                                              setState(() {
                                                _selectedEpisodeIds.addAll(visibleEpisodes.map((e) => e.id));
                                              });
                                            },
                                            onDownloadSelected: capabilities.canDownload
                                                ? () {
                                                    _downloadSelectedEpisodes(
                                                      visibleEpisodes,
                                                      storedDownloads,
                                                      activeTasks,
                                                    );
                                                  }
                                                : null,
                                            allSelectedFinished: visibleEpisodes
                                                .where((episode) => _selectedEpisodeIds.contains(episode.id))
                                                .every(
                                                  (episode) => isPodcastEpisodeFinished(
                                                    item: widget.item,
                                                    episode: episode,
                                                    progressByKey: progressMap,
                                                  ),
                                                ),
                                            onToggleSelectedFinished: _selectedEpisodeIds.isEmpty
                                                ? null
                                                : () {
                                                    final items = visibleEpisodes
                                                        .where((episode) => _selectedEpisodeIds.contains(episode.id))
                                                        .map((episode) => widget.item.copyWith(recentEpisode: episode))
                                                        .toList(growable: false);
                                                    final allFinished = areAllSupportedLibraryItemsFinished(
                                                      items,
                                                      progressMap,
                                                    );
                                                    unawaited(
                                                      (allFinished
                                                          ? markLibraryItemsAsUnfinished
                                                          : markLibraryItemsAsFinished)(
                                                        context: context,
                                                        ref: ref,
                                                        items: items,
                                                        onSuccess: () {
                                                          if (!mounted) return;
                                                          setState(() {
                                                            _selectionMode = false;
                                                            _selectedEpisodeIds.clear();
                                                          });
                                                        },
                                                      ),
                                                    );
                                                  },
                                            onAddSelectedToPlaylist: currentUser == null || libraryId == null
                                                ? null
                                                : () {
                                                    final selectedEpisodeIds = visibleEpisodes
                                                        .where((episode) => _selectedEpisodeIds.contains(episode.id))
                                                        .map((episode) => episode.id)
                                                        .toList(growable: false);
                                                    unawaited(
                                                      addSelectedPodcastEpisodesToPlaylist(
                                                        context: context,
                                                        ref: ref,
                                                        libraryId: libraryId,
                                                        currentUserId: currentUser.id,
                                                        podcastItemId: widget.item.id,
                                                        selectedEpisodeIds: selectedEpisodeIds,
                                                        onSuccess: () {
                                                          if (!mounted) {
                                                            return;
                                                          }
                                                          setState(() {
                                                            _selectionMode = false;
                                                            _selectedEpisodeIds.clear();
                                                          });
                                                        },
                                                      ),
                                                    );
                                                  },
                                          ),
                                          if (visibleEpisodes.isEmpty) ...[
                                            const Divider(height: 1),
                                            Padding(
                                              padding: const EdgeInsets.all(24),
                                              child: Center(child: Text(context.l10n.statusNoSearchMatches)),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (visibleEpisodes.isNotEmpty)
                              PodcastEpisodeSliverList(
                                itemCount: visibleEpisodes.length,
                                horizontalPadding: horizontalPadding,
                                maxWidth: maxWidth,
                                itemBuilder: (context, index) {
                                  final episode = visibleEpisodes[index];
                                  final episodeProgress = progressMap[mediaProgressKey(widget.item.id, episode.id)];
                                  final isEpisodeFinished = isPodcastEpisodeFinished(
                                    item: widget.item,
                                    episode: episode,
                                    progressByKey: progressMap,
                                  );
                                  final isQueued = queuedEpisodeIds.contains(episode.id);

                                  final isCurrentEpisode =
                                      audioHandler.currentMediaItem?.itemId == widget.item.id &&
                                      audioHandler.currentMediaItem?.episodeId == episode.id;
                                  final isPlayingCurrentEpisode = isCurrentEpisode && (playerState?.playing ?? false);
                                  final episodeDownload = downloadsByEpisodeId[episode.id];
                                  final isDownloaded = episodeDownload?.isComplete ?? false;
                                  final isDownloading = downloadingEpisodeIds.contains(episode.id);
                                  final isPinned =
                                      currentUser != null &&
                                      libraryId != null &&
                                      ref.watch(
                                        pinnedShelfContainsProvider(
                                          libraryId: libraryId,
                                          itemId: widget.item.id,
                                          episodeId: episode.id,
                                        ),
                                      );

                                  return PodcastEpisodeTile(
                                    key: episode.id == _pendingEpisodeId ? _targetEpisodeKey : null,
                                    episode: episode,
                                    progress: episodeProgress,
                                    canDownload: widget.canDownload,
                                    isDownloading: isDownloading,
                                    isDownloaded: isDownloaded,
                                    isQueued: isQueued,
                                    isCurrentEpisode: isCurrentEpisode,
                                    isPlayingCurrentEpisode: isPlayingCurrentEpisode,
                                    showPinAction: currentUser != null && libraryId != null,
                                    showAddToPlaylist: currentUser != null && libraryId != null,
                                    isPinned: isPinned,
                                    isHighlighted: episode.id == _highlightedEpisodeId,
                                    allowSelection: true,
                                    selectionMode: _selectionMode,
                                    isSelected: _selectedEpisodeIds.contains(episode.id),
                                    onSelectedChanged: (selected) {
                                      setState(() {
                                        if (selected == true) {
                                          _selectedEpisodeIds.add(episode.id);
                                          _selectionMode = true;
                                        } else {
                                          _selectedEpisodeIds.remove(episode.id);
                                          if (_selectedEpisodeIds.isEmpty) {
                                            _selectionMode = false;
                                          }
                                        }
                                      });
                                    },
                                    onOpenDetails: () => _openEpisodeDetails(episode, visibleEpisodes),
                                    onPlayPressed: episode.audioFile == null || (widget.item.hasIssue && !isDownloaded)
                                        ? null
                                        : () {
                                            if (isCurrentEpisode) {
                                              if (isPlayingCurrentEpisode) {
                                                audioHandler.pause();
                                              } else {
                                                audioHandler.play();
                                              }
                                              return;
                                            }

                                            _playEpisode(episode, visibleEpisodes);
                                          },
                                    onQueueToggle: () {
                                      if (isQueued) {
                                        audioHandler.removeFromQueueByItemId(widget.item.id, episodeId: episode.id);
                                        return;
                                      }

                                      audioHandler.addPodcastEpisodeToQueue(widget.item, episode);
                                    },
                                    onDownloadPressed: widget.canDownload && !isDownloaded
                                        ? () => _queueEpisodeDownload(episode)
                                        : null,
                                    onDeletePressed: isDownloaded && currentUser != null && episodeDownload != null
                                        ? () =>
                                              _deleteEpisodeDownload(download: episodeDownload, userId: currentUser.id)
                                        : null,
                                    showMarkAsFinished: !isEpisodeFinished,
                                    showMarkAsUnfinished: episodeProgress != null,
                                    onMoreActionSelected: (action) async {
                                      switch (action) {
                                        case ItemMoreAction.editItem:
                                        case ItemMoreAction.quickMatch:
                                        case ItemMoreAction.manualMatch:
                                        case ItemMoreAction.alignReadAloud:
                                        case ItemMoreAction.matchWorkCompanion:
                                        case ItemMoreAction.sendToEreader:
                                          return;
                                        case ItemMoreAction.markAsFinished:
                                          await markPodcastEpisodeAsFinished(
                                            context: context,
                                            ref: ref,
                                            item: widget.item,
                                            episode: episode,
                                          );
                                          return;
                                        case ItemMoreAction.markAsUnfinished:
                                          await markPodcastEpisodeAsUnfinished(
                                            context: context,
                                            ref: ref,
                                            item: widget.item,
                                            episode: episode,
                                          );
                                          return;
                                        case ItemMoreAction.setProgress:
                                          return;
                                        case ItemMoreAction.addToPlaylist:
                                          if (currentUser == null || libraryId == null) {
                                            return;
                                          }
                                          await addSelectedPodcastEpisodesToPlaylist(
                                            context: context,
                                            ref: ref,
                                            libraryId: libraryId,
                                            currentUserId: currentUser.id,
                                            podcastItemId: widget.item.id,
                                            selectedEpisodeIds: <String>[episode.id],
                                            onSuccess: () {},
                                          );
                                          return;
                                        case ItemMoreAction.addToCollection:
                                        case ItemMoreAction.deleteItem:
                                        case ItemMoreAction.toggleFavourite:
                                          return;
                                        case ItemMoreAction.togglePin:
                                          if (libraryId == null) {
                                            return;
                                          }
                                          try {
                                            final undo = await ref
                                                .read(pinnedShelfControllerProvider.notifier)
                                                .toggle(
                                                  libraryId: libraryId,
                                                  mediaType: HomeLibraryMediaType.podcast,
                                                  itemId: widget.item.id,
                                                  episodeId: episode.id,
                                                );
                                            if (!context.mounted) {
                                              return;
                                            }
                                            showPinnedShelfSnackBar(context: context, undo: undo);
                                          } catch (error) {
                                            if (context.mounted) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(SnackBar(content: Text(context.l10n.errorUpdatePinned)));
                                            }
                                          }
                                          return;
                                        case ItemMoreAction.playHistory:
                                          if (!context.mounted) {
                                            return;
                                          }
                                          context.push(
                                            PlayHistoryView.location(
                                              itemId: widget.item.id,
                                              episodeId: episode.id,
                                              itemTitle: podcastEpisodeTitle(episode) ?? context.l10n.untitledEpisode,
                                            ),
                                          );
                                          return;
                                        case ItemMoreAction.select:
                                          setState(() {
                                            _selectionMode = true;
                                            _selectedEpisodeIds.add(episode.id);
                                          });
                                          return;
                                      }
                                    },
                                  );
                                },
                              ),
                            SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).bottom)),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Future<void> _findEpisodes() async {
    if (_isFetchingPodcastFeed) {
      return;
    }

    final feedUrl = widget.item.media?.podcastMedia?.metadata.feedUrl?.trim();
    if (feedUrl == null || feedUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastFeedUrlMissing)));
      return;
    }

    setState(() {
      _isFetchingPodcastFeed = true;
    });

    PodcastFeed? feed;
    try {
      final api = ref.read(absApiProvider);
      if (api == null) {
        throw Exception('API not available');
      }

      final response = await api.getPodcastApi().getPodcastFeed(rssFeed: feedUrl);
      feed = response.data?.podcast;
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastFeedLoad)));
      return;
    } finally {
      if (mounted) {
        setState(() {
          _isFetchingPodcastFeed = false;
        });
      }
    }

    if (!mounted || feed == null) {
      return;
    }

    final feedEpisodes = feed.episodes
        .where((episode) => (episode.enclosure?.url ?? '').trim().isNotEmpty)
        .toList(growable: false);
    if (feedEpisodes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusNoDownloadableEpisodes)));
      return;
    }

    final selectedEpisodes = await showPodcastFindEpisodesDialog(
      context: context,
      podcastTitle: widget.item.title,
      episodes: feedEpisodes,
      existingEpisodes: widget.item.media?.podcastMedia?.episodes ?? const <Episode>[],
    );

    if (!mounted || selectedEpisodes == null || selectedEpisodes.isEmpty) {
      return;
    }

    await _downloadPodcastFeedEpisodes(selectedEpisodes);
  }

  Future<void> _downloadPodcastFeedEpisodes(List<PodcastFeedEpisode> episodes) async {
    final api = ref.read(absApiProvider);
    if (api == null) {
      return;
    }

    try {
      final started = await runWithLoadingSnackBar<bool>(
        context: context,
        message: context.l10n.statusQueuingEpisodeDownloads,
        action: () => api.getPodcastApi().downloadPodcastEpisodes(libraryItemId: widget.item.id, episodes: episodes),
      );
      if (!mounted) {
        return;
      }

      if (started) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.statusPodcastEpisodesStarted(episodes.length))));
        ref.invalidate(libraryItemProvider(widget.item.id));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorDownloadQueueUnavailable)));
      }
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorDownloadQueueUnavailable)));
    }
  }

  Future<void> _openEpisodeDetails(Episode episode, List<Episode> orderedEpisodes) async {
    if (context.isMobile) {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => PodcastEpisodeDetailsPage(
            item: widget.item,
            episode: episode,
            canDownload: widget.canDownload,
            onPlayEpisode: () => _playEpisode(episode, orderedEpisodes),
          ),
        ),
      );
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (context) {
        return Dialog(
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760, maxHeight: 760),
            child: PodcastEpisodeDetailsContent(
              item: widget.item,
              episode: episode,
              canDownload: widget.canDownload,
              onPlayEpisode: () => _playEpisode(episode, orderedEpisodes),
              showCloseButton: true,
            ),
          ),
        );
      },
    );
  }

  void _playEpisode(Episode episode, List<Episode> orderedEpisodes) {
    final episodeIndex = orderedEpisodes.indexWhere((candidate) => candidate.id == episode.id);
    audioHandler.playPodcastEpisode(
      widget.item,
      episode,
      episodeIndex: episodeIndex >= 0 ? episodeIndex : null,
      orderedEpisodes: orderedEpisodes,
    );
  }

  Future<void> _queueEpisodeDownload(Episode episode) async {
    try {
      await downloadHandler.downloadFile(widget.item.id, episodeId: episode.id);
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusDownloadQueued)));
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorDownloadStartFailed)));
    }
  }

  Stream<List<InternalDownload>> _storedDownloadsFor(String? userId, AppDatabase appDatabase) {
    if (_storedDownloadsStream == null || _storedDownloadsUserId != userId) {
      _storedDownloadsUserId = userId;
      _storedDownloadsStream = userId == null
          ? Stream<List<InternalDownload>>.value(const <InternalDownload>[])
          : appDatabase.watchStoredDownloadsByUserForItem(userId, widget.item.id);
    }
    return _storedDownloadsStream!;
  }

  Future<void> _deleteEpisodeDownload({required InternalDownload download, required String userId}) async {
    try {
      final result = await runWithLoadingSnackBar(
        context: context,
        message: context.l10n.statusDeletingDownloadedFiles,
        action: () => downloadHandler.deleteDownloadedItem(download, userId: userId),
      );
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.downloadFilesDeleteSummary(result.deletedFiles, result.failedFiles))),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorDeleteDownload)));
    }
  }

  List<Episode>? _cachedEpisodeSource;
  Map<String, bool>? _cachedEpisodeMatches;
  PodcastEpisodeSortMode? _cachedEpisodeSort;
  String? _cachedEpisodeQuery;
  PodcastEpisodeProgressFilter? _cachedProgressFilter;
  List<Episode>? _cachedVisibleEpisodes;

  List<Episode> _buildVisibleEpisodes(List<Episode> episodes, Map<String, MediaProgress> progressMap) {
    final normalizedQuery = _searchQuery.trim().toLowerCase();

    final matches = <String, bool>{
      for (final episode in episodes)
        episode.id: _matchesFilter(progressMap[mediaProgressKey(widget.item.id, episode.id)]),
    };
    if (identical(_cachedEpisodeSource, episodes) &&
        _cachedEpisodeQuery == normalizedQuery &&
        _cachedProgressFilter == _progressFilter &&
        _cachedEpisodeSort == _sortMode &&
        mapEquals(_cachedEpisodeMatches, matches)) {
      return _cachedVisibleEpisodes!;
    }
    final filtered = episodes
        .where((episode) {
          if (episode.audioFile == null) {
            return false;
          }

          final progress = progressMap[mediaProgressKey(widget.item.id, episode.id)];
          if (!_matchesFilter(progress)) {
            return false;
          }

          if (normalizedQuery.isEmpty) {
            return true;
          }

          final title = podcastEpisodeTitle(episode)?.toLowerCase() ?? '';
          return title.contains(normalizedQuery);
        })
        .toList(growable: true);

    filtered.sort((left, right) => _compareEpisodes(left, right));
    _cachedEpisodeSource = episodes;
    _cachedEpisodeMatches = matches;
    _cachedEpisodeQuery = normalizedQuery;
    _cachedProgressFilter = _progressFilter;
    _cachedEpisodeSort = _sortMode;
    _cachedVisibleEpisodes = filtered;
    return filtered;
  }

  bool _matchesFilter(MediaProgress? progress) {
    switch (_progressFilter) {
      case PodcastEpisodeProgressFilter.all:
        return true;
      case PodcastEpisodeProgressFilter.incomplete:
        return !podcastEpisodeCompleted(progress);
      case PodcastEpisodeProgressFilter.inProgress:
        return podcastEpisodeInProgress(progress);
      case PodcastEpisodeProgressFilter.complete:
        return podcastEpisodeCompleted(progress);
    }
  }

  PodcastEpisodeProgressFilter _progressFilterFromSettingValue(String value) {
    for (final candidate in PodcastEpisodeProgressFilter.values) {
      if (candidate.name == value) {
        return candidate;
      }
    }
    return PodcastEpisodeProgressFilter.all;
  }

  PodcastEpisodeSortMode _sortModeFromSettingValue(String value) {
    for (final candidate in PodcastEpisodeSortMode.values) {
      if (candidate.name == value) {
        return candidate;
      }
    }
    return PodcastEpisodeSortMode.newestFirst;
  }

  int _compareEpisodes(Episode left, Episode right) {
    switch (_sortMode) {
      case PodcastEpisodeSortMode.newestFirst:
        return _episodeTimestamp(right).compareTo(_episodeTimestamp(left));
      case PodcastEpisodeSortMode.oldestFirst:
        return _episodeTimestamp(left).compareTo(_episodeTimestamp(right));
      case PodcastEpisodeSortMode.titleAsc:
        final leftTitle = podcastEpisodeTitle(left) ?? '';
        final rightTitle = podcastEpisodeTitle(right) ?? '';
        return leftTitle.toLowerCase().compareTo(rightTitle.toLowerCase());
      case PodcastEpisodeSortMode.titleDesc:
        final rightTitle = podcastEpisodeTitle(right) ?? '';
        final leftTitle = podcastEpisodeTitle(left) ?? '';
        return rightTitle.toLowerCase().compareTo(leftTitle.toLowerCase());
    }
  }

  int _episodeTimestamp(Episode episode) {
    return episode.publishedAt ?? episode.addedAt ?? 0;
  }

  void _showDownloadOptionsDialog({
    required List<Episode> notStartedEpisodes,
    required List<Episode> unfinishedEpisodes,
    required List<TaskRecord> activePodcastTasks,
  }) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(dialogContext.l10n.headingDownloadEpisodes),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.play_circle_outline_rounded),
                title: Text(dialogContext.l10n.actionDownloadNotStartedEpisodes),
                subtitle: Text(dialogContext.l10n.episodeCount(notStartedEpisodes.length)),
                enabled: notStartedEpisodes.isNotEmpty,
                onTap: () {
                  Navigator.pop(dialogContext);
                  _downloadEpisodesList(notStartedEpisodes);
                },
              ),
              ListTile(
                leading: const Icon(Icons.hourglass_empty_rounded),
                title: Text(dialogContext.l10n.actionDownloadUnfinishedEpisodes),
                subtitle: Text(dialogContext.l10n.episodeCount(unfinishedEpisodes.length)),
                enabled: unfinishedEpisodes.isNotEmpty,
                onTap: () {
                  Navigator.pop(dialogContext);
                  _downloadEpisodesList(unfinishedEpisodes);
                },
              ),
              if (activePodcastTasks.isNotEmpty) ...[
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.cancel_outlined, color: Colors.red),
                  title: Text(
                    dialogContext.l10n.actionCancelActiveDownloads,
                    style: const TextStyle(color: Colors.red),
                  ),
                  subtitle: Text(dialogContext.l10n.statusActiveDownloadCount(activePodcastTasks.length)),
                  onTap: () {
                    Navigator.pop(dialogContext);
                    _cancelActiveDownloads(activePodcastTasks);
                  },
                ),
              ],
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(dialogContext.l10n.actionCancel)),
          ],
        );
      },
    );
  }

  Future<void> _downloadEpisodesList(List<Episode> episodes) async {
    if (episodes.isEmpty) {
      return;
    }
    var count = 0;
    for (final episode in episodes) {
      try {
        await downloadHandler.downloadFile(widget.item.id, episodeId: episode.id);
        count++;
      } catch (e) {
        logger('Could not download episode ${episode.title}: $e', tag: 'PodcastView', level: InfoLevel.error);
      }
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusDownloadsQueued(count))));
    }
  }

  Future<void> _cancelActiveDownloads(List<TaskRecord> tasks) async {
    var count = 0;
    for (final task in tasks) {
      final canceled = await downloadHandler.cancelTask(task.taskId);
      if (canceled) {
        count++;
      }
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusDownloadsCanceled(count))));
    }
  }

  Future<void> _downloadSelectedEpisodes(
    List<Episode> visibleEpisodes,
    List<InternalDownload> storedDownloads,
    List<TaskRecord> activeTasks,
  ) async {
    if (!ref.read(effectiveCapabilitiesProvider).canDownload) {
      return;
    }
    final episodesToDownload = visibleEpisodes.where((e) {
      if (!_selectedEpisodeIds.contains(e.id)) return false;
      final isDownloaded = storedDownloads.any((d) => d.episode?.id == e.id && d.isComplete);
      final isDownloading = activeTasks.any(
        (task) => downloadHandler.taskBelongsToItem(task, widget.item.id, episodeId: e.id),
      );
      return !isDownloaded && !isDownloading;
    }).toList();

    if (episodesToDownload.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusNoNewSelectedEpisodes)));
      }
      setState(() {
        _selectionMode = false;
        _selectedEpisodeIds.clear();
      });
      return;
    }

    setState(() {
      _selectionMode = false;
      _selectedEpisodeIds.clear();
    });

    await _downloadEpisodesList(episodesToDownload);
  }
}

bool _samePodcastTaskState(List<TaskRecord> previous, List<TaskRecord> next) {
  if (previous.length != next.length) {
    return false;
  }

  for (var index = 0; index < previous.length; index++) {
    final previousTask = previous[index];
    final nextTask = next[index];
    if (previousTask.taskId != nextTask.taskId || previousTask.status != nextTask.status) {
      return false;
    }
  }
  return true;
}
