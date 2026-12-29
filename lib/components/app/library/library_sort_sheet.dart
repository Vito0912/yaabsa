import 'package:backend_core/backend_core.dart' show LibrarySortField;
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library/request/library_sort.dart';
import 'package:yaabsa/features/library/widgets/library_sort_option_sheet.dart';
import 'package:yaabsa/util/l10n.dart';

class LibrarySortSheet extends StatelessWidget {
  const LibrarySortSheet({
    super.key,
    required this.libraryMediaType,
    required this.activeFilter,
    required this.activeSort,
    required this.activeSortDesc,
    this.supportedSorts,
    this.supportsSortDirectionToggle = true,
  });

  final String libraryMediaType;
  final String? activeFilter;
  final String? activeSort;
  final int? activeSortDesc;
  final Set<LibrarySortField>? supportedSorts;
  final bool supportsSortDirectionToggle;

  @override
  Widget build(BuildContext context) {
    final options = getLibrarySortOptions(
      libraryMediaType: libraryMediaType,
      activeFilter: activeFilter,
      supportedSorts: supportedSorts,
    );
    final currentSelection = resolveLibrarySortSelection(
      libraryMediaType: libraryMediaType,
      activeFilter: activeFilter,
      activeSort: activeSort,
      activeDesc: activeSortDesc,
    );
    final activeOption = activeSort == null ? null : LibrarySortValueX.tryParse(activeSort!);
    final defaultOption = options.contains(LibrarySortValue.recent) ? LibrarySortValue.recent : options.firstOrNull;
    final selectedSort = supportsSortDirectionToggle
        ? LibrarySortValueX.tryParse(currentSelection.sort)
        : options.contains(activeOption)
        ? activeOption
        : defaultOption;

    return LibrarySortOptionSheet<LibrarySortValue>(
      title: context.l10n.actionSort,
      selectedValue: selectedSort ?? LibrarySortValue.addedAt,
      isDescending: currentSelection.isDescending,
      options: options
          .map(
            (option) => LibrarySortOption<LibrarySortValue>(
              value: option,
              label: switch (option) {
                LibrarySortValue.recent => context.l10n.shelfRecentlyAdded,
                LibrarySortValue.author when !supportsSortDirectionToggle => context.l10n.fieldAuthor,
                LibrarySortValue.title when !supportsSortDirectionToggle => context.l10n.fieldTitle,
                _ => option.displayName,
              },
              supportsDirection: supportsSortDirectionToggle && option != LibrarySortValue.random,
            ),
          )
          .toList(growable: false),
      onSelected: (option) {
        if (!supportsSortDirectionToggle) {
          Navigator.of(context).pop(LibrarySortSelection(sort: option.wireValue, desc: 0));
          return;
        }

        final nextSelection = _nextSelectionForTap(
          option: option,
          currentSelection: currentSelection,
          isSelected: option == selectedSort,
        );
        Navigator.of(context).pop(nextSelection);
      },
    );
  }

  static LibrarySortSelection _nextSelectionForTap({
    required LibrarySortValue option,
    required LibrarySortSelection currentSelection,
    required bool isSelected,
  }) {
    if (option == LibrarySortValue.random) {
      return LibrarySortSelection(sort: option.wireValue, desc: 1);
    }

    if (!isSelected) {
      return LibrarySortSelection(sort: option.wireValue, desc: 1);
    }

    final nextDesc = currentSelection.desc == 1 ? 0 : 1;
    return LibrarySortSelection(sort: option.wireValue, desc: nextDesc);
  }
}
