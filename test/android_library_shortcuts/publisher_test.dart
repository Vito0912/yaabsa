import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:yaabsa/provider/common/library_shortcuts_provider.dart';
import 'package:yaabsa/util/library_shortcut_publisher.dart';

void main() {
  const icons = ['abs_library_database', 'abs_library_podcast', 'abs_library_music'];
  final labels = List.generate(8, (index) => (id: '$index', name: 'Library $index', icon: icons[index % icons.length]));

  test('shortcuts publish each library icon using matching Android and iOS resource names', () async {
    final writes = <List<ShortcutItem>>[];
    final publisher = LibraryShortcutPublisher(
      savedOwner: jsonEncode(['a', 'scope-a']),
      readLatest: () => (account: 'a', scope: 'scope-a', libraries: labels),
      clearItems: () async {},
      setItems: (items) async {
        writes.add(items);
      },
      saveOwner: (_) async {},
    );
    addTearDown(publisher.dispose);

    await publisher.queue();

    expect(writes.single.length, 3);
    expect(writes.single.map((item) => item.icon), icons);
    expect(jsonDecode(writes.single.first.type), ['scope-a', '0']);
  });

  test('a library icon change republishes the shortcut without changing its target', () async {
    LibraryShortcutUpdate? latest = (account: 'a', scope: 'scope-a', libraries: [labels.first]);
    final writes = <List<ShortcutItem>>[];
    final publisher = LibraryShortcutPublisher(
      savedOwner: jsonEncode(['a', 'scope-a']),
      readLatest: () => latest,
      clearItems: () async {},
      setItems: (items) async {
        writes.add(items);
      },
      saveOwner: (_) async {},
    );
    addTearDown(publisher.dispose);
    await publisher.queue();
    latest = (account: 'a', scope: 'scope-a', libraries: [(id: labels.first.id, name: labels.first.name, icon: icons.last)]);
    await publisher.queue();
    expect(writes.length, 2);
    expect(writes.first.single.type, writes.last.single.type);
    expect(writes.last.single.icon, icons.last);
  });

  test('Android shortcuts use the library icon resource with a visible background', () async {
    final writes = <List<ShortcutItem>>[];
    final publisher = LibraryShortcutPublisher(
      savedOwner: jsonEncode(['a', 'scope-a']),
      iconResourceSuffix: '_shortcut',
      readLatest: () => (account: 'a', scope: 'scope-a', libraries: [labels.first]),
      clearItems: () async {},
      setItems: (items) async {
        writes.add(items);
      },
      saveOwner: (_) async {},
    );
    addTearDown(publisher.dispose);
    await publisher.queue();
    expect(writes.single.single.icon, 'abs_library_database_shortcut');
  });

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
