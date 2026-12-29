import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/inputs/expressive_dropdown.dart';
import 'package:yaabsa/util/l10n.dart';

Widget toolChoice<T>(String label, T value, Iterable<T> options, String Function(T) title, ValueChanged<T> change) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: YaabsaDropdownField<T>(
      label: label,
      value: value,
      items: [
        for (final option in options)
          DropdownMenuItem(
            value: option,
            child: Text(title(option), overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (selection) {
        if (selection != null) {
          change(selection);
        }
      },
    ),
  );
}

Future<bool> confirmTool(BuildContext context, String message) async {
  final l = context.l10n;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(l.toolsConfirm),
      content: Text(message),
      scrollable: true,
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialog), child: Text(l.actionCancel)),
        FilledButton(onPressed: () => Navigator.pop(dialog, true), child: Text(l.actionApply)),
      ],
    ),
  );
  return result == true;
}
