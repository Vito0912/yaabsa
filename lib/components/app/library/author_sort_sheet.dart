import 'package:backend_core/backend_core.dart' show AuthorSortField;
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library/request/library_author_sort.dart';
import 'package:yaabsa/features/library/widgets/library_sort_option_sheet.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryAuthorSortSheet extends StatelessWidget {
  const LibraryAuthorSortSheet({
    super.key,
    required this.activeSort,
    required this.activeSortDesc,
    this.supportedSorts,
    this.supportsSortDirectionToggle = true,
  });

  final String? activeSort;
  final int? activeSortDesc;
  final Set<AuthorSortField>? supportedSorts;
  final bool supportsSortDirectionToggle;

  @override
  Widget build(BuildContext context) {
    final currentSelection = resolveLibraryAuthorSortSelection(activeSort: activeSort, activeDesc: activeSortDesc);
    final selectedSort =
        LibraryAuthorSortValueX.tryParse(currentSelection.sort) ?? LibraryAuthorSortValue.authorFirstLast;

    return LibrarySortOptionSheet<LibraryAuthorSortValue>(
      title: context.l10n.actionSort,
      selectedValue: selectedSort,
      isDescending: currentSelection.isDescending,
      options: libraryAuthorSortOptions
          .where((option) => supportedSorts?.contains(AuthorSortField.values[option.index]) ?? true)
          .map(
            (option) => LibrarySortOption<LibraryAuthorSortValue>(
              value: option,
              label: option.displayName,
              supportsDirection: supportsSortDirectionToggle,
            ),
          )
          .toList(growable: false),
      onSelected: (option) {
        final nextSelection = _nextSelectionForTap(
          option: option,
          currentSelection: currentSelection,
          isSelected: option == selectedSort,
        );
        Navigator.of(context).pop(
          supportsSortDirectionToggle ? nextSelection : LibraryAuthorSortSelection(sort: option.wireValue, desc: 0),
        );
      },
    );
  }

  static LibraryAuthorSortSelection _nextSelectionForTap({
    required LibraryAuthorSortValue option,
    required LibraryAuthorSortSelection currentSelection,
    required bool isSelected,
  }) {
    if (!isSelected) {
      return LibraryAuthorSortSelection(sort: option.wireValue, desc: option.defaultsToAscending ? 0 : 1);
    }

    final nextDesc = currentSelection.desc == 1 ? 0 : 1;
    return LibraryAuthorSortSelection(sort: option.wireValue, desc: nextDesc);
  }
}
