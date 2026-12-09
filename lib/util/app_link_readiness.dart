import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

Future<void> waitForAppLinkRouter({required GoRouter router, required Future<void> cancellation}) async {
  final ready = Completer<void>();
  final delegate = router.routerDelegate;

  void checkRoute() {
    final configuration = delegate.currentConfiguration;
    if (!ready.isCompleted && configuration.isNotEmpty && configuration.uri.path != '/boot') {
      ready.complete();
    }
  }

  delegate.addListener(checkRoute);
  try {
    checkRoute();
    await Future.any<void>([ready.future, cancellation]).timeout(const Duration(seconds: 10));
    await Future.any<void>([WidgetsBinding.instance.endOfFrame, cancellation]).timeout(const Duration(seconds: 10));
  } finally {
    delegate.removeListener(checkRoute);
  }
}
