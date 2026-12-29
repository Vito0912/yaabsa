import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/provider/common/library_provider.dart';

Future<bool> selectLibraryForExternalNavigation({
  required ProviderContainer container,
  required String userId,
  required MediaLibrary library,
  required bool Function() isCurrent,
  Future<void>? cancellation,
  Duration budget = const Duration(seconds: 10),
}) async {
  final selected = Completer<void>();
  final subscription = container.listen(selectedLibraryProvider, (_, value) {
    if (!selected.isCompleted && value?.id == library.id) {
      selected.complete();
    }
  }, fireImmediately: true);

  try {
    final committed = await container
        .read(selectedLibraryIdProvider.notifier)
        .selectFromShortcut(userId, library, isCurrent);
    if (!committed) {
      return false;
    }

    final completion = Future.any<void>([selected.future, ?cancellation]);
    await completion.timeout(budget);
    return isCurrent();
  } finally {
    subscription.close();
  }
}
