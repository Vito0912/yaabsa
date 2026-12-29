import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/settings/dynamic_shelves_settings_section.dart';
import 'package:yaabsa/components/settings/personalized_shelf_sections_editor.dart';
import 'package:yaabsa/components/settings/server_layout_sync_section.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/settings/settings_page_scaffold.dart';
import 'package:yaabsa/util/home_navigation_preferences.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryShelfSettings extends ConsumerWidget {
  const LibraryShelfSettings({super.key});

  static const String routeName = '/settings/library/shelf';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider);
    final capabilities = ref.watch(effectiveCapabilitiesProvider).backend;
    final activeBackend = ref.watch(activeBackendProvider);
    final supportsDynamicShelves = capabilities.browse.supportsDynamicShelves;
    final dynamicShelvesService = supportsDynamicShelves ? activeBackend?.dynamicShelves : null;
    final layoutSyncService = activeBackend?.layoutSync;

    return SettingsPageScaffold(
      title: context.l10n.settingShelfSections,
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

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (layoutSyncService != null)
                  ServerLayoutSyncSection(
                    key: ObjectKey(layoutSyncService),
                    service: layoutSyncService,
                    showSidebarSection: false,
                  )
                else ...[
                  if (capabilities.media.supportsAudiobooks || capabilities.media.supportsEbooks)
                    PersonalizedShelfSectionsEditor(userId: user.id, mediaType: HomeLibraryMediaType.book),
                  if (capabilities.media.supportsPodcasts)
                    PersonalizedShelfSectionsEditor(userId: user.id, mediaType: HomeLibraryMediaType.podcast),
                ],
                if (dynamicShelvesService != null && activeBackend != null)
                  DynamicShelvesSettingsSection(
                    key: ObjectKey(dynamicShelvesService),
                    service: dynamicShelvesService,
                    library: activeBackend.libraries,
                  ),
              ],
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: YaabsaCircularProgressIndicator()),
          ),
          error: (error, _) => Padding(
            padding: const EdgeInsets.all(16),
            child: Text(context.l10n.errorOperationFailed(context.l10n.operationLoadSettings, error.toString())),
          ),
        ),
      ],
    );
  }
}
