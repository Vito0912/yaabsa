import 'package:backend_core/backend_core.dart';

import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library_items/series.dart';
import 'package:backend_abs/api/list/collection.dart';
import 'package:backend_abs/api/list/playlist.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/additional_information_text.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/features/library/widgets/library_item_card.dart';
import 'package:yaabsa/util/library_view_subtitles.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

const int defaultMultiBookPreviewLimit = 5;
const int _maxRenderedSeriesCovers = 5;

class MultiBookEntryData {
  const MultiBookEntryData({
    required this.id,
    required this.title,
    required this.bookItemIds,
    this.subtitle,
    this.totalBooks,
    this.previewCovers,
    this.artworkIcon = Icons.view_column_outlined,
  });

  final String id;
  final String title;
  final LibraryViewSubtitle? subtitle;
  final List<String> bookItemIds;
  final int? totalBooks;
  final List<CoverAsset>? previewCovers;
  final IconData artworkIcon;

  factory MultiBookEntryData.fromMediaCollection(MediaCollection collection) {
    return MultiBookEntryData(
      id: collection.id,
      title: collection.name,
      bookItemIds: collection.previewItemIds,
      previewCovers: collection.previewCovers,
      subtitle: _descriptionSubtitle(collection.description),
      totalBooks: collection.itemCount,
      artworkIcon: Icons.collections_bookmark_outlined,
    );
  }

  factory MultiBookEntryData.fromMediaPlaylist(MediaPlaylist playlist) {
    return MultiBookEntryData(
      id: playlist.id,
      title: playlist.name,
      bookItemIds: playlist.previewItemIds,
      previewCovers: playlist.previewCovers,
      subtitle: _descriptionSubtitle(playlist.description),
      totalBooks: playlist.itemCount,
      artworkIcon: Icons.playlist_play_rounded,
    );
  }

  factory MultiBookEntryData.fromSeriesEntity(CatalogEntitySummary series) {
    return MultiBookEntryData(
      id: series.id,
      title: series.name,
      bookItemIds: series.previewItemIds,
      previewCovers: series.previewCovers,
      totalBooks: series.itemCount,
    );
  }

  static LibraryViewSubtitle? _descriptionSubtitle(String? description) {
    final text = description?.trim();
    return text == null || text.isEmpty ? null : LibraryViewSubtitle.plain(text);
  }

  factory MultiBookEntryData.fromSeries(Series series) {
    final bookIds = _dedupeItemIds([...?series.books?.map((book) => book.id), ...?series.libraryItemIds]);

    return MultiBookEntryData(
      id: series.id,
      title: series.name,
      subtitle: null,
      bookItemIds: bookIds,
      totalBooks: series.numBooks ?? bookIds.length,
    );
  }

  factory MultiBookEntryData.fromPlaylist(Playlist playlist) {
    final itemCount = playlist.items?.length;
    final bookIds = _dedupeItemIds(
      playlist.items?.map((item) => item.libraryItem?.id ?? item.itemId) ?? const <String>[],
    );
    final description = playlist.description?.trim();

    return MultiBookEntryData(
      id: playlist.id,
      title: playlist.name,
      subtitle: description == null || description.isEmpty ? null : LibraryViewSubtitle.plain(description),
      bookItemIds: bookIds,
      totalBooks: itemCount ?? bookIds.length,
      artworkIcon: Icons.playlist_play_rounded,
    );
  }

  factory MultiBookEntryData.fromCollection(Collection collection) {
    final itemCount = collection.items?.length;
    final bookIds = _dedupeItemIds(collection.items?.map((item) => item.id) ?? const <String>[]);
    final description = collection.description?.trim();

    return MultiBookEntryData(
      id: collection.id,
      title: collection.name,
      subtitle: description == null || description.isEmpty ? null : LibraryViewSubtitle.plain(description),
      bookItemIds: bookIds,
      totalBooks: collection.numBooks ?? itemCount ?? bookIds.length,
      artworkIcon: Icons.collections_bookmark_outlined,
    );
  }

  int get totalBookCount => totalBooks ?? bookItemIds.length;

  List<String> previewBookIds({int maxBooksToShow = defaultMultiBookPreviewLimit}) {
    final safeLimit = maxBooksToShow < 1 ? 1 : maxBooksToShow;
    return bookItemIds.where((id) => id.isNotEmpty).take(safeLimit).toList(growable: false);
  }
}

class MultiBookEntryWidget extends ConsumerWidget {
  const MultiBookEntryWidget({
    required this.entry,
    super.key,
    this.onTap,
    this.onLongPress,
    this.maxBooksToShow = defaultMultiBookPreviewLimit,
    this.compact = false,
    this.squareCover = true,
    this.showSubtitle = false,
    this.coverHeight,
    this.progress,
  });

  final MultiBookEntryData entry;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final int maxBooksToShow;
  final bool compact;
  final bool squareCover;
  final bool showSubtitle;
  final double? coverHeight;
  final double? progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backend = ref.watch(activeBackendProvider);
    final previewBookIds = entry.previewBookIds(maxBooksToShow: maxBooksToShow);
    final covers =
        entry.previewCovers ??
        previewBookIds.map((id) => backend?.resolveItemCover(id)).whereType<CoverAsset>().toList(growable: false);
    final visibleCovers = covers.take(maxBooksToShow.clamp(1, _maxRenderedSeriesCovers)).toList(growable: false);
    final subtitle = _resolveSubtitle(context);
    final hiddenBookCount = (entry.totalBookCount - visibleCovers.length).clamp(0, entry.totalBookCount);

    return LibraryItemCard(
      cover: _StackedCovers(
        covers: visibleCovers,
        artworkIcon: entry.artworkIcon,
        itemCount: entry.totalBookCount,
        hiddenBookCount: hiddenBookCount,
        compact: compact,
        squareCover: squareCover,
        coverHeight: coverHeight,
        progress: progress,
      ),
      title: entry.title,
      subtitle: showSubtitle && subtitle != null
          ? AdditionalInformationText(
              subtitle: subtitle,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            )
          : null,
      compact: compact,
      onTap: onTap,
      onLongPress: onLongPress,
    );
  }

  LibraryViewSubtitle? _resolveSubtitle(BuildContext context) {
    if (entry.subtitle != null) {
      return entry.subtitle!.isEmpty ? null : entry.subtitle;
    }
    if (entry.totalBookCount > 0) {
      return LibraryViewSubtitle.plain(context.l10n.bookCount(entry.totalBookCount));
    }
    return null;
  }
}

class _StackedCovers extends StatelessWidget {
  const _StackedCovers({
    required this.covers,
    required this.artworkIcon,
    required this.itemCount,
    required this.hiddenBookCount,
    required this.compact,
    required this.squareCover,
    required this.coverHeight,
    this.progress,
  });

  final List<CoverAsset> covers;
  final IconData artworkIcon;
  final int itemCount;
  final int hiddenBookCount;
  final bool compact;
  final bool squareCover;
  final double? coverHeight;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    if (coverHeight != null) {
      return SizedBox(height: coverHeight!, child: _buildCoverStack(context));
    }

    if (squareCover) {
      return AspectRatio(aspectRatio: 1, child: _buildCoverStack(context));
    }

    return SizedBox(height: compact ? 120 : 148, child: _buildCoverStack(context));
  }

  Widget _buildCoverStack(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (covers.isEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(artworkIcon, color: colorScheme.onSurfaceVariant, size: compact ? 34 : 42),
            ),
            Positioned(
              right: 8,
              bottom: 10,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  child: Text(context.l10n.bookCount(itemCount), style: Theme.of(context).textTheme.labelSmall),
                ),
              ),
            ),
            if (progress != null && progress! > 0)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: YaabsaLinearProgressIndicator(value: progress, minHeight: 6, backgroundColor: Colors.black45),
              ),
          ],
        ),
      );
    }

    if (covers.length == 1) {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _SingleCoverWithBlur(cover: covers.first, compact: compact),
                  if (progress != null && progress! > 0)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: YaabsaLinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: Colors.black45,
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (hiddenBookCount > 0)
            Positioned(top: -2, right: -4, child: _ExtraCountBadge(hiddenBookCount: hiddenBookCount)),
        ],
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        final count = covers.length;
        final coverSize = math.min(width, height);
        final top = (height - coverSize) / 2;
        final defaultStep = coverSize * (compact ? 0.1 : 0.12);
        final availableStep = count <= 1 ? 0.0 : (width - coverSize) / (count - 1);
        final step = availableStep > 0 ? availableStep : defaultStep;
        final startLeft = availableStep > 0 ? 0.0 : -(step * (count - 1)) / 2;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  clipBehavior: Clip.hardEdge,
                  children: [
                    for (var i = count - 1; i >= 0; i--)
                      Positioned(
                        left: startLeft + i * step,
                        top: top,
                        width: coverSize,
                        height: coverSize,
                        child: _CoverCard(
                          child: _MultiBookCoverImage(cover: covers[i], width: coverSize, height: coverSize),
                        ),
                      ),
                    if (progress != null && progress! > 0)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: YaabsaLinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: Colors.black45,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (hiddenBookCount > 0)
              Positioned(top: -2, right: -4, child: _ExtraCountBadge(hiddenBookCount: hiddenBookCount)),
          ],
        );
      },
    );
  }
}

class _SingleCoverWithBlur extends StatelessWidget {
  const _SingleCoverWithBlur({required this.cover, required this.compact});

  final CoverAsset cover;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final foregroundSize = math.min(width, height);

        return ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: compact ? 10 : 14, sigmaY: compact ? 10 : 14),
                  child: BackendCoverImage(
                    cover: cover,
                    width: width.isFinite ? width : null,
                    height: height.isFinite ? height : null,
                    requestWidth: 48,
                    requestHeight: 48,
                    borderRadius: 0,
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: const [0, 0.2, 0.8, 1],
                    colors: [
                      Colors.black.withValues(alpha: 0.2),
                      Colors.transparent,
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.2),
                    ],
                  ),
                ),
              ),
              Center(
                child: SizedBox(
                  width: foregroundSize,
                  height: foregroundSize,
                  child: _CoverCard(
                    child: _MultiBookCoverImage(cover: cover, width: foregroundSize, height: foregroundSize),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MultiBookCoverImage extends StatelessWidget {
  const _MultiBookCoverImage({required this.cover, required this.width, required this.height});

  final CoverAsset cover;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final reqWidth = width.isFinite && width > 0 ? width.round() : null;
    final reqHeight = height.isFinite && height > 0 ? height.round() : null;

    return BackendCoverImage(
      cover: cover,
      width: width.isFinite ? width : null,
      height: height.isFinite ? height : null,
      requestWidth: reqWidth,
      requestHeight: reqHeight,
      borderRadius: 0,
    );
  }
}

class _CoverCard extends StatelessWidget {
  const _CoverCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colorScheme.surface, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 7, offset: const Offset(0, 2))],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(14), child: child),
    );
  }
}

class _ExtraCountBadge extends StatelessWidget {
  const _ExtraCountBadge({required this.hiddenBookCount});

  final int hiddenBookCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.72), borderRadius: BorderRadius.circular(99)),
      child: Text(
        '+${NumberFormat.decimalPattern(context.l10n.localeName).format(hiddenBookCount)}',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.white),
      ),
    );
  }
}

List<String> _dedupeItemIds(Iterable<String?> ids) {
  final seen = <String>{};
  final uniqueIds = <String>[];

  for (final id in ids) {
    if (id == null || id.isEmpty) continue;
    if (seen.add(id)) {
      uniqueIds.add(id);
    }
  }

  return uniqueIds;
}
