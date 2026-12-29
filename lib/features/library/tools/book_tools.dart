import 'package:yaabsa/provider/library/item_statuses_provider.dart';
import 'package:backend_core/backend_core.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/app/item/alignment_decisions_dialog.dart';
import 'package:yaabsa/features/library/tools/tool_controls.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class AlignmentActions extends HookConsumerWidget {
  const AlignmentActions({super.key, required this.id, required this.canStart});
  final String id;
  final bool canStart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backend = ref.watch(activeBackendProvider);
    final capabilities = ref.watch(effectiveCapabilitiesProvider).backend.management;
    final library = backend?.libraries;
    final mediaProcessing = backend?.mediaProcessing;
    final alignmentDecisions = backend?.alignmentDecisions;
    final permissions = ref.watch(itemLibraryAccessProvider).asData?.value;
    final l = context.l10n;
    if (permissions == null || backend == null) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        if (permissions.process && capabilities.supportsAlignmentReports && library is BackendAlignmentReports)
          ListTile(
            leading: const Icon(Icons.analytics_outlined),
            title: Text(l.toolsReport),
            onTap: () {
              final report = (library as BackendAlignmentReports).report(id);
              showDialog<void>(
                context: context,
                builder: (dialog) => AlertDialog(
                  scrollable: true,
                  title: Text(l.toolsReport),
                  content: FutureBuilder<AlignmentReport?>(
                    future: report,
                    builder: (_, snapshot) {
                      if (snapshot.connectionState != ConnectionState.done) {
                        return const Center(child: YaabsaCircularProgressIndicator());
                      }
                      final data = snapshot.data;
                      if (data == null) {
                        return Text(snapshot.hasError ? l.toolsFailed : l.toolsNoReport);
                      }
                      return _ReportView(data: data);
                    },
                  ),
                  actions: [TextButton(onPressed: () => Navigator.pop(dialog), child: Text(l.actionClose))],
                ),
              );
            },
          ),
        if (canStart && permissions.process && capabilities.supportsMediaProcessing && mediaProcessing != null)
          _AlignmentControls(id: id, backend: backend, service: mediaProcessing),
        if (permissions.process && capabilities.supportsAlignmentDecisions && alignmentDecisions != null)
          ListTile(
            leading: const Icon(Icons.rule_outlined),
            title: Text(l.alignmentDecisions),
            onTap: () => showAlignmentDecisionsDialog(context, itemId: id, service: alignmentDecisions),
          ),
      ],
    );
  }
}

class _ReportView extends StatelessWidget {
  const _ReportView({required this.data});
  final AlignmentReport data;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final previous = data.previous;
    List<Widget> summary(AlignmentSummary report) {
      final metrics = {
        l.toolsScore: report.score,
        l.toolsConfidence: report.confidence,
        l.toolsSentenceCoverage: report.sentences,
        l.toolsAudioCoverage: report.audio,
      };
      return [
        Text(report.grade, style: Theme.of(context).textTheme.headlineMedium),
        for (final entry in metrics.entries)
          if (entry.value != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${entry.key}   ${entry.value!.toStringAsFixed(1)}'),
                  YaabsaLinearProgressIndicator(value: (entry.value! / 100).clamp(0, 1)),
                ],
              ),
            ),
      ];
    }

    return SizedBox(
      width: 400,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(data.created),
          ...summary(data.current),
          Text('${l.toolsUnmatched}   ${data.unmatched} / ${data.total}'),
          Text('${l.toolsMissingTracks}   ${data.missingTracks}'),
          if (previous != null) ExpansionTile(title: Text(l.toolsPrevious), children: summary(previous)),
        ],
      ),
    );
  }
}

class _AlignmentControls extends ConsumerStatefulWidget {
  const _AlignmentControls({required this.id, required this.backend, required this.service});

  final String id;
  final MediaBackend backend;
  final BackendMediaProcessingService service;

  @override
  ConsumerState<_AlignmentControls> createState() => _AlignmentControlsState();
}

class _AlignmentControlsState extends ConsumerState<_AlignmentControls> {
  bool _busy = false;

  bool _isSameBackend() {
    return identical(ref.read(activeBackendProvider), widget.backend);
  }

  Future<void> _startAlignment() async {
    if (_busy) {
      return;
    }

    final restartMode = await showDialog<MediaProcessingRestartMode>(
      context: context,
      builder: (_) => const _AlignmentRestartDialog(),
    );
    if (restartMode == null || !mounted || !_isSameBackend()) {
      return;
    }

    setState(() {
      _busy = true;
    });

    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    try {
      await widget.service.startAlignment(itemId: widget.id, restartMode: restartMode);
      if (!mounted || !_isSameBackend()) {
        return;
      }

      messenger.showSnackBar(SnackBar(content: Text(l10n.readAloudAlignmentStarted)));
    } catch (error) {
      if (!mounted || !_isSameBackend()) {
        return;
      }

      messenger.showSnackBar(SnackBar(content: Text(l10n.readAloudAlignmentFailed(error.toString()))));
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _cancelAlignment() async {
    if (_busy) {
      return;
    }

    final l10n = context.l10n;
    final confirmed = await confirmTool(context, l10n.cancelBookAlignment);
    if (!confirmed || !mounted || !_isSameBackend()) {
      return;
    }

    setState(() {
      _busy = true;
    });

    final messenger = ScaffoldMessenger.of(context);

    try {
      await widget.service.cancelAlignment(widget.id);
      if (!mounted || !_isSameBackend()) {
        return;
      }

      messenger.showSnackBar(SnackBar(content: Text(l10n.toolsCanceled)));
    } catch (error) {
      if (!mounted || !_isSameBackend()) {
        return;
      }

      messenger.showSnackBar(SnackBar(content: Text(l10n.readAloudAlignmentFailed(error.toString()))));
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_busy) const YaabsaLinearProgressIndicator(),
        ListTile(
          leading: const Icon(Icons.sync_outlined),
          title: Text(l10n.actionAlignReadAloud),
          enabled: !_busy,
          onTap: _startAlignment,
        ),
        ListTile(
          leading: const Icon(Icons.cancel_outlined),
          title: Text(l10n.cancelBookAlignment),
          enabled: !_busy,
          onTap: _cancelAlignment,
        ),
      ],
    );
  }
}

class _AlignmentRestartDialog extends StatefulWidget {
  const _AlignmentRestartDialog();

  @override
  State<_AlignmentRestartDialog> createState() => _AlignmentRestartDialogState();
}

class _AlignmentRestartDialogState extends State<_AlignmentRestartDialog> {
  MediaProcessingRestartMode _selectedMode = MediaProcessingRestartMode.resume;

  String _modeLabel(MediaProcessingRestartMode mode, AppLocalizations l10n) {
    return switch (mode) {
      MediaProcessingRestartMode.resume => l10n.actionResume,
      MediaProcessingRestartMode.full => l10n.sizeFull,
      MediaProcessingRestartMode.transcription => mode.name,
      MediaProcessingRestartMode.sync => mode.name,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      scrollable: true,
      title: Text(l10n.actionAlignReadAloud),
      content: SizedBox(
        width: 360,
        child: toolChoice<MediaProcessingRestartMode>(
          l10n.toolsMode,
          _selectedMode,
          MediaProcessingRestartMode.values,
          (mode) => _modeLabel(mode, l10n),
          (mode) {
            setState(() {
              _selectedMode = mode;
            });
          },
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.actionCancel)),
        FilledButton(onPressed: () => Navigator.pop(context, _selectedMode), child: Text(l10n.actionStart)),
      ],
    );
  }
}
