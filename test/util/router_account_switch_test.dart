import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/util/router.dart';

void main() {
  group('shouldPreserveRouteOnAccountSwitch', () {
    const preservedRoutes = <String>[
      '/settings',
      '/settings/appearance',
      '/settings/admin/server-logs',
      '/?tab=settings',
      '/?tab=settings&intent=123',
      '/stats',
      '/sessions',
      '/?tab=stats',
      '/downloads',
      '/downloads/recover',
      '/?tab=downloads',
      '/add-user',
    ];

    for (final route in preservedRoutes) {
      test('preserves $route', () {
        expect(shouldPreserveRouteOnAccountSwitch(Uri.parse(route)), isTrue);
      });
    }

    const resetRoutes = <String>[
      '/',
      '/?tab=shelf',
      '/?tab=library',
      '/?tab=library&shelfId=custom-1',
      '/?tab=series',
      '/?tab=authors',
      '/?tab=narrators',
      '/?tab=collections',
      '/?tab=playlists',
      '/?tab=folders',
      '/?tab=issues',
      '/?tab=settings&openUpload=1&uploadIntent=1',
      '/series',
      '/series/123',
      '/library',
      '/author/123',
      '/authors',
      '/item/123',
      '/collection/123',
      '/playlist/123',
      '/narrator/foo',
      '/search?q=test',
      '/ebook/123',
      '/player',
    ];

    for (final route in resetRoutes) {
      test('resets $route', () {
        expect(shouldPreserveRouteOnAccountSwitch(Uri.parse(route)), isFalse);
      });
    }
  });

  group('resetRouterOnAccountSwitch', () {
    GoRouter buildTestRouter() {
      return GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(path: '/', builder: (context, state) => const Text('home')),
          GoRoute(path: '/item/:id', builder: (context, state) => Text('item:${state.pathParameters['id']}')),
          GoRoute(path: '/settings/appearance', builder: (context, state) => const Text('settings:appearance')),
        ],
      );
    }

    testWidgets('resets imperatively pushed /item/123 back to /', (tester) async {
      final router = buildTestRouter();
      addTearDown(router.dispose);

      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();

      router.push('/item/123');
      await tester.pumpAndSettle();

      expect(find.text('item:123'), findsOneWidget);
      expect(topmostRouteUri(router.routerDelegate.currentConfiguration), Uri.parse('/item/123'));

      expect(resetRouterOnAccountSwitch(router), isTrue);
      await tester.pumpAndSettle();

      expect(find.text('home'), findsOneWidget);
      expect(find.text('item:123'), findsNothing);
      expect(topmostRouteUri(router.routerDelegate.currentConfiguration), Uri.parse('/'));
    });

    testWidgets('preserves /settings/appearance', (tester) async {
      final router = buildTestRouter();
      addTearDown(router.dispose);

      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();

      router.go('/settings/appearance');
      await tester.pumpAndSettle();

      expect(find.text('settings:appearance'), findsOneWidget);
      expect(resetRouterOnAccountSwitch(router), isFalse);
      await tester.pumpAndSettle();

      expect(find.text('settings:appearance'), findsOneWidget);
      expect(topmostRouteUri(router.routerDelegate.currentConfiguration), Uri.parse('/settings/appearance'));
    });

    testWidgets('resets /item/123 pushed on top of /settings/appearance back to /', (tester) async {
      final router = buildTestRouter();
      addTearDown(router.dispose);

      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();

      router.go('/settings/appearance');
      await tester.pumpAndSettle();

      router.push('/item/123');
      await tester.pumpAndSettle();

      expect(find.text('item:123'), findsOneWidget);
      expect(topmostRouteUri(router.routerDelegate.currentConfiguration), Uri.parse('/item/123'));

      expect(resetRouterOnAccountSwitch(router), isTrue);
      await tester.pumpAndSettle();

      expect(find.text('home'), findsOneWidget);
      expect(find.text('item:123'), findsNothing);
      expect(topmostRouteUri(router.routerDelegate.currentConfiguration), Uri.parse('/'));
    });
  });
}
