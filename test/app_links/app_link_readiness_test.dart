import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:yaabsa/util/app_link_readiness.dart';

void main() {
  testWidgets('a cold link waits for the boot redirect and its first rendered frame', (tester) async {
    final accountLoaded = ValueNotifier(false);
    final router = GoRouter(
      initialLocation: '/boot',
      refreshListenable: accountLoaded,
      redirect: (context, state) => accountLoaded.value && state.uri.path == '/boot' ? '/' : null,
      routes: [
        GoRoute(path: '/boot', builder: (_, _) => const SizedBox()),
        GoRoute(path: '/', builder: (_, _) => const Text('Ready')),
      ],
    );
    addTearDown(router.dispose);
    addTearDown(accountLoaded.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    var completed = false;
    final waiting = waitForAppLinkRouter(router: router, cancellation: Completer<void>().future).then((_) {
      completed = true;
    });
    await tester.pump();
    expect(completed, isFalse);

    accountLoaded.value = true;
    await tester.pumpAndSettle();
    await waiting;
    expect(completed, isTrue);
    expect(router.routerDelegate.currentConfiguration.uri.path, '/');
    expect(find.text('Ready'), findsOneWidget);
  });

  testWidgets('cancellation releases a cold link while the router is still booting', (tester) async {
    final router = GoRouter(
      initialLocation: '/boot',
      routes: [GoRoute(path: '/boot', builder: (_, _) => const SizedBox())],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    final cancelled = Completer<void>();
    final waiting = waitForAppLinkRouter(router: router, cancellation: cancelled.future);
    cancelled.complete();
    await tester.pumpAndSettle();
    await waiting;
    expect(router.routerDelegate.currentConfiguration.uri.path, '/boot');
  });
}
