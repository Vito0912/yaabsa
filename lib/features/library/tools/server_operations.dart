import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/features/library/tools/server_import.dart';
import 'package:yaabsa/features/library/tools/tool_controls.dart';
import 'package:yaabsa/features/library/tools/labels.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class ServerOperations extends ConsumerWidget {
  const ServerOperations({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backend = ref.watch(activeBackendProvider);
    final library = backend?.libraries;
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    if (library is! BackendLibraryAccess || !capabilities.hasServerOperations) {
      return const SizedBox.shrink();
    }
    return _Operations(
      key: ObjectKey(library),
      service: library as BackendLibraryAccess,
      caps: capabilities.backend.management,
      mediaProcessing: backend?.mediaProcessing,
    );
  }
}

class _Operations extends StatefulWidget {
  const _Operations({super.key, required this.service, required this.caps, this.mediaProcessing});

  final BackendLibraryAccess service;
  final ManagementCapabilities caps;
  final BackendMediaProcessingService? mediaProcessing;

  @override
  State<_Operations> createState() => _OperationsState();
}

class _OperationsState extends State<_Operations> {
  late Future<LibraryAccess> _access = widget.service.access();
  bool _busy = false;
  bool _failed = false;
  int _revision = 0;
  BatchTranscodeResult? _lastTranscodeResult;

  Future<void> _execute(Future<void> Function() work, {String? prompt}) async {
    if (_busy) {
      return;
    }
    if (prompt != null && !await confirmTool(context, prompt)) {
      return;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      await work();
      _revision++;
    } catch (_) {
      _failed = true;
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _editRule(BackendImportRules service, [ImportRule? existing]) async {
    final result = await showDialog<ImportRule>(
      context: context,
      builder: (_) => ImportRuleDialog(initial: existing),
    );
    if (!mounted || result == null) {
      return;
    }
    await _execute(
      () => service.saveImportRule(result),
      prompt: result.mode == ImportMode.move ? context.l10n.toolsMoveWarning : null,
    );
  }

  Widget _section<T>(String title, IconData icon, Future<T> Function() load, Widget Function(T) content) {
    return ExpansionTile(
      key: PageStorageKey(title),
      leading: Icon(icon),
      title: Text(title),
      children: [_OperationData<T>(key: ValueKey(_revision), load: load, content: content)],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final service = widget.service;
    final caps = widget.caps;
    return FutureBuilder<LibraryAccess>(
      future: _access,
      builder: (_, snapshot) {
        if (snapshot.hasError) {
          return TextButton(onPressed: () => setState(() => _access = service.access()), child: Text(l.actionRetry));
        }
        final access = snapshot.data;
        if (access == null) {
          return const SizedBox.shrink();
        }

        final mediaProcessing = widget.mediaProcessing;
        final operations = <Widget>[
          if (access.process && caps.supportsProcessingJobs && service is BackendProcessingJobs)
            _jobs(service as BackendProcessingJobs),
          if (access.process && caps.supportsLibraryScan && service is BackendScanControl)
            _scan(service as BackendScanControl),
          if (access.process && caps.supportsMediaProcessing && mediaProcessing != null)
            _batchTranscode(mediaProcessing),
          if (access.configure && caps.supportsImportRules && service is BackendImportRules)
            _rules(service as BackendImportRules),
        ];
        if (operations.isEmpty) {
          return const SizedBox.shrink();
        }
        return AbsorbPointer(
          absorbing: _busy,
          child: Column(
            children: [
              ListTile(
                title: Text(l.toolsServer, style: Theme.of(context).textTheme.titleMedium),
                trailing: IconButton(
                  tooltip: l.actionRefresh,
                  onPressed: () => setState(() => _revision++),
                  icon: const Icon(Icons.refresh),
                ),
              ),
              if (_busy) const YaabsaLinearProgressIndicator(),
              if (_failed) Text(l.toolsFailed, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ...operations,
            ],
          ),
        );
      },
    );
  }

  Widget _batchTranscode(BackendMediaProcessingService service) {
    final l = context.l10n;
    final lastResult = _lastTranscodeResult;
    final subtitleText = lastResult == null
        ? null
        : l.toolsBatchTranscodeResult(lastResult.enqueuedCount, lastResult.skippedCount);

    return ListTile(
      leading: const Icon(Icons.transform_outlined),
      title: Text(l.toolsBatchTranscode),
      subtitle: subtitleText == null ? null : Text(subtitleText),
      onTap: () {
        _execute(() async {
          final result = await service.enqueueBatchTranscode();
          if (!mounted) {
            return;
          }

          setState(() {
            _lastTranscodeResult = result;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l.toolsBatchTranscodeResult(result.enqueuedCount, result.skippedCount))),
          );
        }, prompt: l.toolsBatchTranscode);
      },
    );
  }

  Widget _scan(BackendScanControl service) {
    final l = context.l10n;
    return _section(l.toolsScan, Icons.document_scanner_outlined, service.scanStatus, (state) {
      final label = state.running ? l.toolsStopScan : l.toolsScan;
      return ListTile(
        title: Text(label),
        subtitle: state.total == null ? null : Text('${state.processed} / ${state.total}'),
        onTap: () => _execute(() => service.setScanning(!state.running), prompt: label),
      );
    });
  }

  Widget _rules(BackendImportRules service) {
    final l = context.l10n;
    return _section(l.toolsRules, Icons.folder_copy_outlined, service.importRules, (rules) {
      return Column(
        children: [
          for (final rule in rules)
            ListTile(
              title: Text(rule.path),
              subtitle: Text(rule.ignore ? l.toolsIgnore : rule.mode?.label(l) ?? l.toolsKeep),
              onTap: () => _editRule(service, rule),
              trailing: IconButton(
                tooltip: l.actionDelete,
                icon: const Icon(Icons.delete_outline),
                onPressed: () =>
                    _execute(() => service.deleteImportRule(rule.id), prompt: '${l.actionDelete} · ${rule.path}'),
              ),
            ),
          TextButton.icon(onPressed: () => _editRule(service), icon: const Icon(Icons.add), label: Text(l.actionAdd)),
        ],
      );
    });
  }

  Widget _jobs(BackendProcessingJobs service) {
    final l = context.l10n;
    final labels = {
      ProcessingStatus.queued: l.toolsQueued,
      ProcessingStatus.running: l.toolsRunning,
      ProcessingStatus.paused: l.toolsPaused,
      ProcessingStatus.done: l.toolsDone,
      ProcessingStatus.error: l.toolsError,
      ProcessingStatus.canceled: l.toolsCanceled,
    };
    return _section(l.toolsJobs, Icons.pending_actions, service.jobs, (jobs) {
      if (jobs.isEmpty) {
        return Text(l.toolsNoEntries);
      }
      return SizedBox(
        height: 360,
        child: ListView.builder(
          itemCount: jobs.length,
          itemBuilder: (_, index) {
            final job = jobs[index];
            final active = job.status == ProcessingStatus.running || job.status == ProcessingStatus.queued;
            final paused = job.status == ProcessingStatus.paused;
            return ListTile(
              title: Text(job.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text([labels[job.status]!, ?job.stage, ?job.error].join(' · ')),
                  if (active || paused) ...[
                    YaabsaLinearProgressIndicator(value: job.progress),
                    Wrap(
                      children: [
                        TextButton(
                          onPressed: () => _execute(
                            () => service.controlJob(job.id, paused ? ProcessingAction.resume : ProcessingAction.pause),
                          ),
                          child: Text(paused ? l.actionResume : l.toolsPause),
                        ),
                        TextButton(
                          onPressed: () => _execute(
                            () => service.controlJob(job.id, ProcessingAction.cancel),
                            prompt: '${l.actionCancel} · ${job.title}',
                          ),
                          child: Text(l.actionCancel),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      );
    });
  }
}

class _OperationData<T> extends StatefulWidget {
  const _OperationData({super.key, required this.load, required this.content});
  final Future<T> Function() load;
  final Widget Function(T) content;
  @override
  State<_OperationData<T>> createState() => _OperationDataState<T>();
}

class _OperationDataState<T> extends State<_OperationData<T>> {
  final _contentStorage = PageStorageBucket();
  late Future<T> _load = widget.load();
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _load,
      builder: (_, snapshot) {
        if (snapshot.hasError) {
          return TextButton(
            onPressed: () => setState(() => _load = widget.load()),
            child: Text(context.l10n.actionRetry),
          );
        }
        if (!snapshot.hasData) {
          return const YaabsaCircularProgressIndicator();
        }
        return PageStorage(
          bucket: _contentStorage,
          child: widget.content(snapshot.requireData),
        );
      },
    );
  }
}
