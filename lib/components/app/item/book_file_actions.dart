import 'package:yaabsa/components/app/item/item_media_file_section.dart';
import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/features/library/tools/tool_controls.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/util/l10n.dart';

class BookFileActions extends StatefulWidget {
  const BookFileActions({
    required this.itemId,
    required this.service,
    super.key,
    required this.canScan,
    required this.canUpdate,
    required this.hasEbook,
    required this.onChanged,
  });
  final bool canScan, canUpdate, hasEbook;
  final VoidCallback onChanged;

  final String itemId;
  final BackendBookFilesService service;

  @override
  State<BookFileActions> createState() => _BookFileActionsState();
}

class _BookFileActionsState extends State<BookFileActions> {
  List<BookTranscodedFile> _transcodedFiles = const <BookTranscodedFile>[];
  bool _loadingFiles = false;
  bool _busy = false;
  bool _actionSucceeded = false;
  bool _actionFailed = false;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _loadTranscodedFiles();
  }

  Future<void> _loadTranscodedFiles() async {
    if (_loadingFiles) {
      return;
    }

    setState(() {
      _loadingFiles = true;
      _loadFailed = false;
    });

    try {
      final files = await widget.service.listTranscodedFiles(widget.itemId);
      if (!mounted) {
        return;
      }

      setState(() {
        _transcodedFiles = files;
        _loadingFiles = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _loadingFiles = false;
        _loadFailed = true;
      });
    }
  }

  Future<void> _runConfirmedAction({
    required String confirmationMessage,
    required Future<void> Function() action,
  }) async {
    if (_busy) {
      return;
    }

    final confirmed = await confirmTool(context, confirmationMessage);
    if (!confirmed || !mounted) {
      return;
    }

    setState(() {
      _busy = true;
      _actionSucceeded = false;
      _actionFailed = false;
    });

    try {
      await action();
      if (!mounted) {
        return;
      }

      setState(() {
        _busy = false;
        _actionSucceeded = true;
      });
      widget.onChanged();
      await _loadTranscodedFiles();
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _busy = false;
        _actionFailed = true;
      });
    }
  }

  String? _buildFileSubtitle(BookTranscodedFile file) {
    final l10n = context.l10n;
    final parts = <String>[];

    final format = file.format;
    if (format != null && format.isNotEmpty) {
      parts.add(format.toUpperCase());
    }

    final sizeBytes = file.sizeBytes;
    if (sizeBytes != null && sizeBytes >= 0) {
      parts.add(formatBytes(sizeBytes, localizations: l10n));
    }

    final duration = file.durationSeconds;
    if (duration != null) {
      parts.add(formatDurationShort(Duration(seconds: duration.round())));
    }
    if (!file.present) {
      parts.add(l10n.bookFileMissing);
    }
    if (parts.isEmpty) {
      return null;
    }

    return parts.join(' · ');
  }

  Widget _buildActionsSection() {
    final l10n = context.l10n;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (widget.canScan)
          FilledButton.tonalIcon(
            onPressed: _busy
                ? null
                : () => _runConfirmedAction(
                    confirmationMessage: l10n.actionScan,
                    action: () => widget.service.rescanBook(widget.itemId),
                  ),
            icon: const Icon(Icons.refresh),
            label: Text(l10n.actionScan),
          ),
        if (widget.canUpdate)
          FilledButton.tonalIcon(
            onPressed: _busy
                ? null
                : () => _runConfirmedAction(
                    confirmationMessage: l10n.copyBookInternal,
                    action: () => widget.service.relocateBook(widget.itemId),
                  ),
            icon: const Icon(Icons.drive_file_move_outlined),
            label: Text(l10n.copyBookInternal),
          ),
        if (widget.canUpdate && widget.hasEbook)
          FilledButton.tonalIcon(
            onPressed: _busy
                ? null
                : () => _runConfirmedAction(
                    confirmationMessage: l10n.upgradeBookEpub,
                    action: () => widget.service.upgradeEpub(widget.itemId),
                  ),
            icon: const Icon(Icons.upgrade),
            label: Text(l10n.upgradeBookEpub),
          ),
      ],
    );
  }

  Widget _buildFilesSection() {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    Widget body;
    if (_loadingFiles) {
      body = const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: YaabsaLinearProgressIndicator());
    } else if (_loadFailed) {
      body = Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(l10n.toolsFailed, style: TextStyle(color: theme.colorScheme.error)),
      );
    } else if (_transcodedFiles.isEmpty) {
      body = Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(l10n.toolsNoEntries, style: theme.textTheme.bodyMedium),
      );
    } else {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final file in _transcodedFiles)
            ItemMediaFileRow(path: file.filename, filename: file.filename, details: _buildFileSubtitle(file)),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(l10n.bookTranscoded, style: theme.textTheme.titleSmall)),
            IconButton(
              onPressed: _loadingFiles ? null : _loadTranscodedFiles,
              tooltip: l10n.actionRefresh,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_busy) const Padding(padding: EdgeInsets.only(bottom: 12), child: YaabsaLinearProgressIndicator()),
        _buildActionsSection(),
        if (_actionSucceeded)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(l10n.toolsDone, style: TextStyle(color: theme.colorScheme.primary)),
          ),
        if (_actionFailed)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(l10n.toolsFailed, style: TextStyle(color: theme.colorScheme.error)),
          ),
        const SizedBox(height: 16),
        const Divider(height: 1),
        const SizedBox(height: 12),
        _buildFilesSection(),
      ],
    );
  }
}
