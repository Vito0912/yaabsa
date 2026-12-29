import 'package:backend_core/backend_core.dart' show BackendFeature;
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:yaabsa/components/app/item/item_progress_actions.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:yaabsa/models/internal_download.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_data.dart';
import 'package:backend_abs/api/library/personalized_library.dart';
import 'package:backend_abs/api/library_items/author.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/series.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/components/app/item/editor/library_item_edit_overlay.dart';
import 'package:yaabsa/components/app/library/household_listening_shelf.dart';
import 'package:yaabsa/components/app/library/library_items_grid.dart' show libraryGridCoverCacheSize;
import 'package:yaabsa/components/app/library/library_multi_select_host.dart';
import 'package:yaabsa/components/app/library/play_queue_shelf.dart';
import 'package:yaabsa/components/app/library/upcoming_releases_shelf.dart';
import 'package:yaabsa/components/common/author_card.dart';
import 'package:yaabsa/components/common/library_item_widget.dart';
import 'package:yaabsa/components/common/multi_book_entry_widget.dart';
import 'package:yaabsa/components/common/scroll_to_top_button.dart';
import 'package:yaabsa/features/library/widgets/play_visible_shelf_action.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';
import 'package:yaabsa/provider/library/pinned_shelf_provider.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/home_navigation_preferences.dart';
import 'package:yaabsa/util/layout_sizes.dart';
import 'package:yaabsa/util/personalized_shelf_preferences.dart';
import 'package:yaabsa/util/server_management_preferences.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:yaabsa/util/widget_bridge.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class PersonalizedView extends HookConsumerWidget {
  const PersonalizedView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final editingItemId = useState<String?>(null);
    final currentUserAsync = ref.watch(currentUserProvider);
    final librariesAsync = ref.watch(userLibrariesProvider);
    final selectedLibraryIdAsync = ref.watch(selectedLibraryIdProvider);
    final selectedLibrary = ref.watch(selectedLibraryProvider);

    if (selectedLibrary == null) {
      final isResolvingLibrary =
          (currentUserAsync.isLoading && !currentUserAsync.hasValue) ||
          (librariesAsync.isLoading && !librariesAsync.hasValue) ||
          (selectedLibraryIdAsync.isLoading && !selectedLibraryIdAsync.hasValue);
      if (isResolvingLibrary) {
        return const Center(child: YaabsaCircularProgressIndicator());
      }

      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    final currentUser = currentUserAsync.value;
    final shelfMediaType = HomeLibraryMediaType.fromLibraryMediaType(selectedLibrary.legacyMediaType);
    final shelfSettingKey = PersonalizedShelfPreferencesCodec.settingKeyFor(shelfMediaType);
    final shelfDefaultValue = PersonalizedShelfPreferencesCodec.defaultEncodedFor(shelfMediaType);
    final shelfSettingValue = watchUserSetting<String>(
      ref,
      currentUser?.id,
      shelfSettingKey,
      defaultValue: shelfDefaultValue,
    );
    final shelfPreferences = PersonalizedShelfPreferencesCodec.decode(shelfSettingValue, shelfMediaType);
    final pinnedSectionEnabled =
        shelfPreferences.orderedSectionIds.contains('pinned') && !shelfPreferences.hiddenSectionIds.contains('pinned');

    final serverReachable = ref.watch(serverStatusProvider).value ?? true;
    final personalizedLibraryAsyncValue = ref.watch(personalizedLibraryProvider(selectedLibrary.id));
    final downloadsSectionEnabled =
        shelfPreferences.orderedSectionIds.contains('downloads') &&
        !shelfPreferences.hiddenSectionIds.contains('downloads');
    final downloadsAsyncValue = downloadsSectionEnabled
        ? ref.watch(libraryDownloadsProvider(selectedLibrary.id))
        : const AsyncData<List<InternalDownload>>(<InternalDownload>[]);
    final pinnedItemsAsyncValue = pinnedSectionEnabled
        ? ref.watch(pinnedShelfItemsProvider(selectedLibrary.id))
        : const AsyncData<List<LibraryItem>>(<LibraryItem>[]);
    final pinnedItems = pinnedItemsAsyncValue.value;
    final downloads = downloadsAsyncValue.value;
    final downloadItems = downloads
        ?.map((d) {
          if (d.item == null) return null;
          var item = d.item!;
          if (d.episode != null) {
            final media = item.media;
            final podcastMedia = media?.podcastMedia;
            if (media != null && podcastMedia != null) {
              item = item.copyWith(
                media: media.copyWith(podcastMedia: podcastMedia.copyWith(episodes: [d.episode!])),
                recentEpisode: d.episode,
              );
            }
          }
          return _withLocalCoverPath(item, d.coverPath);
        })
        .whereType<LibraryItem>()
        .toList();
    final showShelfPlayButtonSettingValue = ref.watch(
      globalSettingByKeyProvider(SettingKeys.personalizedShelfShowPlayVisibleButton),
    );
    final showShelfPlayButton = SettingsParser.decodeValue<bool>(
      showShelfPlayButtonSettingValue.value,
      defaultSettings[SettingKeys.personalizedShelfShowPlayVisibleButton] as bool,
    );
    final filterDataAsync = (serverReachable && editingItemId.value != null)
        ? ref.watch(libraryFilterDataProvider(selectedLibrary.id))
        : const AsyncData<LibraryFilterData?>(null);
    final managementPreferences = readServerManagementPreferences(ref, currentUser?.id);
    final personalizedLibraryForWidgets = personalizedLibraryAsyncValue.asData?.value;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final appLifecycleState = useAppLifecycleState();

    useEffect(
      () {
        final personalizedLibrary = personalizedLibraryForWidgets;
        if (personalizedLibrary == null) {
          return null;
        }

        unawaited(
          Future<void>(() async {
            await WidgetBridge.publishPersonalizedLibrarySnapshots(
              userId: currentUser?.id,
              userName: currentUser?.username,
              libraryId: selectedLibrary.id,
              libraryName: selectedLibrary.name,
              personalizedLibrary: personalizedLibrary,
              api: ref.read(absApiProvider),
              isDarkMode: isDarkMode,
            );

            if (appLifecycleState == AppLifecycleState.resumed) {
              final shouldPopulateAll = await WidgetBridge.consumePopulateAllRequest();
              if (shouldPopulateAll) {
                await WidgetBridge.triggerWidgetUpdate();
              }
            }
          }),
        );

        return null;
      },
      [
        selectedLibrary.id,
        selectedLibrary.name,
        personalizedLibraryForWidgets,
        isDarkMode,
        appLifecycleState,
        currentUser?.id,
        currentUser?.username,
        currentUser?.preferredAuthToken,
      ],
    );

    Future<void> refreshPersonalizedLibrary({bool withLoading = false}) async {
      final activeCapabilities = ref.read(effectiveCapabilitiesProvider);
      if (activeCapabilities.backend.supportsFeature(BackendFeature.upcomingReleases)) {
        ref.invalidate(upcomingReleasesProvider(selectedLibrary.id));
      }

      await Future.wait<void>([
        _retryPersonalizedLibrary(ref: ref, libraryId: selectedLibrary.id, withLoading: withLoading),
        ref.read(mediaProgressProvider.notifier).refreshAllProgress(clearBefore: false),
      ]);
    }

    final personalizedLibrary = personalizedLibraryAsyncValue.value;
    final isLibraryLoading =
        (personalizedLibraryAsyncValue.isLoading && personalizedLibrary == null) || currentUserAsync.isLoading;
    final libraryError = personalizedLibraryAsyncValue.hasError && personalizedLibrary == null
        ? personalizedLibraryAsyncValue.error
        : null;

    final showOfflineDownloadsOnly =
        !serverReachable &&
        personalizedLibrary == null &&
        downloadsSectionEnabled &&
        (downloadItems?.isNotEmpty ?? false);
    final showOfflinePinnedOnly =
        !serverReachable && personalizedLibrary == null && pinnedSectionEnabled && (pinnedItems?.isNotEmpty ?? false);
    final showOfflineLocalOnly = showOfflineDownloadsOnly || showOfflinePinnedOnly;

    if (libraryError != null && !showOfflineLocalOnly) {
      final title = serverReachable ? context.l10n.errorUnableToLoadContent : context.l10n.errorConnectionUnavailable;
      final message = serverReachable ? context.l10n.errorRefreshAndTryAgain : context.l10n.errorRefreshWhenConnected;

      return _PersonalizedFeedbackView(
        icon: serverReachable ? Icons.error_outline_rounded : Icons.cloud_off_rounded,
        title: title,
        message: message,
        onRefresh: () => refreshPersonalizedLibrary(withLoading: true),
      );
    }

    final api = ref.watch(absApiProvider);
    final backend = ref.watch(activeBackendProvider);
    if (api == null && backend == null && !isLibraryLoading && !showOfflineLocalOnly) {
      return _PersonalizedFeedbackView(
        icon: Icons.cloud_off_rounded,
        title: context.l10n.errorConnectionUnavailable,
        message: context.l10n.errorRefreshWhenConnected,
        onRefresh: refreshPersonalizedLibrary,
      );
    }

    if (personalizedLibrary == null && !isLibraryLoading && !showOfflineLocalOnly) {
      return _PersonalizedFeedbackView(
        icon: serverReachable ? Icons.view_carousel_outlined : Icons.cloud_off_rounded,
        title: serverReachable ? context.l10n.statusNoPersonalizedSections : context.l10n.errorConnectionUnavailable,
        message: serverReachable ? context.l10n.errorRefreshAndTryAgain : context.l10n.errorRefreshWhenConnected,
        onRefresh: refreshPersonalizedLibrary,
      );
    }

    final List<_SectionData> sections;
    if (isLibraryLoading) {
      final visibleSectionIds = shelfPreferences.orderedSectionIds
          .where((id) => !shelfPreferences.hiddenSectionIds.contains(id))
          .toList();

      sections = <_SectionData>[];
      for (final sectionId in visibleSectionIds) {
        if (sectionId == 'downloads') {
          if (downloads != null && downloads.isEmpty) {
            continue;
          }
        }
        if (sectionId == 'pinned' && (pinnedItems?.isEmpty ?? true)) {
          continue;
        }
        final section = PersonalizedShelfSection.fromId(sectionId);
        final title = section?.label ?? sectionId;
        final kind = _kindForSectionId(sectionId);

        if (sectionId == 'downloads' && downloads != null && downloads.isNotEmpty && api != null) {
          sections.add(
            _SectionData(
              id: 'downloads',
              title: context.l10n.navDownloads,
              kind: _ShelfEntityKind.libraryItem,
              entities: downloadItems ?? const [],
              isShimmer: false,
            ),
          );
        } else if (sectionId == 'pinned' && pinnedItems != null && pinnedItems.isNotEmpty && api != null) {
          sections.add(
            _SectionData(
              id: 'pinned',
              title: context.l10n.shelfPinned,
              kind: _ShelfEntityKind.libraryItem,
              entities: pinnedItems,
            ),
          );
        } else {
          sections.add(_SectionData(id: sectionId, title: title, kind: kind, entities: const [], isShimmer: true));
        }
      }
    } else {
      var rawSections = _buildSections(
        personalizedLibrary ?? const PersonalizedLibrary(),
        downloadedItems: downloadItems,
        pinnedItems: pinnedItems,
        l10n: context.l10n,
      );
      sections = _applyShelfSectionPreferences(rawSections, shelfPreferences);
    }

    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    final showUpcomingReleases = capabilities.backend.supportsFeature(BackendFeature.upcomingReleases);
    final showHouseholdSharing = capabilities.backend.supportsFeature(BackendFeature.householdSharing);
    final showServerPlayQueue = capabilities.backend.supportsFeature(BackendFeature.serverPlayQueue);

    if (sections.isEmpty && !showUpcomingReleases && !showHouseholdSharing && !showServerPlayQueue) {
      return _PersonalizedFeedbackView(
        icon: Icons.view_carousel_outlined,
        title: context.l10n.statusNoPersonalizedSections,
        message: context.l10n.errorRefreshAndTryAgain,
        onRefresh: refreshPersonalizedLibrary,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final horizontalPadding = width >= 1200
            ? 24.0
            : width >= 700
            ? 18.0
            : 10.0;
        final verticalPadding = width >= 1200 ? 22.0 : 14.0;
        final libraryTileWidth = appGridTileWidth;
        final visibleLibraryItems = _collectVisibleShelfLibraryItems(sections);
        final canManageBooks = selectedLibrary.legacyMediaType == 'book';
        final canEditItems = capabilities.canEditMetadata && managementPreferences.editItemsEnabled;
        final canQuickMatchItems =
            canManageBooks &&
            canEditItems &&
            capabilities.featureGate(BackendFeature.metadataMatch).isAllowed &&
            managementPreferences.allowMatchesQuickMatchesEnabled;
        final editableItemIds = visibleLibraryItems
            .where((item) => item.collapsedSeries == null)
            .map((item) => item.id)
            .toList(growable: false);

        if (editingItemId.value != null && !editableItemIds.contains(editingItemId.value)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            editingItemId.value = null;
          });
        }

        final trailingShelves = <Widget>[
          if (showHouseholdSharing) const HouseholdListeningShelf(),
          if (showUpcomingReleases) UpcomingReleasesShelf(libraryId: selectedLibrary.id),
        ];
        final leadingOffset = showServerPlayQueue ? 1 : 0;

        return LibraryMultiSelectHost(
          scopeKey: 'shelf:${selectedLibrary.id}',
          libraryId: selectedLibrary.id,
          visibleItems: visibleLibraryItems,
          canAddToPlaylist: canManageBooks && capabilities.canShowPlaylists && currentUser != null,
          canAddToCollection:
              canManageBooks &&
              capabilities.canShowCollections &&
              capabilities.canEditMetadata &&
              managementPreferences.collectionsEnabled,
          canQuickMatchItems: canQuickMatchItems,
          canDeleteItems: canManageBooks && capabilities.canDeleteItems && managementPreferences.deleteItemsEnabled,
          currentUserId: currentUser?.id,
          onAfterDelete: () => refreshPersonalizedLibrary(withLoading: false),
          builder: (context, selection) {
            final bottomInset = MediaQuery.paddingOf(context).bottom;

            return Stack(
              children: [
                Positioned.fill(
                  child: Column(
                    children: [
                      if (!serverReachable && !isLibraryLoading) _PersonalizedConnectionBanner(),
                      Expanded(
                        child: ScreenRefreshIndicator(
                          onRefresh: refreshPersonalizedLibrary,
                          child: ListView.separated(
                            controller: scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            addAutomaticKeepAlives: false,
                            padding: EdgeInsets.fromLTRB(
                              horizontalPadding,
                              verticalPadding,
                              horizontalPadding,
                              verticalPadding + bottomInset,
                            ),
                            itemCount: leadingOffset + sections.length + trailingShelves.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              if (showServerPlayQueue && index == 0) {
                                return PlayQueueShelf(
                                  api: api,
                                  libraryTileWidth: libraryTileWidth,
                                  viewportWidth: width,
                                );
                              }

                              final sectionIndex = index - leadingOffset;
                              if (sectionIndex >= sections.length) {
                                return trailingShelves[sectionIndex - sections.length];
                              }

                              final section = sections[sectionIndex];
                              if (section.isShimmer) {
                                return _ShimmerSectionRow(
                                  title: section.title,
                                  kind: section.kind,
                                  libraryTileWidth: libraryTileWidth,
                                  viewportWidth: width,
                                );
                              }
                              return _SectionRow(
                                key: ValueKey(section.id),
                                section: section,
                                api: api,
                                libraryTileWidth: libraryTileWidth,
                                viewportWidth: width,
                                showPlayVisibleButton: showShelfPlayButton,
                                selectionMode: selection.selectionMode,
                                selectedItemIds: selection.selectedItemIds,
                                onToggleSelection: selection.toggleSelectionById,
                                onEnterSelectionMode: selection.enterSelectionById,
                                canEditItems: canEditItems,
                                onEditItem: (item) {
                                  if (selection.selectionMode || item.collapsedSeries != null) {
                                    return;
                                  }
                                  editingItemId.value = item.id;
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ScrollToTopButton(controller: scrollController),
                if (editingItemId.value != null && editableItemIds.contains(editingItemId.value))
                  LibraryItemEditOverlay(
                    orderedItemIds: editableItemIds,
                    currentItemId: editingItemId.value!,
                    filterData: filterDataAsync.asData?.value,
                    onSelectItem: (itemId) {
                      editingItemId.value = itemId;
                    },
                    onClose: () {
                      editingItemId.value = null;
                    },
                    onItemSaved: (_, _) async {},
                  ),
              ],
            );
          },
        );
      },
    );
  }
}

Future<void> _retryPersonalizedLibrary({
  required WidgetRef ref,
  required String libraryId,
  required bool withLoading,
}) async {
  if (!ref.read(serverReachabilityProvider)) {
    ref.invalidate(serverStatusProvider);
  }

  await ref
      .read(personalizedLibraryProvider(libraryId).notifier)
      .refresh(libraryId, withLoading: withLoading, bypassCache: true);
}

class _PersonalizedConnectionBanner extends StatelessWidget {
  const _PersonalizedConnectionBanner();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(10, 8, 10, 0),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.error.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.cloud_off_rounded, size: 18, color: colorScheme.onErrorContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.l10n.statusConnectionUnstableUsingCachedData,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.onErrorContainer),
            ),
          ),
        ],
      ),
    );
  }
}

class _PersonalizedFeedbackView extends StatelessWidget {
  const _PersonalizedFeedbackView({
    required this.icon,
    required this.title,
    required this.message,
    required this.onRefresh,
  });

  final IconData icon;
  final String title;
  final String message;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return ScreenRefreshIndicator(
      onRefresh: onRefresh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - 32),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 36, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(height: 12),
                      Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          FilledButton.icon(
                            onPressed: () async {
                              await onRefresh();
                            },
                            icon: const Icon(Icons.refresh_rounded),
                            label: Text(context.l10n.actionRetry),
                          ),
                          OutlinedButton.icon(
                            onPressed: () {
                              context.go('/?tab=downloads&intent=downloads');
                            },
                            icon: const Icon(Icons.download_rounded),
                            label: Text(context.l10n.actionOpenDownloads),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

enum _ShelfEntityKind { libraryItem, series, author, episode }

const _continueListeningShelfId = 'continue-listening';
const _newestEpisodesShelfId = 'newest-episodes';
const _recentSeriesShelfId = 'recent-series';
const _newestAuthorsShelfId = 'newest-authors';

String _preferredShelfTitle(String sectionId, String fallbackTitle, AppLocalizations l10n) {
  switch (sectionId) {
    case _recentSeriesShelfId:
      return l10n.shelfRecentlyAddedSeries;
    case _newestAuthorsShelfId:
      return l10n.shelfRecentlyAddedAuthors;
    default:
      return fallbackTitle;
  }
}

class _SectionData {
  _SectionData({
    required this.id,
    required this.title,
    required this.kind,
    required this.entities,
    this.isShimmer = false,
  });

  final String id;
  final String title;
  final _ShelfEntityKind kind;
  final List<Object> entities;
  final bool isShimmer;
}

List<_SectionData> _buildSections(
  PersonalizedLibrary library, {
  required List<LibraryItem>? downloadedItems,
  required List<LibraryItem>? pinnedItems,
  required AppLocalizations l10n,
}) {
  final sections = <_SectionData>[];

  void addSection<T>(ShelfEntry<T>? shelf, _ShelfEntityKind kind) {
    if (shelf == null || shelf.entities.isEmpty) return;
    sections.add(
      _SectionData(
        id: shelf.id,
        title: _preferredShelfTitle(shelf.id, shelf.label, l10n),
        kind: kind,
        entities: shelf.entities.cast<Object>(),
      ),
    );
  }

  ShelfEntry<LibraryItem>? newestEpisodesAsLibraryItems;
  for (final shelf in library.extraLibraryShelves) {
    if (shelf.id == _newestEpisodesShelfId) {
      newestEpisodesAsLibraryItems = shelf;
      break;
    }
  }

  addSection(library.continueListening, _ShelfEntityKind.libraryItem);
  addSection(newestEpisodesAsLibraryItems, _ShelfEntityKind.libraryItem);
  addSection(library.listenAgain, _ShelfEntityKind.libraryItem);

  addSection(library.continueSeries, _ShelfEntityKind.libraryItem);
  addSection(library.recentlyAdded, _ShelfEntityKind.libraryItem);
  addSection(library.discover, _ShelfEntityKind.libraryItem);
  addSection(library.recentSeries, _ShelfEntityKind.series);
  addSection(library.newestAuthors, _ShelfEntityKind.author);

  if (newestEpisodesAsLibraryItems == null) {
    addSection(library.newestEpisodes, _ShelfEntityKind.episode);
  }

  if (downloadedItems == null) {
    sections.add(
      _SectionData(id: 'downloads', title: l10n.navDownloads, kind: _ShelfEntityKind.libraryItem, entities: const []),
    );
  } else if (downloadedItems.isNotEmpty) {
    sections.add(
      _SectionData(
        id: 'downloads',
        title: l10n.navDownloads,
        kind: _ShelfEntityKind.libraryItem,
        entities: downloadedItems,
      ),
    );
  }

  if (pinnedItems != null && pinnedItems.isNotEmpty) {
    sections.add(
      _SectionData(id: 'pinned', title: l10n.shelfPinned, kind: _ShelfEntityKind.libraryItem, entities: pinnedItems),
    );
  }

  for (final shelf in library.extraLibraryShelves) {
    if (shelf.id == _newestEpisodesShelfId) {
      continue;
    }
    addSection(shelf, _ShelfEntityKind.libraryItem);
  }

  for (final shelf in library.extraEpisodeShelves) {
    addSection(shelf, _ShelfEntityKind.episode);
  }

  return sections;
}

List<_SectionData> _applyShelfSectionPreferences(
  List<_SectionData> sections,
  PersonalizedShelfPreferences preferences,
) {
  if (sections.isEmpty) {
    return sections;
  }

  final hiddenSectionIds = preferences.hiddenSectionIds;
  final sectionById = <String, _SectionData>{};
  for (final section in sections) {
    sectionById.putIfAbsent(section.id, () => section);
  }

  final orderedSections = <_SectionData>[];
  final includedIds = <String>{};

  for (final sectionId in preferences.orderedSectionIds) {
    final section = sectionById[sectionId];
    if (section == null || hiddenSectionIds.contains(section.id) || !includedIds.add(section.id)) {
      continue;
    }

    orderedSections.add(section);
  }

  for (final section in sections) {
    if (hiddenSectionIds.contains(section.id) || !includedIds.add(section.id)) {
      continue;
    }

    orderedSections.add(section);
  }

  return orderedSections;
}

List<LibraryItem> _collectVisibleShelfLibraryItems(List<_SectionData> sections) {
  final items = <LibraryItem>[];
  final seenIds = <String>{};

  for (final section in sections) {
    for (final entity in section.entities) {
      if (entity is! LibraryItem) {
        continue;
      }

      if (!seenIds.add(libraryItemSelectionKey(entity))) {
        continue;
      }

      items.add(entity);
    }
  }

  return items;
}

class _SectionRow extends HookWidget {
  const _SectionRow({
    super.key,
    required this.section,
    required this.api,
    required this.libraryTileWidth,
    required this.viewportWidth,
    required this.showPlayVisibleButton,
    required this.selectionMode,
    required this.selectedItemIds,
    required this.onToggleSelection,
    required this.onEnterSelectionMode,
    required this.canEditItems,
    required this.onEditItem,
  });

  final _SectionData section;
  final ABSApi? api;
  final double libraryTileWidth;
  final double viewportWidth;
  final bool showPlayVisibleButton;
  final bool selectionMode;
  final Set<String> selectedItemIds;
  final ValueChanged<String> onToggleSelection;
  final ValueChanged<String> onEnterSelectionMode;
  final bool canEditItems;
  final ValueChanged<LibraryItem> onEditItem;

  bool get _supportsPlayVisibleButton {
    return section.id == _continueListeningShelfId || section.id == _newestEpisodesShelfId;
  }

  Future<void> _playVisibleShelfItems(BuildContext context, List<PlayVisibleShelfEntry> playableEntries) async {
    if (playableEntries.isEmpty) {
      return;
    }

    try {
      final firstEntry = playableEntries.first;
      if (firstEntry.episode != null) {
        audioHandler.setQueueFromPodcastEpisode(firstEntry.item, firstEntry.episode!);
      } else {
        audioHandler.setQueueFromLibraryItem(firstEntry.item);
      }

      for (final entry in playableEntries.skip(1)) {
        if (entry.episode != null) {
          audioHandler.addPodcastEpisodeToQueue(entry.item, entry.episode!);
        } else {
          audioHandler.addLibraryItemToQueue(entry.item);
        }
      }

      await audioHandler.play();
    } catch (_) {
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorQueueVisibleItems)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scrollController = useScrollController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4, right: 4, bottom: 8),
              child: Text(section.title, style: Theme.of(context).textTheme.titleMedium),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!selectionMode && showPlayVisibleButton && _supportsPlayVisibleButton)
                  PlayVisibleShelfAction(
                    items: section.entities.whereType<LibraryItem>().toList(growable: false),
                    onPressed: (entries) => _playVisibleShelfItems(context, entries),
                  ),
                SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    onPressed: () {
                      scrollController.animateTo(
                        scrollController.offset - (viewportWidth * 0.8),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    icon: Icon(Icons.arrow_back_ios_new_rounded, size: 16),
                    splashRadius: 1,
                    padding: EdgeInsets.all(0.0),
                  ),
                ),
                SizedBox(width: 4),
                SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    onPressed: () {
                      scrollController.animateTo(
                        scrollController.offset + (viewportWidth * 0.8),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    icon: Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    splashRadius: 1,
                    padding: EdgeInsets.all(0.0),
                  ),
                ),
              ],
            ),
          ],
        ),
        _SectionList(
          section: section,
          api: api,
          libraryTileWidth: libraryTileWidth,
          viewportWidth: viewportWidth,
          scrollController: scrollController,
          selectionMode: selectionMode,
          selectedItemIds: selectedItemIds,
          onToggleSelection: onToggleSelection,
          onEnterSelectionMode: onEnterSelectionMode,
          canEditItems: canEditItems,
          onEditItem: onEditItem,
        ),
      ],
    );
  }
}

class _SectionList extends StatelessWidget {
  const _SectionList({
    required this.section,
    required this.api,
    required this.libraryTileWidth,
    required this.viewportWidth,
    required this.scrollController,
    required this.selectionMode,
    required this.selectedItemIds,
    required this.onToggleSelection,
    required this.onEnterSelectionMode,
    required this.canEditItems,
    required this.onEditItem,
  });

  final _SectionData section;
  final ABSApi? api;
  final double libraryTileWidth;
  final double viewportWidth;
  final ScrollController scrollController;
  final bool selectionMode;
  final Set<String> selectedItemIds;
  final ValueChanged<String> onToggleSelection;
  final ValueChanged<String> onEnterSelectionMode;
  final bool canEditItems;
  final ValueChanged<LibraryItem> onEditItem;

  @override
  Widget build(BuildContext context) {
    final seriesTileWidth = libraryTileWidth * 1.5;
    final coverCacheSize = libraryGridCoverCacheSize(
      tileWidth: libraryTileWidth,
      devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
    );
    final textScaler = MediaQuery.textScalerOf(context);
    final shelfHeight = switch (section.kind) {
      _ShelfEntityKind.libraryItem => libraryGridTileExtent(
        context: context,
        coverHeight: (libraryTileWidth - 8).clamp(1.0, libraryTileWidth),
        compact: true,
        hasSubtitle: false,
      ),
      _ShelfEntityKind.series => libraryGridTileExtent(
        context: context,
        coverHeight: libraryTileWidth,
        compact: true,
        hasSubtitle: false,
      ),
      _ShelfEntityKind.author => math.max(86.0, 58.0 + textScaler.scale(16.0) * 2.2),
      _ShelfEntityKind.episode =>
        section.entities.firstOrNull is LibraryItem
            ? libraryGridTileExtent(
                context: context,
                coverHeight: (libraryTileWidth - 8).clamp(1.0, libraryTileWidth),
                compact: true,
                hasSubtitle: false,
              )
            : math.max(124.0, 64.0 + textScaler.scale(14.0) * 4.2),
    };

    return SizedBox(
      height: shelfHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        controller: scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        addAutomaticKeepAlives: false,
        itemCount: section.entities.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return _buildEntityTile(context, section.entities[index], seriesTileWidth, coverCacheSize);
        },
      ),
    );
  }

  Widget _buildLibraryItemTile(LibraryItem item, int coverCacheSize) {
    final isPodcastEpisodeCard =
        item.mediaType == 'podcast' &&
        (item.recentEpisode != null || section.id == _newestEpisodesShelfId || section.id == 'downloads');
    final episodeIdToReveal = isPodcastEpisodeCard
        ? item.recentEpisode?.id ?? item.media?.podcastMedia?.episodes?.singleOrNull?.id
        : null;
    return SizedBox(
      width: libraryTileWidth,
      child: LibraryItemWidget(
        item,
        api,
        showProgress: true,
        compact: true,
        squareCover: true,
        coverCacheSize: coverCacheSize,
        enableHoverSelection: true,
        selectionMode: selectionMode,
        isSelected: selectedItemIds.contains(libraryItemSelectionKey(item)),
        canEdit: canEditItems && !isPodcastEpisodeCard,
        onEdit: isPodcastEpisodeCard ? null : () => onEditItem(item),
        episodeIdToReveal: episodeIdToReveal,
        onToggleSelection: () => onToggleSelection(libraryItemSelectionKey(item)),
        onEnterSelectionMode: () => onEnterSelectionMode(libraryItemSelectionKey(item)),
      ),
    );
  }

  Widget _buildEntityTile(BuildContext context, Object entity, double seriesTileWidth, int coverCacheSize) {
    switch (section.kind) {
      case _ShelfEntityKind.libraryItem:
        return _buildLibraryItemTile(entity as LibraryItem, coverCacheSize);
      case _ShelfEntityKind.series:
        final series = entity as Series;
        final seriesEntry = MultiBookEntryData.fromSeries(series);

        return SizedBox(
          width: seriesTileWidth,
          child: MultiBookEntryWidget(
            entry: seriesEntry,
            compact: true,
            squareCover: true,
            coverHeight: libraryTileWidth,
            maxBooksToShow: defaultMultiBookPreviewLimit,
            onTap: () {
              context.push('/series/${series.id}', extra: seriesEntry);
            },
          ),
        );
      case _ShelfEntityKind.author:
        final author = entity as Author;
        return SizedBox(
          width: viewportWidth >= 1100 ? 260 : 220,
          child: AuthorCard(
            name: author.name,
            compact: true,
            onTap: () {
              context.push('/author/${author.id}');
            },
          ),
        );
      case _ShelfEntityKind.episode:
        if (entity is LibraryItem) {
          return _buildLibraryItemTile(entity, coverCacheSize);
        }

        final episode = entity as Episode;
        return SizedBox(
          width: viewportWidth >= 1100 ? 320 : 270,
          child: _MetaCard(
            icon: Icons.podcasts_outlined,
            title: episode.title ?? context.l10n.untitledEpisode,
            subtitle: episode.subtitle,
          ),
        );
    }
  }
}

class _MetaCard extends StatelessWidget {
  const _MetaCard({required this.icon, required this.title, this.subtitle});

  final IconData icon;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(icon, color: colorScheme.primary, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                if (subtitle != null && subtitle!.isNotEmpty)
                  Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

LibraryItem _withLocalCoverPath(LibraryItem item, String? coverPathOverride) {
  final normalizedCoverPath = coverPathOverride?.trim();
  if (normalizedCoverPath == null || normalizedCoverPath.isEmpty) {
    return item;
  }

  final media = item.media;
  if (media == null) {
    return item;
  }

  final bookMedia = media.bookMedia;
  if (bookMedia != null) {
    if (bookMedia.coverPath == normalizedCoverPath) {
      return item;
    }

    return item.copyWith(
      media: media.copyWith(bookMedia: bookMedia.copyWith(coverPath: normalizedCoverPath)),
    );
  }

  final podcastMedia = media.podcastMedia;
  if (podcastMedia != null) {
    if (podcastMedia.coverPath == normalizedCoverPath) {
      return item;
    }

    return item.copyWith(
      media: media.copyWith(podcastMedia: podcastMedia.copyWith(coverPath: normalizedCoverPath)),
    );
  }

  return item;
}

_ShelfEntityKind _kindForSectionId(String sectionId) {
  if (sectionId == 'recent-series') {
    return _ShelfEntityKind.series;
  } else if (sectionId == 'newest-authors') {
    return _ShelfEntityKind.author;
  } else if (sectionId == 'newest-episodes') {
    return _ShelfEntityKind.episode;
  } else {
    return _ShelfEntityKind.libraryItem;
  }
}

class _ShelfTargetShimmer extends StatefulWidget {
  const _ShelfTargetShimmer({required this.child});

  final Widget child;

  @override
  State<_ShelfTargetShimmer> createState() => _ShelfTargetShimmerState();
}

class _ShelfTargetShimmerState extends State<_ShelfTargetShimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final base = colorScheme.surfaceContainerHighest;
    final highlight = colorScheme.surface;

    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final position = (_controller.value * 2) - 1;

        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(position - 1, 0),
              end: Alignment(position + 1, 0),
              colors: <Color>[base, highlight, base],
              stops: const <double>[0.35, 0.5, 0.65],
            ).createShader(bounds);
          },
          child: child,
        );
      },
    );
  }
}

class _ShimmerSectionRow extends StatelessWidget {
  const _ShimmerSectionRow({
    required this.title,
    required this.kind,
    required this.libraryTileWidth,
    required this.viewportWidth,
  });

  final String title;
  final _ShelfEntityKind kind;
  final double libraryTileWidth;
  final double viewportWidth;

  @override
  Widget build(BuildContext context) {
    final seriesTileWidth = libraryTileWidth * 1.5;
    final cardWidth = switch (kind) {
      _ShelfEntityKind.libraryItem => libraryTileWidth,
      _ShelfEntityKind.series => seriesTileWidth,
      _ShelfEntityKind.author => viewportWidth >= 1100 ? 260.0 : 220.0,
      _ShelfEntityKind.episode => viewportWidth >= 1100 ? 320.0 : 270.0,
    };

    const itemCount = 5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4, right: 4, bottom: 8),
              child: Text(title, style: Theme.of(context).textTheme.titleMedium),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    onPressed: null,
                    icon: Icon(Icons.arrow_back_ios_new_rounded, size: 16),
                    padding: EdgeInsets.zero,
                  ),
                ),
                SizedBox(width: 4),
                SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    onPressed: null,
                    icon: Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < itemCount; i++) ...[
                _ShelfTargetShimmer(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: cardWidth,
                          height: kind == _ShelfEntityKind.libraryItem
                              ? cardWidth
                              : (kind == _ShelfEntityKind.series ? cardWidth : 120),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          width: cardWidth * 0.7,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (i < itemCount - 1) const SizedBox(width: 8),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
