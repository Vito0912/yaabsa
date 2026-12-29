import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/settings/settings_editor_header.dart';

class ReorderableShelfItem {
  const ReorderableShelfItem({required this.id, required this.label, required this.icon, required this.isVisible});

  final String id;
  final String label;
  final IconData icon;
  final bool isVisible;
}

class ReorderableShelfList extends StatelessWidget {
  const ReorderableShelfList({
    super.key,
    required this.title,
    required this.keyPrefix,
    required this.items,
    required this.isBusy,
    required this.onReorder,
    required this.onVisibilityChanged,
    this.onReset,
    this.trailing,
    this.topPadding = 20,
  });

  final String title;
  final String keyPrefix;
  final List<ReorderableShelfItem> items;
  final bool isBusy;
  final void Function(int oldIndex, int newIndex) onReorder;
  final void Function(String id, bool isVisible) onVisibilityChanged;
  final VoidCallback? onReset;
  final Widget? trailing;
  final double topPadding;

  BorderRadius _borderRadius(int index, int total) {
    if (total == 1) {
      return BorderRadius.circular(24);
    }
    if (index == 0) {
      return const BorderRadius.only(
        topLeft: Radius.circular(24),
        topRight: Radius.circular(24),
        bottomLeft: Radius.circular(4),
        bottomRight: Radius.circular(4),
      );
    }
    if (index == total - 1) {
      return const BorderRadius.only(
        topLeft: Radius.circular(4),
        topRight: Radius.circular(4),
        bottomLeft: Radius.circular(24),
        bottomRight: Radius.circular(24),
      );
    }
    return BorderRadius.circular(4);
  }

  @override
  Widget build(BuildContext context) {
    final total = items.length;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsEditorHeader(title: title, topPadding: topPadding, onReset: onReset, trailing: trailing),
        if (total > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ReorderableListView.builder(
              shrinkWrap: true,
              buildDefaultDragHandles: false,
              physics: const NeverScrollableScrollPhysics(),
              onReorderItem: isBusy ? (_, _) {} : onReorder,
              itemCount: total,
              itemBuilder: (context, index) {
                final item = items[index];

                return Padding(
                  key: ValueKey('$keyPrefix:${item.id}'),
                  padding: EdgeInsets.only(bottom: index == total - 1 ? 0 : 2),
                  child: ClipRRect(
                    borderRadius: _borderRadius(index, total),
                    child: Container(
                      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        child: Row(
                          children: [
                            Icon(item.icon, size: 22, color: colorScheme.primary),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                item.label,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w500, color: colorScheme.onSurface),
                              ),
                            ),
                            Switch.adaptive(
                              value: item.isVisible,
                              onChanged: isBusy ? null : (nextValue) => onVisibilityChanged(item.id, nextValue),
                            ),
                            const SizedBox(width: 16),
                            ReorderableDragStartListener(
                              index: index,
                              child: Icon(
                                Icons.drag_handle_rounded,
                                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
