import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:yaabsa/provider/common/library_shortcuts_provider.dart';
import 'package:yaabsa/util/library_shortcut_publisher.dart';

void main() {
  final labels = List.generate(8, (index) => (id: '$index', name: 'Library $index'));

  test('caps platform calls and preserves same-account shortcuts during offline startup', () async {
    LibraryShortcutUpdate? latest = (account: 'a', scope: 'scope-a', libraries: null);
    final writes = <List<ShortcutItem>>[];
    var clears = 0;
    final publisher = LibraryShortcutPublisher(
      savedOwner: jsonEncode(['a', 'scope-a']),
      readLatest: () => latest,
      clearItems: () async {
        clears++;
      },
      setItems: (items) async {
        writes.add(items);
      },
      saveOwner: (_) async {},
    );
    addTearDown(publisher.dispose);

    await publisher.queue();
    expect(clears, 0);
    expect(writes, isEmpty);

    latest = (account: 'a', scope: 'scope-a', libraries: labels);
    await publisher.queue();
    expect(writes.single.map((item) => item.localizedTitle), ['Library 0', 'Library 1', 'Library 2']);
    await publisher.queue();
    expect(writes.length, 1);

    latest = (account: 'b', scope: null, libraries: null);
    await publisher.queue();
    expect(clears, 1);
    latest = (account: null, scope: null, libraries: const []);
    await publisher.queue();
    expect(clears, greaterThan(1));
  });

  test('coalesces queued changes to the latest account', () async {
    LibraryShortcutUpdate? latest = (account: 'a', scope: 'scope-a', libraries: labels);
    final pending = Completer<void>();
    final published = <String>[];
    final publisher = LibraryShortcutPublisher(
      savedOwner: jsonEncode(['a', 'scope-a']),
      readLatest: () => latest,
      clearItems: () async {},
      setItems: (items) async {
        published.add(jsonDecode(items.first.type)[0] as String);
        if (published.length == 1) {
          await pending.future;
        }
      },
      saveOwner: (_) async {},
    );
    addTearDown(publisher.dispose);
    final first = publisher.queue();
    latest = (account: 'b', scope: 'scope-b', libraries: labels);
    final second = publisher.queue();
    latest = (account: 'c', scope: 'scope-c', libraries: labels);
    final third = publisher.queue();
    pending.complete();
    await Future.wait([first, second, third]);
    expect(published, ['scope-a', 'scope-c']);
  });

  test('a late platform write is reconciled after its timeout', () async {
    LibraryShortcutUpdate? latest = (account: 'a', scope: 'scope-a', libraries: labels);
    final lateWrite = Completer<void>();
    final reconciled = Completer<void>();
    var calls = 0;
    final publisher = LibraryShortcutPublisher(
      savedOwner: jsonEncode(['a', 'scope-a']),
      budget: const Duration(milliseconds: 5),
      readLatest: () => latest,
      clearItems: () async {},
      setItems: (_) async {
        calls++;
        if (calls == 1) {
          await lateWrite.future;
        }
        if (calls == 3) {
          reconciled.complete();
        }
      },
      saveOwner: (_) async {},
    );
    addTearDown(publisher.dispose);
    await publisher.queue();
    latest = (account: 'b', scope: 'scope-b', libraries: labels);
    await publisher.queue();
    lateWrite.complete();
    await reconciled.future.timeout(const Duration(seconds: 1));
    expect(calls, 3);
  });
}
