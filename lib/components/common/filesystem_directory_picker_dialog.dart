import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/provider/library/folders_provider.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

Future<String?> showFilesystemDirectoryPickerDialog(
  BuildContext context, {
  String? title,
  String? initialPath,
  bool selectFile = false,
}) {
  return showDialog<String>(
    context: context,
    builder: (dialogContext) => _FilesystemDirectoryPickerDialog(
      title: title ?? dialogContext.l10n.browseServerFolders,
      initialPath: initialPath,
      selectFile: selectFile,
    ),
  );
}

class _FilesystemDirectoryPickerDialog extends ConsumerStatefulWidget {
  const _FilesystemDirectoryPickerDialog({required this.title, required this.selectFile, this.initialPath});

  final String title;
  final bool selectFile;
  final String? initialPath;

  @override
  ConsumerState<_FilesystemDirectoryPickerDialog> createState() => _FilesystemDirectoryPickerDialogState();
}

class _FilesystemDirectoryPickerDialogState extends ConsumerState<_FilesystemDirectoryPickerDialog> {
  bool _isLoading = true;
  String? _errorMessage;
  String? _currentPath;
  List<FilesystemEntry> _entries = const <FilesystemEntry>[];

  final List<String?> _history = <String?>[];

  @override
  void initState() {
    super.initState();
    final initial = widget.initialPath?.trim();
    _currentPath = (initial == null || initial.isEmpty) ? null : initial;
    _loadDirectories(path: _currentPath);
  }

  String? _parentPath(String? path) {
    if (path == null || path.trim().isEmpty) {
      return null;
    }

    final normalized = path.trim().replaceAll(RegExp(r'[\\/]+$'), '');
    final separatorIndex = normalized.lastIndexOf(RegExp(r'[\\/]'));
    if (separatorIndex <= 0) {
      return null;
    }

    return normalized.substring(0, separatorIndex);
  }

  Future<void> _loadDirectories({String? path, bool pushCurrentToHistory = false}) async {
    if (pushCurrentToHistory) {
      _history.add(_currentPath);
    }

    final service = ref.read(serverFoldersProvider);
    if (service == null) {
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await service.listServerEntries(path: path ?? '');
      if (!mounted || !identical(service, ref.read(serverFoldersProvider))) {
        return;
      }

      final entries = result.where((entry) => entry.isDirectory || widget.selectFile).toList()
        ..sort((left, right) => left.name.toLowerCase().compareTo(right.name.toLowerCase()));

      setState(() {
        _currentPath = path;
        _entries = entries;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(context.l10n.browseServerFolders, error.toString());
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _openDirectory(String path) async {
    await _loadDirectories(path: path, pushCurrentToHistory: true);
  }

  Future<void> _goUp() async {
    if (_history.isNotEmpty) {
      final previous = _history.removeLast();
      await _loadDirectories(path: previous);
      return;
    }

    final parentPath = _parentPath(_currentPath);
    await _loadDirectories(path: parentPath);
  }

  void _selectPath(String path) {
    Navigator.of(context).pop(path);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(serverFoldersProvider, (previous, next) {
      if (!identical(previous, next)) {
        Navigator.of(context).pop();
      }
    });
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 700,
        height: 460,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: context.l10n.filesystemParentFolder,
                  onPressed: _isLoading ? null : _goUp,
                  icon: const Icon(Icons.arrow_upward_rounded),
                ),
                Expanded(
                  child: Text(
                    _currentPath == null ? context.l10n.filesystemRoot : _currentPath!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                IconButton(
                  tooltip: context.l10n.actionRefresh,
                  onPressed: _isLoading ? null : () => _loadDirectories(path: _currentPath),
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (_errorMessage != null) ...[
              Container(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(_errorMessage!, style: TextStyle(color: colorScheme.error)),
              ),
              const SizedBox(height: 8),
            ],
            Expanded(
              child: _isLoading
                  ? const Center(child: YaabsaCircularProgressIndicator())
                  : _entries.isEmpty
                  ? Container(
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.3)),
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        context.l10n.filesystemNoDirectories,
                        style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    )
                  : ListView.separated(
                      itemCount: _entries.length,
                      separatorBuilder: (_, _) =>
                          Divider(height: 1, color: colorScheme.outlineVariant.withValues(alpha: 0.25)),
                      itemBuilder: (context, index) {
                        final entry = _entries[index];
                        if (!entry.isDirectory) {
                          return ListTile(
                            leading: const Icon(Icons.insert_drive_file_outlined),
                            title: Text(entry.name),
                            onTap: () => _selectPath(entry.path),
                          );
                        }

                        return ListTile(
                          leading: const Icon(Icons.folder_outlined),
                          title: Text(entry.name),
                          subtitle: Text(entry.path, maxLines: 1, overflow: TextOverflow.ellipsis),
                          onTap: widget.selectFile ? () => _openDirectory(entry.path) : () => _selectPath(entry.path),
                          trailing: IconButton(
                            tooltip: context.l10n.actionOpen,
                            onPressed: () => _openDirectory(entry.path),
                            icon: const Icon(Icons.chevron_right_rounded),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.l10n.actionCancel)),
        if (!widget.selectFile)
          FilledButton.icon(
            onPressed: _isLoading || _errorMessage != null || _currentPath == null
                ? null
                : () => Navigator.of(context).pop(_currentPath),
            icon: const Icon(Icons.check_rounded),
            label: Text(context.l10n.filesystemUseCurrentFolder),
          ),
      ],
    );
  }
}
