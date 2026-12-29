import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library/library.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/library_shortcut_preferences.dart';

class LibraryOrderList extends StatelessWidget {
  const LibraryOrderList({
    super.key,
    required this.libraries,
    required this.musicLibraryIds,
    required this.onToggleMusic,
    required this.onReorder,
    this.shortcutIds,
    this.onToggleShortcut,
  });

  final List<Library> libraries;
  final Set<String> musicLibraryIds;
  final ValueChanged<String> onToggleMusic;
  final void Function(int oldIndex, int newIndex) onReorder;
  final Set<String>? shortcutIds;
  final ValueChanged<String>? onToggleShortcut;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shortcuts = shortcutIds;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (shortcuts != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.headingLibraryShortcuts, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(l10n.descriptionLibraryShortcuts),
              ],
            ),
          ),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: libraries.length,
          buildDefaultDragHandles: false,
          onReorderItem: onReorder,
          itemBuilder: (context, index) {
            final library = libraries[index];
            final isShortcut = shortcuts?.contains(library.id) ?? false;
            final canAddShortcut = shortcuts != null && shortcuts.length < libraryShortcutLimit;
            final canToggleShortcut =
                onToggleShortcut != null && library.name.trim().isNotEmpty && (isShortcut || canAddShortcut);

            return Card(
              key: ValueKey(library.id),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: _LibraryOrderTile(
                library: library,
                index: index,
                isMusic: musicLibraryIds.contains(library.id),
                isShortcut: isShortcut,
                showShortcut: shortcuts != null,
                canAddShortcut: canAddShortcut,
                onToggleMusic: () => onToggleMusic(library.id),
                onToggleShortcut: canToggleShortcut ? () => onToggleShortcut!(library.id) : null,
              ),
            );
          },
        ),
      ],
    );
  }
}

class _LibraryOrderTile extends StatelessWidget {
  const _LibraryOrderTile({
    required this.library,
    required this.index,
    required this.isMusic,
    required this.isShortcut,
    required this.showShortcut,
    required this.canAddShortcut,
    required this.onToggleMusic,
    required this.onToggleShortcut,
  });

  final Library library;
  final int index;
  final bool isMusic;
  final bool isShortcut;
  final bool showShortcut;
  final bool canAddShortcut;
  final VoidCallback onToggleMusic;
  final VoidCallback? onToggleShortcut;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final inactiveColor = theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4);
    String shortcutTooltip;
    if (isShortcut) {
      shortcutTooltip = l10n.actionRemoveLibraryShortcut;
    } else if (canAddShortcut) {
      shortcutTooltip = l10n.actionAddLibraryShortcut;
    } else {
      shortcutTooltip = l10n.statusLibraryShortcutLimit;
    }

    final title = Text(library.name, style: theme.textTheme.bodyLarge);
    final subtitle = Text(
      isMusic ? l10n.libraryTypeMusic : l10n.libraryTypeDefault,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: isMusic ? theme.colorScheme.primary : null,
        fontWeight: isMusic ? FontWeight.w500 : null,
      ),
    );
    final dragHandle = ReorderableDragStartListener(index: index, child: const Icon(Icons.drag_handle));
    final controls = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showShortcut)
          IconButton(
            isSelected: isShortcut,
            color: isShortcut ? theme.colorScheme.primary : inactiveColor,
            icon: const Icon(Icons.push_pin_outlined),
            selectedIcon: const Icon(Icons.push_pin),
            tooltip: shortcutTooltip,
            onPressed: onToggleShortcut,
          ),
        IconButton(
          icon: const Icon(Icons.music_note_outlined),
          selectedIcon: const Icon(Icons.music_note),
          isSelected: isMusic,
          color: isMusic ? theme.colorScheme.primary : inactiveColor,
          onPressed: onToggleMusic,
          tooltip: l10n.actionChangeLibraryType(isMusic ? l10n.libraryTypeDefault : l10n.libraryTypeMusic),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final labelWidth = MediaQuery.textScalerOf(context).scale(120);
        final controlsWidth = showShortcut ? 2 * kMinInteractiveDimension : kMinInteractiveDimension;
        final inlineMinimum = 32 + 40 + 16 + controlsWidth + 16 + labelWidth;
        if (constraints.maxWidth >= inlineMinimum) {
          return ListTile(leading: dragHandle, title: title, subtitle: subtitle, trailing: controls);
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              dragHandle,
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    title,
                    subtitle,
                    const SizedBox(height: 8),
                    Align(alignment: AlignmentDirectional.centerEnd, child: controls),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
