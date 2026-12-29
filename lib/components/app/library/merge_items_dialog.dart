import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/features/library/tools/tool_controls.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

Future<bool> showMergeItemsDialog(
  BuildContext context, {
  required List<LibraryItem> items,
  required BackendItemMergeService service,
}) async {
  final uniqueItems = <String, LibraryItem>{for (final item in items) item.id: item};
  if (uniqueItems.length < 2) {
    return false;
  }

  final merged = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _MergeItemsDialog(items: uniqueItems.values.toList(growable: false), service: service),
  );

  return merged == true;
}

class _MergeItemsDialog extends StatefulWidget {
  const _MergeItemsDialog({required this.items, required this.service});

  final List<LibraryItem> items;
  final BackendItemMergeService service;

  @override
  State<_MergeItemsDialog> createState() => _MergeItemsDialogState();
}

class _MergeItemsDialogState extends State<_MergeItemsDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _subtitleController;
  late final TextEditingController _languageController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _publicationDateController;

  bool _busy = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    final primaryItem = widget.items.first;
    final metadata = primaryItem.media?.bookMedia?.metadata;
    final initialTitle = metadata?.title ?? primaryItem.title;
    final initialPublicationDate = metadata?.publishedDate ?? metadata?.publishedYear ?? '';

    _titleController = TextEditingController(text: initialTitle);
    _subtitleController = TextEditingController(text: metadata?.subtitle ?? '');
    _languageController = TextEditingController(text: metadata?.language ?? '');
    _descriptionController = TextEditingController(text: metadata?.description ?? '');
    _publicationDateController = TextEditingController(text: initialPublicationDate);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    _languageController.dispose();
    _descriptionController.dispose();
    _publicationDateController.dispose();
    super.dispose();
  }

  String? _normalizeOptional(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    return trimmed;
  }

  Future<void> _submit() async {
    if (_busy) {
      return;
    }

    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }

    final l10n = context.l10n;
    final confirmed = await confirmTool(context, l10n.headingMergeItems(widget.items.length));
    if (!confirmed || !mounted) {
      return;
    }

    setState(() {
      _busy = true;
      _failed = false;
    });

    final request = MergeItemsRequest(
      sourceItemIds: widget.items.map((item) => item.id).toList(growable: false),
      title: _titleController.text.trim(),
      subtitle: _normalizeOptional(_subtitleController.text),
      language: _normalizeOptional(_languageController.text),
      description: _normalizeOptional(_descriptionController.text),
      publicationDate: _normalizeOptional(_publicationDateController.text),
    );

    try {
      await widget.service.mergeItems(request);
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _failed = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return PopScope(
      canPop: !_busy,
      child: AlertDialog(
        scrollable: true,
        title: Text(l10n.headingMergeItems(widget.items.length)),
        content: SizedBox(
          width: 510,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_busy) const Padding(padding: EdgeInsets.only(bottom: 12), child: YaabsaLinearProgressIndicator()),
                for (final item in widget.items)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.menu_book_outlined),
                    title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: item.authorString == null
                        ? null
                        : Text(item.authorString!, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                const SizedBox(height: 12),
                StyledTextFormField(
                  controller: _titleController,
                  label: l10n.toolsTitle,
                  enabled: !_busy,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.toolsInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                StyledTextFormField(
                  controller: _subtitleController,
                  label: l10n.toolsSubtitle,
                  enabled: !_busy,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),
                StyledTextFormField(
                  controller: _languageController,
                  label: l10n.toolsLanguage,
                  enabled: !_busy,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),
                StyledTextFormField(
                  controller: _publicationDateController,
                  label: l10n.toolsPublicationDate,
                  helperText: l10n.toolsDate,
                  enabled: !_busy,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),
                StyledTextFormField(
                  controller: _descriptionController,
                  label: l10n.toolsDescription,
                  enabled: !_busy,
                  maxLines: 4,
                  alignLabelWithHint: true,
                ),
                if (_failed)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(l10n.toolsFailed, style: TextStyle(color: theme.colorScheme.error)),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(false), child: Text(l10n.actionCancel)),
          FilledButton(onPressed: _busy ? null : _submit, child: Text(l10n.actionApply)),
        ],
      ),
    );
  }
}
