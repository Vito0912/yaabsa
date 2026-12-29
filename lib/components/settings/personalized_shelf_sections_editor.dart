import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/components/settings/reorderable_shelf_list.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/library/pinned_shelf_provider.dart';
import 'package:yaabsa/util/home_navigation_preferences.dart';
import 'package:yaabsa/util/personalized_shelf_preferences.dart';
import 'package:yaabsa/util/l10n.dart';

class PersonalizedShelfSectionsEditor extends ConsumerStatefulWidget {
  const PersonalizedShelfSectionsEditor({super.key, required this.userId, required this.mediaType});

  final String userId;
  final HomeLibraryMediaType mediaType;

  @override
  ConsumerState<PersonalizedShelfSectionsEditor> createState() => _PersonalizedShelfSectionsEditorState();
}

class _PersonalizedShelfSectionsEditorState extends ConsumerState<PersonalizedShelfSectionsEditor> {
  bool _isSaving = false;

  String get _settingKey => PersonalizedShelfPreferencesCodec.settingKeyFor(widget.mediaType);

  Future<void> _persistPreferences(
    PersonalizedShelfPreferences preferences, {
    String? successMessage,
    bool clearPinnedLibraries = false,
  }) async {
    if (_isSaving) {
      return;
    }

    final l10n = context.l10n;
    setState(() => _isSaving = true);

    try {
      if (clearPinnedLibraries) {
        final libraries = await ref.read(userLibrariesProvider.future);
        final libraryIds = libraries
            .where((library) => HomeLibraryMediaType.fromLibraryMediaType(library.legacyMediaType) == widget.mediaType)
            .map((library) => library.id);
        await ref.read(pinnedShelfControllerProvider.notifier).clearLibraries(libraryIds);
      }

      await ref
          .read(settingsManagerProvider.notifier)
          .setUserSetting<String>(widget.userId, _settingKey, PersonalizedShelfPreferencesCodec.encode(preferences));

      if (!mounted || successMessage == null || successMessage.isEmpty) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.errorOperationFailed(l10n.operationSaveSettings, error.toString()))));
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _handleVisibilityToggle(
    PersonalizedShelfPreferences preferences,
    String sectionId,
    bool isVisible,
  ) async {
    final nextPreferences = preferences.withVisibility(sectionId, isVisible);
    await _persistPreferences(
      nextPreferences,
      clearPinnedLibraries: sectionId == PersonalizedShelfSection.pinned.id && !isVisible,
    );
  }

  Future<void> _handleReorder(PersonalizedShelfPreferences preferences, int oldIndex, int newIndex) async {
    if (newIndex == oldIndex) {
      return;
    }

    final nextPreferences = preferences.reordered(oldIndex, newIndex);
    await _persistPreferences(nextPreferences);
  }

  Future<void> _resetToDefaults() async {
    final defaults = PersonalizedShelfPreferencesCodec.defaultsFor(widget.mediaType);
    final l10n = context.l10n;
    final title = l10n.headingPersonalizedShelfPreferences(widget.mediaType.name);
    await _persistPreferences(
      defaults,
      successMessage: l10n.statusPreferencesReset(title),
      clearPinnedLibraries: defaults.hiddenSectionIds.contains(PersonalizedShelfSection.pinned.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = context.l10n.headingPersonalizedShelfPreferences(widget.mediaType.name);
    final appDatabase = ref.watch(appDatabaseProvider);
    final fallbackRawValue = ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<String>(
          widget.userId,
          _settingKey,
          defaultValue: PersonalizedShelfPreferencesCodec.defaultEncodedFor(widget.mediaType),
        );

    return StreamBuilder<UserSettingEntry?>(
      stream: appDatabase.watchUserSetting(widget.userId, _settingKey),
      builder: (context, snapshot) {
        final rawValue = snapshot.data?.value ?? fallbackRawValue;
        final preferences = PersonalizedShelfPreferencesCodec.decode(rawValue, widget.mediaType);
        final capabilities = ref.watch(effectiveCapabilitiesProvider);
        final supportedIds = preferences.orderedSectionIds
            .where((id) => _isSectionSupported(id, capabilities))
            .toList(growable: false);

        return ReorderableShelfList(
          title: title,
          keyPrefix: widget.mediaType.name,
          isBusy: _isSaving,
          onReset: _isSaving ? null : _resetToDefaults,
          items: [
            for (final sectionId in supportedIds)
              ReorderableShelfItem(
                id: sectionId,
                label: PersonalizedShelfSection.fromId(sectionId)?.label ?? sectionId,
                icon: PersonalizedShelfSection.fromId(sectionId)?.icon ?? Icons.view_carousel_outlined,
                isVisible: !preferences.hiddenSectionIds.contains(sectionId),
              ),
          ],
          onReorder: (oldIndex, newIndex) => _handleReorder(preferences, oldIndex, newIndex),
          onVisibilityChanged: (sectionId, nextValue) => _handleVisibilityToggle(preferences, sectionId, nextValue),
        );
      },
    );
  }
}

bool _isSectionSupported(String sectionId, EffectiveCapabilities capabilities) {
  final section = PersonalizedShelfSection.fromId(sectionId);
  if (section == null) {
    return true;
  }

  return switch (section) {
    PersonalizedShelfSection.continueSeries || PersonalizedShelfSection.recentSeries => capabilities.canShowSeries,
    PersonalizedShelfSection.newestAuthors => capabilities.canShowAuthors,
    PersonalizedShelfSection.newestEpisodes => capabilities.canShowLatestEpisodes,
    PersonalizedShelfSection.discover => capabilities.canShowPersonalizedShelves,
    PersonalizedShelfSection.continueListening || PersonalizedShelfSection.listenAgain => capabilities.canUseAudiobooks,
    PersonalizedShelfSection.continueReading => capabilities.canUseEbooks,
    PersonalizedShelfSection.downloads => capabilities.canDownload,
    PersonalizedShelfSection.pinned || PersonalizedShelfSection.recentlyAdded => true,
  };
}
