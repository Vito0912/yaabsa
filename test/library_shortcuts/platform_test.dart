import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/util/library_shortcuts.dart';

void main() {
  test('iOS exposes library Home Screen quick actions', () {
    final original = debugDefaultTargetPlatformOverride;
    addTearDown(() => debugDefaultTargetPlatformOverride = original);
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(supportsLibraryShortcuts, isTrue);
  });

  for (final platform in [TargetPlatform.linux, TargetPlatform.macOS, TargetPlatform.windows]) {
    test('$platform does not expose mobile Home Screen quick actions', () {
      final original = debugDefaultTargetPlatformOverride;
      addTearDown(() => debugDefaultTargetPlatformOverride = original);
      debugDefaultTargetPlatformOverride = platform;
      expect(supportsLibraryShortcuts, isFalse);
    });
  }
}
