import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> showAlignmentDecisionsDialog(
  BuildContext context, {
  required String itemId,
  required BackendAlignmentDecisionsService service,
}) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return _AlignmentDecisionsDialog(itemId: itemId, service: service);
    },
  );
}

class _AlignmentDecisionsDialog extends StatefulWidget {
  const _AlignmentDecisionsDialog({required this.itemId, required this.service});

  final String itemId;
  final BackendAlignmentDecisionsService service;

  @override
  State<_AlignmentDecisionsDialog> createState() => _AlignmentDecisionsDialogState();
}

class _AlignmentDecisionsDialogState extends State<_AlignmentDecisionsDialog> {
  List<AlignmentAudioExclusion> _audio = const [];
  List<AlignmentDecisionItem> _decisions = const <AlignmentDecisionItem>[];
  bool _loading = true;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_loadDecisions());
  }

  Future<void> _loadDecisions() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final decisions = await widget.service.getDecisions(widget.itemId);
      if (!mounted) {
        return;
      }

      setState(() {
        _decisions = List<AlignmentDecisionItem>.of(decisions.chapters);
        _audio = decisions.audio;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _loading = false;
        _error = context.l10n.toolsFailed;
      });
    }
  }

  void _toggleDecision(int index, bool included) {
    final updated = List<AlignmentDecisionItem>.of(_decisions);
    updated[index] = updated[index].copyWith(excluded: !included);

    setState(() {
      _decisions = updated;
    });
  }

  Future<void> _save() async {
    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      await widget.service.saveDecisions(
        itemId: widget.itemId,
        decisions: AlignmentDecisions(chapters: _decisions, audio: _audio),
      );
      if (!mounted) {
        return;
      }

      final messenger = ScaffoldMessenger.of(context);
      final doneMessage = context.l10n.toolsDone;
      Navigator.of(context).pop();
      messenger.showSnackBar(SnackBar(content: Text(doneMessage)));
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _submitting = false;
        _error = context.l10n.toolsFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final busy = _loading || _submitting;

    return AlertDialog(
      title: Text(l10n.alignmentDecisions),
      content: _buildContent(theme, l10n),
      actions: [
        TextButton(onPressed: _submitting ? null : () => Navigator.of(context).pop(), child: Text(l10n.actionCancel)),
        TextButton.icon(
          onPressed: busy ? null : () => unawaited(_loadDecisions()),
          icon: const Icon(Icons.refresh_rounded, size: 18),
          label: Text(l10n.actionRefresh),
        ),
        FilledButton(
          onPressed: (busy || _decisions.isEmpty) ? null : () => unawaited(_save()),
          child: Text(l10n.actionSave),
        ),
      ],
    );
  }

  Widget _buildContent(ThemeData theme, AppLocalizations l10n) {
    if (_loading) {
      return const SizedBox(height: 72, child: Center(child: YaabsaCircularProgressIndicator()));
    }

    if (_decisions.isEmpty) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
            ),
          Text(l10n.toolsNoEntries),
        ],
      );
    }

    return SizedBox(
      width: 480,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
            ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _decisions.length,
              itemBuilder: (context, index) {
                final item = _decisions[index];
                final subtitle = item.kind.isNotEmpty ? Text(item.kind) : null;

                return SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: !item.excluded,
                  title: Text(item.label.isNotEmpty ? item.label : '${l10n.fieldChapter} ${index + 1}'),
                  subtitle: subtitle,
                  onChanged: _submitting ? null : (included) => _toggleDecision(index, included),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
