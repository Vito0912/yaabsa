import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/player/common/seek_bar_slider.dart';
import 'package:yaabsa/util/handler/sleep_timer_handler.dart';
import 'package:yaabsa/util/setting_key.dart';

class SeekBarRow extends StatelessWidget {
  const SeekBarRow({
    super.key,
    required this.trackHeight,
    required this.timeLabelsBelow,
    required this.showTimeLabels,
    required this.timeLabelFontSize,
    required this.previewLabelFontSize,
    required this.rangeStart,
    required this.rangeEnd,
    required this.currentPosition,
    required this.leftTime,
    required this.rightTime,
    required this.showRemaining,
    required this.onToggleRemaining,
    required this.onSeek,
    required this.markers,
    required this.markerMode,
    required this.buildPreviewLabel,
    required this.formatDuration,
    this.centerLabel,
    this.isEstimated = false,
    this.seekOnReleaseOnly = false,
    this.dragOnlySeeking = false,
    this.playbackSpeed = 1,
    this.scaleElapsedTime = false,
    this.scaleRemainingTime = false,
    this.sleepTimerMarker,
    this.showSleepTimerPin = true,
    this.showSleepTimerRange = true,
    this.onSleepTimerMarkerTap,
  });

  final double trackHeight;
  final bool timeLabelsBelow;
  final bool showTimeLabels;
  final double timeLabelFontSize;
  final double? previewLabelFontSize;
  final Duration rangeStart;
  final Duration rangeEnd;
  final Duration currentPosition;
  final Duration leftTime;
  final Duration rightTime;
  final bool showRemaining;
  final VoidCallback onToggleRemaining;
  final Future<void> Function(Duration) onSeek;
  final List<SeekTimelineMarker> markers;
  final SeekBarMarkerMode markerMode;
  final String Function(Duration position) buildPreviewLabel;
  final String Function(Duration? duration) formatDuration;
  final String? centerLabel;
  final bool isEstimated;
  final bool seekOnReleaseOnly;
  final bool dragOnlySeeking;
  final double playbackSpeed;
  final bool scaleElapsedTime;
  final bool scaleRemainingTime;
  final SleepTimerMarker? sleepTimerMarker;
  final bool showSleepTimerPin;
  final bool showSleepTimerRange;
  final Future<void> Function()? onSleepTimerMarkerTap;

  Duration _clampDuration(Duration value, Duration min, Duration max) {
    if (value < min) {
      return min;
    }
    if (value > max) {
      return max;
    }

    return value;
  }

  Widget _buildTimeLabel(BuildContext context, Duration time, {bool isRightLabel = false}) {
    final colorScheme = Theme.of(context).colorScheme;
    final shouldScale = isRightLabel ? showRemaining && scaleRemainingTime : scaleElapsedTime;
    final validSpeed = playbackSpeed.isFinite && playbackSpeed > 0 ? playbackSpeed : 1.0;
    final displayTime = shouldScale ? Duration(microseconds: (time.inMicroseconds / validSpeed).round()) : time;
    final formatted = formatDuration(displayTime);
    final value = (isRightLabel && showRemaining) ? '-$formatted' : formatted;
    final timeText = isEstimated ? '≈$value' : value;

    return Text(
      timeText,
      maxLines: 1,
      overflow: TextOverflow.fade,
      softWrap: false,
      style: TextStyle(
        fontSize: timeLabelFontSize,
        fontFamily: !timeLabelsBelow ? 'monospace' : null,
        fontFeatures: const [FontFeature.tabularFigures()],
        color: colorScheme.onSurface.withValues(alpha: 0.9),
      ),
    );
  }

  Widget _buildRightTimeLabel(BuildContext context, Duration time) {
    return GestureDetector(
      onTap: onToggleRemaining,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: timeLabelsBelow ? 0 : 2, horizontal: timeLabelsBelow ? 0 : 8),
        child: _buildTimeLabel(context, time, isRightLabel: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final clampedCurrent = _clampDuration(currentPosition, rangeStart, rangeEnd);
    final rangeDuration = rangeEnd - rangeStart;
    final maxSliderValue = rangeDuration.inMilliseconds / 1000.0;
    final sliderValue = (clampedCurrent - rangeStart).inMilliseconds / 1000.0;
    final hasSeekRange = maxSliderValue > 0;

    final displayRightTime = showRemaining ? rangeEnd - clampedCurrent : rightTime;

    Future<void> executeSeek(double seconds) {
      final seekPosition = rangeStart + Duration(milliseconds: (seconds * 1000).round());

      return onSeek(seekPosition);
    }

    final slider = SeekBarSlider(
      trackHeight: trackHeight,
      timeLabelsBelow: timeLabelsBelow,
      rangeStart: rangeStart,
      rangeEnd: rangeEnd,
      sliderValue: sliderValue,
      maxSliderValue: maxSliderValue,
      hasSeekRange: hasSeekRange,
      markers: markers,
      markerMode: markerMode,
      executeSeek: executeSeek,
      seekOnReleaseOnly: seekOnReleaseOnly,
      dragOnlySeeking: dragOnlySeeking,
      buildPreviewLabel: buildPreviewLabel,
      previewLabelFontSize: previewLabelFontSize,
      sleepTimerMarker: sleepTimerMarker,
      showSleepTimerPin: showSleepTimerPin,
      showSleepTimerRange: showSleepTimerRange,
      onSleepTimerMarkerTap: onSleepTimerMarkerTap,
    );

    if (!showTimeLabels) {
      return slider;
    }

    if (timeLabelsBelow) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          slider,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Align(alignment: Alignment.centerLeft, child: _buildTimeLabel(context, leftTime)),
                ),
                Expanded(
                  flex: 2,
                  child: centerLabel?.isNotEmpty == true
                      ? Text(
                          centerLabel!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                            fontSize: timeLabelFontSize,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: _buildRightTimeLabel(context, displayRightTime),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Row(
      children: [
        _buildTimeLabel(context, leftTime),
        Expanded(child: slider),
        _buildRightTimeLabel(context, displayRightTime),
      ],
    );
  }
}
