import 'package:yaabsa/provider/library/personalized_library_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/features/library/tools/rule_editor.dart';
import 'package:yaabsa/features/library/tools/shelf_icons.dart';
import 'package:yaabsa/components/common/book_editor_sheet.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/features/library/library_facet_selection.dart';
import 'package:yaabsa/screens/main/library_view.dart';

import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

class DynamicShelvesSettingsSection extends ConsumerStatefulWidget {
  const DynamicShelvesSettingsSection({super.key, required this.service, required this.library});

  final BackendDynamicShelvesService service;
  final BackendLibraryService library;

  @override
  ConsumerState<DynamicShelvesSettingsSection> createState() => _DynamicShelvesSettingsSectionState();
}

class _DynamicShelvesSettingsSectionState extends ConsumerState<DynamicShelvesSettingsSection> {
  List<DynamicShelf> _shelves = const <DynamicShelf>[];
  bool _loading = true;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    if (!mounted) {
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final shelves = await widget.service.listShelves();
      if (!mounted) {
        return;
      }

      setState(() {
        _shelves = shelves;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  Future<void> _openEditor({DynamicShelf? existing}) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final descriptionController = TextEditingController(text: existing?.description ?? '');

    final submitted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = dialogContext.l10n;
        return AlertDialog(
          title: Text(existing == null ? l10n.dynamicShelvesCreate : l10n.dynamicShelvesEdit),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              StyledTextField(controller: nameController, label: l10n.dynamicShelvesNameLabel, autofocus: true),
              const SizedBox(height: 12),
              StyledTextField(controller: descriptionController, label: l10n.dynamicShelvesDescriptionLabel),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.actionCancel)),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(existing == null ? l10n.actionCreate : l10n.actionSave),
            ),
          ],
        );
      },
    );

    final name = nameController.text.trim();
    final description = descriptionController.text.trim();
    nameController.dispose();
    descriptionController.dispose();

    if (submitted != true || name.isEmpty || !mounted) {
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      if (existing == null) {
        await widget.service.createShelf(
          DynamicShelf(id: '', name: name, description: description.isEmpty ? null : description),
        );
      } else {
        await widget.service.updateShelfDetails(
          existing.id,
          name: name,
          description: description.isEmpty ? null : description,
        );
      }
      if (mounted) {
        refreshCustomShelves(ref);
        await _load();
      }
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _editBooks(DynamicShelf shelf) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final current = await widget.service.getShelf(shelf.id);
      if (current == null || !mounted) {
        if (mounted) {
          refreshCustomShelves(ref);
          await _load();
        }
        return;
      }

      final books = <MediaItem>[];
      for (var start = 0; start < current.itemIds.length; start += 6) {
        final ids = current.itemIds.skip(start).take(6);
        final batch = await Future.wait(ids.map((id) => widget.library.getItemDetails(id)));
        if (!mounted) {
          return;
        }
        books.addAll(batch);
      }

      final ids = await showBookEditorSheet(
        context: context,
        title: context.l10n.actionEditBooks,
        confirmLabel: context.l10n.actionSaveBooks,
        selectionRequired: false,
        initialBooks: books.map((book) => book.toLegacyLibraryItem()).toList(growable: false),
      );
      if (!mounted || ids == null) {
        return;
      }

      await widget.service.replaceShelfBooks(shelf.id, ids);
      if (mounted) {
        refreshCustomShelves(ref);
        await _load();
      }
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _deleteShelf(DynamicShelf shelf) async {
    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await widget.service.deleteShelf(shelf.id);
      if (mounted) {
        refreshCustomShelves(ref);
        await _load();
      }
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.fromLTRB(8, 24, 8, 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(l10n.dynamicShelvesTitle, style: theme.textTheme.titleMedium)),
                FilledButton.tonalIcon(
                  onPressed: _busy ? null : () => unawaited(_openEditor()),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: Text(l10n.dynamicShelvesCreate),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
              ),
            if (_loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: YaabsaCircularProgressIndicator()),
              )
            else if (_shelves.isEmpty)
              Text(
                l10n.dynamicShelvesEmpty,
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              )
            else
              for (final shelf in _shelves)
                Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(shelfIconData(shelf.icon) ?? Icons.bookmarks_outlined),
                      title: Text(shelf.name),
                      subtitle: shelf.description == null ? null : Text(shelf.description!),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: _busy
                          ? null
                          : () =>
                                Navigator.of(context)
                                    .push(MaterialPageRoute<void>(builder: (_) => shelfLibraryPage(shelf))),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Wrap(
                        children: [
                          IconButton(
                            tooltip: l10n.actionEditBooks,
                            icon: const Icon(Icons.playlist_add_rounded),
                            onPressed: _busy ? null : () => unawaited(_editBooks(shelf)),
                          ),
                          RuleEditorButton(shelf: shelf, onSaved: _load),
                          IconButton(
                            tooltip: l10n.dynamicShelvesEdit,
                            icon: const Icon(Icons.edit_outlined),
                            onPressed: _busy ? null : () => unawaited(_openEditor(existing: shelf)),
                          ),
                          IconButton(
                            tooltip: l10n.actionDelete,
                            icon: const Icon(Icons.delete_outline_rounded),
                            onPressed: _busy ? null : () => unawaited(_deleteShelf(shelf)),
                          ),
                        ],
                      ),
                    ),
                    if (shelf != _shelves.last) const Divider(),
                  ],
                ),
          ],
        ),
      ),
    );
  }
}

Widget shelfLibraryPage(DynamicShelf shelf) {
  final filter = encodeLibraryFacets([LibraryFacetValue(facet: LibraryFacet.shelves, key: shelf.id, name: shelf.name)]);
  return Scaffold(
    body: SafeArea(
      child: Builder(
        builder: (context) =>
            LibraryView(initialFilter: filter, toolbarTitle: shelf.name, onToolbarBack: () => Navigator.pop(context)),
      ),
    ),
  );
}
