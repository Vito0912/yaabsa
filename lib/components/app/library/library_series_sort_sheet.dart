import 'package:backend_core/backend_core.dart' show SeriesSortField;
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library/request/library_series_sort.dart';
import 'package:yaabsa/features/library/widgets/library_sort_option_sheet.dart';
import 'package:yaabsa/util/l10n.dart';

class LibrarySeriesSortSheet extends StatelessWidget {
  const LibrarySeriesSortSheet({
    super.key,
    required this.activeSort,
    required this.activeSortDesc,
    this.supportedSorts,
    this.supportsSortDirectionToggle = true,
  });

  final String? activeSort;
  final int? activeSortDesc;
  final Set<SeriesSortField>? supportedSorts;
  final bool supportsSortDirectionToggle;

  @override
  Widget build(BuildContext context) {
    final currentSelection = resolveLibrarySeriesSortSelection(activeSort: activeSort, activeDesc: activeSortDesc);
    final selectedSort = LibrarySeriesSortValueX.tryParse(currentSelection.sort) ?? LibrarySeriesSortValue.name;

    return LibrarySortOptionSheet<LibrarySeriesSortValue>(
      title: context.l10n.actionSort,
      selectedValue: selectedSort,
      isDescending: currentSelection.isDescending,
      options: librarySeriesSortOptions
          .where((option) => supportedSorts?.contains(SeriesSortField.values[option.index]) ?? true)
          .map(
            (option) => LibrarySortOption<LibrarySeriesSortValue>(
              value: option,
              label: option.displayName,
              supportsDirection: supportsSortDirectionToggle,
            ),
          )
          .toList(growable: false),
      onSelected: (option) {
        final isSelected = option == selectedSort;
        final nextDesc = isSelected ? (currentSelection.desc == 1 ? 0 : 1) : (option.defaultsToAscending ? 0 : 1);
        final nextSelection = LibrarySeriesSortSelection(sort: option.wireValue, desc: nextDesc);
        Navigator.of(context).pop(
          supportsSortDirectionToggle ? nextSelection : LibrarySeriesSortSelection(sort: option.wireValue, desc: 0),
        );
      },
    );
  }
}
