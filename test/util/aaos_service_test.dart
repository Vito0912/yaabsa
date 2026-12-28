import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/util/aaos_service.dart';

void main() {
  test('Drive syncs and refreshes before resuming, Park pauses before syncing', () async {
    final queue = GearActionQueue();
    final actions = <String>[];
    await queue.schedule(
      driving: true,
      sync: () async {
        actions.add('sync');
      },
      refresh: () async {
        actions.add('refresh');
      },
      playback: () async {
        actions.add('resume');
      },
    );
    await queue.schedule(
      driving: false,
      playback: () async {
        actions.add('pause');
      },
      sync: () async {
        actions.add('park sync');
      },
    );
    expect(actions, ['sync', 'refresh', 'resume', 'pause', 'park sync']);
  });

  for (final stallDuringRefresh in [false, true]) {
    final stage = stallDuringRefresh ? 'refresh' : 'sync';
    test('Park pauses during Drive $stage and prevents a late resume', () async {
      final queue = GearActionQueue();
      final started = Completer<void>();
      final release = Completer<void>();
      final paused = Completer<void>();
      final actions = <String>[];

      Future<void> stall() async {
        started.complete();
        await release.future;
      }

      final drive = queue.schedule(
        driving: true,
        sync: stallDuringRefresh ? null : stall,
        refresh: stallDuringRefresh ? stall : () async {
          actions.add('stale refresh');
        },
        playback: () async {
          actions.add('stale resume');
        },
      );
      await started.future;
      final park = queue.schedule(
        driving: false,
        playback: () async {
          actions.add('pause');
          paused.complete();
        },
        sync: () async {
          actions.add('park sync');
        },
      );
      await paused.future;
      expect(actions, ['pause']);

      final nextDrive = queue.schedule(
        driving: true,
        refresh: () async {
          actions.add('new refresh');
        },
        playback: () async {
          actions.add('new resume');
        },
      );
      release.complete();
      await Future.wait([drive, park, nextDrive]);
      expect(actions, ['pause', 'park sync', 'new refresh', 'new resume']);
    });
  }
}
