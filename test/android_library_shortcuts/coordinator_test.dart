import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:backend_abs/api/library/library.dart';
import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/backend_abs.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/library_shortcuts_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';
import 'package:yaabsa/util/library_shortcuts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final libraries = previewShortcutLibraries();
  final user = previewAdminUser().copyWith(
    server: Server.fromExternalAddress(externalAddress: 'https://example.invalid'),
    token: 'initial-token',
  );
  final type = libraryShortcutType(shortcutLibraryScope(user)!, libraries.last.id);

  Future<_Harness> harness({String? coldType}) async {
    final db = AppDatabase.connect(DatabaseConnection(NativeDatabase.memory()));
    await db.setGlobalSetting('activeUserId', user.id);
    await db.setUserSetting(user.id, 'selectedLibraryId', libraries.first.id);
    final profile = StreamController<User?>();
    final adapter = _LibraryAdapter(libraries);
    final dio = Dio(BaseOptions(baseUrl: user.server!.url))..httpClientAdapter = adapter;
    final actions = _Actions(coldType);
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        currentUserProvider.overrideWith((_) => profile.stream),
        activeBackendProvider.overrideWithValue(AbsBackend(dio: dio, baseUrl: user.server!.url)),
        cachedUserLibrariesProvider.overrideWith(_Catalog.new),
        libraryShortcutPublicationProvider.overrideWith((_) => null),
      ],
    );
    container.listen(activeUserIdProvider, (_, _) {});
    container.listen(currentUserProvider, (_, _) {});
    profile.add(user);
    await container.read(activeUserIdProvider.future).timeout(const Duration(seconds: 4));
    await container.read(currentUserProvider.future).timeout(const Duration(seconds: 4));
    final shortcuts = LibraryShortcuts(container, quickActions: actions, isSupported: () => true);
    addTearDown(() async {
      shortcuts.dispose();
      container.dispose();
      await profile.close();
      dio.close(force: true);
      await db.close();
    });
    return _Harness(db, container, profile, adapter, shortcuts);
  }

  test('cold initialization commits the target before the router is mounted', () async {
    final h = await harness(coldType: type);
    var navigations = 0;
    await h.shortcuts.initialize(() {
      navigations++;
    });
    expect((await h.db.getUserSetting(user.id, 'selectedLibraryId'))?.value, libraries.last.id);
    expect(navigations, 0);
    expect(h.adapter.options!.extra['noCache'], isTrue);
    expect(h.adapter.options!.extra['skipCacheOnError'], isTrue);
  });

  test('warm activation accepts a refreshed profile and resets home before navigating', () async {
    final h = await harness();
    await h.shortcuts.initialize(() {});
    h.shortcuts.routerReady();
    final order = <String>[];
    h.shortcuts.attachHome(Object(), (
      canLeave: () => true,
      reset: () {
        order.add('reset');
      },
    ));
    h.adapter.response = Completer<ResponseBody>();
    final activation = h.shortcuts.activate(
      type,
      openHome: () {
        order.add('navigate');
      },
    );
    await h.adapter.started.future;
    h.profile.add(user.copyWith(token: 'refreshed-token'));
    await Future<void>(() {});
    h.adapter.response!.complete(h.adapter.body());
    await activation;
    expect(order, ['reset', 'navigate']);
    expect((await h.db.getUserSetting(user.id, 'selectedLibraryId'))?.value, libraries.last.id);
  });

  test('active upload blocks verification and navigation', () async {
    final h = await harness();
    await h.shortcuts.initialize(() {});
    h.shortcuts.attachHome(Object(), (canLeave: () => false, reset: () => fail('must not reset')));
    await h.shortcuts.activate(type, openHome: () => fail('must not navigate'));
    expect(h.adapter.options, isNull);
    expect((await h.db.getUserSetting(user.id, 'selectedLibraryId'))?.value, libraries.first.id);
  });

  test('forbidden membership clears the shared shortcut catalog without navigating', () async {
    final h = await harness();
    await h.shortcuts.initialize(() {});
    final subscription = h.container.listen(cachedUserLibrariesProvider, (_, _) {});
    addTearDown(subscription.close);
    h.adapter.response = Completer<ResponseBody>()..complete(ResponseBody.fromString('{}', 403));

    await h.shortcuts.activate(type, openHome: () => fail('must not navigate'));

    expect(await h.container.read(cachedUserLibrariesProvider.future), isEmpty);
    expect((await h.db.getUserSetting(user.id, 'selectedLibraryId'))?.value, libraries.first.id);
  });

  test('account changes during verification cannot commit the previous account target', () async {
    final h = await harness();
    await h.shortcuts.initialize(() {});
    h.adapter.response = Completer<ResponseBody>();
    final activation = h.shortcuts.activate(type, openHome: () => fail('must not navigate'));
    await h.adapter.started.future;
    await h.db.setGlobalSetting('activeUserId', 'other');
    h.profile.add(user.copyWith(id: 'other'));
    await Future<void>(() {});
    h.adapter.response!.complete(h.adapter.body());
    await activation;
    expect((await h.db.getUserSetting(user.id, 'selectedLibraryId'))?.value, libraries.first.id);
    expect(await h.db.getUserSetting('other', 'selectedLibraryId'), isNull);
  });
}

class _Catalog extends CachedUserLibraries {
  @override
  Future<List<MediaLibrary>?> build() async {
    ref.watch(currentUserProvider);
    return previewShortcutLibraries().map((library) => library.toMediaLibrary(backendType: 'abs')).toList();
  }
}

class _Actions extends QuickActions {
  _Actions(this.coldType);
  final String? coldType;

  @override
  Future<void> initialize(QuickActionHandler handler) async {
    if (coldType != null) {
      handler(coldType!);
    }
  }

  @override
  Future<void> setShortcutItems(List<ShortcutItem> items) async {}
  @override
  Future<void> clearShortcutItems() async {}
}

class _LibraryAdapter implements HttpClientAdapter {
  _LibraryAdapter(this.libraries);
  final List<Library> libraries;
  final started = Completer<void>();
  Completer<ResponseBody>? response;
  RequestOptions? options;

  ResponseBody body() => ResponseBody.fromString(
    jsonEncode({'libraries': libraries.map((library) => library.toJson()).toList()}),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    this.options = options;
    if (!started.isCompleted) {
      started.complete();
    }
    return response == null ? body() : response!.future;
  }

  @override
  void close({bool force = false}) {}
}

class _Harness {
  _Harness(this.db, this.container, this.profile, this.adapter, this.shortcuts);
  final AppDatabase db;
  final ProviderContainer container;
  final StreamController<User?> profile;
  final _LibraryAdapter adapter;
  final LibraryShortcuts shortcuts;
}
