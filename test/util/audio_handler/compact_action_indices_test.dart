import 'package:audio_service/audio_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';

void main() {
  test('includes play/pause and first two custom actions when custom actions precede play/pause', () {
    final controls = [
      MediaControl.custom(androidIcon: 'drawable/replay', label: 'Rewind', name: 'custom.rewind'),
      MediaControl.custom(androidIcon: 'drawable/forward_media', label: 'Forward', name: 'custom.fast_forward'),
      MediaControl.custom(androidIcon: 'drawable/speed', label: 'Speed', name: 'custom.speed'),
      MediaControl.custom(androidIcon: 'drawable/stop', label: 'Stop', name: 'custom.stop'),
      MediaControl.play,
    ];

    final indices = computeCompactActionIndices(controls: controls, playPauseControl: MediaControl.play);

    expect(indices, [0, 1, 4]);
  });

  test('includes play/pause and up to two other controls in sorted order', () {
    final controls = [
      MediaControl.rewind,
      MediaControl.custom(androidIcon: 'drawable/speed', label: 'Speed', name: 'custom.speed'),
      MediaControl.fastForward,
      MediaControl.stop,
      MediaControl.pause,
    ];

    final indices = computeCompactActionIndices(controls: controls, playPauseControl: MediaControl.pause);

    expect(indices, [0, 1, 4]);
  });

  test('returns empty list when no controls are present', () {
    final indices = computeCompactActionIndices(controls: const [], playPauseControl: MediaControl.play);

    expect(indices, isEmpty);
  });
}
