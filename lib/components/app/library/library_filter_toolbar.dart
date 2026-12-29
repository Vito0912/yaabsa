import 'package:yaabsa/provider/library/personalized_library_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/components/app/library/library_facet_sheet.dart';
import 'package:backend_core/backend_core.dart' show BrowseCapabilities, BackendLibraryFacetsService;
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_data.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_named_entity.dart';
import 'package:backend_abs/api/library/request/library_filter.dart';
import 'package:backend_abs/api/library/request/library_sort.dart';
import 'package:yaabsa/components/app/library/library_filter_sheet.dart';
import 'package:yaabsa/components/app/library/library_sort_sheet.dart';
import 'package:yaabsa/ui/components/buttons/sort_button.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/buttons/yaabsa_button.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/layout_sizes.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryFilterToolbar extends StatelessWidget {
  const LibraryFilterToolbar({
    super.key,
    required this.libraryMediaType,
    required this.activeFilter,
    required this.activeSort,
    required this.activeSortDesc,
    required this.filterDataAsync,
    required this.onFilterSelected,
    required this.onSortSelected,
    required this.onClearFilter,
    this.browseCapabilities,
    this.facetService,
    this.title,
    this.onBack,
  });

  final String libraryMediaType;
  final String? activeFilter;
  final String? activeSort;
  final int? activeSortDesc;
  final AsyncValue<LibraryFilterData?> filterDataAsync;
  final Future<void> Function(String filterQuery) onFilterSelected;
  final Future<void> Function(LibrarySortSelection sortSelection) onSortSelected;
  final Future<void> Function() onClearFilter;
  final BackendLibraryFacetsService? facetService;
  final BrowseCapabilities? browseCapabilities;
  final String? title;
  final VoidCallback? onBack;

  static const double _maxButtonWidth = 200.0;

  @override
  Widget build(BuildContext context) {
    final activeFilterLabel = facetService != null
        ? context.l10n.actionFilter
        : resolveActiveFilterLabel(context.l10n, activeFilter, filterDataAsync.value);
    final sortValue = activeSort == null ? null : LibrarySortValueX.tryParse(activeSort!);
    final showDirection = browseCapabilities?.supportsSortDirectionToggle ?? true;
    final activeSortLabel = showDirection
        ? buildLibrarySortLabel(
            libraryMediaType: libraryMediaType,
            activeFilter: activeFilter,
            activeSort: activeSort,
            activeDesc: activeSortDesc,
          )
        : switch (sortValue) {
            LibrarySortValue.author => context.l10n.fieldAuthor,
            LibrarySortValue.title => context.l10n.fieldTitle,
            _ => context.l10n.shelfRecentlyAdded,
          };
    final showSort = browseCapabilities?.supportedItemSorts.isNotEmpty ?? true;
    final showFilter = facetService != null || (browseCapabilities?.supportedFilterGroups.isNotEmpty ?? true);

    if (!showSort && !showFilter && title == null) {
      return const SizedBox.shrink();
    }

    final sortButtonLabel = _truncateLabel(activeSortLabel);
    final hasActiveFilter = activeFilter?.isNotEmpty ?? false;
    final colorScheme = Theme.of(context).colorScheme;

    if (title != null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(8, 10, 12, 8),
        child: Row(
          children: [
            IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back_rounded), tooltip: context.l10n.actionBack),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                title!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(width: 4),
            if (showSort)
              YaabsaSortButton(
                label: activeSortLabel,
                tooltip: context.l10n.actionSortBy(activeSortLabel),
                onPressed: () => _openSortSheet(context),
                iconOnly: context.isMobile,
                backgroundColor: colorScheme.surfaceContainerLow,
              ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(appBarHorizontalPadding, 0, appBarHorizontalPadding, 4),
      child: Align(
        alignment: Alignment.centerRight,
        child: Wrap(
          alignment: WrapAlignment.end,
          spacing: appBarControlSpacing,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (showFilter)
              SizedBox(
                width: appBarIconSize,
                child: YaabsaButton.iconSmall(
                  tooltip: activeFilterLabel ?? context.l10n.actionFilter,
                  onPressed: () => _openFilterSheet(context),
                  variant: YaabsaButtonVariant.outlined,
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      hasActiveFilter ? colorScheme.secondaryContainer : colorScheme.surfaceContainerLow,
                    ),
                    foregroundColor: hasActiveFilter ? WidgetStatePropertyAll(colorScheme.onSecondaryContainer) : null,
                    side: WidgetStatePropertyAll(BorderSide(color: colorScheme.outlineVariant)),
                  ),
                  icon: filterDataAsync.isLoading
                      ? const SizedBox(width: 16, height: 16, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.filter_alt_rounded),
                ),
              ),
            if (showSort)
              ConstrainedBox(
                constraints: context.isMobile
                    ? const BoxConstraints.tightFor(width: mobileLibrarySortWidth)
                    : const BoxConstraints(maxWidth: _maxButtonWidth),
                child: YaabsaSortButton(
                  label: sortButtonLabel,
                  tooltip: activeSortLabel,
                  onPressed: () => _openSortSheet(context),
                  iconOnly: false,
                  maxLabelCharacters: 34,
                  backgroundColor: colorScheme.surfaceContainerLow,
                  alignment: context.isMobile ? AlignmentDirectional.centerStart : null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  static String _truncateLabel(String label, {int maxLength = 34}) {
    if (label.length <= maxLength) {
      return label;
    }

    return '${label.substring(0, maxLength - 1)}…';
  }

  Future<void> _openFilterSheet(BuildContext context) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        final service = facetService;
        if (service != null && browseCapabilities != null) {
          return Consumer(
            builder: (context, ref, _) => LibraryFacetSheet(
              onShelfSaved: () => refreshCustomShelves(ref),
              service: service,
              facets: browseCapabilities!.supportedFacets,
              advanced: browseCapabilities!.ruleFields.isNotEmpty,
              activeFilter: activeFilter,
              canSave: browseCapabilities!.supportsDynamicShelves,
            ),
          );
        }
        return LibraryFilterSheet(
          libraryMediaType: libraryMediaType,
          activeFilter: activeFilter,
          filterData: filterDataAsync.value,
          browseCapabilities: browseCapabilities,
        );
      },
    );

    if (!context.mounted || result == null) {
      return;
    }

    if (result.isEmpty) {
      await onClearFilter();
      return;
    }

    await onFilterSelected(result);
  }

  Future<void> _openSortSheet(BuildContext context) async {
    final result = await showModalBottomSheet<LibrarySortSelection>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => LibrarySortSheet(
        libraryMediaType: libraryMediaType,
        activeFilter: activeFilter,
        activeSort: activeSort,
        activeSortDesc: activeSortDesc,
        supportedSorts: browseCapabilities?.supportedItemSorts,
        supportsSortDirectionToggle: browseCapabilities?.supportsSortDirectionToggle ?? true,
      ),
    );

    if (!context.mounted || result == null) {
      return;
    }

    await onSortSelected(result);
  }

  static String? resolveActiveFilterLabel(
    AppLocalizations localizations,
    String? filter,
    LibraryFilterData? filterData,
  ) {
    if (filter == null || filter.isEmpty) {
      return null;
    }

    if (filter == 'issues') {
      return localizations.statusSpecialFilter(localizations.navIssues);
    }

    if (filter == 'feed-open') {
      return localizations.statusSpecialFilter(localizations.filterOpenFeeds);
    }

    final parsed = parseGroupedLibraryFilterQuery(filter);
    if (parsed == null) {
      return filter;
    }

    final groupLabel = switch (parsed.group) {
      LibraryFilterGroup.genres => localizations.fieldGenres,
      LibraryFilterGroup.tags => localizations.fieldTags,
      LibraryFilterGroup.series => localizations.fieldSeries,
      LibraryFilterGroup.authors => localizations.fieldAuthors,
      LibraryFilterGroup.progress => localizations.fieldProgress,
      LibraryFilterGroup.narrators => localizations.fieldNarrators,
      LibraryFilterGroup.missing => localizations.headingMissingMetadata,
      LibraryFilterGroup.languages => localizations.headingLanguages,
      LibraryFilterGroup.tracks => localizations.fieldTracks,
    };

    final valueLabel = switch (parsed.group) {
      LibraryFilterGroup.genres ||
      LibraryFilterGroup.tags ||
      LibraryFilterGroup.languages ||
      LibraryFilterGroup.narrators => parsed.value,
      LibraryFilterGroup.authors => _resolveNamedValue(parsed.value, filterData?.authors),
      LibraryFilterGroup.series when parsed.value == 'no-series' => localizations.statusNoSeriesFilterOption,
      LibraryFilterGroup.series => _resolveNamedValue(parsed.value, filterData?.series),
      LibraryFilterGroup.progress => _resolveProgressValue(localizations, parsed.value),
      LibraryFilterGroup.missing => _resolveMissingValue(localizations, parsed.value),
      LibraryFilterGroup.tracks => _resolveTracksValue(localizations, parsed.value),
    };

    return localizations.statusActiveFilter(groupLabel, valueLabel);
  }

  static String _resolveProgressValue(AppLocalizations localizations, String value) {
    return switch (value) {
      'finished' => localizations.statusFinished,
      'not-started' => localizations.statusNotStarted,
      'not-finished' => localizations.statusNotFinished,
      'in-progress' => localizations.statusInProgress,
      _ => _humanizeValue(value),
    };
  }

  static String _resolveMissingValue(AppLocalizations localizations, String value) {
    return switch (value) {
      'asin' => localizations.fieldAsin,
      'isbn' => localizations.fieldIsbn,
      'subtitle' => localizations.fieldSubtitle,
      'authors' => localizations.fieldAuthors,
      'publishedYear' => localizations.fieldPublishedYear,
      'series' => localizations.fieldSeries,
      'description' => localizations.fieldDescription,
      'genres' => localizations.fieldGenres,
      'tags' => localizations.fieldTags,
      'narrators' => localizations.fieldNarrators,
      'publisher' => localizations.fieldPublisher,
      'language' => localizations.fieldLanguage,
      _ => _humanizeValue(value),
    };
  }

  static String _resolveTracksValue(AppLocalizations localizations, String value) {
    return switch (value) {
      'single' => localizations.filterSingleTrack,
      'multi' => localizations.filterMultipleTracks,
      _ => _humanizeValue(value),
    };
  }

  static String _resolveNamedValue(String fallbackValue, List<LibraryFilterNamedEntity>? values) {
    if (values == null) {
      return fallbackValue;
    }

    final matched = values.where((value) => value.id == fallbackValue);
    if (matched.isEmpty) {
      return fallbackValue;
    }

    return matched.first.name;
  }

  static String _humanizeValue(String value) {
    final split = value
        .replaceAll('-', ' ')
        .replaceAll('_', ' ')
        .split(' ')
        .where((segment) => segment.isNotEmpty)
        .toList(growable: false);

    if (split.isEmpty) {
      return value;
    }

    return split.map((segment) => '${segment[0].toUpperCase()}${segment.substring(1)}').join(' ');
  }
}
