import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/util/l10n.dart';

class SettingsEditorHeader extends StatelessWidget {
  const SettingsEditorHeader({super.key, required this.title, this.onReset, this.trailing, this.topPadding = 20});

  final String title;
  final VoidCallback? onReset;
  final Widget? trailing;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, topPadding, 16, 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(title, style: Theme.of(context).textTheme.titleMedium)],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 8),
            trailing!,
          ] else if (onReset != null) ...[
            const SizedBox(width: 12),
            TextButton.icon(
              onPressed: onReset,
              icon: const Icon(Icons.restart_alt_rounded),
              label: Text(context.l10n.actionReset),
            ),
          ],
        ],
      ),
    );
  }
}
