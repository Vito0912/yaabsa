import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/components/common/server_update_warning.dart';
import 'package:yaabsa/provider/core/server_update_provider.dart';
import 'package:yaabsa/screens/layout_home/navigation_item_config.dart';

enum SidebarVariant { collapsed, tabletExpanded, desktopExpanded }

class LayoutHomeSidebar extends ConsumerWidget {
  static const double collapsedWidth = 72;
  static const double tabletExpandedWidth = 112;
  static const double desktopExpandedWidth = 224;

  const LayoutHomeSidebar({
    super.key,
    required this.variant,
    required this.selectedIndex,
    required this.primaryItems,
    required this.shelfItems,
    required this.selectedShelfId,
    required this.onShelfTap,
    required this.secondaryItems,
    required this.onItemTap,
    this.expandWidth = false,
    this.showUpdateWarning = true,
  });

  final SidebarVariant variant;
  final int selectedIndex;
  final Map<String, NavigationItemConfig> shelfItems;
  final String? selectedShelfId;
  final ValueChanged<String> onShelfTap;
  final List<NavigationItemConfig> primaryItems;
  final List<NavigationItemConfig> secondaryItems;
  final ValueChanged<int> onItemTap;
  final bool expandWidth;
  final bool showUpdateWarning;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final updateInfo = ref.watch(serverUpdateStateProvider).value;
    final showUpdate = updateInfo != null && updateInfo.isUpdateAvailable && !updateInfo.isDismissed;

    return Material(
      elevation: expandWidth ? 0.0 : 2.0,
      color: expandWidth ? Colors.transparent : Theme.of(context).colorScheme.surfaceContainer,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: expandWidth ? double.infinity : _widthForVariant(variant),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(top: 8),
                children: [
                  for (final (idx, item) in primaryItems.indexed)
                    _buildSidebarItem(
                      context,
                      item: item,
                      variant: variant,
                      isSelected: selectedIndex == idx,
                      onTap: () => onItemTap(idx),
                    ),
                  if (shelfItems.isNotEmpty) const Divider(),
                  for (final shelf in shelfItems.entries)
                    _buildSidebarItem(
                      context,
                      item: shelf.value,
                      variant: variant,
                      isSelected: selectedShelfId == shelf.key,
                      onTap: () => onShelfTap(shelf.key),
                    ),
                ],
              ),
            ),
            if (showUpdate && showUpdateWarning) ...[
              ServerUpdateWarning(variant: _getWarningVariant(), latestVersion: updateInfo.latestVersion),
              const Divider(height: 1, thickness: 1),
            ],
            const Divider(height: 1, thickness: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Column(
                children: secondaryItems.asMap().entries.map((entry) {
                  final int idx = entry.key + primaryItems.length;
                  return _buildSidebarItem(
                    context,
                    item: entry.value,
                    variant: variant,
                    isSelected: selectedIndex == idx,
                    onTap: () => onItemTap(idx),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ServerUpdateWarningVariant _getWarningVariant() {
    switch (variant) {
      case SidebarVariant.collapsed:
        return ServerUpdateWarningVariant.sidebarCollapsed;
      case SidebarVariant.tabletExpanded:
        return ServerUpdateWarningVariant.sidebarTablet;
      case SidebarVariant.desktopExpanded:
        return ServerUpdateWarningVariant.sidebarDesktop;
    }
  }

  double _widthForVariant(SidebarVariant variant) {
    switch (variant) {
      case SidebarVariant.collapsed:
        return collapsedWidth;
      case SidebarVariant.tabletExpanded:
        return tabletExpandedWidth;
      case SidebarVariant.desktopExpanded:
        return desktopExpandedWidth;
    }
  }

  Widget _buildSidebarItem(
    BuildContext context, {
    required NavigationItemConfig item,
    required SidebarVariant variant,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final selectedColor = colorScheme.primary;
    final unselectedColor = colorScheme.onSurfaceVariant;
    final itemColor = isSelected ? selectedColor : unselectedColor;

    switch (variant) {
      case SidebarVariant.desktopExpanded:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: isSelected ? selectedColor.withValues(alpha: 0.12) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  item.buildIcon(color: itemColor),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item.label,
                      style: TextStyle(color: itemColor),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      case SidebarVariant.tabletExpanded:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected ? selectedColor.withValues(alpha: 0.12) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  item.buildIcon(size: 22, color: itemColor),
                  const SizedBox(height: 2),
                  Text(
                    item.label,
                    style: TextStyle(color: itemColor, fontSize: 11),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      case SidebarVariant.collapsed:
        return Tooltip(
          message: item.label,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? selectedColor.withValues(alpha: 0.12) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: item.buildIcon(size: 22, color: itemColor),
              ),
            ),
          ),
        );
    }
  }
}
