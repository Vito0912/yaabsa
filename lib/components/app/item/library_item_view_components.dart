import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/downloads/item_download_indicator.dart';
import 'package:go_router/go_router.dart';
import 'package:backend_abs/api/library/request/library_filter.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/media_metadata.dart';
import 'package:yaabsa/components/app/item/item_description.dart';
import 'package:yaabsa/components/app/item/item_detail_components.dart';
import 'package:yaabsa/components/app/item/item_more_actions_button.dart';
import 'package:yaabsa/components/app/item/library_item_media_sections.dart';
import 'package:yaabsa/components/common/multi_book_entry_widget.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/ui/components/buttons/action_icon_button.dart';
import 'package:yaabsa/ui/components/buttons/playback_action_button.dart';
import 'package:yaabsa/util/l10n.dart';

export 'package:yaabsa/components/app/item/library_item_media_sections.dart';

List<ItemMetadataRowData> buildItemMetadataRows(
  BuildContext context, {
  required MediaMetadata? metadata,
  required List<String>? tags,
  required Duration? duration,
  required int? sizeBytes,
  required Future<void> Function(String filter) onFilterTap,
}) {
  return <ItemMetadataRowData>[
    if (metadata?.series != null && metadata!.series!.isNotEmpty)
      ItemMetadataRowData(
        label: context.l10n.fieldSeries,
        values: metadata.series!
            .map(
              (series) => ItemLinkValue(
                label: seriesLabel(series.name, series.sequence),
                onTap: () => context.push('/series/${series.id}', extra: MultiBookEntryData.fromSeries(series)),
              ),
            )
            .toList(),
      ),
    if (metadata?.authors != null && metadata!.authors!.isNotEmpty)
      ItemMetadataRowData(
        label: context.l10n.navAuthors,
        values: metadata.authors!
            .map((author) => ItemLinkValue(label: author.name, onTap: () => context.push('/author/${author.id}')))
            .toList(),
      ),
    if (metadata?.narrators != null && metadata!.narrators!.isNotEmpty)
      ItemMetadataRowData(
        label: context.l10n.fieldNarrator,
        values: metadata.narrators!
            .map(
              (narrator) => ItemLinkValue(
                label: narrator,
                onTap: () => context.push('/narrator/${Uri.encodeComponent(narrator)}'),
              ),
            )
            .toList(),
      ),
    if (hasText(metadata?.publishedYear))
      ItemMetadataRowData(label: context.l10n.fieldPublishedYear, value: metadata!.publishedYear!),
    if (hasText(metadata?.publisher))
      ItemMetadataRowData(
        label: context.l10n.fieldPublisher,
        values: [
          ItemLinkValue(
            label: metadata!.publisher!,
            onTap: () => onFilterTap(_publisherFilterQuery(metadata.publisher!)),
          ),
        ],
      ),
    if (metadata?.genres != null && metadata!.genres!.isNotEmpty)
      ItemMetadataRowData(
        label: context.l10n.fieldGenres,
        values: metadata.genres!
            .map(
              (genre) => ItemLinkValue(
                label: genre,
                onTap: () => onFilterTap(LibraryFilter.grouped(LibraryFilterGroup.genres, genre).queryValue),
              ),
            )
            .toList(),
      ),
    if (tags != null && tags.isNotEmpty)
      ItemMetadataRowData(
        label: context.l10n.fieldTags,
        values: tags
            .map(
              (tag) => ItemLinkValue(
                label: tag,
                onTap: () => onFilterTap(LibraryFilter.grouped(LibraryFilterGroup.tags, tag).queryValue),
              ),
            )
            .toList(),
      ),
    if (hasText(metadata?.language))
      ItemMetadataRowData(
        label: context.l10n.fieldLanguage,
        values: [
          ItemLinkValue(
            label: metadata!.language!,
            onTap: () =>
                onFilterTap(LibraryFilter.grouped(LibraryFilterGroup.languages, metadata.language!).queryValue),
          ),
        ],
      ),
    if (duration != null) ItemMetadataRowData(label: context.l10n.fieldDuration, value: formatDurationLong(duration)),
    if (sizeBytes != null && sizeBytes > 0)
      ItemMetadataRowData(label: context.l10n.fieldSize, value: formatBytes(sizeBytes)),
  ];
}

Widget buildItemActionButtons({
  required bool hasAudio,
  required bool hasBook,
  required bool canDownload,
  required String downloadItemId,
  String? downloadEpisodeId,
  required bool isDownloaded,
  required bool isQueued,
  required bool isCurrentItem,
  required bool isPlayingCurrentItem,
  required bool isLoadingCurrentItem,
  bool queueEnabled = true,
  String? playbackLabel,
  String? playbackDetail,
  bool prominentPlayback = false,
  required VoidCallback onPlay,
  required VoidCallback onPause,
  required VoidCallback onQueueToggle,
  required VoidCallback onRead,
  required VoidCallback onDownload,
  required VoidCallback onDeleteDownload,
  Future<void> Function(ItemMoreAction action)? onMoreActionSelected,
  bool showMarkAsFinished = true,
  bool showMarkAsUnfinished = false,
  bool showSetProgress = false,
  bool showMarkAction = true,
  bool showEditItem = false,
  bool showQuickMatch = false,
  bool showManualMatch = false,
  bool showAddToPlaylist = false,
  bool showAddToCollection = false,
  bool manageMemberships = false,
  bool showDeleteItem = false,
  bool showAlignReadAloud = false,
  bool showMatchWorkCompanion = false,
  bool showSendToEreader = false,
  bool showFavourite = false,
  bool isFavourite = false,
  VoidCallback? onFavouriteToggle,
  bool showPinAction = false,
  bool isPinned = false,
  bool? isMobile,
}) {
  return LayoutBuilder(
    builder: (context, constraints) {
      final hasPrimaryActions = hasBook || hasAudio;
      final hasSmallActions = canDownload || hasAudio || showFavourite || onMoreActionSelected != null;
      final playLabel =
          playbackLabel ??
          (isLoadingCurrentItem ? 'Loading' : (isPlayingCurrentItem ? 'Pause' : (isCurrentItem ? 'Resume' : 'Play')));
      final primaryActions = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasBook && !prominentPlayback)
            OutlinedButton.icon(
              onPressed: onRead,
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12)),
              icon: const Icon(Icons.menu_book_rounded),
              label: Text(context.l10n.actionRead),
            ),
          if (hasBook && hasAudio && !prominentPlayback) const SizedBox(height: 8),
          if (hasAudio)
            YaabsaPlaybackActionButton(
              label: playbackDetail ?? playLabel,
              isPlaying: isPlayingCurrentItem,
              isLoading: isLoadingCurrentItem,
              onPressed: isLoadingCurrentItem ? null : (isPlayingCurrentItem ? onPause : onPlay),
            ),
        ],
      );

      if (!hasSmallActions && !prominentPlayback) {
        return primaryActions;
      }

      final smallActions = _buildSmallActionButtons(
        context,
        showDownload: canDownload,
        downloadItemId: downloadItemId,
        downloadEpisodeId: downloadEpisodeId,
        isDownloaded: isDownloaded,
        showQueue: hasAudio,
        isQueued: isQueued,
        queueEnabled: queueEnabled,
        onDownload: onDownload,
        onDeleteDownload: onDeleteDownload,
        onQueueToggle: onQueueToggle,
        showMoreActions: onMoreActionSelected != null,
        onMoreActionSelected: onMoreActionSelected,
        showMarkAsFinished: showMarkAsFinished,
        showMarkAsUnfinished: showMarkAsUnfinished,
        showSetProgress: showSetProgress,
        showMarkAction: showMarkAction,
        showEditItem: showEditItem,
        showQuickMatch: showQuickMatch,
        showManualMatch: showManualMatch,
        showAddToPlaylist: showAddToPlaylist,
        showAddToCollection: showAddToCollection,
        manageMemberships: manageMemberships,
        showDeleteItem: showDeleteItem,
        showAlignReadAloud: showAlignReadAloud,
        showMatchWorkCompanion: showMatchWorkCompanion,
        showSendToEreader: showSendToEreader,
        showFavourite: showFavourite,
        isFavourite: isFavourite,
        onFavouriteToggle: onFavouriteToggle,
        showPinAction: showPinAction,
        isPinned: isPinned,
        isMobile: isMobile,
      );

      if (prominentPlayback) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (hasAudio) primaryActions,
            if (hasBook)
              OutlinedButton.icon(
                onPressed: onRead,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 40),
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                ),
                icon: const Icon(Icons.menu_book_rounded),
                label: Text(context.l10n.actionRead),
              ),
            smallActions,
          ],
        );
      }

      final placeSmallBelowPrimary = constraints.maxWidth < 360 || !hasPrimaryActions;

      if (placeSmallBelowPrimary) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasPrimaryActions) primaryActions,
            if (hasPrimaryActions) const SizedBox(height: 12),
            smallActions,
          ],
        );
      }

      return Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          primaryActions,
          const SizedBox(width: 10),
          SizedBox(
            height: 36,
            child: VerticalDivider(color: Theme.of(context).colorScheme.outlineVariant, width: 1, thickness: 1),
          ),
          const SizedBox(width: 8),
          smallActions,
        ],
      );
    },
  );
}

Widget _buildSmallActionButtons(
  BuildContext context, {
  required bool showDownload,
  required String downloadItemId,
  String? downloadEpisodeId,
  required bool isDownloaded,
  required bool showQueue,
  required bool isQueued,
  required bool queueEnabled,
  required VoidCallback onDownload,
  required VoidCallback onDeleteDownload,
  required VoidCallback onQueueToggle,
  required bool showMoreActions,
  required Future<void> Function(ItemMoreAction action)? onMoreActionSelected,
  required bool showMarkAsFinished,
  required bool showMarkAsUnfinished,
  required bool showSetProgress,
  required bool showMarkAction,
  required bool showEditItem,
  required bool showQuickMatch,
  required bool showManualMatch,
  required bool showAddToPlaylist,
  required bool showAddToCollection,
  required bool manageMemberships,
  required bool showDeleteItem,
  required bool showAlignReadAloud,
  required bool showMatchWorkCompanion,
  required bool showSendToEreader,
  required bool showFavourite,
  required bool isFavourite,
  required VoidCallback? onFavouriteToggle,
  required bool showPinAction,
  required bool isPinned,
  bool? isMobile,
}) {
  final effectiveIsMobile = isMobile ?? context.isMobile;
  final children = <Widget>[
    if (showDownload)
      ItemDownloadButton(
        itemId: downloadItemId,
        episodeId: downloadEpisodeId,
        isDownloaded: isDownloaded,
        onDownload: onDownload,
        onDeleteDownload: onDeleteDownload,
      ),
    if (showQueue)
      YaabsaActionIconButton(
        icon: isQueued ? Icons.playlist_remove_rounded : Icons.queue_music_rounded,
        variant: YaabsaActionButtonVariant.filledTonal,
        shape: YaabsaActionButtonShape.rounded,
        tooltip: queueEnabled
            ? (isQueued ? context.l10n.actionRemoveFromQueue : context.l10n.actionAddToQueue)
            : context.l10n.statusCurrentlyPlaying,
        onPressed: queueEnabled ? onQueueToggle : null,
      ),
    if (showFavourite && onFavouriteToggle != null && !effectiveIsMobile)
      YaabsaActionIconButton(
        iconWidget: Icon(
          isFavourite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 19,
          color: isFavourite ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.onSecondaryContainer,
        ),
        variant: YaabsaActionButtonVariant.filledTonal,
        shape: YaabsaActionButtonShape.rounded,
        tooltip: isFavourite ? context.l10n.itemFavouriteRemove : context.l10n.itemFavouriteAdd,
        onPressed: onFavouriteToggle,
      ),
    if (showMoreActions && onMoreActionSelected != null)
      ItemMoreActionsButton(
        onActionSelected: onMoreActionSelected,
        shape: YaabsaActionButtonShape.rounded,
        showMarkAction: showMarkAction,
        showEditItem: showEditItem,
        showQuickMatch: showQuickMatch,
        showManualMatch: showManualMatch,
        showMarkAsFinished: showMarkAsFinished,
        showMarkAsUnfinished: showMarkAsUnfinished,
        showSetProgress: showSetProgress,
        showAddToPlaylist: showAddToPlaylist,
        showAddToCollection: showAddToCollection,
        manageMemberships: manageMemberships,
        showDeleteItem: showDeleteItem,
        showAlignReadAloud: showAlignReadAloud,
        showMatchWorkCompanion: showMatchWorkCompanion,
        showSendToEreader: showSendToEreader,
        showFavouriteAction: showFavourite && effectiveIsMobile,
        isFavourite: isFavourite,
        showPinAction: showPinAction,
        isPinned: isPinned,
      ),
  ];

  if (children.isEmpty) {
    return const SizedBox.shrink();
  }

  return Row(mainAxisSize: MainAxisSize.min, spacing: 8.0, children: children);
}

class LibraryItemTopContent extends StatelessWidget {
  const LibraryItemTopContent({
    super.key,
    required this.isLargeScreen,
    required this.title,
    required this.subtitle,
    required this.cover,
    required this.actionButtons,
    required this.metadataRows,
    required this.item,
    required this.onBack,
    required this.mediaSections,
    this.descriptionOverride,
    this.progressValue = 0,
    this.stats,
    this.companion,
    this.extraSections = const <Widget>[],
    this.isDesktop,
  });

  final Widget mediaSections;
  final String? descriptionOverride;
  final double progressValue;
  final Widget? stats;
  final Widget? companion;
  final List<Widget> extraSections;
  final bool isLargeScreen;
  final bool? isDesktop;
  final String title;
  final String? subtitle;
  final Widget cover;
  final Widget actionButtons;
  final List<ItemMetadataRowData> metadataRows;
  final LibraryItem item;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final hasDescription = hasText(descriptionOverride ?? item.media?.bookMedia?.metadata.description);
        final description = ItemDescription(item: item, descriptionOverride: descriptionOverride, useCard: false);
        final showSidebar = isLargeScreen && constraints.maxWidth >= 1000 && metadataRows.isNotEmpty;
        final effectiveIsDesktop = isDesktop ?? context.isDesktop;
        final metadata = ItemMetadataCard(rows: metadataRows, inlineValues: !effectiveIsDesktop, useCard: !showSidebar);
        final bookMetadata = item.media?.bookMedia?.metadata;
        final byline = bookMetadata?.authors?.map((author) => author.name).join(', ');
        final duration = item.media?.duration() ?? 0;
        final summary = [
          if (duration > 0) formatDurationLong(Duration(seconds: duration.round())),
          if (hasText(bookMetadata?.publishedYear)) bookMetadata!.publishedYear!,
        ].join(' · ');
        final heroCard = ItemHeroCard(
          compactLayout: !isLargeScreen,
          progressValue: progressValue,
          onBack: onBack,
          title: title,
          subtitle: subtitle,
          byline: byline,
          summary: summary,
          cover: cover,
          actions: actionButtons,
        );

        final unpackedMediaSections = mediaSections is LibraryItemMediaSections
            ? (mediaSections as LibraryItemMediaSections).buildSections(context)
            : <Widget>[mediaSections];

        if (!showSidebar) {
          return _NonEmptySpacedColumn(
            verticalGap: 12,
            children: [
              heroCard,
              if (hasDescription) description,
              if (metadataRows.isNotEmpty) metadata,
              ...unpackedMediaSections,
              ?stats,
              ?companion,
              ...extraSections,
            ],
          );
        }

        final flowSections = <Widget>[
          heroCard,
          if (hasDescription) description,
          ...unpackedMediaSections,
          ?stats,
          ?companion,
          ...extraSections,
        ];

        return _SidebarFlowLayout(
          sidebarWidth: 320,
          horizontalGap: 16,
          verticalGap: 12,
          sidebarBackground: DecoratedBox(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          sidebarContent: metadata,
          sections: flowSections,
        );
      },
    );
  }
}

class _SidebarFlowParentData extends ContainerBoxParentData<RenderBox> {}

class _SidebarFlowLayout extends MultiChildRenderObjectWidget {
  _SidebarFlowLayout({
    required this.sidebarWidth,
    required this.horizontalGap,
    required this.verticalGap,
    required Widget sidebarBackground,
    required Widget sidebarContent,
    required List<Widget> sections,
  }) : super(children: <Widget>[sidebarBackground, sidebarContent, ...sections]);

  final double sidebarWidth;
  final double horizontalGap;
  final double verticalGap;

  @override
  _RenderSidebarFlowLayout createRenderObject(BuildContext context) {
    return _RenderSidebarFlowLayout(sidebarWidth: sidebarWidth, horizontalGap: horizontalGap, verticalGap: verticalGap);
  }

  @override
  void updateRenderObject(BuildContext context, _RenderSidebarFlowLayout renderObject) {
    renderObject
      ..sidebarWidth = sidebarWidth
      ..horizontalGap = horizontalGap
      ..verticalGap = verticalGap;
  }
}

class _RenderSidebarFlowLayout extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _SidebarFlowParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _SidebarFlowParentData> {
  _RenderSidebarFlowLayout({required this._sidebarWidth, required this._horizontalGap, required this._verticalGap});

  double _sidebarWidth;
  double get sidebarWidth => _sidebarWidth;
  set sidebarWidth(double value) {
    if (_sidebarWidth == value) {
      return;
    }
    _sidebarWidth = value;
    _resetLatch();
    markNeedsLayout();
  }

  double _horizontalGap;
  double get horizontalGap => _horizontalGap;
  set horizontalGap(double value) {
    if (_horizontalGap == value) {
      return;
    }
    _horizontalGap = value;
    _resetLatch();
    markNeedsLayout();
  }

  double _verticalGap;
  double get verticalGap => _verticalGap;
  set verticalGap(double value) {
    if (_verticalGap == value) {
      return;
    }
    _verticalGap = value;
    _resetLatch();
    markNeedsLayout();
  }

  double? _latchedWidth;
  double? _latchedSidebarHeight;
  int? _latchedSectionCount;
  int? _latchedSplitCount;

  void _resetLatch() {
    _latchedWidth = null;
    _latchedSidebarHeight = null;
    _latchedSectionCount = null;
    _latchedSplitCount = null;
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _SidebarFlowParentData) {
      child.parentData = _SidebarFlowParentData();
    }
  }

  @override
  void performLayout() {
    final totalWidth = constraints.maxWidth;
    final sidebarBg = firstChild;
    final sidebarContent = sidebarBg == null ? null : childAfter(sidebarBg);
    if (sidebarBg == null || sidebarContent == null) {
      size = constraints.constrain(Size.zero);
      return;
    }

    final sections = <RenderBox>[];
    var current = childAfter(sidebarContent);
    while (current != null) {
      sections.add(current);
      current = childAfter(current);
    }

    sidebarContent.layout(BoxConstraints(minWidth: _sidebarWidth, maxWidth: _sidebarWidth), parentUsesSize: true);
    final sidebarHeight = sidebarContent.size.height;
    final sidebarBgPd = sidebarBg.parentData! as _SidebarFlowParentData;
    final sidebarContentPd = sidebarContent.parentData! as _SidebarFlowParentData;
    sidebarContentPd.offset = Offset(totalWidth - _sidebarWidth, 0);

    final canLatch =
        _latchedWidth == totalWidth &&
        _latchedSectionCount == sections.length &&
        _latchedSplitCount != null &&
        _latchedSidebarHeight != null &&
        (_latchedSidebarHeight! - sidebarHeight).abs() < 0.5;
    final narrowWidth = math.max(0.0, totalWidth - _sidebarWidth - _horizontalGap);

    var y = 0.0;
    var narrowCount = 0;
    var lastNarrowBottom = 0.0;
    var switchedToFull = false;
    var hasVisibleSection = false;

    for (var i = 0; i < sections.length; i++) {
      final section = sections[i];
      final pd = section.parentData! as _SidebarFlowParentData;
      final candidateY = hasVisibleSection ? y + _verticalGap : y;
      final isNarrow = canLatch ? i < _latchedSplitCount! : (!switchedToFull && (i == 0 || candidateY < sidebarHeight));

      if (isNarrow) {
        section.layout(BoxConstraints(minWidth: narrowWidth, maxWidth: narrowWidth), parentUsesSize: true);
        if (section.size.height <= 0) {
          pd.offset = Offset(0, y);
          narrowCount++;
          continue;
        }
        y = candidateY;
        pd.offset = Offset(0, y);
        y += section.size.height;
        lastNarrowBottom = y;
        narrowCount++;
        hasVisibleSection = true;
      } else {
        section.layout(BoxConstraints(minWidth: totalWidth, maxWidth: totalWidth), parentUsesSize: true);
        if (section.size.height <= 0) {
          pd.offset = Offset(0, y);
          continue;
        }
        if (!switchedToFull) {
          switchedToFull = true;
          final alignedSidebarHeight = math.max(sidebarHeight, lastNarrowBottom);
          y = math.max(candidateY, alignedSidebarHeight + _verticalGap);
        } else {
          y = candidateY;
        }
        pd.offset = Offset(0, y);
        y += section.size.height;
        hasVisibleSection = true;
      }
    }

    if (!canLatch) {
      _latchedWidth = totalWidth;
      _latchedSidebarHeight = sidebarHeight;
      _latchedSectionCount = sections.length;
      _latchedSplitCount = narrowCount;
    }

    final alignedSidebarHeight = math.max(sidebarHeight, lastNarrowBottom);
    sidebarBg.layout(BoxConstraints.tightFor(width: _sidebarWidth, height: alignedSidebarHeight), parentUsesSize: true);
    sidebarBgPd.offset = Offset(totalWidth - _sidebarWidth, 0);

    final totalHeight = math.max(y, alignedSidebarHeight);
    size = constraints.constrain(Size(totalWidth, totalHeight));
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return defaultHitTestChildren(result, position: position);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    defaultPaint(context, offset);
  }
}

class _NonEmptySpacedColumn extends MultiChildRenderObjectWidget {
  const _NonEmptySpacedColumn({required this.verticalGap, super.children});

  final double verticalGap;

  @override
  _RenderNonEmptySpacedColumn createRenderObject(BuildContext context) {
    return _RenderNonEmptySpacedColumn(verticalGap: verticalGap);
  }

  @override
  void updateRenderObject(BuildContext context, _RenderNonEmptySpacedColumn renderObject) {
    renderObject.verticalGap = verticalGap;
  }
}

class _RenderNonEmptySpacedColumn extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _SidebarFlowParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _SidebarFlowParentData> {
  _RenderNonEmptySpacedColumn({required this._verticalGap});

  double _verticalGap;
  double get verticalGap => _verticalGap;
  set verticalGap(double value) {
    if (_verticalGap == value) {
      return;
    }
    _verticalGap = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _SidebarFlowParentData) {
      child.parentData = _SidebarFlowParentData();
    }
  }

  @override
  void performLayout() {
    final totalWidth = constraints.maxWidth;
    final childConstraints = BoxConstraints(minWidth: totalWidth, maxWidth: totalWidth);
    var y = 0.0;
    var hasVisibleChild = false;

    var child = firstChild;
    while (child != null) {
      final pd = child.parentData! as _SidebarFlowParentData;
      child.layout(childConstraints, parentUsesSize: true);
      if (child.size.height <= 0) {
        pd.offset = Offset(0, y);
      } else {
        if (hasVisibleChild) {
          y += _verticalGap;
        }
        pd.offset = Offset(0, y);
        y += child.size.height;
        hasVisibleChild = true;
      }
      child = childAfter(child);
    }

    size = constraints.constrain(Size(totalWidth, y));
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return defaultHitTestChildren(result, position: position);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    defaultPaint(context, offset);
  }
}

String _publisherFilterQuery(String publisher) {
  return 'publishers.${encodeFilterValue(publisher)}';
}
