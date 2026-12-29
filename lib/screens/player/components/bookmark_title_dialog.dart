import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/bookmark_labels.dart';
import 'package:yaabsa/util/extensions.dart';
import 'package:yaabsa/util/l10n.dart';

class BookmarkDialogResult {
  const BookmarkDialogResult({required this.title, this.label, this.clearLabel = false});

  final String title;
  final String? label;
  final bool clearLabel;
}

class BookmarkTitleDialog extends StatefulWidget {
  const BookmarkTitleDialog({
    super.key,
    required this.bookmarkTime,
    this.initialText = '',
    this.initialLabel,
    this.showLabelPicker = false,
  });

  final Duration? bookmarkTime;
  final String initialText;
  final String? initialLabel;
  final bool showLabelPicker;

  bool get isEditing => initialText.trim().isNotEmpty;

  static Future<BookmarkDialogResult?> show(
    BuildContext context, {
    required Duration? bookmarkTime,
    String initialText = '',
    String? initialLabel,
    bool showLabelPicker = false,
  }) {
    return showDialog<BookmarkDialogResult>(
      context: context,
      builder: (BuildContext dialogContext) {
        return BookmarkTitleDialog(
          bookmarkTime: bookmarkTime,
          initialText: initialText,
          initialLabel: initialLabel,
          showLabelPicker: showLabelPicker,
        );
      },
    );
  }

  @override
  State<BookmarkTitleDialog> createState() => _BookmarkTitleDialogState();
}

class _BookmarkTitleDialogState extends State<BookmarkTitleDialog> {
  late final TextEditingController _titleController;
  String? _selectedLabel;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialText);
    _titleController.addListener(_handleTextChanged);
    final trimmedLabel = widget.initialLabel?.trim();
    _selectedLabel = (trimmedLabel == null || trimmedLabel.isEmpty) ? null : trimmedLabel.toLowerCase();
  }

  @override
  void dispose() {
    _titleController.removeListener(_handleTextChanged);
    _titleController.dispose();
    super.dispose();
  }

  void _handleTextChanged() {
    setState(() {});
  }

  void _submit() {
    final text = _titleController.text.trim();
    if (text.isEmpty) {
      return;
    }

    final hadInitialLabel = widget.initialLabel != null && widget.initialLabel!.trim().isNotEmpty;
    final clearLabel = widget.showLabelPicker && hadInitialLabel && _selectedLabel == null;
    Navigator.of(context).pop(BookmarkDialogResult(title: text, label: _selectedLabel, clearLabel: clearLabel));
  }

  @override
  Widget build(BuildContext context) {
    final isValid = _titleController.text.trim().isNotEmpty;
    final theme = Theme.of(context);

    return AlertDialog(
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(
                    widget.isEditing ? Icons.edit_note_rounded : Icons.bookmark_add_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  if (widget.bookmarkTime case final time?) ...[
                    const SizedBox(width: 8),
                    Text(time.toPlaybackTimeString(), style: theme.textTheme.titleMedium),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              StyledTextField(
                controller: _titleController,
                autofocus: true,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                textCapitalization: TextCapitalization.sentences,
                minLines: 4,
                maxLines: 8,
                label: context.l10n.fieldNote,
                hintText: context.l10n.hintBookmarkNote,
                alignLabelWithHint: true,
              ),
              if (widget.showLabelPicker) ...<Widget>[
                const SizedBox(height: 16),
                Text(
                  context.l10n.bookmarkLabelSectionTitle,
                  style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    ChoiceChip(
                      label: Text(context.l10n.bookmarkLabelNone),
                      selected: _selectedLabel == null,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedLabel = null;
                          });
                        }
                      },
                    ),
                    for (final labelKey in kDefaultBookmarkLabels)
                      ChoiceChip(
                        label: Text(localizedBookmarkLabel(context, labelKey) ?? labelKey),
                        selected: _selectedLabel == labelKey,
                        onSelected: (selected) {
                          setState(() {
                            _selectedLabel = selected ? labelKey : null;
                          });
                        },
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
      actions: <Widget>[
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.l10n.actionCancel)),
        FilledButton.icon(
          onPressed: isValid ? _submit : null,
          icon: Icon(widget.isEditing ? Icons.check_rounded : Icons.add_rounded),
          label: Text(widget.isEditing ? context.l10n.actionSave : context.l10n.actionAddBookmark),
        ),
      ],
    );
  }
}
