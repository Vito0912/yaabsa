import 'dart:convert';

import 'package:backend_abs/api/me/media_progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';

MediaProgress _makeProgress({
  String id = 'p1',
  String itemId = 'item-1',
  double currentTime = 10,
  double progress = 0.1,
  bool isFinished = false,
  String? ebookLocation,
  double? ebookProgress,
  int lastUpdate = 1000,
}) {
  return MediaProgress.fromJson(<String, dynamic>{
    'id': id,
    'userId': 'u1',
    'libraryItemId': itemId,
    'episodeId': null,
    'mediaItemId': 'media-1',
    'mediaItemType': 'book',
    'duration': 100.0,
    'progress': progress,
    'currentTime': currentTime,
    'isFinished': isFinished,
    'lastUpdate': lastUpdate,
    'startedAt': 500,
    'finishedAt': isFinished ? lastUpdate : null,
    'ebookLocation': ebookLocation,
    'ebookProgress': ebookProgress,
  });
}

void main() {
  test('decodeStoredMediaProgressJsonList decodes valid entries and skips malformed JSON', () {
    final valid = _makeProgress(itemId: 'item-1');
    final decoded = decodeStoredMediaProgressJsonList(<String>[
      jsonEncode(valid.toJson()),
      '{not-valid-json',
      '"just-a-string"',
    ]);

    expect(decoded, hasLength(1));
    expect(decoded.single.libraryItemId, 'item-1');
  });

  test('shouldPersistMediaProgressChange returns false for identical entries and true for changes', () {
    final base = _makeProgress();
    final same = _makeProgress();

    expect(shouldPersistMediaProgressChange(null, base), isTrue);
    expect(shouldPersistMediaProgressChange(base, same), isFalse);
    expect(shouldPersistMediaProgressChange(base, _makeProgress(currentTime: 20)), isTrue);
    expect(shouldPersistMediaProgressChange(base, _makeProgress(progress: 0.5)), isTrue);
    expect(shouldPersistMediaProgressChange(base, _makeProgress(isFinished: true)), isTrue);
    expect(shouldPersistMediaProgressChange(base, _makeProgress(ebookLocation: 'epubcfi(/6/2)')), isTrue);
    expect(shouldPersistMediaProgressChange(base, _makeProgress(lastUpdate: 2000)), isTrue);
  });
}
