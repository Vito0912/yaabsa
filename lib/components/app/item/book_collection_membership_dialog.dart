import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/list/collection.dart';
import 'package:yaabsa/components/app/item/book_list_membership_dialog.dart';
import 'package:yaabsa/components/common/list_management_dialogs.dart';
import 'package:yaabsa/provider/common/collection_provider.dart';
import 'package:yaabsa/util/collection_membership.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> showBookCollectionMembershipDialog({required BuildContext context, required LibraryItem item}) async {
  if (item.libraryId == null || item.libraryId!.isEmpty) {
    return;
  }
  final saved = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => BookCollectionMembershipDialog(item: item),
  );
  if (saved == true && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusCollectionsUpdated)));
  }
}

class BookCollectionMembershipDialog extends ConsumerWidget {
  const BookCollectionMembershipDialog({super.key, required this.item});

  final LibraryItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final libraryId = item.libraryId!;
    final lists = ref.watch(collectionsProvider(libraryId));
    return BookListMembershipDialog<Collection>(
      entries: lists.whenData((state) {
        if (state.error != null) {
          throw state.error!;
        }
        return state.items.where((entry) => entry.libraryId == libraryId).toList(growable: false);
      }),
      hasNextPage: lists.value?.hasNextPage ?? false,
      isLoadingNextPage: lists.value?.isLoadingNextPage ?? false,
      nextPageError: lists.value?.nextPageError,
      onLoadMore: () => ref.read(collectionsProvider(libraryId).notifier).loadNextPage(),
      allowed: ref.watch(collectionMembershipEditingAllowedProvider),
      plural: context.l10n.entityCollections,
      createEntryLabel: context.l10n.actionCreateCollection,
      onCreateEntry: () async {
        final details = await showListManagementFormDialog(
          context: context,
          title: context.l10n.actionCreateCollection,
          confirmLabel: context.l10n.actionCreate,
        );
        if (!context.mounted || details == null) {
          return false;
        }

        await ref
            .read(collectionsProvider(libraryId).notifier)
            .createCollection(name: details.name, description: details.description, bookIds: <String>[item.id]);
        return true;
      },
      id: (entry) => entry.id,
      name: (entry) => entry.name,
      membership: (entry) => switch (collectionMembership(entry, item.id)) {
        CollectionMembership.present => true,
        CollectionMembership.absent => false,
        CollectionMembership.unknown => null,
      },
      sameRevision: sameCollectionMembershipRevision,
      canRetryEntry: (entry) => !hasCompleteCollectionBooks(entry),
      disabledReason: (entry) {
        if (!hasCompleteCollectionBooks(entry)) {
          return context.l10n.errorFullListUnavailable;
        }
        return null;
      },
      onReload: () => ref.read(collectionsProvider(libraryId).notifier).refresh(requireServer: true),
      onSave: (original, selected) => ref
          .read(collectionsProvider(libraryId).notifier)
          .updateBookMemberships(bookId: item.id, original: original, selectedIds: selected),
    );
  }
}
