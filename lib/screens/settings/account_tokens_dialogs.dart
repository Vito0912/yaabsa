import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> copyTokenValue(BuildContext context, String value) async {
  await Clipboard.setData(ClipboardData(text: value));
  if (!context.mounted) {
    return;
  }

  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(context.l10n.tokenCopied), behavior: SnackBarBehavior.floating));
}

Future<void> showSecretCopyDialog(
  BuildContext context, {
  required String title,
  required String notice,
  required String secret,
}) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      final l10n = dialogContext.l10n;
      final colorScheme = Theme.of(dialogContext).colorScheme;

      return AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: 380,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(notice),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(
                  secret,
                  style: Theme.of(dialogContext).textTheme.bodyMedium?.copyWith(fontFamily: 'monospace'),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () => unawaited(copyTokenValue(dialogContext, secret)),
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: Text(l10n.actionCopy),
          ),
          FilledButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(l10n.actionClose)),
        ],
      );
    },
  );
}

Future<String?> promptTokenLabelDialog(BuildContext context, {required String title, required String fieldLabel}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _TokenLabelPromptDialog(title: title, fieldLabel: fieldLabel),
  );
}

class _TokenLabelPromptDialog extends StatefulWidget {
  const _TokenLabelPromptDialog({required this.title, required this.fieldLabel});

  final String title;
  final String fieldLabel;

  @override
  State<_TokenLabelPromptDialog> createState() => _TokenLabelPromptDialogState();
}

class _TokenLabelPromptDialogState extends State<_TokenLabelPromptDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final trimmed = _controller.text.trim();
    if (trimmed.isEmpty) {
      return;
    }

    Navigator.of(context).pop(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 320,
        child: StyledTextField(
          controller: _controller,
          label: widget.fieldLabel,
          autofocus: true,
          onSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.actionCancel)),
        FilledButton(onPressed: _submit, child: Text(l10n.actionCreate)),
      ],
    );
  }
}
