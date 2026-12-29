import 'package:backend_core/backend_core.dart' show MediaBookmark;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/components/player/common/seek_bar_row.dart';
import 'package:yaabsa/components/player/common/seek_bar_slider.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/models/internal_media.dart';
import 'package:yaabsa/provider/player/user_bookmarks_provider.dart';
import 'package:yaabsa/util/extensions.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/handler/sleep_timer_handler.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:rxdart/rxdart.dart';

const Duration _seekBarUiUpdateInterval = Duration(milliseconds: 400);

class SeekBar extends ConsumerWidget {
  const SeekBar({
    super.key,
    this.trackHeight = 10.0,
    this.timeLabelsBelow = false,
    this.showTimeLabels = true,
    this.timeLabelFontSize = 12.0,
    this.previewLabelFontSize,
    this.modeOverride,
    this.ensureFullTimeline = false,
    this.ensureChapterMarkers = false,
    this.showCurrentChapterBetweenTimeLabels = false,
  });

  final double trackHeight;
  final bool timeLabelsBelow;
  final bool showTimeLabels;
  final double timeLabelFontSize;
  final double? previewLabelFontSize;
  final PlayerSeekBarMode? modeOverride;
  final bool ensureFullTimeline;
  final bool ensureChapterMarkers;
  final bool showCurrentChapterBetweenTimeLabels;

  String _formatDuration(Duration? duration) {
    if (duration == null) {
      return '--:--';
    }

    return duration.toPlaybackTimeString();
  }

  InternalChapter? _getCurrentChapter(List<InternalChapter> chapters, Duration currentPosition) {
    final mediaChapter = audioHandler.currentMediaItem?.getChapterForDuration(currentPosition);

    if (mediaChapter != null) {
      return mediaChapter;
    }

    if (chapters.isEmpty) {
      return null;
    }

    for (final chapter in chapters) {
      final chapterStart = chapter.start.toDuration;
      final chapterEnd = chapter.end.toDuration;

      if (currentPosition >= chapterStart && currentPosition < chapterEnd) {
        return chapter;
      }
    }

    final lastChapter = chapters.last;

    if (currentPosition >= lastChapter.end.toDuration) {
      return lastChapter;
    }

    if (currentPosition < chapters.first.start.toDuration) {
      return chapters.first;
    }

    return null;
  }

  String _buildSeekPreviewTooltip(Duration position, List<InternalChapter> chapters) {
    final chapter = _getCurrentChapter(chapters, position);
    final chapterTitle = chapter?.title.trim() ?? '';

    if (chapterTitle.isEmpty) {
      return _formatDuration(position);
    }

    return '${_formatDuration(position)} - $chapterTitle';
  }

  List<int> _bookmarkSecondsForItem(List<MediaBookmark> bookmarks, String? itemId) {
    if (itemId == null) {
      return const <int>[];
    }

    return <int>{
      for (final bookmark in bookmarks)
        if (bookmark.itemId == itemId && bookmark.timeSeconds > 0) bookmark.timeSeconds.round(),
    }.toList(growable: false);
  }

  List<SeekTimelineMarker> _buildTimelineMarkers({
    required SeekBarMarkerMode markerMode,
    required List<InternalChapter> chapters,
    required List<int> bookmarkSeconds,
    required String? currentItemId,
  }) {
    final markers = <SeekTimelineMarker>[];

    if (markerMode.showChapterMarkers) {
      markers.addAll(
        chapters.map((chapter) {
          return SeekTimelineMarker(position: chapter.start.toDuration, type: SeekTimelineMarkerType.chapter);
        }),
      );
    }

    if (markerMode.showBookmarks && currentItemId != null) {
      markers.addAll(
        bookmarkSeconds.map((seconds) {
          return SeekTimelineMarker(
            position: Duration(seconds: seconds),
            type: SeekTimelineMarkerType.bookmark,
          );
        }),
      );
    }

    return markers;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seekBarModeSetting = ref.watch(globalSettingByKeyProvider(SettingKeys.playerSeekBarMode));
    final markerModeSetting = ref.watch(globalSettingByKeyProvider(SettingKeys.playerSeekBarMarkerMode));
    final bookmarks = ref.watch(userBookmarksProvider).value ?? const <MediaBookmark>[];
    final showRemainingSetting = ref.watch(globalSettingByKeyProvider(SettingKeys.playerShowRemainingTime));
    final showSleepTimerMarkerSetting = ref.watch(globalSettingByKeyProvider(SettingKeys.sleepTimerShowMarker));
    final sleepTimerDisplay = ref.watch(
      sleepTimerHandlerProvider.select(
        (data) => (
          marker: data.marker,
          showPin: data.showMarkerPin,
          showRange: data.showMarkerRange,
          forceVisibility: data.forceMarkerVisibility,
        ),
      ),
    );

    final configuredMode = modeOverride ?? PlayerSeekBarMode.fromSettingValue(seekBarModeSetting.asData?.value);
    final configuredMarkerMode = SeekBarMarkerMode.fromSettingValue(markerModeSetting.asData?.value);
    final markerMode = ensureChapterMarkers && !configuredMarkerMode.showChapterMarkers
        ? configuredMarkerMode == SeekBarMarkerMode.bookmarks
              ? SeekBarMarkerMode.both
              : SeekBarMarkerMode.chapters
        : configuredMarkerMode;
    final showRemaining = showRemainingSetting.asData?.value == 'true';
    final scaleRemainingTime =
        ref.watch(globalSettingByKeyProvider(SettingKeys.playerScaleRemainingTime)).asData?.value == 'true';
    final scaleElapsedTime =
        ref.watch(globalSettingByKeyProvider(SettingKeys.playerScaleElapsedTime)).asData?.value == 'true';
    final chapterAtBottom =
        ref.watch(globalSettingByKeyProvider(SettingKeys.playerChapterTimelineAtBottom)).asData?.value == 'true';
    final dragOnlySeeking =
        ref.watch(globalSettingByKeyProvider(SettingKeys.playerDragOnlySeeking)).asData?.value == 'true';

    final showSleepTimerMarker = SettingsParser.decodeValue<bool>(
      showSleepTimerMarkerSetting.asData?.value,
      defaultSettings[SettingKeys.sleepTimerShowMarker] as bool? ?? false,
    );

    void toggleRemaining() {
      ref
          .read(settingsManagerProvider.notifier)
          .setGlobalSetting<bool>(SettingKeys.playerShowRemainingTime, !showRemaining);
    }

    final positionStream = Rx.combineLatest2<Duration, double, ({Duration position, double speed})>(
      audioHandler.positionStream.sampleTime(_seekBarUiUpdateInterval),
      audioHandler.effectivePlaybackSpeedStream.startWith(audioHandler.effectivePlaybackSpeed),
      (position, speed) => (position: position, speed: speed),
    );
    final totalDurationStream = audioHandler.durationStream;
    final chaptersStream = audioHandler.chaptersStream;

    return RepaintBoundary(
      child: StreamBuilder<List<InternalChapter>>(
        stream: chaptersStream,
        initialData: audioHandler.currentMediaItem?.chapters ?? const <InternalChapter>[],
        builder: (context, chaptersSnapshot) {
          final chapters = chaptersSnapshot.data ?? const <InternalChapter>[];
          final currentItemId = audioHandler.currentMediaItem?.itemId;
          final currentEpisodeId = audioHandler.currentMediaItem?.episodeId;
          final sleepTimerMarker = sleepTimerDisplay.marker;
          final visibleSleepTimerMarker =
              (showSleepTimerMarker || sleepTimerDisplay.forceVisibility) &&
                  (sleepTimerDisplay.showPin || sleepTimerDisplay.showRange) &&
                  sleepTimerMarker != null &&
                  currentItemId != null &&
                  sleepTimerMarker.matches(itemId: currentItemId, episodeId: currentEpisodeId)
              ? sleepTimerMarker
              : null;
          final bookmarkSeconds = _bookmarkSecondsForItem(bookmarks, currentItemId);
          final fullTimelineMarkers = _buildTimelineMarkers(
            markerMode: markerMode,
            chapters: chapters,
            bookmarkSeconds: bookmarkSeconds,
            currentItemId: currentItemId,
          );

          return StreamBuilder<Duration>(
            stream: totalDurationStream,
            initialData: audioHandler.duration,
            builder: (context, totalDurationSnapshot) {
              final totalDuration = totalDurationSnapshot.data ?? Duration.zero;

              return StreamBuilder<({Duration position, double speed})>(
                stream: positionStream,
                initialData: (position: audioHandler.position, speed: audioHandler.effectivePlaybackSpeed),
                builder: (context, positionSnapshot) {
                  final currentPosition = positionSnapshot.data?.position ?? Duration.zero;
                  final playbackSpeed = positionSnapshot.data?.speed ?? 1.0;
                  final currentChapter = _getCurrentChapter(chapters, currentPosition);

                  final shouldShowChapter =
                      (configuredMode == PlayerSeekBarMode.chapter || configuredMode == PlayerSeekBarMode.both) &&
                      currentChapter != null;
                  final shouldShowFull =
                      ensureFullTimeline ||
                      configuredMode == PlayerSeekBarMode.full ||
                      configuredMode == PlayerSeekBarMode.both ||
                      visibleSleepTimerMarker != null ||
                      !shouldShowChapter;

                  final seekRows = <Widget>[];

                  if (shouldShowChapter) {
                    final chapter = currentChapter;
                    final chapterStart = chapter.start.toDuration;
                    final chapterEnd = chapter.end.toDuration;
                    final chapterDuration = chapterEnd - chapterStart;
                    var chapterElapsed = currentPosition - chapterStart;

                    if (chapterElapsed < Duration.zero) {
                      chapterElapsed = Duration.zero;
                    }

                    if (chapterElapsed > chapterDuration) {
                      chapterElapsed = chapterDuration;
                    }

                    seekRows.add(
                      SeekBarRow(
                        isEstimated: audioHandler.readerSpeechIsEstimated,
                        seekOnReleaseOnly: audioHandler.isReaderSpeech || audioHandler.isCastControlActive,
                        trackHeight: trackHeight,
                        timeLabelsBelow: timeLabelsBelow,
                        showTimeLabels: showTimeLabels,
                        timeLabelFontSize: timeLabelFontSize,
                        previewLabelFontSize: previewLabelFontSize,
                        rangeStart: chapterStart,
                        rangeEnd: chapterEnd,
                        currentPosition: currentPosition,
                        leftTime: chapterElapsed,
                        rightTime: chapterDuration,
                        showRemaining: showRemaining,
                        scaleRemainingTime: scaleRemainingTime,
                        scaleElapsedTime: scaleElapsedTime,
                        playbackSpeed: playbackSpeed,
                        dragOnlySeeking: dragOnlySeeking,
                        onToggleRemaining: toggleRemaining,
                        onSeek: (seekPosition) => audioHandler.seekAbsolute(seekPosition),
                        markers: const <SeekTimelineMarker>[],
                        markerMode: SeekBarMarkerMode.none,
                        buildPreviewLabel: (position) => _buildSeekPreviewTooltip(position, chapters),
                        formatDuration: _formatDuration,
                        sleepTimerMarker: null,
                        centerLabel: showCurrentChapterBetweenTimeLabels && !shouldShowFull
                            ? currentChapter.title.trim()
                            : null,
                      ),
                    );
                  }

                  if (shouldShowChapter && shouldShowFull) {
                    seekRows.add(const SizedBox(height: 4));
                  }

                  if (shouldShowFull) {
                    seekRows.add(
                      SeekBarRow(
                        isEstimated: audioHandler.readerSpeechIsEstimated,
                        seekOnReleaseOnly: audioHandler.isReaderSpeech || audioHandler.isCastControlActive,
                        trackHeight: trackHeight,
                        timeLabelsBelow: timeLabelsBelow,
                        showTimeLabels: showTimeLabels,
                        timeLabelFontSize: timeLabelFontSize,
                        previewLabelFontSize: previewLabelFontSize,
                        rangeStart: Duration.zero,
                        rangeEnd: totalDuration,
                        currentPosition: currentPosition,
                        leftTime: currentPosition,
                        rightTime: totalDuration,
                        showRemaining: showRemaining,
                        scaleRemainingTime: scaleRemainingTime,
                        scaleElapsedTime: scaleElapsedTime,
                        playbackSpeed: playbackSpeed,
                        dragOnlySeeking: dragOnlySeeking,
                        onToggleRemaining: toggleRemaining,
                        onSeek: (seekPosition) => audioHandler.seekAbsolute(seekPosition),
                        markers: fullTimelineMarkers,
                        markerMode: markerMode,
                        buildPreviewLabel: (position) => _buildSeekPreviewTooltip(position, chapters),
                        formatDuration: _formatDuration,
                        sleepTimerMarker: visibleSleepTimerMarker,
                        showSleepTimerPin: visibleSleepTimerMarker != null && sleepTimerDisplay.showPin,
                        showSleepTimerRange: visibleSleepTimerMarker != null && sleepTimerDisplay.showRange,
                        onSleepTimerMarkerTap: visibleSleepTimerMarker == null || !sleepTimerDisplay.showPin
                            ? null
                            : () async {
                                ref.read(sleepTimerHandlerProvider.notifier).dismissMarkerPin();
                                await audioHandler.seekAbsolute(visibleSleepTimerMarker.startPosition);
                              },
                        centerLabel: showCurrentChapterBetweenTimeLabels ? currentChapter?.title.trim() : null,
                      ),
                    );
                  }

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: chapterAtBottom ? seekRows.reversed.toList() : seekRows,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
