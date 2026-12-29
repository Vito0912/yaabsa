import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/screens/layout_home/navigation_item_config.dart';

class LayoutHomeMobileNavBar extends StatelessWidget {
  const LayoutHomeMobileNavBar({super.key, required this.items, required this.selectedIndex, required this.onItemTap});

  static const double height = 70.0;
  static const double horizontalMargin = 12.0;
  static const double miniPlayerGap = 6.0;
  static const double floatingBottomMargin = 24.0;

  final List<NavigationItemConfig> items;
  final int selectedIndex;
  final ValueChanged<int> onItemTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
          bottomLeft: Radius.circular(24.0),
          bottomRight: Radius.circular(24.0),
        ),
      ),
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16.0),
            topRight: Radius.circular(16.0),
            bottomLeft: Radius.circular(24.0),
            bottomRight: Radius.circular(24.0),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ...items.asMap().entries.map((entry) {
              final int idx = entry.key;
              final NavigationItemConfig item = entry.value;
              final bool isSelected = selectedIndex == idx;

              return Expanded(
                child: InkWell(
                  onTap: () => onItemTap(idx),
                  borderRadius: BorderRadius.circular(12.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        item.buildIcon(
                          color: isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
                          size: isSelected ? 26 : 22,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 10,
                            color: isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
