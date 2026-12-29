import 'package:yaabsa/ui/components/inputs/search_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/download_status.dart';
import 'package:yaabsa/components/app/library_switcher.dart';
import 'package:yaabsa/components/app/tasks/task_notification_widget.dart';
import 'package:yaabsa/components/app/user_switcher.dart';
import 'package:yaabsa/components/common/app_update_notifier.dart';
import 'package:yaabsa/components/changelog/changelog_startup_trigger.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/provider/core/multi_select_app_bar_provider.dart';
import 'package:yaabsa/screens/layout_home/navigation_item_config.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/menus/yaabsa_context_menu_button.dart';
import 'package:yaabsa/util/layout_sizes.dart';

class LayoutHomeMultiSelectAppBar extends StatelessWidget {
  const LayoutHomeMultiSelectAppBar({
    super.key,
    required this.state,
    this.showSidebarToggle = false,
    this.isSidebarCollapsed = false,
    this.onSidebarToggle,
  });

  final MultiSelectAppBarState state;
  final bool showSidebarToggle;
  final bool isSidebarCollapsed;
  final VoidCallback? onSidebarToggle;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: false,
      left: false,
      right: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(6, 6, 10, 6),
        child: Row(
          children: [
            if (showSidebarToggle)
              IconButton(
                tooltip: isSidebarCollapsed ? context.l10n.actionExpand : context.l10n.actionCollapse,
                onPressed: onSidebarToggle,
                icon: Icon(isSidebarCollapsed ? Icons.arrow_right : Icons.arrow_left),
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                context.l10n.selectedCount(state.selectedCount),
                style: Theme.of(context).textTheme.labelMedium
                    ?.copyWith(color: Theme.of(context).colorScheme.onPrimaryContainer, fontWeight: FontWeight.w700),
              ),
            ),
            const Spacer(),
            if (state.isBusy)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: YaabsaCircularProgressIndicator(strokeWidth: 2, color: Theme.of(context).colorScheme.primary),
                ),
              ),
            for (var index = 0; index < state.actions.length; index++) ...[
              if (index > 0) const SizedBox(width: 4),
              IconButton(
                tooltip: state.actions[index].tooltip,
                onPressed: (!state.isBusy && state.actions[index].enabled) ? state.actions[index].onPressed : null,
                icon: Icon(state.actions[index].icon, size: 20),
              ),
            ],
            if (state.actions.isNotEmpty) const SizedBox(width: 4),
            IconButton(
              tooltip: context.l10n.actionClear,
              onPressed: state.isBusy ? null : state.onClearSelection,
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
      ),
    );
  }
}

class LayoutHomeMobileAppBar extends StatelessWidget {
  const LayoutHomeMobileAppBar({
    super.key,
    required this.isSearchExpanded,
    required this.searchController,
    this.searchFocusNode,
    required this.searchQuery,
    required this.advancedMenuItems,
    required this.advancedMenuStartIndex,
    required this.onSearchChanged,
    required this.onSearchSubmitted,
    required this.onExpandSearch,
    required this.onCollapseSearch,
    required this.onClearSearch,
    required this.onAdvancedItemSelected,
    required this.showUploadAction,
    this.onUploadSelected,
    this.onOpenDrawer,
  });

  final bool isSearchExpanded;
  final TextEditingController searchController;
  final FocusNode? searchFocusNode;
  final String searchQuery;
  final List<NavigationItemConfig> advancedMenuItems;
  final int advancedMenuStartIndex;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onSearchSubmitted;
  final VoidCallback onExpandSearch;
  final VoidCallback onCollapseSearch;
  final VoidCallback onClearSearch;
  final ValueChanged<int> onAdvancedItemSelected;
  final bool showUploadAction;
  final VoidCallback? onUploadSelected;
  final VoidCallback? onOpenDrawer;

  @override
  Widget build(BuildContext context) {
    if (isSearchExpanded) {
      return SafeArea(
        top: true,
        bottom: false,
        left: false,
        right: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(appBarHorizontalPadding, 6, appBarHorizontalPadding, 6),
          child: Row(
            children: [
              _IconContainerButton(icon: Icons.arrow_back_rounded, onTap: onCollapseSearch),
              const SizedBox(width: 6),
              Expanded(
                child: _LayoutHomeSearchField(
                  controller: searchController,
                  focusNode: searchFocusNode,
                  searchQuery: searchQuery,
                  isMobile: true,
                  autofocus: true,
                  onChanged: onSearchChanged,
                  onSubmitted: onSearchSubmitted,
                  onClear: onClearSearch,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SafeArea(
      top: true,
      bottom: false,
      left: false,
      right: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(appBarHorizontalPadding, 6, appBarHorizontalPadding, 6),
        child: Row(
          children: [
            const AppUpdateStartupTrigger(),
            const ChangelogStartupTrigger(),
            if (onOpenDrawer != null) ...[
              _IconContainerButton(icon: Icons.menu_rounded, onTap: onOpenDrawer!),
              const SizedBox(width: appBarControlSpacing),
            ],
            const Expanded(
              child: Row(
                children: [
                  Flexible(
                    flex: 2,
                    child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: UserSwitcher()),
                  ),
                  SizedBox(width: 6),
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [TaskNotificationWidget(), SizedBox(width: 6), DownloadStatus()],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: appBarControlSpacing),
            _IconContainerButton(icon: Icons.search_rounded, onTap: onExpandSearch),
            const SizedBox(width: appBarControlSpacing),
            const SizedBox(width: mobileLibrarySelectorWidth, child: LibrarySwitcher()),
            const SizedBox(width: mobileAppBarMenuSpacing),
            SizedBox(width: appBarIconSize, child: _buildAdvancedMenuButton(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedMenuButton(BuildContext context) {
    return YaabsaContextMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        if (value == '__upload__') {
          onUploadSelected?.call();
          return;
        }

        final parsedIndex = int.tryParse(value);
        if (parsedIndex == null) {
          return;
        }
        onAdvancedItemSelected(parsedIndex);
      },
      itemBuilder: (BuildContext context) {
        return [
          if (showUploadAction)
            PopupMenuItem<String>(
              value: '__upload__',
              child: Row(
                children: [
                  Icon(
                    Icons.cloud_upload_outlined,
                    color: Theme.of(context).iconTheme.color ?? Theme.of(context).colorScheme.onSurface,
                  ),
                  const SizedBox(width: 12),
                  Text(context.l10n.actionUpload),
                ],
              ),
            ),
          if (showUploadAction) const PopupMenuDivider(),
          ...advancedMenuItems.asMap().entries.map((entry) {
            final item = entry.value;
            final itemIndex = entry.key + advancedMenuStartIndex;
            return PopupMenuItem<String>(
              value: '$itemIndex',
              child: Row(
                children: [
                  Icon(item.icon, color: Theme.of(context).iconTheme.color ?? Theme.of(context).colorScheme.onSurface),
                  const SizedBox(width: 12),
                  Text(item.label),
                ],
              ),
            );
          }),
        ];
      },
    );
  }
}

class LayoutHomeNonMobileAppBar extends StatelessWidget {
  const LayoutHomeNonMobileAppBar({
    super.key,
    required this.isTablet,
    required this.isSidebarCollapsed,
    required this.searchController,
    this.searchFocusNode,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onSearchSubmitted,
    required this.onClearSearch,
    required this.onSidebarToggle,
    required this.showUploadButton,
    this.onUploadPressed,
  });

  final bool isTablet;
  final bool isSidebarCollapsed;
  final TextEditingController searchController;
  final FocusNode? searchFocusNode;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onSearchSubmitted;
  final VoidCallback onClearSearch;
  final VoidCallback onSidebarToggle;
  final bool showUploadButton;
  final VoidCallback? onUploadPressed;

  @override
  Widget build(BuildContext context) {
    final searchMaxWidth = isTablet ? 280.0 : 380.0;

    return SafeArea(
      top: true,
      bottom: false,
      left: false,
      right: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 6, appBarHorizontalPadding, 6),
        child: Row(
          children: [
            const AppUpdateStartupTrigger(),
            const ChangelogStartupTrigger(),
            IconButton(
              tooltip: isSidebarCollapsed ? 'Expand sidebar' : 'Collapse sidebar',
              onPressed: onSidebarToggle,
              icon: Icon(isSidebarCollapsed ? Icons.arrow_right : Icons.arrow_left),
            ),
            const SizedBox(width: 4),
            const UserSwitcher(),
            const SizedBox(width: 8),
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: searchMaxWidth),
                  child: _LayoutHomeSearchField(
                    controller: searchController,
                    focusNode: searchFocusNode,
                    searchQuery: searchQuery,
                    isMobile: false,
                    onChanged: onSearchChanged,
                    onSubmitted: onSearchSubmitted,
                    onClear: onClearSearch,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Align(
                alignment: Alignment.centerRight,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const TaskNotificationWidget(),
                      const SizedBox(width: 4),
                      const DownloadStatus(),
                      if (showUploadButton) ...[
                        const SizedBox(width: 4),
                        _IconContainerButton(
                          icon: Icons.cloud_upload_outlined,
                          onTap: onUploadPressed,
                          tooltip: context.l10n.actionOpenUploader,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
            const LibrarySwitcher(),
          ],
        ),
      ),
    );
  }
}

class _LayoutHomeSearchField extends StatelessWidget {
  const _LayoutHomeSearchField({
    required this.controller,
    this.focusNode,
    required this.searchQuery,
    required this.isMobile,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String searchQuery;
  final bool isMobile;
  final bool autofocus;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: YaabsaSearchField(
        controller: controller,
        focusNode: focusNode,
        autofocus: autofocus,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        style: TextStyle(fontSize: isMobile ? 14 : 15),
        hintText: context.l10n.searchInLibrary,
        isDense: true,
        suffixIcon: searchQuery.isNotEmpty
            ? IconButton(tooltip: context.l10n.actionClear, onPressed: onClear, icon: const Icon(Icons.close_rounded))
            : null,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
    );
  }
}

class _IconContainerButton extends StatelessWidget {
  const _IconContainerButton({required this.icon, this.onTap, this.tooltip});

  final IconData icon;
  final VoidCallback? onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: appBarIconSize,
        width: appBarIconSize,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        ),
        child: Icon(icon, color: Theme.of(context).colorScheme.onSurfaceVariant),
      ),
    );

    if (tooltip == null || tooltip!.trim().isEmpty) {
      return button;
    }

    return Tooltip(message: tooltip!, child: button);
  }
}
