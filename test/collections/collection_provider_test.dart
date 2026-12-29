import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/provider/common/collection_provider.dart';

import 'collection_test_support.dart';

void main() {
  test('socket synchronization fetches only the changed collection after a full index load', () async {
    final server = CollectionTestServer([for (var index = 0; index < 121; index++) collection('List $index')]);
    final container = server.container();
    addTearDown(container.dispose);
    final notifier = container.read(collectionsProvider('library').notifier);
    await notifier.ensureAllLoaded();
    server.requests.clear();
    server.collections[120] = server.collections[120].copyWith(name: 'Renamed', lastUpdate: 2);

    await notifier.synchronizeCollection('List 120');
    expect(server.requests, hasLength(1));
    expect(server.requests.single.path, '/api/collections/List%20120');
    expect(server.requests.single.extra['skipCacheOnError'], isTrue);
    final items = container.read(collectionsProvider('library')).requireValue.items;
    expect(items.last.name, 'Renamed');
    expect(items, hasLength(121));
  });

  test('authenticated socket synchronization removes a collection that is no longer accessible', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    server.readStatusById['a'] = 403;

    await container.read(collectionsProvider('library').notifier).synchronizeCollection('a');
    expect(container.read(collectionsProvider('library')).requireValue.items, isEmpty);
  });

  test('an older socket lookup cannot overwrite a newer confirmed mutation', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    final notifier = container.read(collectionsProvider('library').notifier);
    final started = Completer<void>();
    final gate = Completer<void>();
    server.beforeRead = () {
      started.complete();
      return gate.future;
    };

    final update = notifier.synchronizeCollection('a');
    await started.future;
    notifier.applyServerUpdate(collection('a', revision: 3));
    gate.complete();
    await update;
    expect(container.read(collectionsProvider('library')).requireValue.items.single.lastUpdate, 3);
  });

  test('creation publishes the confirmed list beyond the loaded page without a full reload', () async {
    final server = CollectionTestServer([for (var index = 0; index < 121; index++) collection('List $index')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    server.requests.clear();

    final created = await container
        .read(collectionsProvider('library').notifier)
        .createCollection(name: 'New list', bookIds: ['book']);
    final loaded = container.read(collectionsProvider('library')).requireValue;
    expect(loaded.items.any((item) => item.id == created.id), isTrue);
    expect(loaded.hasNextPage, isTrue);
    expect(server.requests, hasLength(1));
    expect(server.requests.single.method, 'POST');
  });

  test('individual lists beyond the first page are fetched directly', () async {
    final server = CollectionTestServer([for (var index = 0; index < 121; index++) collection('List $index')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    server.requests.clear();

    final item = await container.read(collectionByIdProvider('library', 'List 120').future);
    expect(item.id, 'List 120');
    expect(server.requests.single.path, '/api/collections/List%20120');
    expect(container.read(collectionsProvider('library')).requireValue.items, hasLength(20));
  });

  test('complete-index consumers explicitly load later pages', () async {
    final server = CollectionTestServer([for (var index = 0; index < 121; index++) collection('List $index')]);
    final container = server.container();
    addTearDown(container.dispose);

    await container.read(collectionsProvider('library').notifier).ensureAllLoaded();
    final state = container.read(collectionsProvider('library')).requireValue;
    expect(state.items, hasLength(121));
    expect(state.hasNextPage, isFalse);
    expect(server.requests, hasLength(7));
  });

  test('socket updates clear a previous refresh failure', () async {
    final server = CollectionTestServer([collection('List')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    final notifier = container.read(collectionsProvider('library').notifier);

    server.failReads = true;
    await notifier.refresh(requireServer: true);
    expect(container.read(collectionsProvider('library')).requireValue.error, isNotNull);

    notifier.applyServerUpdate(collection('List', revision: 2));
    final updated = container.read(collectionsProvider('library')).requireValue;
    expect(updated.items.single.lastUpdate, 2);
    expect(updated.error, isNull);
    expect(updated.stackTrace, isNull);
  });

  test('overlapping scroll requests fetch the next page once', () async {
    final server = CollectionTestServer([for (var index = 0; index < 21; index++) collection('List $index')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    final notifier = container.read(collectionsProvider('library').notifier);

    await Future.wait([notifier.loadNextPage(), notifier.loadNextPage()]);
    expect(server.requests, hasLength(2));
    expect(container.read(collectionsProvider('library')).requireValue.items, hasLength(21));
  });

  test('a socket change during initial loading retries without a stale cache fallback', () async {
    final server = CollectionTestServer([collection('a')]);
    final started = Completer<void>();
    final gate = Completer<void>();
    server.beforeRead = () async {
      if (!started.isCompleted) {
        started.complete();
        await gate.future;
      }
    };
    final container = server.container();
    addTearDown(container.dispose);
    final loading = container.read(collectionsProvider('library').future);
    await started.future;
    server.collections[0] = collection('a', books: [testBook], revision: 2);
    container.read(collectionsProvider('library').notifier).applyServerUpdate(server.collections[0]);
    gate.complete();
    expect((await loading).items.single.lastUpdate, 2);
    expect(server.requests, hasLength(2));
    expect(server.requests.last.extra['noCache'], isTrue);
    expect(server.requests.last.extra['skipCacheOnError'], isTrue);
  });

  test('initial loading fetches one page and scrolling appends later pages', () async {
    final server = CollectionTestServer([for (var index = 0; index < 121; index++) collection('List $index')]);
    final container = server.container();
    addTearDown(container.dispose);

    final first = await container.read(collectionsProvider('library').future);
    expect(first.items, hasLength(20));
    expect(first.totalItems, 121);
    expect(first.hasNextPage, isTrue);
    expect(server.requests, hasLength(1));

    final notifier = container.read(collectionsProvider('library').notifier);
    await notifier.loadNextPage();
    expect(container.read(collectionsProvider('library')).requireValue.items, hasLength(40));
    await notifier.ensureAllLoaded();
    final complete = container.read(collectionsProvider('library')).requireValue;
    expect(complete.items, hasLength(121));
    expect(complete.hasNextPage, isFalse);
    expect(server.requests, hasLength(7));
  });

  test('refresh retains the previous lists while loading', () async {
    final server = CollectionTestServer([
      collection('a', books: [testBook, otherBook]),
    ]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    server.beforeRead = () => gate.future;
    final refresh = container.read(collectionsProvider('library').notifier).refresh();
    final during = container.read(collectionsProvider('library'));
    expect(during.isLoading, isFalse);
    expect(during.requireValue.items, original.items);
    gate.complete();
    await refresh;
  });

  test('socket changes update lists without a list request', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    server.requests.clear();
    final notifier = container.read(collectionsProvider('library').notifier);
    notifier.applyServerUpdate(collection('b', books: [testBook, otherBook]));
    notifier.applyServerUpdate(collection('a').copyWith(name: 'Renamed'));
    expect(container.read(collectionsProvider('library')).requireValue.items.map((item) => item.name), [
      'Renamed',
      'b',
    ]);
    notifier.applyServerRemoval('b');
    expect(container.read(collectionsProvider('library')).requireValue.items.single.name, 'Renamed');
    expect(server.requests, isEmpty);
  });

  test('an old refresh cannot overwrite a socket update', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    final readStarted = Completer<void>();
    server.beforeRead = () {
      if (!readStarted.isCompleted) readStarted.complete();
      return gate.future;
    };
    final notifier = container.read(collectionsProvider('library').notifier);
    final refresh = notifier.refresh();
    await readStarted.future;
    notifier.applyServerUpdate(collection('a', books: [testBook, otherBook], revision: 2));
    gate.complete();
    await refresh;
    expect(container.read(collectionsProvider('library')).requireValue.items.single.lastUpdate, 2);
  });

  test('a change arriving during removal validation aborts the save', () async {
    final server = CollectionTestServer([
      collection('a', books: [testBook, otherBook]),
    ]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    final readStarted = Completer<void>();
    server.beforeRead = () {
      if (!readStarted.isCompleted) readStarted.complete();
      return gate.future;
    };
    final notifier = container.read(collectionsProvider('library').notifier);
    final save = notifier.updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {});
    final rejected = expectLater(save, throwsException);
    await readStarted.future;
    server.collections[0] = collection('a', books: [testBook], revision: 2);
    final changed = notifier.refresh(withLoading: false, invalidatePending: true);
    gate.complete();
    await Future.wait([rejected, changed]);
    expect(server.requests.where((request) => request.method == 'POST'), isEmpty);
    expect(container.read(collectionsProvider('library')).requireValue.items.single.lastUpdate, 2);
  });

  test('a server change invalidates an older refresh and coalesces subsequent refreshes', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    final readStarted = Completer<void>();
    server.beforeRead = () {
      if (!readStarted.isCompleted) readStarted.complete();
      return gate.future;
    };
    final notifier = container.read(collectionsProvider('library').notifier);
    server.requests.clear();
    final oldRefresh = notifier.refresh(withLoading: false);
    await readStarted.future;
    server.collections[0] = collection('a', books: [testBook, otherBook], revision: 2);
    final changed = notifier.refresh(withLoading: false, invalidatePending: true);
    final repeated = notifier.refresh(withLoading: false, invalidatePending: true);
    gate.complete();
    await Future.wait([oldRefresh, changed, repeated]);
    expect(container.read(collectionsProvider('library')).requireValue.items.single.lastUpdate, 2);
    expect(server.requests, hasLength(2));
  });

  test('disposing during background synchronization does not cause an unhandled error', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    final original = await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    server.beforeRead = () => gate.future;
    final notifier = container.read(collectionsProvider('library').notifier);
    await notifier.updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'a'});
    final background = notifier.refresh(withLoading: false, requireServer: true);
    container.dispose();
    gate.complete();
    await background;
  });

  test('applies multiple edits and synchronizes once after the batch', () async {
    final server = CollectionTestServer([
      collection('remove', books: [testBook, otherBook]),
      collection('add'),
    ]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    server.requests.clear();
    await container
        .read(collectionsProvider('library').notifier)
        .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'add'});
    expect(server.requests.map((request) => request.uri.path), [
      '/api/collections/remove',
      '/api/collections/add',
      '/api/collections/remove/batch/remove',
      '/api/collections/add/batch/add',
      '/api/libraries/library/collections',
    ]);
    expect(
      server.requests
          .where((request) => request.method == 'GET')
          .every((request) => request.extra['noCache'] == true && request.extra['skipCacheOnError'] == true),
      isTrue,
    );
    final state = container.read(collectionsProvider('library')).requireValue;
    expect(state.items.singleWhere((item) => item.id == 'remove').items!.map((book) => book.id), ['other']);
    expect(state.items.singleWhere((item) => item.id == 'add').items!.map((book) => book.id), ['book']);
  });

  test('removing the book from its last collection leaves no memberships', () async {
    final server = CollectionTestServer([
      collection('last', books: [testBook, otherBook]),
    ]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    await container
        .read(collectionsProvider('library').notifier)
        .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {});
    expect(container.read(collectionsProvider('library')).requireValue.items.single.items, [otherBook]);
  });

  test('a no-op does not request or mutate data', () async {
    final server = CollectionTestServer([
      collection('keep', books: [testBook]),
    ]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    server.requests.clear();
    await container
        .read(collectionsProvider('library').notifier)
        .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'keep'});
    expect(server.requests, isEmpty);
  });

  test('a concurrent edit aborts all writes and publishes fresh data', () async {
    final server = CollectionTestServer([
      collection('a', books: [testBook, otherBook]),
      collection('b'),
    ]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    server.collections[0] = collection('a', books: [testBook], revision: 2);
    await expectLater(
      container
          .read(collectionsProvider('library').notifier)
          .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'b'}),
      throwsException,
    );
    expect(server.requests.where((request) => request.method == 'POST'), isEmpty);
    expect(container.read(collectionsProvider('library')).requireValue.items.first.lastUpdate, 2);
  });

  test('changes to untouched collections are preserved', () async {
    final server = CollectionTestServer([collection('a'), collection('b')]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    server.collections[1] = collection('b', books: [testBook], revision: 2);
    await container
        .read(collectionsProvider('library').notifier)
        .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'a'});
    expect(server.requests.where((request) => request.method == 'POST').map((request) => request.uri.path), [
      '/api/collections/a/batch/add',
    ]);
    await container.read(collectionsProvider('library').notifier).refresh(withLoading: false, requireServer: true);
    expect(container.read(collectionsProvider('library')).requireValue.items.last.items, [testBook]);
  });

  test('deleted or incomplete targets abort the entire batch', () async {
    for (final deleted in [true, false]) {
      final server = CollectionTestServer([
        collection('a', books: [testBook, otherBook]),
        collection('b'),
      ]);
      final container = server.container();
      addTearDown(container.dispose);
      final original = await container.read(collectionsProvider('library').future);
      if (deleted) {
        server.collections.removeAt(0);
      } else {
        server.collections[0] = collection('a', books: null);
      }
      await expectLater(
        container
            .read(collectionsProvider('library').notifier)
            .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'b'}),
        throwsException,
      );
      expect(server.requests.where((request) => request.method == 'POST'), isEmpty);
    }
  });

  test('preflight failure sends no removals', () async {
    final server = CollectionTestServer([
      collection('a', books: [testBook, otherBook]),
    ]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    server.failReads = true;
    await expectLater(
      container
          .read(collectionsProvider('library').notifier)
          .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {}),
      throwsException,
    );
    expect(server.requests.where((request) => request.method == 'POST'), isEmpty);
  });

  test('partial failure retains successful changes and reloads actual memberships', () async {
    final server = CollectionTestServer([collection('a'), collection('b')])..failIds.add('b');
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    await expectLater(
      container
          .read(collectionsProvider('library').notifier)
          .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'a', 'b'}),
      throwsA(predicate((error) => error.toString().contains('1 of 2'))),
    );
    final state = container.read(collectionsProvider('library')).requireValue;
    expect(state.items[0].items, [testBook]);
    expect(state.items[1].items, isEmpty);
    expect(server.requests.where((request) => request.method == 'GET').length, 2);
  });

  test('background reconciliation failure retains a confirmed addition', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    server.beforeMutation = () async {
      server.failReads = true;
    };
    final notifier = container.read(collectionsProvider('library').notifier);
    await notifier.updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'a'});
    await notifier.refresh(withLoading: false, requireServer: true);
    final state = container.read(collectionsProvider('library')).requireValue;
    expect(state.items.single.items, [testBook]);
    expect(state.error, isNotNull);
  });

  test('an addition completes before background collection synchronization', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    server.beforeRead = () => gate.future;
    server.requests.clear();
    final notifier = container.read(collectionsProvider('library').notifier);
    await notifier
        .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'a'})
        .timeout(const Duration(seconds: 5));
    expect(container.read(collectionsProvider('library')).requireValue.items.single.items, [testBook]);
    expect(server.requests.first.method, 'POST');
    gate.complete();
    await notifier.refresh(withLoading: false, requireServer: true);
    expect(server.requests.where((request) => request.method == 'GET').length, 1);
  });

  test('concurrent additions to other books are preserved in the returned collection', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    server.collections[0] = collection('a', books: [otherBook], revision: 2);
    await container
        .read(collectionsProvider('library').notifier)
        .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'a'});
    expect(container.read(collectionsProvider('library')).requireValue.items.single.items, [otherBook, testBook]);
    await container.read(collectionsProvider('library').notifier).refresh(withLoading: false, requireServer: true);
  });

  test('overlapping equivalent refreshes share a request', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    server.beforeRead = () => gate.future;
    server.requests.clear();
    final notifier = container.read(collectionsProvider('library').notifier);
    final first = notifier.refresh(withLoading: false, requireServer: true);
    final second = notifier.refresh(withLoading: false, requireServer: true);
    gate.complete();
    await Future.wait([first, second]);
    expect(server.requests.length, 1);
  });

  test('a pre-mutation refresh cannot overwrite the confirmed addition', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    final readStarted = Completer<void>();
    server.beforeRead = () {
      if (!readStarted.isCompleted) readStarted.complete();
      return gate.future;
    };
    final notifier = container.read(collectionsProvider('library').notifier);
    final oldRefresh = notifier.refresh(withLoading: false, requireServer: true);
    await readStarted.future;
    await notifier.updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'a'});
    final snapshots = <List<String>>[];
    final subscription = container.listen(collectionsProvider('library'), (_, next) {
      snapshots.add(next.requireValue.items.single.items!.map((book) => book.id).toList());
    });
    gate.complete();
    await oldRefresh;
    await notifier.refresh(withLoading: false, requireServer: true);
    expect(snapshots.every((ids) => ids.contains('book')), isTrue);
    expect(container.read(collectionsProvider('library')).requireValue.items.single.items, [testBook]);
    subscription.close();
  });

  test('bulk additions still synchronize after an older refresh', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    final readStarted = Completer<void>();
    final mutationStarted = Completer<void>();
    server.beforeRead = () {
      if (!readStarted.isCompleted) readStarted.complete();
      return gate.future;
    };
    server.beforeMutation = () async {
      mutationStarted.complete();
    };
    final notifier = container.read(collectionsProvider('library').notifier);
    final oldRefresh = notifier.refresh(withLoading: false);
    await readStarted.future;
    final addition = notifier.addBooksToCollection('a', bookIds: ['book']);
    await mutationStarted.future;
    await Future<void>.delayed(Duration.zero);
    gate.complete();
    await Future.wait([oldRefresh, addition]);
    expect(container.read(collectionsProvider('library')).requireValue.items.single.items, [testBook]);
  });

  test('a loading refresh during submission preserves the confirmed addition', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    final mutationGate = Completer<void>();
    final mutationStarted = Completer<void>();
    server.beforeMutation = () {
      mutationStarted.complete();
      return mutationGate.future;
    };
    final notifier = container.read(collectionsProvider('library').notifier);
    final addition = notifier.updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {'a'});
    await mutationStarted.future;
    final readGate = Completer<void>();
    server.beforeRead = () => readGate.future;
    final refresh = notifier.refresh(requireServer: true);
    mutationGate.complete();
    try {
      await addition.timeout(const Duration(seconds: 2));
      expect(container.read(collectionsProvider('library')).requireValue.items.single.items, [testBook]);
    } finally {
      readGate.complete();
      await refresh;
      await notifier.refresh(withLoading: false, requireServer: true);
    }
  });

  test('fresh synchronization does not share a refresh that allows an offline fallback', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container();
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    final gate = Completer<void>();
    server.beforeRead = () => gate.future;
    server.requests.clear();
    final notifier = container.read(collectionsProvider('library').notifier);
    final cached = notifier.refresh(withLoading: false, forceServer: false);
    final fresh = notifier.refresh(withLoading: false, requireServer: true);
    gate.complete();
    await Future.wait([cached, fresh]);
    expect(server.requests.length, 2);
    expect(server.requests.last.extra['skipCacheOnError'], isTrue);
    expect(server.requests.last.extra['noCache'], isTrue);
  });

  test('permission denial sends no request', () async {
    final server = CollectionTestServer([collection('a')]);
    final container = server.container(allowed: false);
    addTearDown(container.dispose);
    await container.read(collectionsProvider('library').future);
    server.requests.clear();
    await expectLater(
      container
          .read(collectionsProvider('library').notifier)
          .updateBookMemberships(bookId: 'book', original: server.collections, selectedIds: {'a'}),
      throwsException,
    );
    expect(server.requests, isEmpty);
  });

  test('unknown membership never sends a destructive request', () async {
    final server = CollectionTestServer([collection('a', books: null)]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    await container
        .read(collectionsProvider('library').notifier)
        .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {});
    expect(server.requests.where((request) => request.method == 'POST'), isEmpty);
  });

  test('removing the only book leaves an empty collection', () async {
    final server = CollectionTestServer([
      collection('a', books: [testBook]),
    ]);
    final container = server.container();
    addTearDown(container.dispose);
    final original = await container.read(collectionsProvider('library').future);
    await container
        .read(collectionsProvider('library').notifier)
        .updateBookMemberships(bookId: 'book', original: original.items, selectedIds: {});
    expect(server.collections.single.items, isEmpty);
    expect(container.read(collectionsProvider('library')).requireValue.items.single.items, isEmpty);
  });
}
