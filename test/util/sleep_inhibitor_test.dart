import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/util/player_utils.dart';

void main() {
  test('playback and uploads share a lock until both stop', () async {
    final calls = <String>[];
    final inhibitor = SleepInhibitor(() async {
      calls.add('start');
      return () async {
        calls.add('stop');
      };
    });

    await inhibitor.enable('playback');
    await inhibitor.enable('playback');
    await inhibitor.enable('upload');
    await inhibitor.disable('playback');
    expect(calls, ['start']);
    await inhibitor.disable('upload');
    await inhibitor.disable('upload');
    expect(calls, ['start', 'stop']);
  });

  test('stop during acquisition releases the pending lock', () async {
    final started = Completer<void>();
    final lock = Completer<ReleaseSleepLock>();
    final inhibitor = SleepInhibitor(() {
      started.complete();
      return lock.future;
    });

    unawaited(inhibitor.enable('playback'));
    await started.future;
    final stopped = inhibitor.disable('playback');
    var released = false;
    lock.complete(() async {
      released = true;
    });
    await stopped;
    expect(released, isTrue);
  });
}
