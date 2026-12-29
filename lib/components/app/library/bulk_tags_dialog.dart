import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

Future<bool> showBulkTagsDialog(
  BuildContext context, {
  required List<String> itemIds,
  required BackendCatalogBulkService service,
}) async {
  final uniqueIds = <String>{};
  for (final rawId in itemIds) {
    final trimmed = rawId.trim();
    if (trimmed.isNotEmpty) {
      uniqueIds.add(trimmed);
    }
  }

  if (uniqueIds.isEmpty) {
    return false;
  }

  final updated = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _BulkTagsDialog(itemIds: uniqueIds.toList(growable: false), service: service),
  );

  return updated == true;
}

class _BulkTagsDialog extends StatefulWidget {
  const _BulkTagsDialog({required this.itemIds, required this.service});

  final List<String> itemIds;
  final BackendCatalogBulkService service;

  @override
  State<_BulkTagsDialog> createState() => _BulkTagsDialogState();
}

class _BulkTagsDialogState extends State<_BulkTagsDialog> {
  final _tagsController = TextEditingController();

  bool _busy = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _tagsController.addListener(_onTagsChanged);
  }

  @override
  void dispose() {
    _tagsController.removeListener(_onTagsChanged);
    _tagsController.dispose();
    super.dispose();
  }

  void _onTagsChanged() {
    if (!mounted) {
      return;
    }

    setState(() {
      if (_failed) {
        _failed = false;
      }
    });
  }

  List<String> _parseTags() {
    final rawSegments = _tagsController.text.split(RegExp(r'[,\r\n]+'));
    final tags = <String>{};
    for (final segment in rawSegments) {
      final trimmed = segment.trim();
      if (trimmed.isNotEmpty) {
        tags.add(trimmed);
      }
    }

    return tags.toList(growable: false);
  }

  Future<void> _submit({required bool remove}) async {
    if (_busy) {
      return;
    }

    final tags = _parseTags();
    if (tags.isEmpty) {
      return;
    }

    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.maybeOf(context);

    setState(() {
      _busy = true;
      _failed = false;
    });

    try {
      if (remove) {
        await widget.service.bulkRemoveTags(itemIds: widget.itemIds, tags: tags);
      } else {
        await widget.service.bulkAddTags(itemIds: widget.itemIds, tags: tags);
      }

      if (!mounted) {
        return;
      }

      messenger?.showSnackBar(SnackBar(content: Text(l10n.toolsDone)));
      Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _busy = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final hasTags = _parseTags().isNotEmpty;

    return PopScope(
      canPop: !_busy,
      child: AlertDialog(
        scrollable: true,
        title: Text(l10n.fieldTags),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_busy) const Padding(padding: EdgeInsets.only(bottom: 12), child: YaabsaLinearProgressIndicator()),
              StyledTextField(
                controller: _tagsController,
                label: l10n.fieldTags,
                helperText: l10n.toolsLines,
                enabled: !_busy,
                autofocus: true,
                minLines: 2,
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
        actions: [
          TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(false), child: Text(l10n.actionCancel)),
          OutlinedButton(
            onPressed: _busy || !hasTags ? null : () => _submit(remove: true),
            child: Text(l10n.actionDelete),
          ),
          FilledButton(onPressed: _busy || !hasTags ? null : () => _submit(remove: false), child: Text(l10n.actionAdd)),
        ],
      ),
    );
  }
}
