import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/provider/common/stored_downloads_provider.dart';
import 'package:yaabsa/components/common/library_item_issue_indicator.dart';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';
import 'package:yaabsa/ui/components/buttons/media_play_button.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryItemOverlayPlayButton extends ConsumerStatefulWidget {
  static const double size = 36;

  const LibraryItemOverlayPlayButton({
    super.key,
    this.libraryItem,
    this.libraryItemId,
    required this.shelfEpisode,
    required this.showProgressRing,
    required this.progressValue,
    required this.isFinished,
    required this.isCurrentItem,
    required this.isPlayingCurrentItem,
    required this.isEbook,
    this.isLoading = false,
    this.onPlay,
    this.playbackStateHandler,
  }) : assert(libraryItem != null || libraryItemId != null);

  final LibraryItem? libraryItem;
  final String? libraryItemId;
  final Episode? shelfEpisode;
  final bool showProgressRing;
  final double progressValue;
  final bool isFinished;
  final bool isCurrentItem;
  final bool isPlayingCurrentItem;
  final VoidCallback? onPlay;
  final BGAudioHandler? playbackStateHandler;
  final bool isEbook;
  final bool isLoading;

  @override
  ConsumerState<LibraryItemOverlayPlayButton> createState() => _LibraryItemOverlayPlayButtonState();
}

class _LibraryItemOverlayPlayButtonState extends ConsumerState<LibraryItemOverlayPlayButton> {
  StreamSubscription<bool>? _subscription;
  late bool _isLoadingCurrentItem;

  String get _resolvedLibraryItemId => widget.libraryItem?.id ?? widget.libraryItemId!;
  BGAudioHandler get _resolvedPlaybackStateHandler => widget.playbackStateHandler ?? audioHandler;

  @override
  void initState() {
    super.initState();
    _isLoadingCurrentItem = _computeIsLoading(_resolvedPlaybackStateHandler.queueTransitionLoading);
    _subscribe();
  }

  @override
  void didUpdateWidget(covariant LibraryItemOverlayPlayButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldHandler = oldWidget.playbackStateHandler ?? audioHandler;
    final newHandler = _resolvedPlaybackStateHandler;
    final handlerChanged = !identical(oldHandler, newHandler);
    final oldItemId = oldWidget.libraryItem?.id ?? oldWidget.libraryItemId!;
    final targetChanged =
        oldItemId != _resolvedLibraryItemId ||
        oldWidget.shelfEpisode?.id != widget.shelfEpisode?.id ||
        oldWidget.isLoading != widget.isLoading;

    if (handlerChanged) {
      unawaited(_subscription?.cancel());
      _subscribe();
    }
    if (handlerChanged || targetChanged) {
      _isLoadingCurrentItem = _computeIsLoading(newHandler.queueTransitionLoading);
    }
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  void _subscribe() {
    _subscription = _resolvedPlaybackStateHandler.queueTransitionLoadingStream.listen((isQueueTransitionLoading) {
      if (!mounted) {
        return;
      }

      final nextIsLoading = _computeIsLoading(isQueueTransitionLoading);
      if (nextIsLoading == _isLoadingCurrentItem) {
        return;
      }

      setState(() {
        _isLoadingCurrentItem = nextIsLoading;
      });
    });
  }

  bool _computeIsLoading(bool isQueueTransitionLoading) {
    return widget.isLoading ||
        (isQueueTransitionLoading &&
            _resolvedPlaybackStateHandler.isQueueTransitionForItem(
              _resolvedLibraryItemId,
              episodeId: widget.shelfEpisode?.id,
            ));
  }

  @override
  Widget build(BuildContext context) {
    final resolvedLibraryItemId = _resolvedLibraryItemId;
    final resolvedPlaybackStateHandler = _resolvedPlaybackStateHandler;

    if (widget.libraryItem?.hasIssue ?? false) {
      final download = ref.watch(
        storedDownloadForItemProvider(resolvedLibraryItemId, episodeId: widget.shelfEpisode?.id),
      );
      final downloadType = widget.isEbook ? 'ebook' : 'audiobook';
      if (download == null || !download.isCompleteForType(downloadType)) {
        return SizedBox(
          width: LibraryItemOverlayPlayButton.size,
          height: LibraryItemOverlayPlayButton.size,
          child: LibraryItemIssueIndicator(item: widget.libraryItem!),
        );
      }
    }

    final isLoadingCurrentItem = _isLoadingCurrentItem;
    final tooltip = widget.isEbook
        ? (widget.isFinished ? 'Read Again' : 'Read')
        : (isLoadingCurrentItem
              ? 'Loading...'
              : (widget.isPlayingCurrentItem ? 'Pause' : (widget.isFinished ? 'Replay' : 'Play')));

    return YaabsaMediaPlayButton(
      size: LibraryItemOverlayPlayButton.size,
      tooltip: tooltip,
      isPlaying: widget.isPlayingCurrentItem,
      isFinished: widget.isFinished,
      isLoading: !widget.isEbook && isLoadingCurrentItem,
      progress: widget.showProgressRing ? widget.progressValue : null,
      iconOverride: widget.isEbook && !widget.isFinished ? Icons.book : null,
      onPressed: widget.isEbook || !isLoadingCurrentItem
          ? () {
              if (widget.isEbook) {
                _openEbook(context);
                return;
              }

              _playOrToggle(resolvedPlaybackStateHandler);
            }
          : null,
    );
  }

  void _openEbook(BuildContext context) {
    final item = widget.libraryItem;
    if (item == null) {
      return;
    }

    if (!kIsWeb && Platform.isLinux) {
      final bookMedia = item.media?.bookMedia;
      final candidates = <String?>[
        bookMedia?.ebookFile?.ebookFormat,
        bookMedia?.ebookFormat,
        bookMedia?.ebookFile?.metadata.ext,
      ];
      var isPdf = false;
      for (final candidate in candidates) {
        final normalized = candidate?.trim().toLowerCase() ?? '';
        if (normalized == 'pdf') {
          isPdf = true;
          break;
        }
      }

      if (!isPdf) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPdfReadingLinuxOnly)));
        return;
      }
    }

    context.push('/ebook/${item.id}');
  }

  void _playOrToggle(BGAudioHandler playbackHandler) {
    if (widget.isPlayingCurrentItem) {
      playbackHandler.pause();
      return;
    }

    if (widget.isCurrentItem) {
      playbackHandler.play();
      return;
    }

    if (widget.onPlay != null) {
      widget.onPlay!();
      return;
    }

    final item = widget.libraryItem;
    if (item == null) {
      return;
    }

    if (item.mediaType == 'podcast') {
      final podcastEpisodes = _playablePodcastEpisodes(item);
      final episodeToPlay = widget.shelfEpisode ?? podcastEpisodes.firstOrNull;
      if (episodeToPlay == null) {
        return;
      }

      final episodeIndex = podcastEpisodes.indexWhere((episode) => episode.id == episodeToPlay.id);
      playbackHandler.playPodcastEpisode(
        item,
        episodeToPlay,
        episodeIndex: episodeIndex < 0 ? null : episodeIndex,
        orderedEpisodes: podcastEpisodes,
      );
      return;
    }

    playbackHandler.playLibraryItem(item);
  }

  List<Episode> _playablePodcastEpisodes(LibraryItem item) {
    return (item.media?.podcastMedia?.episodes ?? const <Episode>[])
        .where((episode) => episode.audioFile != null)
        .toList(growable: false);
  }
}
