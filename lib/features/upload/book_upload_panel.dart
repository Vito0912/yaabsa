import 'dart:async';
import 'dart:io';

import 'package:backend_core/backend_core.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:uuid/uuid.dart';
import 'package:yaabsa/features/library/tools/server_import.dart';
import 'package:yaabsa/features/upload/upload_checkpoints.dart';
import 'package:yaabsa/features/upload/widgets/upload_workspace.dart';
import 'package:yaabsa/features/upload/widgets/library_upload_drop_zone.dart';
import 'package:yaabsa/features/upload/library_upload_models.dart';
import 'package:yaabsa/features/upload/widgets/library_upload_queue_actions.dart';
import 'package:yaabsa/ui/components/cards/surface_card.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/byte_format.dart';
import 'package:yaabsa/util/l10n.dart';

class BookUploadPanel extends StatefulWidget {
  const BookUploadPanel({
    super.key,
    required this.service,
    required this.owner,
    required this.libraryName,
    required this.onClose,
    required this.onUploadingChanged,
    required this.onComplete,
  });

  final BackendBookUploadService service;
  final String owner;
  final String libraryName;
  final VoidCallback onClose;
  final ValueChanged<bool> onUploadingChanged;
  final VoidCallback onComplete;

  @override
  State<BookUploadPanel> createState() => _BookUploadPanelState();
}

class _BookUploadPanelState extends State<BookUploadPanel> {
  final _locations = <String, String>{};
  UploadCheckpoints? _active;
  final _files = <BookUploadFile>[];
  Completer<void>? _cancel;
  UploadItemStatus _status = UploadItemStatus.ready;
  int _completed = 0;
  int _total = 0;
  bool _picking = false;

  void _stop() {
    final signal = _cancel;
    if (signal != null && !signal.isCompleted) {
      signal.complete();
    }
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  Future<void> _pick() async {
    setState(() => _picking = true);
    try {
      final picked = await FilePicker.pickFiles();
      if (!mounted || picked.isEmpty) {
        return;
      }

      final locations = <String, String>{};
      final additions = <BookUploadFile>[];
      final names = _files.map((file) => file.name.toLowerCase()).toSet();
      for (final entry in picked) {
        final location = entry.path;
        if (location == null) {
          throw const FormatException();
        }
        final file = File(location);
        final name = path.basename(location);
        final extension = path.extension(name).toLowerCase().replaceFirst('.', '');
        final length = await file.length();
        if (length <= 0 ||
            !widget.service.supportedUploadExtensions.contains(extension) ||
            !names.add(name.toLowerCase()) ||
            names.where((value) => value.endsWith('.epub')).length > 1) {
          throw const FormatException();
        }
        locations[name] = location;
        additions.add((name: name, length: length, openRange: file.openRead));
      }
      if (mounted) {
        setState(() {
          _locations.addAll(locations);
          _files.addAll(additions);
          _status = UploadItemStatus.ready;
        });
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.bookUploadInvalid)));
      }
    } finally {
      if (mounted) {
        setState(() => _picking = false);
      }
    }
  }

  Future<void> _start() async {
    if (_files.isEmpty || _cancel != null) {
      return;
    }
    final signal = Completer<void>();
    setState(() {
      _status = UploadItemStatus.uploading;
      _cancel = signal;
      _completed = 0;
      _total = _files.fold(0, (total, file) => total + file.length);
    });
    widget.onUploadingChanged(true);
    try {
      final service = widget.service;
      final paths = [for (final file in _files) _locations[file.name]!];
      final checkpoints = service.transfer == UploadTransfer.chunked
          ? await UploadCheckpoints.open(widget.owner, paths, signal.future)
          : null;
      if (!mounted || signal.isCompleted) {
        _status = UploadItemStatus.canceled;
        return;
      }
      _active = checkpoints;
      final request = BookUploadRequest(id: checkpoints?.id ?? const Uuid().v4(), files: _files);
      await service.uploadBook(
        request,
        checkpoints: checkpoints,
        cancelled: signal.future,
        onProgress: (completed, total) {
          if (mounted && !signal.isCompleted) {
            setState(() => _completed = completed);
          }
        },
      );
      if (!mounted) {
        await checkpoints?.discard();
        return;
      }
      _status = UploadItemStatus.success;
      _locations.clear();
      _files.clear();
      widget.onComplete();
      await checkpoints?.discard();
      _active = null;
    } catch (_) {
      if (_status == UploadItemStatus.success) {
        return;
      }
      _status = signal.isCompleted ? UploadItemStatus.canceled : UploadItemStatus.failed;
    } finally {
      if (mounted) {
        setState(() => _cancel = null);
        widget.onUploadingChanged(false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final busy = _cancel != null;
    return UploadWorkspace(
      onClose: widget.onClose,
      title: l10n.uploadTargetLibrary(widget.libraryName),
      fileActions: LibraryUploadDropZone(
        supportsDragDrop: false,
        isDropHovering: false,
        enabled: !busy && !_picking,
        onChooseFiles: _pick,
        serverImport: !busy && !_picking && _files.isEmpty ? const ServerImportButton() : null,
      ),
      queue: [
        if (_files.isNotEmpty || _status != UploadItemStatus.ready) ...[
          const SizedBox(height: 16),
          YaabsaSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final file in _files)
                  ListTile(
                    title: Text(file.name),
                    trailing: IconButton(
                      tooltip: l10n.removeNamedItem(file.name),
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: busy || _picking
                          ? null
                          : () => setState(() {
                              _locations.remove(file.name);
                              _files.remove(file);
                              _status = UploadItemStatus.ready;
                            }),
                    ),
                  ),
                if (busy) ...[
                  YaabsaLinearProgressIndicator(value: _completed / _total),
                  Text(formatByteProgress(transferredBytes: _completed, totalBytes: _total)),
                ],
                if (_status != UploadItemStatus.ready)
                  Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(_status.label(l10n))),
                if (_files.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  LibraryUploadQueueActions(
                    isUploading: busy,
                    hasQueuedItems: !_picking && _files.isNotEmpty,
                    onCancel: _stop,
                    onStart: _start,
                    onClear: () => setState(() {
                      final active = _active;
                      if (active != null) {
                        unawaited(active.discard());
                        _active = null;
                      }
                      _locations.clear();
                      _files.clear();
                      _status = UploadItemStatus.ready;
                    }),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
