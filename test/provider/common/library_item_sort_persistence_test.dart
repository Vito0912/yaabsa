import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/api/library/library.dart';
import 'package:yaabsa/api/library/library_settings.dart';
import 'package:yaabsa/api/library/request/library_filter.dart';
import 'package:yaabsa/api/library/request/library_sort.dart';
import 'package:yaabsa/api/me/permissions.dart';
import 'package:yaabsa/api/me/user.dart';
import 'package:yaabsa/api/routes/abs_api.dart';
import 'package:yaabsa/components/app/library/library_filter_toolbar.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/primary_library_items_query.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/main/library_view.dart';
import 'package:yaabsa/util/item_view_navigation.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/setting_key.dart';

final _title = LibrarySortValue.title.wireValue;
final _size = LibrarySortValue.size.wireValue;
final _sequence = LibrarySortValue.sequence.wireValue;

// exercise the request and database boundaries together
void main() {
  late _SortDatabase db;
  late _LibraryServer server;

  // start each test with independent storage and requests
  setUp(() {
    db = _SortDatabase();
    server = _LibraryServer();
  });
  tearDown(() => db.close());

  // start a fresh provider scope against existing local storage
  Future<ProviderContainer> open(String userId) async {
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        currentUserProvider.overrideWith((_) => Stream.value(_user(userId))),
        absApiProvider.overrideWithValue(server.api),
      ],
    );
    // activate the account stream before awaiting it
    container.listen(currentUserProvider, (_, _) {});
    await container.read(currentUserProvider.future);
    return container;
  }

  // match the primary tab's persisted query scope
  LibraryItemsNotifierProvider items(String id, {String user = 'a', String type = 'book'}) {
    return libraryItemsProvider(id, sortScope: (userId: user, mediaType: type));
  }

  // restore a complete sort pair on the first request
  test('each library and account keeps its own field and direction', () async {
    final initial = await open('a');
    final books = items('books');
    final podcasts = items('podcasts', type: 'podcast');
    await initial.read(books.future);
    await initial.read(podcasts.future);
    await initial.read(books.notifier).setSort(_title, newDesc: 1);
    await initial.read(books.notifier).setSort(_title, newDesc: 0);
    await initial.read(podcasts.notifier).setSort(_size, newDesc: 1);

    server.requests.clear();
    final reopened = await open('a');
    expect((await reopened.read(books.future)).sort, _title);
    expect((await reopened.read(podcasts.future)).sort, _size);
    final other = await open('b');
    await other.read(items('books', user: 'b').future);

    expect(server.requests.map(_sortPair), [(_title, '0'), (_size, '1'), (defaultLibrarySortWireValue, '1')]);
    expect(await db.getUserSetting('b', 'library_sort:books'), isNull);
  });

  // keep contextual ordering out of storage and clear it in one request
  test('sequence is temporary and restores the saved ordinary query', () async {
    final container = await open('a');
    final provider = items('books');
    await container.read(provider.future);
    final notifier = container.read(provider.notifier);
    final series = LibraryFilter.grouped(LibraryFilterGroup.series, 'series-id').queryValue;
    await notifier.setFilter(series);
    await notifier.setSort(_title, newDesc: 0);
    final row = await db.getUserSetting('a', 'library_sort:books');

    await notifier.setSort(_sequence, newDesc: 0);
    expect(_sortPair(server.requests.last), (_sequence, '0'));
    expect(server.requests.last.uri.queryParameters['filter'], series);
    expect((await db.getUserSetting('a', 'library_sort:books'))?.value, row?.value);

    server.requests.clear();
    await notifier.clearFilter();
    expect(_sortPair(server.requests.single), (_title, '0'));
    expect(server.requests.single.uri.queryParameters['filter'], isNull);
    await notifier.setFilter(series);
    await notifier.setSort(_sequence, newDesc: 0);
    final reopened = await open('a');
    expect((await reopened.read(provider.future)).sort, _title);
    expect(server.requests.last.uri.queryParameters['filter'], isNull);

    final fresh = items('fresh');
    await container.read(fresh.future);
    await container.read(fresh.notifier).setFilter(series);
    await container.read(fresh.notifier).setSort(_sequence, newDesc: 0);
    await container.read(fresh.notifier).clearFilter();
    expect(_sortPair(server.requests.last), (defaultLibrarySortWireValue, '1'));
    expect(await db.getUserSetting('a', 'library_sort:fresh'), isNull);
  });

  // exercise raw persisted values before the first data request
  test('invalid stored pairs default without rewriting the database', () async {
    final container = await open('a');
    final values = [
      'not json',
      '{"sort":"addedAt","desc":2}',
      '{"sort":"addedAt","desc":0.0}',
      '{"sort":"unknown","desc":0}',
      '{"sort":"sequence","desc":0}',
      '{"sort":"media.duration","desc":0}',
    ];
    // use podcast libraries to cover a valid book-only field
    for (final (index, value) in values.indexed) {
      final id = 'podcasts-$index';
      await db.setUserSetting('a', 'library_sort:$id', value);
      await container.read(items(id, type: 'podcast').future);
      expect(_sortPair(server.requests.last), (defaultLibrarySortWireValue, '1'));
      expect((await db.getUserSetting('a', 'library_sort:$id'))?.value, value);
    }
  });

  // keep see-only issue and detail callers off the primary preference
  test('unscoped queries do not read or write the primary preference', () async {
    await db.setUserSetting('a', 'library_sort:books', jsonEncode({'sort': _title, 'desc': 0}));
    final container = await open('a');
    final issues = libraryItemsProvider('books', initialFilter: 'issues');
    final result = await container.read(issues.future);
    expect(result.sort, defaultLibrarySortWireValue);
    expect(result.filter, 'issues');
    await container.read(issues.notifier).setSort(_size, newDesc: 0);
    expect((await container.read(items('books').future)).sort, _title);
  });

  // keep in-flight selections bound to the account that made them
  test('account switch does not redirect a pending settings write', () async {
    final users = StreamController<User?>();
    addTearDown(users.close);
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        currentUserProvider.overrideWith((_) => users.stream),
        absApiProvider.overrideWithValue(server.api),
      ],
    );
    final newAccount = Completer<void>();
    // wait for the switched account before loading its query
    container.listen(currentUserProvider, (_, next) {
      // signal only after account b is active
      if (next.value?.id == 'b') newAccount.complete();
    });
    users.add(_user('a'));
    await container.read(currentUserProvider.future);
    final books = items('books');
    await container.read(books.future);

    final writeStarted = Completer<void>();
    final releaseWrite = Completer<void>();
    // pause the write until after the account switches
    db.beforeWrite = (_) async {
      writeStarted.complete();
      await releaseWrite.future;
    };
    final notifier = container.read(books.notifier);
    final pending = notifier.setSort(_title, newDesc: 0);
    await writeStarted.future;
    users.add(_user('b'));
    await newAccount.future;
    await container.read(items('books', user: 'b').future);
    expect(_sortPair(server.requests.last), (defaultLibrarySortWireValue, '1'));
    releaseWrite.complete();
    await pending;

    expect((await db.getUserSetting('a', 'library_sort:books'))?.value, jsonEncode({'sort': _title, 'desc': 0}));
    expect(await db.getUserSetting('b', 'library_sort:books'), isNull);
  });

  // preserve the current sort throughout normal reloads and paging
  test('filtering, refreshing and paging do not resave the active sort', () async {
    final container = await open('a');
    final provider = items('books');
    server.total = 40;
    await container.read(provider.future);
    final notifier = container.read(provider.notifier);
    await notifier.setSort(_title, newDesc: 0);
    // reject any writes that are not explicit sort selections
    var writes = 0;
    db.beforeWrite = (_) async => writes++;
    server.requests.clear();
    await notifier.setFilter('issues');
    await notifier.refresh();
    await notifier.fetchNextPage();
    await notifier.clearFilter();

    expect(server.requests.map(_sortPair), List.filled(4, (_title, '0')));
    expect(server.requests.map((request) => request.uri.queryParameters['page']), ['0', '0', '1', '0']);
    expect(writes, 0);
  });

  // prove storage and request completion order are independent
  test('rapid selections serialize writes and survive notifier recreation', () async {
    final container = await open('a');
    final provider = items('books');
    final listener = container.listen(provider, (_, _) {});
    addTearDown(listener.close);
    await container.read(provider.future);

    final firstWriteStarted = Completer<void>();
    final releaseWrite = Completer<void>();
    final firstRequestStarted = Completer<void>();
    final releaseRequest = Completer<void>();
    final secondRequestFinished = Completer<void>();
    final writes = <String>[];
    // hold the older write until both requests have started
    db.beforeWrite = (value) async {
      writes.add((jsonDecode(value) as Map)['sort'] as String);
      if (writes.length == 1) {
        firstWriteStarted.complete();
        await releaseWrite.future;
      }
    };
    // return the newer response first
    server.beforeResponse = (query) async {
      if (query.uri.queryParameters['sort'] == _title) {
        firstRequestStarted.complete();
        await releaseRequest.future;
      } else if (!secondRequestFinished.isCompleted) {
        secondRequestFinished.complete();
      }
    };

    final notifier = container.read(provider.notifier);
    final first = notifier.setSort(_title, newDesc: 1);
    await Future.wait([firstWriteStarted.future, firstRequestStarted.future]);
    final second = notifier.setSort(_size, newDesc: 0);
    await secondRequestFinished.future;
    expect(writes, [_title]);
    releaseRequest.complete();
    await Future<void>.delayed(Duration.zero);
    expect(container.read(provider).requireValue.sort, _size);
    server.requests.clear();
    container.invalidate(provider);
    final reload = container.read(provider.future);
    await Future<void>.delayed(Duration.zero);
    expect(server.requests, isEmpty);

    releaseWrite.complete();
    await Future.wait([first, second]);
    expect((await reload).sort, _size);
    expect(_sortPair(server.requests.single), (_size, '0'));
    expect(writes, [_title, _size]);
    expect((await db.getUserSetting('a', 'library_sort:books'))?.value, jsonEncode({'sort': _size, 'desc': 0}));
  });

  // preserve later writes and local intent when the independent paths fail
  test('failed writes do not block sorting and failed requests do not block saving', () async {
    final container = await open('a');
    final provider = items('books');
    await container.read(provider.future);
    final notifier = container.read(provider.notifier);
    // fail storage without rejecting the corresponding API request
    db.beforeWrite = (_) async => throw StateError('storage unavailable');
    await notifier.setSort(_title, newDesc: 0);
    expect(container.read(provider).requireValue.sort, _title);
    expect(await db.getUserSetting('a', 'library_sort:books'), isNull);

    db.beforeWrite = null;
    server.fail = true;
    await notifier.setSort(_size, newDesc: 1);
    expect(container.read(provider).requireValue.error, isNotNull);
    expect((await db.getUserSetting('a', 'library_sort:books'))?.value, jsonEncode({'sort': _size, 'desc': 1}));
  });

  // cover both query identities and interruptions while the link is loading
  for (final (name, collapse, interruption) in [
    ('filter links reuse the primary query with collapse series false', false, null),
    ('filter links reuse the primary query with collapse series true', true, null),
    ('filter links abort when the account changes during sort restore', false, _LinkInterruption.restore),
    ('filter links abort when the account changes during the initial request', false, _LinkInterruption.request),
    (
      'filter links abort when the account invalidates during the filter request',
      false,
      _LinkInterruption.filterRequest,
    ),
    ('filter links surface failures for the current account', false, _LinkInterruption.failure),
    ('filter links surface filter failures for the current account', false, _LinkInterruption.filterFailure),
  ]) {
    // exercise the production navigation callback with controlled boundaries
    testWidgets(name, (tester) async {
      const books = Library(
        id: 'books',
        name: 'Books',
        displayOrder: 1,
        icon: 'book',
        mediaType: 'book',
        provider: '',
        createdAt: 0,
        settings: LibrarySettings(),
      );
      final filter = LibraryFilter.grouped(LibraryFilterGroup.series, 'series-id').queryValue;
      final users = StreamController<User?>();
      final container = ProviderContainer.test(
        retry: (_, _) => null,
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          absApiProvider.overrideWithValue(server.api),
          currentUserProvider.overrideWith((_) => users.stream),
          selectedLibraryProvider.overrideWithValue(books),
          libraryFilterDataProvider('books').overrideWith((_) => null),
          serverStatusProvider.overrideWith((_) => Stream.value(true)),
        ],
      );
      // initialize local settings outside the fake clock
      await tester.runAsync(() async {
        await db.setUserSetting('a', SettingKeys.collapseSeries, '$collapse');
        await db.setUserSetting('a', 'library_sort:books', jsonEncode({'sort': _title, 'desc': 0}));
        // keep the account stream active before mounting the tab
        container.listen(currentUserProvider, (_, _) {});
        users.add(_user('a'));
        await container.read(currentUserProvider.future);
      });

      late Future<void> Function() openFilter;
      final router = GoRouter(
        initialLocation: '/start',
        routes: [
          GoRoute(
            path: '/start',
            // capture the production action in a mounted widget
            builder: (_, _) => Consumer(
              builder: (context, ref, _) {
                openFilter = () => openLibraryWithFilter(context, ref, filter: filter);
                return const SizedBox.shrink();
              },
            ),
          ),
          GoRoute(
            path: '/',
            builder: (_, _) => const Scaffold(body: LibraryView(persistSort: true)),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp.router(
            localizationsDelegates: yaabsaLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      try {
        // preserve errors from the active query
        if (interruption == _LinkInterruption.failure || interruption == _LinkInterruption.filterFailure) {
          final failFiltered = interruption == _LinkInterruption.filterFailure;
          // fail either the initial or the filtered request
          server.beforeResponse = (request) async {
            server.fail = !failFiltered || request.uri.queryParameters['filter'] != null;
          };
          await tester.runAsync(() => expectLater(openFilter(), throwsA(isA<Exception>())));
          expect(router.routeInformationProvider.value.uri.path, '/start');
          expect(server.requests, hasLength(failFiltered ? 2 : 1));
          return;
        }

        // invalidate the pending query during an account switch
        if (interruption != null) {
          final waitForFilter = interruption == _LinkInterruption.filterRequest;
          await tester.runAsync(() async {
            final blocked = Completer<void>();
            final release = Completer<void>();
            // delay the storage or request boundary until after the switch
            Future<void> hold() {
              if (!blocked.isCompleted) blocked.complete();
              return release.future;
            }

            // pause only the old account's preference lookup
            if (interruption == _LinkInterruption.restore) {
              db.beforeSortRead = (userId) async {
                if (userId == 'a') await hold();
              };
            } else {
              // let the initial page finish when testing the second request
              server.beforeResponse = (request) async {
                if (!waitForFilter || request.uri.queryParameters['filter'] != null) await hold();
              };
              server.fail = !waitForFilter;
            }
            final navigation = expectLater(openFilter(), completes);
            await blocked.future;
            // reproduce invalidation before the account stream publishes for the second request
            if (waitForFilter) {
              await db.setActiveUserId('b');
              expect(container.read(currentUserProvider).requireValue?.id, 'a');
            } else {
              final switched = Completer<void>();
              // wait for the new account before disposing the old query
              container.listen(currentUserProvider, (_, next) {
                if (next.value?.id == 'b') switched.complete();
              });
              users.add(_user('b'));
              await switched.future;
            }
            container.invalidate(libraryItemsProvider);
            release.complete();
            await navigation;
          });
          expect(router.routeInformationProvider.value.uri.path, '/start');
          expect(server.requests, hasLength(waitForFilter ? 2 : (interruption == _LinkInterruption.restore ? 0 : 1)));
          return;
        }

        await tester.runAsync(openFilter);
        await tester.pumpAndSettle();
        final query = container.read(primaryLibraryItemsQueryProvider).requireValue;
        expect(
          query,
          libraryItemsProvider(
            'books',
            initialCollapseSeries: collapse ? 1 : 0,
            sortScope: (userId: 'a', mediaType: 'book'),
          ),
        );
        final toolbar = tester.widget<LibraryFilterToolbar>(find.byType(LibraryFilterToolbar));
        expect(toolbar.activeFilter, filter);
        expect((toolbar.activeSort, toolbar.activeSortDesc), (_title, 0));
        expect(server.requests.map(_sortPair), [(_title, '0'), (_title, '0')]);
        final expectedCollapse = collapse ? '1' : '0';
        expect(server.requests.map((request) => request.uri.queryParameters['collapseseries']), [
          expectedCollapse,
          expectedCollapse,
        ]);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        // let drift close its streams outside the fake clock
        await tester.runAsync(() async {
          container.dispose();
          await users.close();
          await db.close();
        });
        await tester.pump(Duration.zero);
      }
    });
  }
}

enum _LinkInterruption { restore, request, filterRequest, failure, filterFailure }

// capture the field and direction as they were sent
(String?, String?) _sortPair(RequestOptions request) {
  return (request.uri.queryParameters['sort'], request.uri.queryParameters['desc']);
}

// keep the request account deterministic
User _user(String id) {
  return User(
    id: id,
    username: id,
    email: null,
    type: 'user',
    token: null,
    permissions: const Permissions(
      download: false,
      update: false,
      delete: false,
      upload: false,
      accessAllLibraries: true,
      accessAllTags: true,
      accessExplicitContent: true,
    ),
  );
}

class _SortDatabase extends AppDatabase {
  // hold only sort writes while using real local storage
  _SortDatabase() : super.connect(DatabaseConnection(NativeDatabase.memory()));

  Future<void> Function(String)? beforeWrite;
  Future<void> Function(String)? beforeSortRead;
  Future<void>? _closing;

  @override
  // allow widget cleanup and test teardown to share the same close
  Future<void> close() => _closing ??= super.close();

  @override
  // let tests interrupt sort restoration without delaying other settings
  Future<UserSettingEntry?> getUserSetting(String userId, String key) async {
    if (key.startsWith('library_sort:')) await beforeSortRead?.call(userId);
    return super.getUserSetting(userId, key);
  }

  @override
  // gate the write to control completion order in tests
  Future<void> setUserSetting(String userId, String key, String value) async {
    await beforeWrite?.call(value);
    await super.setUserSetting(userId, key, value);
  }
}

class _LibraryServer {
  // return empty pages while recording the actual query parameters
  _LibraryServer() {
    final dio = Dio(BaseOptions(baseUrl: 'https://test.invalid'));
    dio.interceptors.add(
      InterceptorsWrapper(
        // independently control request completion
        onRequest: (request, handler) async {
          requests.add(request);
          await beforeResponse?.call(request);
          // return a request error without touching storage
          if (fail) {
            handler.reject(DioException(requestOptions: request));
            return;
          }
          handler.resolve(Response(requestOptions: request, data: {'results': [], 'total': total}, statusCode: 200));
        },
      ),
    );
    api = ABSApi(dio: dio, interceptors: []);
  }

  final requests = <RequestOptions>[];
  late final ABSApi api;
  Future<void> Function(RequestOptions)? beforeResponse;
  bool fail = false;
  int total = 0;
}
