import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/settings/settings_page_scaffold.dart';
import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/features/library/widgets/library_order_list.dart';
import 'package:yaabsa/provider/common/library_shortcuts_provider.dart';
import 'package:yaabsa/util/library_shortcuts.dart';
import 'package:yaabsa/util/library_shortcut_preferences.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryOrderSettings extends ConsumerWidget {
  const LibraryOrderSettings({super.key});

  static const String routeName = '/settings/library/order';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider);
    final userLibrariesAsync = ref.watch(userLibrariesProvider);

    return SettingsPageScaffold(
      title: context.l10n.navLibraries,
      embedded: true,
      showEmbeddedBackButton: true,
      children: [
        currentUser.when(
          data: (user) {
            if (user == null) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Text(context.l10n.promptSignInToManageSettings),
              );
            }

            return userLibrariesAsync.when(
              data: (libraries) {
                if (libraries.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                    child: Center(child: Text(context.l10n.statusNoLibrariesFound)),
                  );
                }

                final musicIds = <String>{};
                for (final library in libraries) {
                  final isMusic = watchUserSetting<bool>(
                    ref,
                    user.id,
                    'music_library_${library.id}',
                    defaultValue: false,
                  );
                  if (isMusic) {
                    musicIds.add(library.id);
                  }
                }

                final shortcuts = supportsLibraryShortcuts ? ref.watch(libraryShortcutIdsProvider(user.id)) : null;
                final selected = selectShortcutLibraries(libraries, shortcuts?.value);
                return LibraryOrderList(
                  libraries: libraries.map((library) => library.toLegacyLibrary()).toList(growable: false),
                  musicLibraryIds: musicIds,
                  shortcutIds: shortcuts == null ? null : selected.map((library) => library.id).toSet(),
                  onToggleShortcut: shortcuts?.hasValue == true && shortcuts?.isLoading == false
                      ? (id) async {
                          await ref
                              .read(libraryShortcutIdsProvider(user.id).notifier)
                              .toggle(libraryId: id, libraries: libraries);
                        }
                      : null,
                  onToggleMusic: (id) async {
                    await ref
                        .read(settingsManagerProvider.notifier)
                        .setUserSetting<bool>(user.id, 'music_library_$id', !musicIds.contains(id));
                  },
                  onReorder: (oldIndex, newIndex) async {
                    final nextList = List<MediaLibrary>.from(libraries);
                    final moved = nextList.removeAt(oldIndex);
                    nextList.insert(newIndex, moved);

                    final nextOrder = nextList.map((lib) => lib.id).toList();
                    await ref
                        .read(settingsManagerProvider.notifier)
                        .setUserSetting<String>(user.id, 'libraries_order', jsonEncode(nextOrder));
                  },
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: YaabsaCircularProgressIndicator()),
              ),
              error: (error, _) => Padding(
                padding: const EdgeInsets.all(16),
                child: Text(context.l10n.errorOperationFailed(context.l10n.operationLoadLibraries, error.toString())),
              ),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: YaabsaCircularProgressIndicator()),
          ),
          error: (error, _) => Padding(
            padding: const EdgeInsets.all(16),
            child: Text(context.l10n.errorOperationFailed(context.l10n.operationLoadUser, error.toString())),
          ),
        ),
      ],
    );
  }
}
