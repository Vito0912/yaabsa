import 'package:backend_http/backend_http.dart' show normalizeServerUrl;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/features/settings/model/setting_definition.dart';
import 'package:yaabsa/features/settings/model/setting_definitions.dart';
import 'package:yaabsa/features/settings/model/settings_availability.dart';
import 'package:yaabsa/features/settings/model/settings_spec.dart';
import 'package:yaabsa/features/settings/registry/account_car_settings_spec.dart';
import 'package:yaabsa/features/settings/registry/settings_routes.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/settings/account_ratings_screen.dart';
import 'package:yaabsa/screens/settings/account_tokens_screen.dart';
import 'package:yaabsa/screens/settings/connected_devices_screen.dart';
import 'package:yaabsa/screens/settings/download_settings.dart';
import 'package:yaabsa/screens/settings/household_settings_screen.dart';
import 'package:yaabsa/screens/settings/library_order_settings.dart';
import 'package:yaabsa/screens/settings/library_shelf_settings.dart';
import 'package:yaabsa/screens/settings/library_view_subtitle_settings.dart';
import 'package:yaabsa/screens/settings/library_views_settings.dart';
import 'package:yaabsa/screens/settings/smart_downloads_settings.dart';
import 'package:yaabsa/services/external_work_companion/audiosilo_meta_service.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/layout_sizes.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/setting_key.dart';

List<SettingsPageSpec> buildAccountSettingsPages() {
  return <SettingsPageSpec>[
    _buildLibraryPage(),
    _buildLibraryOrderPage(),
    _buildLibraryViewsPage(),
    _buildLibraryShelfPage(),
    _buildLibraryViewSubtitlesPage(),
    _buildDownloadsPage(),
    _buildSmartDownloadsPage(),
    _buildConnectedDevicesPage(),
    _buildAccountTokensPage(),
    _buildAccountRatingsPage(),
    _buildHouseholdPage(),
    ...buildAccountCarSettingsPages(),
  ];
}

SettingsPageSpec _buildLibraryPage() {
  return SettingsPageSpec(
    id: 'account.library',
    route: SettingsRoutes.library,
    scope: SettingScope.account,
    icon: Icons.library_books_outlined,
    title: (ctx) => ctx.l10n.navLibrary,
    subtitle: (ctx) => ctx.l10n.settingsLibrarySettingsDescription,
    requiresSignIn: true,
    sections: [
      SettingsSectionSpec(
        id: 'account.library.views',
        title: (ctx) => ctx.l10n.navLibraries,
        entries: [
          SettingsNavEntry(
            id: 'library_order_nav',
            availability: _libraryOrderAvailability,
            title: (ctx) => ctx.l10n.navLibraries,
            description: (ctx) => ctx.l10n.settingsLibraryOrderDescription,
            icon: Icons.sort_rounded,
            targetRoute: SettingsRoutes.libraryOrder,
            targetPageId: 'account.library.order',
          ),
          SettingsNavEntry(
            id: 'library_views_nav',
            title: (ctx) => ctx.l10n.navigationSettingsTitle,
            description: (ctx) => ctx.l10n.navigationSettingsSubtitle,
            icon: Icons.tune_rounded,
            targetRoute: SettingsRoutes.libraryViews,
            targetPageId: 'account.library.views',
          ),
          SettingsNavEntry(
            id: 'library_shelf_nav',
            title: (ctx) => ctx.l10n.settingShelfSections,
            description: (ctx) => ctx.l10n.settingShelfSectionsDescription,
            icon: Icons.view_carousel_outlined,
            targetRoute: SettingsRoutes.libraryShelf,
            targetPageId: 'account.library.shelf',
          ),
          SettingsNavEntry(
            id: 'library_view_subtitles_nav',
            title: (ctx) => ctx.l10n.settingViewSubtitles,
            description: (ctx) => ctx.l10n.settingViewSubtitlesDescription,
            icon: Icons.subtitles_outlined,
            targetRoute: SettingsRoutes.libraryViewSubtitles,
            targetPageId: 'account.library.view_subtitles',
          ),
        ],
      ),
      SettingsSectionSpec(
        id: 'account.library.display',
        title: (ctx) => ctx.l10n.settingsDisplayTitle,
        entries: [
          SettingsSliderEntry<double>(
            id: 'library_grid_scale',
            title: (ctx) => ctx.l10n.settingLibraryGridScale,
            description: (ctx) => ctx.l10n.settingLibraryGridScaleDescription,
            keywords: (l10n) => <String>[l10n.navLibrary, 'grid', 'scale', 'cover', 'size'],
            definition: AppSettingDefs.libraryGridScale,
            scopeOverride: SettingScope.app,
            values: appLibraryGridScaleOptions,
            labelForValue: (ctx, value) => '${(value * 100).round()}%',
          ),
          SettingsToggleEntry(
            id: 'collapse_series',
            title: (ctx) => ctx.l10n.settingCollapseSeries,
            description: (ctx) => ctx.l10n.settingCollapseSeriesDescription,
            keywords: (l10n) => <String>['series', 'collapse', 'group'],
            definition: AppSettingDefs.collapseSeries,
          ),
          SettingsToggleEntry(
            id: 'remember_library_sort',
            title: (ctx) => ctx.l10n.settingRememberLibrarySort,
            description: (ctx) => ctx.l10n.settingRememberLibrarySortDescription,
            keywords: (l10n) => <String>[l10n.navLibrary, 'sort', 'order'],
            definition: AppSettingDefs.rememberLibrarySort,
          ),
          SettingsToggleEntry(
            id: 'show_shelf_play_button',
            title: (ctx) => ctx.l10n.settingShowShelfPlayButton,
            description: (ctx) => ctx.l10n.settingShowShelfPlayButtonDescription,
            keywords: (l10n) => <String>['shelf', 'home', 'play button'],
            definition: AppSettingDefs.personalizedShelfShowPlayVisibleButton,
            scopeOverride: SettingScope.app,
          ),
          SettingsToggleEntry(
            id: 'show_shuffle_button',
            title: (ctx) => ctx.l10n.settingShowShuffleButton,
            description: (ctx) => ctx.l10n.settingShowShuffleButtonDescription,
            keywords: (l10n) => <String>['shuffle', 'random', 'library'],
            definition: AppSettingDefs.showShuffleButton,
          ),
          SettingsToggleEntry(
            id: 'refresh_progress_on_resume',
            title: (ctx) => ctx.l10n.settingRefreshProgressOnResume,
            description: (ctx) => ctx.l10n.settingRefreshProgressOnResumeDescription,
            keywords: (l10n) => <String>['progress', 'sync', 'refresh', 'resume'],
            definition: AppSettingDefs.refreshProgressOnAppResume,
            scopeOverride: SettingScope.app,
          ),
        ],
      ),
      SettingsSectionSpec(
        id: 'account.library.external_companion',
        title: (ctx) => ctx.l10n.workCompanionTitle,
        availability: _externalWorkCompanionAvailability,
        entries: [
          SettingsChoiceEntry<String>(
            id: 'external_work_companion_mode',
            title: (ctx) => ctx.l10n.settingExternalCompanionMode,
            keywords: (l10n) => <String>['companion', 'audiosilo', 'meta', 'characters', 'recap'],
            icon: Icons.auto_stories_outlined,
            definition: AppSettingDefs.externalWorkCompanionMode,
            presentation: SettingsChoicePresentationMode.dialog,
            onValueSelected: _onExternalWorkCompanionModeSelected,
            optionsBuilder: (ctx) => <SettingsChoiceOption<String>>[
              SettingsChoiceOption<String>(
                value: ExternalWorkCompanionMode.off.storageValue,
                label: ctx.l10n.settingExternalCompanionModeOff,
              ),
              SettingsChoiceOption<String>(
                value: ExternalWorkCompanionMode.onDetailOpen.storageValue,
                label: ctx.l10n.settingExternalCompanionModeOnDetailOpen,
              ),
              SettingsChoiceOption<String>(
                value: ExternalWorkCompanionMode.onExpand.storageValue,
                label: ctx.l10n.settingExternalCompanionModeOnExpand,
              ),
            ],
          ),
          SettingsActionEntry(
            id: 'external_work_companion_base_url',
            availability: _externalWorkCompanionAvailability,
            title: (ctx) => ctx.l10n.settingExternalCompanionBaseUrl,
            description: (ctx) => ctx.l10n.settingExternalCompanionBaseUrlDescription,
            keywords: (l10n) => <String>['companion', 'audiosilo', 'meta', 'url', 'mirror'],
            icon: Icons.link_rounded,
            buttonLabel: (ctx) => ctx.l10n.actionEdit,
            onPressed: _openExternalWorkCompanionUrlDialog,
          ),
        ],
      ),
    ],
  );
}

SettingsAvailability _externalWorkCompanionAvailability(SettingsContext context) {
  if (context.capabilities.backend.browse.supportsWorkCompanionMetadata) {
    return const SettingsAvailability.hidden();
  }

  return const SettingsAvailability.available();
}

Future<void> _onExternalWorkCompanionModeSelected(BuildContext context, WidgetRef ref, String nextValue) async {
  final userId = ref.read(currentUserProvider).value?.id;
  if (userId == null) {
    return;
  }

  final settingsManager = ref.read(settingsManagerProvider.notifier);
  final currentRaw = settingsManager.getUserSetting<String>(userId, SettingKeys.externalWorkCompanionMode);
  final currentMode = ExternalWorkCompanionMode.fromStorageValue(currentRaw);
  final nextMode = ExternalWorkCompanionMode.fromStorageValue(nextValue);

  if (currentMode == ExternalWorkCompanionMode.off && nextMode != ExternalWorkCompanionMode.off) {
    final configuredUrl = settingsManager.getUserSetting<String>(userId, SettingKeys.externalWorkCompanionBaseUrl);
    final baseUrl = configuredUrl.trim().isEmpty ? defaultAudioSiloMetaBaseUrl : configuredUrl.trim();
    final parsedHost = Uri.tryParse(baseUrl)?.host;
    final host = (parsedHost != null && parsedHost.isNotEmpty) ? parsedHost : baseUrl;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = dialogContext.l10n;
        return AlertDialog(
          title: Text(l10n.settingExternalCompanionPrivacyTitle),
          content: Text(l10n.settingExternalCompanionPrivacyMessage(host)),
          actions: [
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(l10n.actionContinue)),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }
  }

  await settingsManager.setUserSetting(userId, SettingKeys.externalWorkCompanionMode, nextValue);
}

Future<void> _openExternalWorkCompanionUrlDialog(BuildContext context, WidgetRef ref) async {
  final userId = ref.read(currentUserProvider).value?.id;
  if (userId == null) {
    return;
  }

  final settingsManager = ref.read(settingsManagerProvider.notifier);
  final currentRaw = settingsManager.getUserSetting<String>(userId, SettingKeys.externalWorkCompanionBaseUrl);
  final controller = TextEditingController(text: currentRaw.isEmpty ? defaultAudioSiloMetaBaseUrl : currentRaw);

  String? validationError;
  final savedUrl = await showDialog<String>(
    context: context,
    builder: (dialogContext) {
      final l10n = dialogContext.l10n;
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(l10n.settingExternalCompanionBaseUrl),
            content: SizedBox(
              width: 420,
              child: StyledTextField(
                controller: controller,
                label: l10n.settingExternalCompanionBaseUrl,
                hintText: defaultAudioSiloMetaBaseUrl,
                errorText: validationError,
                onChanged: (_) {
                  if (validationError != null) {
                    setDialogState(() {
                      validationError = null;
                    });
                  }
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  controller.text = defaultAudioSiloMetaBaseUrl;
                  setDialogState(() {
                    validationError = null;
                  });
                },
                child: Text(l10n.actionReset),
              ),
              TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(l10n.actionCancel)),
              FilledButton(
                onPressed: () {
                  final normalized = normalizeServerUrl(controller.text);
                  if (normalized == null || normalized.isEmpty) {
                    setDialogState(() {
                      validationError = l10n.externalCompanionInvalidUrl;
                    });
                    return;
                  }

                  Navigator.of(dialogContext).pop(normalized);
                },
                child: Text(l10n.actionSave),
              ),
            ],
          );
        },
      );
    },
  );
  controller.dispose();

  if (savedUrl == null) {
    return;
  }

  await settingsManager.setUserSetting(userId, SettingKeys.externalWorkCompanionBaseUrl, savedUrl);
}

SettingsAvailability _libraryOrderAvailability(SettingsContext context) {
  if (!context.capabilities.backend.browse.supportsMultipleLibraries) {
    return const SettingsAvailability.hidden();
  }

  return const SettingsAvailability.available();
}

SettingsPageSpec _buildLibraryOrderPage() {
  return SettingsPageSpec(
    id: 'account.library.order',
    parentId: 'account.library',
    route: SettingsRoutes.libraryOrder,
    availability: _libraryOrderAvailability,
    scope: SettingScope.account,
    icon: Icons.sort_rounded,
    title: (ctx) => ctx.l10n.navLibraries,
    subtitle: (ctx) => ctx.l10n.settingsLibraryOrderDescription,
    requiresSignIn: true,
    customPageBuilder: (context, {focusEntryId}) => const LibraryOrderSettings(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'library_order_meta',
        title: (ctx) => ctx.l10n.navLibraries,
        description: (ctx) => ctx.l10n.settingsLibraryOrderDescription,
        keywords: (l10n) => <String>[l10n.navLibrary, 'order', 'sort', 'libraries'],
      ),
    ],
  );
}

SettingsPageSpec _buildLibraryViewsPage() {
  return SettingsPageSpec(
    id: 'account.library.views',
    parentId: 'account.library',
    route: SettingsRoutes.libraryViews,
    scope: SettingScope.account,
    icon: Icons.tune_rounded,
    title: (ctx) => ctx.l10n.navigationSettingsTitle,
    subtitle: (ctx) => ctx.l10n.navigationSettingsSubtitle,
    requiresSignIn: true,
    customPageBuilder: (context, {focusEntryId}) => const LibraryViewsSettings(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'library_views_meta',
        title: (ctx) => ctx.l10n.navigationSettingsTitle,
        description: (ctx) => ctx.l10n.navigationSettingsSubtitle,
        keywords: (l10n) => <String>[l10n.navLibrary, 'tabs', 'navigation', 'default view', 'views', 'mobile'],
      ),
    ],
  );
}

SettingsPageSpec _buildLibraryShelfPage() {
  return SettingsPageSpec(
    id: 'account.library.shelf',
    parentId: 'account.library',
    route: SettingsRoutes.libraryShelf,
    scope: SettingScope.account,
    icon: Icons.view_carousel_outlined,
    title: (ctx) => ctx.l10n.settingShelfSections,
    subtitle: (ctx) => ctx.l10n.settingShelfSectionsDescription,
    requiresSignIn: true,
    customPageBuilder: (context, {focusEntryId}) => const LibraryShelfSettings(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'library_shelf_meta',
        title: (ctx) => ctx.l10n.settingShelfSections,
        description: (ctx) => ctx.l10n.settingShelfSectionsDescription,
        keywords: (l10n) => <String>[l10n.navLibrary, 'shelf', 'home', 'sections'],
      ),
    ],
  );
}

SettingsPageSpec _buildLibraryViewSubtitlesPage() {
  return SettingsPageSpec(
    id: 'account.library.view_subtitles',
    parentId: 'account.library',
    route: SettingsRoutes.libraryViewSubtitles,
    scope: SettingScope.account,
    icon: Icons.subtitles_outlined,
    title: (ctx) => ctx.l10n.settingViewSubtitles,
    subtitle: (ctx) => ctx.l10n.settingViewSubtitlesDescription,
    requiresSignIn: true,
    customPageBuilder: (context, {focusEntryId}) => const LibraryViewSubtitleSettings(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'library_view_subtitles_meta',
        title: (ctx) => ctx.l10n.settingViewSubtitles,
        description: (ctx) => ctx.l10n.settingViewSubtitlesDescription,
        keywords: (l10n) => <String>[l10n.navLibrary, 'subtitle', 'card', 'metadata'],
      ),
    ],
  );
}

SettingsPageSpec _buildDownloadsPage() {
  return SettingsPageSpec(
    id: 'account.downloads',
    route: SettingsRoutes.downloads,
    scope: SettingScope.account,
    icon: Icons.download_for_offline_outlined,
    title: (ctx) => ctx.l10n.navDownloads,
    subtitle: (ctx) => ctx.l10n.settingsDownloadsDescription,
    requiresSignIn: true,
    customPageBuilder: (context, {focusEntryId}) => const DownloadSettings(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'download_location_meta',
        title: (ctx) => ctx.l10n.settingDownloadLocation,
        description: (ctx) => ctx.l10n.settingDownloadLocationDescription,
        keywords: (l10n) => <String>[l10n.navDownloads, l10n.actionDownload, 'folder', 'storage', 'path'],
        availability: (ctx) {
          if (ctx.supportsCustomDownloadLocation) {
            return const SettingsAvailability.available();
          }

          return const SettingsAvailability.hidden();
        },
      ),
      SettingsSearchMetadata(
        id: 'download_preference_meta',
        title: (ctx) => ctx.l10n.settingDownloadPreference,
        description: (ctx) => ctx.l10n.settingDownloadPreferenceDescription,
        keywords: (l10n) => <String>[l10n.navDownloads, l10n.actionDownload, 'format', 'preference'],
      ),
      SettingsSearchMetadata(
        id: 'download_all_audio_meta',
        title: (ctx) => ctx.l10n.settingDownloadAllAudioFiles,
        description: (ctx) => ctx.l10n.settingDownloadAllAudioFilesDescription,
        keywords: (l10n) => <String>[l10n.navDownloads, l10n.actionDownload, 'audio', 'tracks'],
      ),
      SettingsSearchMetadata(
        id: 'download_wifi_only_meta',
        title: (ctx) => ctx.l10n.settingDownloadOnlyOnWiFi,
        description: (ctx) => ctx.l10n.settingDownloadOnlyOnWiFiDescription,
        keywords: (l10n) => <String>[l10n.navDownloads, l10n.actionDownload, 'wifi', 'wi-fi', 'cellular', 'network'],
      ),
      SettingsSearchMetadata(
        id: 'download_max_parallel_meta',
        title: (ctx) => ctx.l10n.settingMaximumParallelDownloads,
        description: (ctx) => ctx.l10n.settingMaximumParallelDownloadsDescription,
        keywords: (l10n) => <String>[l10n.navDownloads, l10n.actionDownload, 'parallel', 'concurrent'],
      ),
    ],
  );
}

SettingsPageSpec _buildSmartDownloadsPage() {
  return SettingsPageSpec(
    id: 'account.downloads.smart',
    parentId: 'account.downloads',
    route: SettingsRoutes.smartDownloads,
    scope: SettingScope.account,
    icon: Icons.download_for_offline_rounded,
    title: (ctx) => ctx.l10n.settingSmartDownloads,
    subtitle: (ctx) => ctx.l10n.settingSmartDownloadsDescription,
    requiresSignIn: true,
    availability: (ctx) {
      if (!ctx.capabilities.canDownload) {
        return const SettingsAvailability.hidden();
      }

      return const SettingsAvailability.available();
    },
    customPageBuilder: (context, {focusEntryId}) => const SmartDownloadsSettings(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'smart_downloads_meta',
        title: (ctx) => ctx.l10n.settingSmartDownloads,
        description: (ctx) => ctx.l10n.settingSmartDownloadsDescription,
        keywords: (l10n) => <String>[l10n.navDownloads, l10n.actionDownload, 'smart', 'auto download', 'queue'],
      ),
    ],
  );
}

SettingsPageSpec _buildConnectedDevicesPage() {
  return SettingsPageSpec(
    id: 'account.connected_devices',
    route: SettingsRoutes.connectedDevices,
    scope: SettingScope.account,
    icon: Icons.devices_rounded,
    title: (ctx) => ctx.l10n.settingsConnectedDevices,
    requiresSignIn: true,
    availability: (ctx) {
      if (!ctx.capabilities.canManageConnectedDevices) {
        return const SettingsAvailability.hidden();
      }

      return const SettingsAvailability.available();
    },
    customPageBuilder: (context, {focusEntryId}) => const ConnectedDevicesScreen(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'connected_devices_meta',
        title: (ctx) => ctx.l10n.settingsConnectedDevices,
        keywords: (l10n) => <String>[l10n.settingsConnectedDevices, 'devices', 'sessions', 'sign out'],
      ),
    ],
  );
}

SettingsPageSpec _buildAccountTokensPage() {
  return SettingsPageSpec(
    id: 'account.tokens',
    route: SettingsRoutes.accountTokens,
    scope: SettingScope.account,
    icon: Icons.key_rounded,
    title: (ctx) => ctx.l10n.settingsAccountTokens,
    requiresSignIn: true,
    availability: (ctx) {
      if (!ctx.capabilities.canManageAccountTokens) {
        return const SettingsAvailability.hidden();
      }

      return const SettingsAvailability.available();
    },
    customPageBuilder: (context, {focusEntryId}) => const AccountTokensScreen(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'account_tokens_meta',
        title: (ctx) => ctx.l10n.settingsAccountTokens,
        keywords: (l10n) => <String>[l10n.settingsAccountTokens, 'api', 'tokens', 'kosync', 'opds', 'recovery'],
      ),
    ],
  );
}

SettingsPageSpec _buildAccountRatingsPage() {
  return SettingsPageSpec(
    id: 'account.ratings',
    route: SettingsRoutes.accountRatings,
    scope: SettingScope.account,
    icon: Icons.star_outline_rounded,
    title: (ctx) => ctx.l10n.facetRatings,
    requiresSignIn: true,
    availability: (ctx) {
      if (!ctx.capabilities.canViewAccountRatings) {
        return const SettingsAvailability.hidden();
      }

      return const SettingsAvailability.available();
    },
    customPageBuilder: (context, {focusEntryId}) => const AccountRatingsScreen(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'account_ratings_meta',
        title: (ctx) => ctx.l10n.facetRatings,
        keywords: (l10n) => <String>[l10n.facetRatings, 'ratings', 'reviews', 'stars'],
      ),
    ],
  );
}

SettingsPageSpec _buildHouseholdPage() {
  return SettingsPageSpec(
    id: 'account.household',
    route: SettingsRoutes.household,
    scope: SettingScope.account,
    icon: Icons.home_outlined,
    title: (ctx) => ctx.l10n.settingsHousehold,
    requiresSignIn: true,
    availability: (ctx) {
      if (!ctx.capabilities.canManageHousehold) {
        return const SettingsAvailability.hidden();
      }

      return const SettingsAvailability.available();
    },
    customPageBuilder: (context, {focusEntryId}) => const HouseholdSettingsScreen(),
    searchableMetadata: [
      SettingsSearchMetadata(
        id: 'household_meta',
        title: (ctx) => ctx.l10n.settingsHousehold,
        keywords: (l10n) => <String>[l10n.settingsHousehold, 'family', 'members', 'kids', 'sharing'],
      ),
    ],
  );
}
