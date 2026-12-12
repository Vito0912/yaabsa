import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/player/common/seek_bar_row.dart';
import 'package:yaabsa/components/player/common/seek_bar_slider.dart';
import 'package:yaabsa/ui/previews/preview_theme.dart';
import 'package:yaabsa/util/setting_key.dart';

Widget buildTimeline({
  bool remaining = false,
  bool scaleElapsed = false,
  bool scaleRemaining = false,
  bool dragOnly = false,
  double speed = 2,
  Duration start = Duration.zero,
  Future<void> Function(Duration)? onSeek,
}) {
  return YaabsaPreviewApp(
    child: Center(
      child: SizedBox(
        width: 400,
        child: SeekBarRow(
          trackHeight: 6,
          timeLabelsBelow: true,
          showTimeLabels: true,
          timeLabelFontSize: 12,
          previewLabelFontSize: 12,
          rangeStart: start,
          rangeEnd: start + const Duration(seconds: 120),
          currentPosition: start + const Duration(seconds: 60),
          leftTime: const Duration(seconds: 60),
          rightTime: const Duration(seconds: 120),
          showRemaining: remaining,
          scaleElapsedTime: scaleElapsed,
          scaleRemainingTime: scaleRemaining,
          playbackSpeed: speed,
          dragOnlySeeking: dragOnly,
          onToggleRemaining: () {},
          onSeek: onSeek ?? (_) async {},
          markers: const <SeekTimelineMarker>[],
          markerMode: SeekBarMarkerMode.none,
          buildPreviewLabel: (value) => '${value.inSeconds}s',
          formatDuration: (value) => '${value?.inSeconds}s',
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('defaults preserve source elapsed and total times at double speed', (tester) async {
    await tester.pumpWidget(buildTimeline());

    expect(find.text('60s'), findsOneWidget);
    expect(find.text('120s'), findsOneWidget);
  });

  testWidgets('elapsed and remaining scaling are independent for chapter ranges', (tester) async {
    const chapterStart = Duration(minutes: 10);
    await tester.pumpWidget(buildTimeline(remaining: true, scaleRemaining: true, start: chapterStart));

    expect(find.text('60s'), findsOneWidget);
    expect(find.text('-30s'), findsOneWidget);

    await tester.pumpWidget(buildTimeline(remaining: true, scaleElapsed: true, start: chapterStart));

    expect(find.text('30s'), findsOneWidget);
    expect(find.text('-60s'), findsOneWidget);
  });

  testWidgets('remaining scaling leaves total time unchanged and handles invalid speed', (tester) async {
    await tester.pumpWidget(buildTimeline(scaleElapsed: true, scaleRemaining: true));

    expect(find.text('30s'), findsOneWidget);
    expect(find.text('120s'), findsOneWidget);

    await tester.pumpWidget(buildTimeline(remaining: true, scaleElapsed: true, scaleRemaining: true, speed: 0));

    expect(find.text('60s'), findsOneWidget);
    expect(find.text('-60s'), findsOneWidget);
  });

  testWidgets('drag-only seeking ignores taps and seeks using source time after dragging', (tester) async {
    final seeks = <Duration>[];
    await tester.pumpWidget(
      buildTimeline(
        dragOnly: true,
        scaleElapsed: true,
        scaleRemaining: true,
        onSeek: (position) async {
          seeks.add(position);
        },
      ),
    );

    final slider = find.byType(Slider);
    final bounds = tester.getRect(slider);
    final target = Offset(bounds.left + bounds.width * 0.75, bounds.center.dy);
    await tester.tapAt(target);
    await tester.pumpAndSettle();
    expect(seeks, isEmpty);

    await tester.dragFrom(bounds.center, Offset(bounds.width * 0.25, 0));
    await tester.pumpAndSettle();

    expect(seeks, isNotEmpty);
    expect(seeks.last.inSeconds, greaterThan(60));
    expect(seeks.last.inSeconds, lessThanOrEqualTo(120));
  });

  testWidgets('default seeking still accepts taps', (tester) async {
    final seeks = <Duration>[];
    await tester.pumpWidget(
      buildTimeline(
        onSeek: (position) async {
          seeks.add(position);
        },
      ),
    );

    final bounds = tester.getRect(find.byType(Slider));
    await tester.tapAt(Offset(bounds.left + bounds.width * 0.75, bounds.center.dy));
    await tester.pumpAndSettle();

    expect(seeks, isNotEmpty);
  });
}
