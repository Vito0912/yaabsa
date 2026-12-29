import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:backend_core/backend_core.dart' show MediaItem, BackendBookFields, BackendAlignmentReports;
import 'package:yaabsa/components/app/item/book_file_actions.dart';
import 'package:yaabsa/provider/library/item_statuses_provider.dart';

import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/components/app/item/book_playback_panel.dart';
import 'package:yaabsa/components/app/item/editor/library_item_edit_overlay.dart';
import 'package:yaabsa/components/app/item/editor/open_library_item_editor_dialog.dart';
import 'package:yaabsa/components/app/item/match/library_item_quick_match_actions.dart';
import 'package:yaabsa/components/app/item/external_work_companion_search_dialog.dart';
import 'package:yaabsa/components/app/item/item_delete_actions.dart';
import 'package:yaabsa/components/common/library_item_api_cover_widget.dart';
import 'package:yaabsa/components/app/item/item_more_actions_button.dart';
import 'package:yaabsa/components/app/item/item_progress_actions.dart';
import 'package:yaabsa/components/app/item/set_library_item_progress_dialog.dart';
import 'package:yaabsa/components/app/item/item_book_stats_card.dart';
import 'package:yaabsa/components/app/item/item_rating_favourite_bar.dart';
import 'package:yaabsa/components/app/item/item_status_picker_sheet.dart';
import 'package:yaabsa/components/app/item/library_item_view_components.dart';
import 'package:yaabsa/components/app/item/next_item_card.dart';
import 'package:yaabsa/components/app/item/pinned_shelf_snackbar.dart';
import 'package:yaabsa/components/app/item/send_to_ereader_dialog.dart';
import 'package:yaabsa/components/app/item/work_companion_section.dart';
import 'package:yaabsa/components/app/item/work_companion_attribution.dart';
import 'package:yaabsa/services/external_work_companion/audiosilo_meta_service.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/cover_zoom_view.dart';
import 'package:yaabsa/components/common/loading_snackbar.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/components/app/downloads/download_helper.dart';
import 'package:yaabsa/provider/account/account_features_providers.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/common/stored_downloads_provider.dart';
import 'package:yaabsa/provider/item/item_engagement_providers.dart';
import 'package:backend_core/backend_core.dart' show BackendFeature;
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/library/pinned_shelf_provider.dart';
import 'package:yaabsa/screens/player/play_history_view.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';
import 'package:yaabsa/util/item_view_navigation.dart';
import 'package:yaabsa/util/home_navigation_preferences.dart';
import 'package:yaabsa/util/server_management_preferences.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryItemBookView extends StatelessWidget {
  const LibraryItemBookView({super.key, required this.item, required this.mediaItem, required this.canDownload});

  final LibraryItem item;
  final MediaItem mediaItem;
  final bool canDownload;

  @override
  Widget build(BuildContext context) {
    return _BookBreakpointScope(
      child: _LibraryItemBookViewContent(item: item, mediaItem: mediaItem, canDownload: canDownload),
    );
  }
}

class _BookBreakpointScope extends StatefulWidget {
  const _BookBreakpointScope({required this.child});

  final Widget child;

  static ValueNotifier<Breakpoint> of(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<_BookBreakpointInherited>();
    assert(inherited != null, '_BookBreakpointScope must wrap _LibraryItemBookViewContent');
    return inherited!.notifier;
  }

  @override
  State<_BookBreakpointScope> createState() => _BookBreakpointScopeState();
}

class _BookBreakpointScopeState extends State<_BookBreakpointScope> {
  final ValueNotifier<Breakpoint> _notifier = ValueNotifier<Breakpoint>(Breakpoint.mobile);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _notifier.value = context.breakpoint;
  }

  @override
  void dispose() {
    _notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _BookBreakpointInherited(notifier: _notifier, child: widget.child);
  }
}

class _BookBreakpointInherited extends InheritedWidget {
  const _BookBreakpointInherited({required this.notifier, required super.child});

  final ValueNotifier<Breakpoint> notifier;

  @override
  bool updateShouldNotify(_BookBreakpointInherited oldWidget) => notifier != oldWidget.notifier;
}

class _LibraryItemBookViewContent extends ConsumerWidget {
  const _LibraryItemBookViewContent({required this.item, required this.mediaItem, required this.canDownload});

  final LibraryItem item;
  final MediaItem mediaItem;
  final bool canDownload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final breakpointNotifier = _BookBreakpointScope.of(context);
    return ValueListenableBuilder<Breakpoint>(
      valueListenable: breakpointNotifier,
      builder: (context, breakpoint, _) {
        return _buildForBreakpoint(context, ref, breakpoint);
      },
    );
  }

  Widget _buildForBreakpoint(BuildContext context, WidgetRef ref, Breakpoint breakpoint) {
    final isMobile = breakpoint == Breakpoint.mobile;
    final isTablet = breakpoint == Breakpoint.tablet;
    final isDesktop = breakpoint == Breakpoint.desktop;
    final api = ref.watch(absApiProvider);
    final backend = ref.watch(activeBackendProvider);
    if (api == null && backend == null) {
      return ConnectionIssueView.offline();
    }

    final Widget coverWidget;
    final Uri? rawCoverUri;
    final Map<String, String> coverHeaders;
    if (api != null) {
      final libraryItemApi = api.getLibraryItemApi();
      coverHeaders = normalizeImageRequestHeaders(api.dio.options.headers);
      coverWidget = libraryItemApi.getLibraryItemCover(item.id, item: item);
      rawCoverUri = libraryItemApi.getCoverUri(item.id, item: item, raw: true);
    } else {
      final coverAsset = mediaItem.cover ?? backend?.resolveItemCover(item.id);
      coverHeaders = normalizeImageRequestHeaders(coverAsset?.headers);
      coverWidget = BackendCoverImage(cover: coverAsset, borderRadius: 0);
      rawCoverUri = coverAsset?.resolvedUri(raw: true);
    }

    final itemProgress = ref.watch(mediaProgressByKeyProvider(item.id));
    final progressValue = (itemProgress?.progress ?? 0).clamp(0.0, 1.0).toDouble();

    final coverUriForZoom = rawCoverUri;
    final topCover = (item.hasCover || (api == null && coverUriForZoom != null)) && coverUriForZoom != null
        ? MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                openCoverZoomView(
                  context,
                  coverUri: coverUriForZoom,
                  requestHeaders: coverHeaders,
                  semanticsLabel: item.title,
                );
              },
              child: coverWidget,
            ),
          )
        : coverWidget;

    final bookMedia = item.media?.bookMedia;
    final metadata = bookMedia?.metadata;
    final hasAudio = mediaItem.hasAudio;
    final hasBook = mediaItem.hasEbook;
    final ebookAsset = hasBook && api == null ? ref.watch(itemEbookAssetProvider(item.id)).value : null;
    final audioFiles = bookMedia?.audioFiles ?? const [];
    final chapters = bookMedia?.chapters ?? const [];
    final ebookFile = bookMedia?.ebookFile;

    void openEbook() {
      if (!kIsWeb && Platform.isLinux) {
        final candidates = <String?>[
          bookMedia?.ebookFile?.ebookFormat,
          bookMedia?.ebookFormat,
          bookMedia?.ebookFile?.metadata.ext,
          ebookAsset?.format,
        ];
        bool isPdf = false;
        for (final candidate in candidates) {
          final normalized = candidate?.trim().toLowerCase() ?? '';
          if (normalized == 'pdf') {
            isPdf = true;
            break;
          }
        }
        if (!isPdf) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPdfReadingLinuxOnly)));
          return;
        }
      }
      context.push('/ebook/${item.id}');
    }

    final durationSeconds = mediaItem.durationSeconds ?? 0;
    final progressDurationSeconds = durationSeconds > 0 ? durationSeconds : itemProgress?.duration ?? 0;
    final duration = durationSeconds > 0 ? Duration(seconds: durationSeconds.round()) : null;
    final sizeBytes = mediaItem.sizeBytes;

    final horizontalPadding = isMobile
        ? 8.0
        : isTablet
        ? 16.0
        : 24.0;
    final isLargeScreen = !isMobile;
    final maxWidth = isDesktop
        ? 1120.0
        : isTablet
        ? 940.0
        : double.infinity;

    final externalCompanionMode = ref.watch(externalWorkCompanionModeProvider);
    final work = externalCompanionMode == ExternalWorkCompanionMode.onExpand
        ? null
        : ref.watch(itemWorkCompanionProvider(item.id)).value;
    final communityDescription = work?.communityDescription;
    final coreDescription = work?.description;
    final hasLocalDescription = metadata?.description?.trim().isNotEmpty ?? false;
    final descriptionOverride =
        communityDescription ?? (hasLocalDescription ? null : coreDescription ?? work?.generatedDescription);
    final usesCoreDescription = communityDescription == null && !hasLocalDescription && coreDescription != null;
    final metadataRows = [
      ...buildItemMetadataRows(
        context,
        metadata: metadata,
        tags: bookMedia?.tags,
        duration: duration,
        sizeBytes: sizeBytes,
        onFilterTap: (filter) => openLibraryWithFilter(context, ref, filter: filter),
      ),
      if (usesCoreDescription) coreDescriptionLicenseRow(context),
      ?communityContentLicenseRow(context, work),
    ];
    final isItemFinished = itemProgress?.isFinished ?? false;

    final currentUser = ref.watch(currentUserProvider).value;
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    final libraryId = item.libraryId;
    final isPinned =
        currentUser != null &&
        libraryId != null &&
        ref.watch(pinnedShelfContainsProvider(libraryId: libraryId, itemId: item.id));
    ref.watch(userSettingsWatcherProvider);
    final managementPreferences = readServerManagementPreferences(ref, currentUser?.id);
    final access = ref.watch(itemLibraryAccessProvider).asData?.value;
    final management = capabilities.backend.management;
    final fileService = backend?.bookFiles;
    final canProcess = access?.process == true;
    final canStart =
        hasAudio &&
        hasBook &&
        capabilities.featureGate(BackendFeature.mediaProcessing).isAllowed &&
        backend?.mediaProcessing != null;
    final canEditItems =
        managementPreferences.editItemsEnabled &&
        (management.supportsBookFields
            ? backend?.libraries is BackendBookFields && access?.update == true && capabilities.permissions.canUpdate
            : capabilities.canEditMetadata);
    final canUseMatchTools =
        canEditItems &&
        capabilities.featureGate(BackendFeature.metadataMatch).isAllowed &&
        managementPreferences.allowMatchesQuickMatchesEnabled;
    final filterData = item.libraryId == null ? null : ref.watch(libraryFilterDataProvider(item.libraryId!)).value;
    final canAddToPlaylist = capabilities.canShowPlaylists && canAddLibraryItemToPlaylist(item, currentUser?.id);
    final canAddToCollection = canAddLibraryItemToCollection(
      item,
      canUpdate:
          capabilities.canShowCollections && capabilities.canEditMetadata && managementPreferences.collectionsEnabled,
    );
    final canDeleteItem = canDeleteAudiobook(
      item: item,
      hasDeletePermission: capabilities.canDeleteItems && managementPreferences.deleteItemsEnabled,
    );
    final storedDownload = ref.watch(storedDownloadForItemProvider(item.id));
    final isDownloaded = storedDownload?.isComplete ?? false;

    return StreamBuilder<PlayerQueueSnapshot>(
      stream: audioHandler.queueSnapshotStream,
      initialData: audioHandler.queueSnapshot,
      builder: (context, queueSnapshot) {
        final isQueued = queueSnapshot.data?.entries.any((entry) => entry.item.itemId == item.id) ?? false;
        return StreamBuilder<PlayerState>(
          stream: audioHandler.playerControlStateStream,
          initialData: audioHandler.playerControlState,
          builder: (context, playerStateSnapshot) {
            final isCurrentItem = audioHandler.currentMediaItem?.itemId == item.id;
            final isPlayingCurrentItem = isCurrentItem && (playerStateSnapshot.data?.playing ?? false);

            return StreamBuilder<bool>(
              stream: audioHandler.queueTransitionLoadingStream,
              initialData: audioHandler.queueTransitionLoading,
              builder: (context, queueTransitionSnapshot) {
                final isQueueTransitionLoading = queueTransitionSnapshot.data ?? audioHandler.queueTransitionLoading;
                final isLoadingCurrentItem = isQueueTransitionLoading && audioHandler.isQueueTransitionForItem(item.id);

                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    8,
                    horizontalPadding,
                    16 + MediaQuery.paddingOf(context).bottom,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: maxWidth),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LibraryItemTopContent(
                            isLargeScreen: isLargeScreen,
                            isDesktop: isDesktop,
                            title: item.title,
                            subtitle: item.subtitle,
                            cover: topCover,
                            actionButtons: BookPlaybackPanel(
                              hasAudio: hasAudio,
                              itemId: item.id,
                              durationSeconds: durationSeconds,
                              progress: itemProgress,
                              isPlaying: isPlayingCurrentItem,
                              isLoading: isLoadingCurrentItem,
                              actionsBuilder: (label, detail) {
                                return buildItemActionButtons(
                                  manageMemberships: true,
                                  prominentPlayback: true,
                                  isMobile: isMobile,
                                  playbackLabel: hasAudio ? label : null,
                                  playbackDetail: hasAudio ? detail : null,
                                  hasAudio:
                                      hasAudio &&
                                      (!item.hasIssue || (storedDownload?.isCompleteForType('audiobook') ?? false)),
                                  hasBook:
                                      hasBook &&
                                      capabilities.canUseEbooks &&
                                      (!item.hasIssue || (storedDownload?.isCompleteForType('ebook') ?? false)),
                                  canDownload: canDownload,
                                  downloadItemId: item.id,
                                  isDownloaded: isDownloaded,
                                  isQueued: isQueued,
                                  isCurrentItem: isCurrentItem,
                                  isPlayingCurrentItem: isPlayingCurrentItem,
                                  isLoadingCurrentItem: isLoadingCurrentItem,
                                  queueEnabled: !isCurrentItem,
                                  onPlay: () {
                                    if (isCurrentItem) {
                                      audioHandler.play();
                                      return;
                                    }

                                    audioHandler.playLibraryItem(item);
                                  },
                                  onPause: () {
                                    audioHandler.pause();
                                  },
                                  onRead: openEbook,
                                  onDownload: () async {
                                    try {
                                      await triggerBookDownload(context, ref, item.id);
                                      if (!context.mounted) {
                                        return;
                                      }
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(content: Text(context.l10n.statusDownloadQueued)));
                                    } catch (e) {
                                      if (!context.mounted) {
                                        return;
                                      }
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(content: Text(context.l10n.errorDownloadStartFailed)));
                                    }
                                  },
                                  onDeleteDownload: () async {
                                    if (currentUser == null || storedDownload == null) {
                                      return;
                                    }
                                    try {
                                      final result = await runWithLoadingSnackBar(
                                        context: context,
                                        message: context.l10n.statusDeletingDownloadedFiles,
                                        action: () => downloadHandler.deleteDownloadedItem(
                                          storedDownload,
                                          userId: currentUser.id,
                                        ),
                                      );
                                      if (!context.mounted) {
                                        return;
                                      }
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            context.l10n.downloadFilesDeleteSummary(
                                              result.deletedFiles,
                                              result.failedFiles,
                                            ),
                                          ),
                                        ),
                                      );
                                    } catch (e) {
                                      if (!context.mounted) {
                                        return;
                                      }
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(content: Text(context.l10n.errorDeleteDownload)));
                                    }
                                  },
                                  onQueueToggle: () {
                                    if (isQueued) {
                                      audioHandler.removeFromQueueByItemId(item.id);
                                      return;
                                    }

                                    audioHandler.addLibraryItemToQueue(item);
                                  },
                                  showMarkAsFinished: !isItemFinished,
                                  showMarkAsUnfinished: itemProgress != null,
                                  showSetProgress: progressDurationSeconds > 0,
                                  showEditItem: canEditItems,
                                  showQuickMatch: canUseMatchTools && !management.supportsBookFields,
                                  showManualMatch:
                                      canUseMatchTools &&
                                      (!management.supportsBookFields || backend?.metadataProviders != null),
                                  showAddToPlaylist: canAddToPlaylist,
                                  showAddToCollection: canAddToCollection,
                                  showDeleteItem: canDeleteItem,
                                  showAlignReadAloud:
                                      canProcess &&
                                      (canStart ||
                                          management.supportsAlignmentReports &&
                                              backend?.libraries is BackendAlignmentReports ||
                                          management.supportsAlignmentDecisions && backend?.alignmentDecisions != null),
                                  showMatchWorkCompanion: externalCompanionMode != ExternalWorkCompanionMode.off,
                                  showSendToEreader:
                                      hasBook &&
                                      capabilities.featureGate(BackendFeature.ereaderDelivery).isAllowed &&
                                      (ref.watch(ereaderDeliveryConfiguredProvider).asData?.value ?? false),
                                  showPinAction: currentUser != null && libraryId != null,
                                  isPinned: isPinned,
                                  onMoreActionSelected: (action) async {
                                    switch (action) {
                                      case ItemMoreAction.editItem:
                                        await openSingleLibraryItemEditorDialog(
                                          context: context,
                                          item: item,
                                          filterData: filterData,
                                        );
                                        return;
                                      case ItemMoreAction.quickMatch:
                                        await quickMatchSingleItem(context: context, ref: ref, item: item);
                                        return;
                                      case ItemMoreAction.manualMatch:
                                        await openSingleLibraryItemEditorDialog(
                                          context: context,
                                          item: item,
                                          filterData: filterData,
                                          initialTab: LibraryItemEditorTab.match,
                                        );
                                        return;
                                      case ItemMoreAction.markAsFinished:
                                        await markLibraryItemAsFinished(context: context, ref: ref, item: item);
                                        return;
                                      case ItemMoreAction.markAsUnfinished:
                                        await markLibraryItemAsUnfinished(context: context, ref: ref, item: item);
                                        return;
                                      case ItemMoreAction.setProgress:
                                        final currentFinishedAt = itemProgress?.finishedAt;
                                        final selection = await showSetLibraryItemProgressDialog(
                                          context: context,
                                          initialProgress: itemProgress?.progress ?? 0,
                                          durationSeconds: progressDurationSeconds,
                                          initialStartedDate: itemProgress == null
                                              ? DateTime.now()
                                              : DateTime.fromMillisecondsSinceEpoch(itemProgress.startedAt),
                                          initialFinishedDate: currentFinishedAt == null
                                              ? null
                                              : DateTime.fromMillisecondsSinceEpoch(currentFinishedAt),
                                        );
                                        if (!context.mounted || selection == null) {
                                          return;
                                        }

                                        await setLibraryItemProgress(
                                          context: context,
                                          ref: ref,
                                          item: item,
                                          episode: null,
                                          progress: selection.progress,
                                          durationSeconds: progressDurationSeconds,
                                          startedDate: selection.startedDate,
                                          finishedDate: selection.finishedDate,
                                        );
                                        return;
                                      case ItemMoreAction.addToPlaylist:
                                        await addLibraryItemToPlaylist(
                                          context: context,
                                          ref: ref,
                                          item: item,
                                          currentUserId: currentUser?.id,
                                        );
                                        return;
                                      case ItemMoreAction.addToCollection:
                                        await addLibraryItemToCollection(
                                          context: context,
                                          ref: ref,
                                          item: item,
                                          canUpdate:
                                              capabilities.canShowCollections &&
                                              capabilities.canEditMetadata &&
                                              managementPreferences.collectionsEnabled,
                                        );
                                        return;
                                      case ItemMoreAction.toggleFavourite:
                                        return;
                                      case ItemMoreAction.togglePin:
                                        if (libraryId == null) {
                                          return;
                                        }
                                        try {
                                          final undo = await ref
                                              .read(pinnedShelfControllerProvider.notifier)
                                              .toggle(
                                                libraryId: libraryId,
                                                mediaType: HomeLibraryMediaType.book,
                                                itemId: item.id,
                                              );
                                          if (!context.mounted) {
                                            return;
                                          }
                                          showPinnedShelfSnackBar(context: context, undo: undo);
                                        } catch (error) {
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(SnackBar(content: Text(context.l10n.errorUpdatePinned)));
                                          }
                                        }
                                        return;
                                      case ItemMoreAction.alignReadAloud:
                                        await openSingleLibraryItemEditorDialog(
                                          context: context,
                                          item: item,
                                          filterData: filterData,
                                          initialTab: LibraryItemEditorTab.alignment,
                                        );
                                        return;
                                      case ItemMoreAction.matchWorkCompanion:
                                        await showExternalWorkCompanionSearchDialog(
                                          context,
                                          ref,
                                          itemId: item.id,
                                          initialQuery: metadata?.title ?? mediaItem.title,
                                          currentWorkId: work?.workId,
                                        );
                                        return;
                                      case ItemMoreAction.sendToEreader:
                                        final delivery = ref.read(activeBackendProvider)?.ereaderDelivery;
                                        if (delivery == null) {
                                          return;
                                        }
                                        await showSendToEreaderDialog(context, service: delivery, itemId: item.id);
                                        return;
                                      case ItemMoreAction.deleteItem:
                                        await deleteAudiobookWithConfirmation(
                                          context: context,
                                          ref: ref,
                                          item: item,
                                          popOnSuccess: true,
                                        );
                                        return;
                                      case ItemMoreAction.playHistory:
                                        if (!context.mounted) {
                                          return;
                                        }
                                        context.push(PlayHistoryView.location(itemId: item.id, itemTitle: item.title));
                                        return;
                                      case ItemMoreAction.select:
                                        return;
                                    }
                                  },
                                );
                              },
                            ),
                            progressValue: isItemFinished ? 1 : progressValue,
                            metadataRows: metadataRows,
                            descriptionOverride: descriptionOverride,
                            item: item,
                            onBack: () => context.pop(),
                            mediaSections: LibraryItemMediaSections(
                              fileActions: management.supportsBookFiles && fileService != null
                                  ? BookFileActions(
                                      key: ValueKey((fileService, item.id)),
                                      itemId: item.id,
                                      service: fileService,
                                      canScan: canProcess,
                                      canUpdate: access?.update == true && capabilities.permissions.canUpdate,
                                      hasEbook: hasBook,
                                      onChanged: () {
                                        if (context.mounted && identical(ref.read(activeBackendProvider), backend)) {
                                          ref.invalidate(libraryItemProvider(item.id));
                                          ref.invalidate(backendItemDetailsProvider(item.id));
                                        }
                                      },
                                    )
                                  : null,
                              itemId: item.id,
                              chapters: chapters,
                              audioFiles: audioFiles,
                              ebookFile: ebookFile,
                              libraryFiles: item.libraryFiles ?? const [],
                              hasEbook: hasBook,
                              canUseEbooks: capabilities.canUseEbooks,
                              onOpenEbook: openEbook,
                              onChapterTap: (chapter) {
                                audioHandler.playItemFromPosition(
                                  itemId: item.id,
                                  position: Duration(seconds: chapter.start.round()),
                                );
                              },
                            ),
                            stats:
                                api != null &&
                                    item.libraryId != null &&
                                    hasAudio &&
                                    capabilities.canShowStats &&
                                    capabilities.backend.playback.supportsListeningSessionsHistory
                                ? ItemBookStatsCard(
                                    key: ValueKey((currentUser?.id, item.id)),
                                    api: api,
                                    item: item,
                                    isItemFinished: isItemFinished,
                                    progressValue: progressValue,
                                    itemProgress: itemProgress,
                                  )
                                : null,
                            companion: WorkCompanionSection(
                              key: ValueKey(item.id),
                              itemId: item.id,
                              itemTitle: metadata?.title ?? mediaItem.title,
                              isAbridged: mediaItem.isAbridged,
                            ),
                            extraSections: [
                              if (ref.watch(activeBackendProvider)?.itemStatuses != null)
                                ItemStatusCard(itemId: item.id),
                              if (capabilities.featureGate(BackendFeature.itemRatings).isAllowed)
                                Card(
                                  margin: EdgeInsets.zero,
                                  clipBehavior: Clip.antiAlias,
                                  child: ItemRatingFavouriteBar(itemId: item.id),
                                ),
                              NextItemCard(itemId: item.id),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
