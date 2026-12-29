import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library/library.dart';
import 'package:backend_abs/api/library/library_settings.dart';
import 'package:backend_abs/api/library/request/library_filter.dart';
import 'package:backend_abs/api/library/request/library_sort.dart';
import 'package:backend_abs/api/me/permissions.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/components/app/library/library_filter_toolbar.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/settings_manager.dart';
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

const _books = Library(
  id: 'books',
  name: 'Books',
  displayOrder: 1,
  icon: 'book',
  mediaType: 'book',
  provider: '',
  createdAt: 0,
  settings: LibrarySettings(),
);

void main() {
  late _SortDatabase db;
  late _LibraryServer server;

  setUp(() {
    db = _SortDatabase();
    server = _LibraryServer();
  });
  tearDown(() => db.close());

  // initialize one account scope
  Future<ProviderContainer> open(String userId, {Library? library}) async {
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        currentUserProvider.overrideWith((_) => Stream.value(_user(userId))),
        absApiProvider.overrideWithValue(server.api),
        if (library != null) selectedLibraryProvider.overrideWithValue(library.toMediaLibrary(backendType: 'abs')),
      ],
    );
    addTearDown(container.dispose);
    container.listen(currentUserProvider, (_, _) {});
    await container.read(currentUserProvider.future);
    await container.read(settingsManagerProvider.notifier).ensureInitialized();
    return container;
  }

  // create an opted-in query
  LibraryItemsNotifierProvider items(String id, {String user = 'a', String type = 'book'}) {
    return libraryItemsProvider(id, sortScope: (userId: user, mediaType: type));
  }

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

  test('invalid stored pairs default without rewriting the database', () async {
    final container = await open('a');
    final settings = container.read(settingsManagerProvider.notifier);
    final values = [
      'not json',
      '{"sort":"addedAt","desc":2}',
      '{"sort":"addedAt","desc":0.0}',
      '{"sort":"unknown","desc":0}',
      '{"sort":"sequence","desc":0}',
      '{"sort":"media.duration","desc":0}',
    ];
    for (final (index, value) in values.indexed) {
      final id = 'podcasts-$index';
      await settings.setUserSetting('a', 'library_sort:$id', value);
      await container.read(items(id, type: 'podcast').future);
      expect(_sortPair(server.requests.last), (defaultLibrarySortWireValue, '1'));
      expect((await db.getUserSetting('a', 'library_sort:$id'))?.value, value);
    }
  });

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

  test('default series sorting still resets to added descending when cleared', () async {
    final container = await open('a', library: _books);
    final provider = container.read(primaryLibraryItemsQueryProvider)!.itemsProvider;
    await container.read(provider.future);
    final notifier = container.read(provider.notifier);
    final series = LibraryFilter.grouped(LibraryFilterGroup.series, 'series-id').queryValue;

    await notifier.setSort(_title, newDesc: 0);
    await notifier.setFilter(series);
    await notifier.setSort(_sequence, newDesc: 0);
    await notifier.clearFilter();

    expect(_sortPair(server.requests.last), (defaultLibrarySortWireValue, '1'));
    expect(server.requests.last.uri.queryParameters['filter'], isNull);
    expect(await db.getUserSetting('a', 'library_sort:books'), isNull);
  });

  test('stale account actions do not write and the new account uses its own opt in', () async {
    final users = StreamController<User?>();
    addTearDown(users.close);
    await db.setUserSetting('b', SettingKeys.rememberLibrarySort, 'true');
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        currentUserProvider.overrideWith((_) => users.stream),
        selectedLibraryProvider.overrideWithValue(_books.toMediaLibrary(backendType: 'abs')),
        absApiProvider.overrideWithValue(server.api),
      ],
    );
    addTearDown(container.dispose);
    final switched = Completer<void>();
    container.listen(currentUserProvider, (_, next) {
      // wait for account b
      if (next.value?.id == 'b' && !switched.isCompleted) switched.complete();
    });
    users.add(_user('a'));
    await container.read(currentUserProvider.future);
    await container.read(settingsManagerProvider.notifier).ensureInitialized();
    final accountA = items('books');
    await container.read(accountA.future);
    final requestsBeforeSwitch = server.requests.length;

    users.add(_user('b'));
    await switched.future;
    await container.read(accountA.notifier).setSort(_size, newDesc: 0);

    expect(server.requests, hasLength(requestsBeforeSwitch));
    expect(await db.getUserSetting('a', 'library_sort:books'), isNull);
    expect(await db.getUserSetting('b', 'library_sort:books'), isNull);
    expect(
      container.read(primaryLibraryItemsQueryProvider)?.itemsProvider,
      libraryItemsProvider('books', initialCollapseSeries: 0, sortScope: (userId: 'b', mediaType: 'book')),
    );
  });

  test('filtering, refreshing and paging preserve the active preference', () async {
    final container = await open('a');
    final provider = items('books');
    server.total = 40;
    await container.read(provider.future);
    final notifier = container.read(provider.notifier);
    await notifier.setSort(_title, newDesc: 0);
    final stored = (await db.getUserSetting('a', 'library_sort:books'))?.value;
    server.requests.clear();
    await notifier.setFilter('issues');
    await notifier.refresh();
    await notifier.fetchNextPage();
    await notifier.clearFilter();

    expect(server.requests.map(_sortPair), List.filled(4, (_title, '0')));
    expect(server.requests.map((request) => request.uri.queryParameters['page']), ['0', '0', '1', '0']);
    expect((await db.getUserSetting('a', 'library_sort:books'))?.value, stored);
  });

  test('the newest rapid selection wins after requests complete out of order', () async {
    final container = await open('a');
    final provider = items('books');
    final listener = container.listen(provider, (_, _) {});
    addTearDown(listener.close);
    await container.read(provider.future);

    final firstRequestStarted = Completer<void>();
    final releaseRequest = Completer<void>();
    final secondRequestFinished = Completer<void>();
    server.beforeResponse = (query) async {
      // complete the newer request first
      if (query.uri.queryParameters['sort'] == _title) {
        firstRequestStarted.complete();
        await releaseRequest.future;
      } else if (!secondRequestFinished.isCompleted) {
        secondRequestFinished.complete();
      }
    };

    final notifier = container.read(provider.notifier);
    final first = notifier.setSort(_title, newDesc: 1);
    await firstRequestStarted.future;
    final second = notifier.setSort(_size, newDesc: 0);
    await secondRequestFinished.future;
    releaseRequest.complete();
    await Future.wait([first, second]);

    expect(container.read(provider).requireValue.sort, _size);
    expect((await db.getUserSetting('a', 'library_sort:books'))?.value, jsonEncode({'sort': _size, 'desc': 0}));

    server.requests.clear();
    container.invalidate(provider);
    expect((await container.read(provider.future)).sort, _size);
    expect(_sortPair(server.requests.single), (_size, '0'));
  });

  test('failed writes do not block sorting and failed requests do not block saving', () async {
    final container = await open('a');
    final provider = items('books');
    await container.read(provider.future);
    final notifier = container.read(provider.notifier);
    db.failWrites = true;
    await notifier.setSort(_title, newDesc: 0);
    expect(container.read(provider).requireValue.sort, _title);
    expect(await db.getUserSetting('a', 'library_sort:books'), isNull);
    container.invalidate(provider);
    expect((await container.read(provider.future)).sort, defaultLibrarySortWireValue);

    db.failWrites = false;
    server.fail = true;
    await container.read(provider.notifier).setSort(_size, newDesc: 1);
    expect(container.read(provider).requireValue.error, isNotNull);
    expect((await db.getUserSetting('a', 'library_sort:books'))?.value, jsonEncode({'sort': _size, 'desc': 1}));
  });

  test('primary queries persist sorting only when the account opts in', () async {
    await db.setUserSetting('a', 'library_sort:books', jsonEncode({'sort': _title, 'desc': 0}));
    final disabled = await open('a', library: _books);
    final disabledQuery = disabled.read(primaryLibraryItemsQueryProvider)?.itemsProvider;
    expect(disabledQuery, libraryItemsProvider('books', initialCollapseSeries: 0));
    expect((await disabled.read(disabledQuery!.future)).sort, defaultLibrarySortWireValue);
    await disabled.read(disabledQuery.notifier).setSort(_size, newDesc: 1);
    expect((await db.getUserSetting('a', 'library_sort:books'))?.value, jsonEncode({'sort': _title, 'desc': 0}));

    await db.setUserSetting('b', SettingKeys.rememberLibrarySort, 'true');
    await db.setUserSetting('b', 'library_sort:books', jsonEncode({'sort': _title, 'desc': 0}));
    final enabled = await open('b', library: _books);
    final enabledQuery = enabled.read(primaryLibraryItemsQueryProvider)?.itemsProvider;
    expect(
      enabledQuery,
      libraryItemsProvider('books', initialCollapseSeries: 0, sortScope: (userId: 'b', mediaType: 'book')),
    );
    expect((await enabled.read(enabledQuery!.future)).sort, _title);
    await enabled.read(enabledQuery.notifier).setSort(_size, newDesc: 1);
    expect((await db.getUserSetting('b', 'library_sort:books'))?.value, jsonEncode({'sort': _size, 'desc': 1}));

    final unscoped = libraryItemsProvider('books', initialCollapseSeries: 0);
    final disabledAgain = Completer<void>();
    final queryListener = enabled.listen(primaryLibraryItemsQueryProvider, (_, next) {
      // wait for the reactive toggle
      if (next?.itemsProvider == unscoped && !disabledAgain.isCompleted) disabledAgain.complete();
    });
    addTearDown(queryListener.close);
    await enabled.read(settingsManagerProvider.notifier).setUserSetting('b', SettingKeys.rememberLibrarySort, false);
    await disabledAgain.future.timeout(const Duration(seconds: 2));

    expect(enabled.read(primaryLibraryItemsQueryProvider)?.itemsProvider, unscoped);
    expect((await enabled.read(unscoped.future)).sort, defaultLibrarySortWireValue);
    expect((await db.getUserSetting('b', 'library_sort:books'))?.value, jsonEncode({'sort': _size, 'desc': 1}));
  });

  for (final (name, collapse, interruption, rememberSort) in [
    ('filter links reuse the primary query with collapse series false', false, null, true),
    ('filter links reuse the primary query with collapse series true', true, null, true),
    ('default filter links reuse the primary query', false, null, false),
    ('default filter links preserve collapse series', true, null, false),
    ('filter links abort when the account changes during the initial request', false, _LinkInterruption.request, true),
    (
      'filter links abort when the account invalidates during the filter request',
      false,
      _LinkInterruption.filterRequest,
      true,
    ),
    ('filter links surface initial failures for the current account', false, _LinkInterruption.failure, true),
    (
      'filter links show feedback and stay on the source screen on filter failure',
      false,
      _LinkInterruption.filterFailure,
      true,
    ),
    (
      'default filter links show feedback and stay on the source screen on filter failure',
      false,
      _LinkInterruption.filterFailure,
      false,
    ),
    ('default filter links surface initial failures', false, _LinkInterruption.failure, false),
    ('default filter links abort when the account changes', false, _LinkInterruption.request, false),
    ('default filter links abort when invalidated', false, _LinkInterruption.filterRequest, false),
  ]) {
    testWidgets(name, (tester) async {
      final filter = LibraryFilter.grouped(LibraryFilterGroup.series, 'series-id').queryValue;
      final users = StreamController<User?>();
      final container = ProviderContainer.test(
        retry: (_, _) => null,
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          absApiProvider.overrideWithValue(server.api),
          currentUserProvider.overrideWith((_) => users.stream),
          selectedLibraryProvider.overrideWithValue(_books.toMediaLibrary(backendType: 'abs')),
          libraryFilterDataProvider('books').overrideWith((_) => null),
          serverStatusProvider.overrideWith((_) => Stream.value(true)),
        ],
      );
      await tester.runAsync(() async {
        await db.setUserSetting('a', SettingKeys.collapseSeries, '$collapse');
        if (rememberSort) {
          await db.setUserSetting('a', SettingKeys.rememberLibrarySort, 'true');
        }
        await db.setUserSetting('a', 'library_sort:books', jsonEncode({'sort': _title, 'desc': 0}));
        container.listen(currentUserProvider, (_, _) {});
        users.add(_user('a'));
        await container.read(currentUserProvider.future);
        await container.read(settingsManagerProvider.notifier).ensureInitialized();
      });

      late Future<void> Function() openFilter;
      final router = GoRouter(
        initialLocation: '/start',
        routes: [
          GoRoute(
            path: '/start',
            builder: (_, _) => Consumer(
              builder: (context, ref, _) {
                openFilter = () => openLibraryWithFilter(context, ref, filter: filter);
                return const Scaffold(body: SizedBox.shrink());
              },
            ),
          ),
          GoRoute(
            path: '/',
            builder: (_, _) => const Scaffold(body: LibraryView(usePrimaryQuery: true)),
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
        if (interruption == _LinkInterruption.failure || interruption == _LinkInterruption.filterFailure) {
          final failFiltered = interruption == _LinkInterruption.filterFailure;
          server.beforeResponse = (request) async {
            server.fail = !failFiltered || request.uri.queryParameters['filter'] != null;
          };
          await tester.runAsync(() => expectLater(openFilter(), completes));
          await tester.pump();
          expect(router.routeInformationProvider.value.uri.path, '/start');
          final context = tester.element(find.byType(Scaffold));
          final errorMessage = context.l10n.errorLoadingNamedContent(context.l10n.libraryItems);
          expect(find.widgetWithText(SnackBar, errorMessage), findsOneWidget);
          if (failFiltered) {
            final query = container.read(primaryLibraryItemsQueryProvider)!.itemsProvider;
            expect(container.read(query).requireValue.error, isNotNull);
          }
          expect(server.requests, hasLength(failFiltered ? 2 : 1));
          return;
        }

        if (interruption != null) {
          final waitForFilter = interruption == _LinkInterruption.filterRequest;
          await tester.runAsync(() async {
            final blocked = Completer<void>();
            final release = Completer<void>();
            Future<void> hold() {
              if (!blocked.isCompleted) blocked.complete();
              return release.future;
            }

            server.beforeResponse = (request) async {
              if (!waitForFilter || request.uri.queryParameters['filter'] != null) await hold();
            };
            server.fail = !waitForFilter;
            final navigation = expectLater(openFilter(), completes);
            await blocked.future;
            if (waitForFilter) {
              await db.setActiveUserId('b');
              expect(container.read(currentUserProvider).requireValue?.id, 'a');
            } else {
              final switched = Completer<void>();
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
          await tester.pump();
          expect(router.routeInformationProvider.value.uri.path, '/start');
          expect(find.byType(SnackBar), findsNothing);
          expect(server.requests, hasLength(waitForFilter ? 2 : 1));
          return;
        }

        await tester.runAsync(openFilter);
        await tester.pumpAndSettle();
        final query = container.read(primaryLibraryItemsQueryProvider)?.itemsProvider;
        expect(
          query,
          libraryItemsProvider(
            'books',
            initialCollapseSeries: collapse ? 1 : 0,
            sortScope: rememberSort ? (userId: 'a', mediaType: 'book') : null,
          ),
        );
        final toolbar = tester.widget<LibraryFilterToolbar>(find.byType(LibraryFilterToolbar));
        expect(toolbar.activeFilter, filter);
        final expectedSort = rememberSort ? (_title, '0') : (defaultLibrarySortWireValue, '1');
        expect((toolbar.activeSort, '${toolbar.activeSortDesc}'), expectedSort);
        expect(server.requests.map(_sortPair), [expectedSort, expectedSort]);
        final expectedCollapse = collapse ? '1' : '0';
        expect(server.requests.map((request) => request.uri.queryParameters['collapseseries']), [
          expectedCollapse,
          expectedCollapse,
        ]);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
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

enum _LinkInterruption { request, filterRequest, failure, filterFailure }

// read sent sorting
(String?, String?) _sortPair(RequestOptions request) {
  return (request.uri.queryParameters['sort'], request.uri.queryParameters['desc']);
}

// create a test account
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
  // open isolated settings storage
  _SortDatabase() : super.connect(DatabaseConnection(NativeDatabase.memory()));

  bool failWrites = false;
  Future<void>? _closing;

  @override
  // share teardown safely
  Future<void> close() => _closing ??= super.close();

  @override
  // simulate sort storage failure
  Future<void> setUserSetting(String userId, String key, String value) async {
    if (failWrites && key.startsWith('library_sort:')) throw StateError('storage unavailable');
    await super.setUserSetting(userId, key, value);
  }
}

class _LibraryServer {
  // record controllable requests
  _LibraryServer() {
    final dio = Dio(BaseOptions(baseUrl: 'https://test.invalid'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) async {
          requests.add(request);
          await beforeResponse?.call(request);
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
