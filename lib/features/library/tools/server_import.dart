import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/filesystem_directory_picker_dialog.dart';
import 'package:yaabsa/provider/library/folders_provider.dart';
import 'package:yaabsa/features/library/tools/labels.dart';
import 'package:yaabsa/features/library/tools/tool_controls.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class ServerImportButton extends ConsumerWidget {
  const ServerImportButton({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caps = ref.watch(effectiveCapabilitiesProvider);
    final backend = ref.watch(activeBackendProvider);
    final service = backend?.libraries;
    if (!caps.canUpload || !caps.backend.management.supportsServerImports || service is! BackendServerImports) {
      return const SizedBox.shrink();
    }
    final catalog = backend?.catalogEntities;
    return ServerImportAction(
      onPressed: () async {
        final result = await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (_) => _ImportDialog(
            service: service as BackendServerImports,
            facets:
                caps.backend.browse.supportedFacets.contains(LibraryFacet.collections) &&
                    catalog is BackendLibraryFacetsService
                ? catalog as BackendLibraryFacetsService
                : null,
          ),
        );
        if (!context.mounted || result != true || !identical(ref.read(activeBackendProvider), backend)) {
          return;
        }
        ref.invalidate(libraryItemsProvider);
        ref.invalidate(libraryFilterDataProvider);
        ref.invalidate(personalizedLibraryProvider);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.toolsUploaded)));
      },
    );
  }
}

class ServerImportAction extends StatelessWidget {
  const ServerImportAction({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      icon: const Icon(Icons.dns_outlined),
      label: Text(context.l10n.toolsImports),
      onPressed: onPressed,
    );
  }
}

class _ImportDialog extends StatefulWidget {
  const _ImportDialog({required this.service, this.facets});
  final BackendServerImports service;
  final BackendLibraryFacetsService? facets;
  @override
  State<_ImportDialog> createState() => _ImportState();
}

class _ImportState extends State<_ImportDialog> {
  final _paths = TextEditingController();
  late final _collections = widget.facets?.listFacetValues(LibraryFacet.collections);
  String _collection = '';
  late ImportMode _mode = widget.service.importModes.first;
  bool _busy = false;
  bool _failed = false;
  bool _invalid = false;

  @override
  void dispose() {
    _paths.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l = context.l10n;
    final paths = _paths.text.split('\n').map((line) => line.trim()).where((path) => path.isNotEmpty).toSet().toList();
    if (paths.isEmpty || paths.where((path) => path.toLowerCase().endsWith('.epub')).length > 1) {
      setState(() => _invalid = true);
      return;
    }
    if (_mode == ImportMode.move && !await confirmTool(context, l.toolsMoveWarning)) {
      return;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _busy = true;
      _failed = false;
      _invalid = false;
    });
    try {
      final collection = _collection.isEmpty ? null : _collection;
      final conversions = await widget.service.importFiles(paths: paths, mode: _mode, collectionId: collection);
      if (!mounted) {
        return;
      }
      if (conversions.isNotEmpty) {
        final choice = await showDialog<LegacyEbookAction>(
          context: context,
          builder: (dialog) => SimpleDialog(
            title: Text(l.toolsEpub),
            children: [
              for (final path in conversions) ListTile(title: Text(path)),
              for (final option in LegacyEbookAction.values)
                SimpleDialogOption(onPressed: () => Navigator.pop(dialog, option), child: Text(option.label(l))),
              SimpleDialogOption(onPressed: () => Navigator.pop(dialog), child: Text(l.actionCancel)),
            ],
          ),
        );
        if (choice == null || !mounted) {
          return;
        }
        if (choice == LegacyEbookAction.replace && !await confirmTool(context, l.toolsReplace)) {
          return;
        }
        if (!mounted) {
          return;
        }
        final pending = await widget.service.importFiles(
          paths: paths,
          mode: _mode,
          collectionId: collection,
          conversion: choice,
        );
        if (pending.isNotEmpty) {
          throw const BackendValidationException('Unresolved import');
        }
      }
      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _failed = true);
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PopScope(
      canPop: !_busy,
      child: _ImportFormDialog(
        title: l.toolsImports,
        content: SizedBox(
          width: 480,
          child: AbsorbPointer(
            absorbing: _busy,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                StyledTextField(controller: _paths, label: l.toolsPaths, minLines: 3, maxLines: 8),
                _BrowseServerPath(
                  selectFile: true,
                  onSelected: (path) {
                    final current = _paths.text.trimRight();
                    _paths.text = current.isEmpty ? path : '$current\n$path';
                  },
                ),
                toolChoice(
                  l.toolsMode,
                  _mode,
                  widget.service.importModes,
                  (mode) => mode.label(l),
                  (mode) => setState(() => _mode = mode),
                ),
                if (_collections != null)
                  FutureBuilder<List<LibraryFacetValue>>(
                    future: _collections,
                    builder: (_, snapshot) {
                      final choices = {
                        '': l.toolsKeep,
                        for (final value in snapshot.data ?? const <LibraryFacetValue>[])
                          if (!value.missing) value.key: value.name,
                      };
                      return toolChoice(
                        l.fieldCollection,
                        _collection,
                        choices.keys,
                        (key) => choices[key]!,
                        (key) => setState(() => _collection = key),
                      );
                    },
                  ),
                if (_failed) Text(l.toolsFailed),
                if (_invalid) Text(l.toolsInvalid),
                if (_busy) const YaabsaCircularProgressIndicator(),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l.actionCancel)),
          FilledButton(onPressed: _busy ? null : _submit, child: Text(l.toolsImports)),
        ],
      ),
    );
  }
}

class ImportRuleDialog extends StatefulWidget {
  const ImportRuleDialog({super.key, required this.initial});
  final ImportRule? initial;
  @override
  State<ImportRuleDialog> createState() => _ImportRuleState();
}

class _ImportRuleState extends State<ImportRuleDialog> {
  late final _path = TextEditingController(text: widget.initial?.path);
  late bool _ignore = widget.initial?.ignore ?? false;
  late ImportMode? _mode = widget.initial == null ? ImportMode.reference : widget.initial?.mode;

  @override
  void dispose() {
    _path.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return _ImportFormDialog(
      title: l.toolsRules,
      content: SizedBox(
        width: 440,
        child: Column(
          children: [
            StyledTextField(controller: _path, label: l.toolsPath, onChanged: (_) => setState(() {})),
            _BrowseServerPath(initialPath: _path.text, onSelected: (path) => setState(() => _path.text = path)),
            if (widget.initial == null)
              SwitchListTile(
                title: Text(l.toolsIgnore),
                value: _ignore,
                onChanged: (value) => setState(() => _ignore = value),
              ),
            if (!_ignore)
              toolChoice(
                l.toolsMode,
                _mode?.name ?? '',
                ['', for (final mode in ImportMode.values) mode.name],
                (key) => key.isEmpty ? l.toolsKeep : ImportMode.values.byName(key).label(l),
                (value) => setState(() => _mode = value.isEmpty ? null : ImportMode.values.byName(value)),
              ),
            Text(l.toolsConfirmRule),
            if (!_ignore && _mode == ImportMode.move) Text(l.toolsMoveWarning),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.actionCancel)),
        FilledButton(
          onPressed: _path.text.trim().isEmpty
              ? null
              : () {
                  final ImportRule result = (
                    id: widget.initial?.id ?? '',
                    path: _path.text.trim(),
                    ignore: _ignore,
                    mode: _ignore ? null : _mode,
                  );
                  Navigator.pop(context, result);
                },
          child: Text(l.actionSave),
        ),
      ],
    );
  }
}

class _BrowseServerPath extends ConsumerWidget {
  const _BrowseServerPath({required this.onSelected, this.initialPath, this.selectFile = false});

  final ValueChanged<String> onSelected;
  final String? initialPath;
  final bool selectFile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(serverFoldersProvider);
    if (service == null || (selectFile && !service.includesFiles)) {
      return const SizedBox.shrink();
    }

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton.icon(
        icon: const Icon(Icons.folder_open_rounded),
        label: Text(context.l10n.browseServerFolders),
        onPressed: () async {
          final path = await showFilesystemDirectoryPickerDialog(
            context,
            initialPath: initialPath,
            selectFile: selectFile,
          );
          if (context.mounted && path != null && identical(service, ref.read(serverFoldersProvider))) {
            onSelected(path);
          }
        },
      ),
    );
  }
}

class _ImportFormDialog extends StatelessWidget {
  const _ImportFormDialog({required this.title, required this.content, required this.actions});

  final String title;
  final Widget content;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      constraints: const BoxConstraints(maxWidth: 528),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            content,
            const SizedBox(height: 24),
            OverflowBar(
              alignment: MainAxisAlignment.end,
              overflowAlignment: OverflowBarAlignment.end,
              spacing: 8,
              children: actions,
            ),
          ],
        ),
      ),
    );
  }
}
