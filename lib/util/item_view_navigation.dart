import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderDisposedException;
import 'package:go_router/go_router.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/primary_library_items_query.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> openLibraryWithFilter(BuildContext context, WidgetRef ref, {required String filter}) async {
  final router = GoRouter.of(context);
  final provider = ref.read(primaryLibraryItemsQueryProvider)?.itemsProvider;
  final userId = ref.read(currentUserProvider).value?.id;
  if (provider == null) {
    router.go('/?tab=library&intent=${DateTime.now().microsecondsSinceEpoch}');
    return;
  }

  // the unscoped query can be identical across accounts
  bool isCurrent() {
    if (!context.mounted) {
      return false;
    }
    final account = ref.read(currentUserProvider);
    return !account.isLoading &&
        account.value?.id == userId &&
        ref.read(primaryLibraryItemsQueryProvider)?.itemsProvider == provider;
  }

  try {
    await ref.read(provider.future);
    if (!isCurrent()) {
      return;
    }

    final completed = await ref.read(provider.notifier).setFilter(filter, propagateFailure: true);
    if (completed && isCurrent()) {
      router.go('/?tab=library&intent=${DateTime.now().microsecondsSinceEpoch}');
    }
  } on ProviderDisposedException {
    return;
  } on LibraryItemsRequestCancelled {
    return;
  } catch (_) {
    if (!context.mounted || !isCurrent()) {
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.l10n.errorLoadingNamedContent(context.l10n.libraryItems))));
  }
}
