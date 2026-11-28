import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderDisposedException;
import 'package:go_router/go_router.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/primary_library_items_query.dart';
import 'package:yaabsa/provider/core/user_providers.dart';

// apply a filter to the same query the primary tab will display
Future<void> openLibraryWithFilter(BuildContext context, WidgetRef ref, {required String filter}) async {
  final router = GoRouter.of(context);
  final selectedLibrary = ref.read(selectedLibraryProvider);
  final userId = ref.read(currentUserProvider).value?.id;
  // let the library tab handle an unavailable selection
  if (selectedLibrary == null || userId == null) {
    router.go('/?tab=library&intent=${DateTime.now().microsecondsSinceEpoch}');
    return;
  }

  // reject navigation for a scope that changed while loading
  bool isCurrent(LibraryItemsNotifierProvider? provider) {
    // do not read a widget ref after disposal
    if (!context.mounted) return false;
    final account = ref.read(currentUserProvider);
    // reject previous account data while a switch is loading
    if (account.isLoading ||
        account.value?.id != userId ||
        ref.read(selectedLibraryProvider)?.id != selectedLibrary.id) {
      return false;
    }
    // the selector may fail before returning an items query
    if (provider == null) return true;
    final active = ref.read(primaryLibraryItemsQueryProvider);
    return !active.isLoading && active.asData?.value == provider;
  }

  // keep the shared selector live until the tab takes over
  final subscription = ref.listenManual(primaryLibraryItemsQueryProvider, (_, _) {});
  LibraryItemsNotifierProvider? pending;
  try {
    final provider = await ref.read(primaryLibraryItemsQueryProvider.future);
    pending = provider;
    // stop if another query is now active
    if (provider == null || !isCurrent(provider)) return;
    await ref.read(provider.future);
    // recheck after the initial fetch
    if (!isCurrent(provider)) return;
    final applied = await ref.read(provider.notifier).setFilter(filter, propagateFailure: true);
    // only route to a tab that will use this filtered query
    if (applied && isCurrent(provider)) {
      router.go('/?tab=library&intent=${DateTime.now().microsecondsSinceEpoch}');
    }
  } catch (error) {
    // abort cancelled or obsolete links but propagate current failures
    final cancelled = error is ProviderDisposedException || error is LibraryItemsRequestCancelled;
    if (!cancelled && isCurrent(pending)) rethrow;
  } finally {
    subscription.close();
  }
}
