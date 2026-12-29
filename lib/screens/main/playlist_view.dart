import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/list/playlist.dart';
import 'package:backend_abs/api/list/playlist_item.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/list_management_dialogs.dart';
import 'package:yaabsa/components/common/managed_list_operations.dart';
import 'package:yaabsa/components/common/managed_multi_book_view.dart';
import 'package:yaabsa/components/common/multi_book_entry_widget.dart';
import 'package:yaabsa/components/common/loading_view.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/playlist_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';

class PlaylistView extends HookConsumerWidget {
  const PlaylistView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    final serverReachable = ref.watch(serverStatusProvider).value ?? false;

    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    final libraryId = selectedLibrary.id;
    final api = ref.watch(absApiProvider);
    final backend = ref.watch(activeBackendProvider);
    if (api == null && backend == null) {
      return ConnectionIssueView.offline();
    }

    final currentUser = ref.watch(currentUserProvider).value;
    final canManagePlaylists = ref.watch(effectiveCapabilitiesProvider).backend.browse.supportsPlaylistManagement;
    final canCreatePlaylists = canManagePlaylists && currentUser != null;

    final playlistStateAsync = ref.watch(playlistsProvider(libraryId));

    return playlistStateAsync.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      data: (state) {
        final playlists = state.items;
        final allowBookSelection = selectedLibrary.legacyMediaType == 'book';

        final cards = playlists
            .map(
              (playlist) => ManagedMultiBookCardConfig(
                entry: MultiBookEntryData.fromPlaylist(playlist),
                onTap: () {
                  context.push('/playlist/${playlist.id}', extra: MultiBookEntryData.fromPlaylist(playlist));
                },
                onLongPress:
                    canManagePlaylists && _canManagePlaylist(playlist: playlist, currentUserId: currentUser?.id)
                    ? () => _showPlaylistActionsSheet(
                        context: context,
                        ref: ref,
                        libraryId: libraryId,
                        playlist: playlist,
                        allowBookSelection: allowBookSelection,
                      )
                    : null,
              ),
            )
            .toList(growable: false);

        return ManagedMultiBookView(
          createLabel: context.l10n.actionCreatePlaylist,
          emptyTitle: context.l10n.statusNoManagedLists,
          emptyMessage: context.l10n.promptCreateManagedList,
          emptyIcon: Icons.playlist_play_rounded,
          onCreate: canCreatePlaylists
              ? () => _createPlaylist(
                  context: context,
                  ref: ref,
                  libraryId: libraryId,
                  allowBookSelection: allowBookSelection,
                )
              : null,
          scrollController: scrollController,
          cards: cards,
          hasNextPage: state.hasNextPage,
          isLoadingNextPage: state.isLoadingNextPage,
          nextPageError: state.nextPageError ?? state.error,
          refreshError: state.error,
          onLoadMore: () {
            final notifier = ref.read(playlistsProvider(libraryId).notifier);
            if (state.error != null) {
              notifier.refresh(withLoading: false, requireServer: true);
            } else {
              notifier.loadNextPage();
            }
          },
          onRefresh: () => ref.read(playlistsProvider(libraryId).notifier).refresh(withLoading: false),
        );
      },
      loading: () => const LoadingView(),
      error: (error, stackTrace) {
        if (!serverReachable) {
          return ConnectionIssueView.offline(
            onRetry: () => ref.read(playlistsProvider(libraryId).notifier).refresh(withLoading: true),
          );
        }

        return ConnectionIssueView.requestFailed(
          error: error,
          title: context.l10n.errorUnableToLoadContent,
          onRetry: () => ref.read(playlistsProvider(libraryId).notifier).refresh(withLoading: true),
        );
      },
    );
  }
}

bool _canManagePlaylist({required Playlist playlist, required String? currentUserId}) {
  if (currentUserId == null || currentUserId.isEmpty) {
    return false;
  }

  return playlist.userId == null || playlist.userId == currentUserId;
}

Future<void> _showPlaylistActionsSheet({
  required BuildContext context,
  required WidgetRef ref,
  required String libraryId,
  required Playlist playlist,
  required bool allowBookSelection,
}) async {
  final selectedAction = await showModalBottomSheet<_PlaylistAction>(
    context: context,
    builder: (sheetContext) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: Text(playlist.name, maxLines: 1, overflow: TextOverflow.ellipsis)),
            const Divider(height: 1),
            if (allowBookSelection)
              ListTile(
                leading: const Icon(Icons.menu_book_rounded),
                title: Text(context.l10n.actionEditBooks),
                onTap: () => Navigator.of(sheetContext).pop(_PlaylistAction.editBooks),
              ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: Text(context.l10n.actionEditDetails),
              onTap: () => Navigator.of(sheetContext).pop(_PlaylistAction.edit),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded),
              title: Text(context.l10n.actionDelete),
              onTap: () => Navigator.of(sheetContext).pop(_PlaylistAction.delete),
            ),
          ],
        ),
      );
    },
  );

  if (!context.mounted || selectedAction == null) {
    return;
  }

  switch (selectedAction) {
    case _PlaylistAction.editBooks:
      await _editPlaylistBooks(context: context, ref: ref, libraryId: libraryId, playlist: playlist);
      break;
    case _PlaylistAction.edit:
      await _editPlaylist(context: context, ref: ref, libraryId: libraryId, playlist: playlist);
      break;
    case _PlaylistAction.delete:
      await _deletePlaylist(context: context, ref: ref, libraryId: libraryId, playlist: playlist);
      break;
  }
}

Future<void> _createPlaylist({
  required BuildContext context,
  required WidgetRef ref,
  required String libraryId,
  required bool allowBookSelection,
}) async {
  if (allowBookSelection) {
    await createManagedListEntity(
      context: context,
      formTitle: context.l10n.actionCreatePlaylist,
      booksTitle: context.l10n.actionEditBooks,
      createLabel: context.l10n.actionCreate,
      selectionRequired: false,
      allowEmptyCreation: true,
      emptyCreationLabel: context.l10n.actionCreateEmpty,
      onCreate: ({required name, description, required bookIds}) async {
        final created = await ref
            .read(playlistsProvider(libraryId).notifier)
            .createPlaylist(
              name: name,
              description: description,
              items: bookIds.map((bookId) => <String, dynamic>{'libraryItemId': bookId}).toList(growable: false),
            );
        if (context.mounted) {
          _openCreatedPlaylist(context, created);
        }
      },
      successMessage: context.l10n.statusNamedEntityCreated(context.l10n.fieldPlaylist),
      errorFallback: context.l10n.errorNamedEntityCreateFailed(context.l10n.fieldPlaylist),
    );
    return;
  }

  final metadata = await showListManagementFormDialog(
    context: context,
    title: context.l10n.actionCreatePlaylist,
    confirmLabel: context.l10n.actionCreate,
  );
  if (!context.mounted || metadata == null) {
    return;
  }

  await runManagedListMutation(
    context: context,
    action: () async {
      final created = await ref
          .read(playlistsProvider(libraryId).notifier)
          .createPlaylist(name: metadata.name, description: metadata.description);
      if (context.mounted) {
        _openCreatedPlaylist(context, created);
      }
    },
    successMessage: context.l10n.statusNamedEntityCreated(context.l10n.fieldPlaylist),
    errorFallback: context.l10n.errorNamedEntityCreateFailed(context.l10n.fieldPlaylist),
  );
}

void _openCreatedPlaylist(BuildContext context, Playlist playlist) {
  context.push(
    Uri(path: '/playlist/${playlist.id}', queryParameters: {'libraryId': playlist.libraryId}).toString(),
    extra: MultiBookEntryData.fromPlaylist(playlist),
  );
}

Future<void> _editPlaylistBooks({
  required BuildContext context,
  required WidgetRef ref,
  required String libraryId,
  required Playlist playlist,
}) async {
  final currentBooks = _playlistBooks(playlist);
  await editManagedListBooks(
    context: context,
    title: context.l10n.actionEditBooks,
    confirmLabel: context.l10n.actionSaveBooks,
    selectionRequired: true,
    initialBooks: currentBooks,
    onSave: (bookIds) => ref
        .read(playlistsProvider(libraryId).notifier)
        .replaceBooksInPlaylist(
          playlist.id,
          currentBookIds: currentBooks.map((item) => item.id).toList(growable: false),
          desiredBookIds: bookIds,
        ),
    successMessage: context.l10n.statusNamedBooksUpdated(context.l10n.fieldPlaylist),
    errorFallback: context.l10n.errorNamedBooksUpdateFailed(context.l10n.fieldPlaylist),
  );
}

Future<void> _editPlaylist({
  required BuildContext context,
  required WidgetRef ref,
  required String libraryId,
  required Playlist playlist,
}) async {
  await editManagedListDetails(
    context: context,
    title: context.l10n.editNamedEntity(context.l10n.fieldPlaylist),
    initialName: playlist.name,
    initialDescription: playlist.description,
    onSave: ({required name, description}) => ref
        .read(playlistsProvider(libraryId).notifier)
        .updatePlaylist(playlist.id, name: name, description: description),
    successMessage: context.l10n.statusNamedEntityUpdated(context.l10n.fieldPlaylist),
    errorFallback: context.l10n.errorNamedEntityUpdateFailed(context.l10n.fieldPlaylist),
  );
}

Future<void> _deletePlaylist({
  required BuildContext context,
  required WidgetRef ref,
  required String libraryId,
  required Playlist playlist,
}) async {
  await deleteManagedListEntity(
    context: context,
    title: context.l10n.headingDeleteManagedList,
    message: context.l10n.deleteNamedEntityMessage(playlist.name),
    onDelete: () => ref.read(playlistsProvider(libraryId).notifier).deletePlaylist(playlist.id),
    successMessage: context.l10n.statusNamedEntityDeleted(context.l10n.fieldPlaylist),
    errorFallback: context.l10n.errorNamedEntityDeleteFailed(context.l10n.fieldPlaylist),
  );
}

List<LibraryItem> _playlistBooks(Playlist playlist) {
  final books = <LibraryItem>[];
  final seen = <String>{};

  for (final item in playlist.items ?? const <PlaylistItem>[]) {
    final libraryItem = item.libraryItem;
    if (libraryItem == null || !seen.add(libraryItem.id)) {
      continue;
    }
    books.add(libraryItem);
  }

  return books;
}

enum _PlaylistAction { editBooks, edit, delete }
