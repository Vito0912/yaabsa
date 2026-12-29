import 'package:yaabsa/features/library/tools/rule_editor.dart';
import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/list_management_dialogs.dart';
import 'package:yaabsa/features/library/library_facet_selection.dart';
import 'package:yaabsa/features/library/widgets/library_control_sheet.dart';
import 'package:yaabsa/ui/components/feedback/feedback_panel.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/search_field.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryFacetSheet extends StatefulWidget {
  const LibraryFacetSheet({
    super.key,
    required this.service,
    required this.facets,
    required this.activeFilter,
    required this.canSave,
    this.advanced = false,
    this.onShelfSaved,
  });

  final BackendLibraryFacetsService service;
  final Set<LibraryFacet> facets;
  final String? activeFilter;
  final bool canSave;
  final bool advanced;
  final VoidCallback? onShelfSaved;

  @override
  State<LibraryFacetSheet> createState() => _LibraryFacetSheetState();
}

class _LibraryFacetSheetState extends State<LibraryFacetSheet> {
  final _search = TextEditingController();
  final _loads = <LibraryFacet, Future<List<LibraryFacetValue>>>{};
  final _selected = <(LibraryFacet, String), LibraryFacetValue>{};
  LibraryFacet? _current;
  bool _saving = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    for (final value in decodeLibraryFacets(widget.activeFilter)) {
      _selected[(value.facet, value.key)] = value;
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open(LibraryFacet? facet) {
    _search.clear();
    setState(() {
      _current = facet;
      if (facet != null) {
        _loads.putIfAbsent(facet, () => widget.service.listFacetValues(facet));
      }
    });
  }

  void _toggle(LibraryFacetValue value) {
    final key = (value.facet, value.key);
    setState(() {
      if (_selected.remove(key) != null) {
        return;
      }
      if (value.facet == LibraryFacet.shelves) {
        _selected.removeWhere((key, _) => key.$1 == LibraryFacet.shelves);
      }
      _selected[key] = value;
    });
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final form = await showListManagementFormDialog(
      context: context,
      title: l10n.facetSave,
      confirmLabel: l10n.actionCreate,
    );
    if (!mounted || form == null) {
      return;
    }

    setState(() {
      _saving = true;
      _failed = false;
    });
    try {
      await widget.service.saveFilteredShelf(
        form.name,
        List.unmodifiable(_selected.values),
        description: form.description,
      );
      if (mounted) {
        widget.onShelfSaved?.call();
        _loads.remove(LibraryFacet.shelves);
        _open(LibraryFacet.shelves);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _failed = true);
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final facet = _current;
    final canSave =
        widget.canSave && _selected.isNotEmpty && !_selected.keys.any((key) => key.$1 == LibraryFacet.shelves);
    return LibraryControlSheet(
      title: facet == null ? l10n.actionFilter : _title(l10n, facet),
      child: AbsorbPointer(
        absorbing: _saving,
        child: Column(
          children: [
            if (facet != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => _open(null),
                      icon: const Icon(Icons.arrow_back),
                      tooltip: l10n.actionBack,
                    ),
                    Expanded(
                      child: YaabsaSearchField(
                        controller: _search,
                        label: l10n.actionSearch,
                        onChanged: (_) => setState(() {}),
                        onClear: () => setState(_search.clear),
                      ),
                    ),
                  ],
                ),
              ),
            if (_selected.isNotEmpty)
              SizedBox(
                height: 60,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    for (final value in _selected.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: InputChip(
                          label: Text('${_title(l10n, value.facet)} · ${_label(l10n, value)}'),
                          onDeleted: () => _toggle(value),
                        ),
                      ),
                  ],
                ),
              ),
            Expanded(child: facet == null ? _categories(l10n) : _values(l10n, facet)),
            if (_failed) Text(l10n.facetSaveFailure, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            if (_saving) const YaabsaCircularProgressIndicator(),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  TextButton(onPressed: () => Navigator.pop(context, ''), child: Text(l10n.actionClear)),
                  if (canSave) OutlinedButton(onPressed: _save, child: Text(l10n.facetSave)),
                  FilledButton(
                    onPressed: () => Navigator.pop(
                      context,
                      _selected.isEmpty && decodeLibraryRules(widget.activeFilter) != null
                          ? widget.activeFilter
                          : encodeLibraryFacets(_selected.values),
                    ),
                    child: Text(l10n.actionApply),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categories(AppLocalizations l10n) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      children: [
        if (widget.advanced) RuleEditorButton(activeFilter: widget.activeFilter),
        for (final facet in widget.facets)
          ListTile(
            title: Text(_title(l10n, facet)),
            trailing: const Icon(Icons.chevron_right),
            selected: _selected.keys.any((key) => key.$1 == facet),
            onTap: () => _open(facet),
          ),
      ],
    );
  }

  Widget _values(AppLocalizations l10n, LibraryFacet facet) {
    return FutureBuilder<List<LibraryFacetValue>>(
      key: ValueKey(facet),
      future: _loads[facet],
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: YaabsaCircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return YaabsaFeedbackPanel(
            icon: Icons.error_outline,
            title: l10n.facetFailure,
            action: TextButton(
              onPressed: () {
                _loads.remove(facet);
                _open(facet);
              },
              child: Text(l10n.actionRetry),
            ),
          );
        }

        final query = _search.text.trim().toLowerCase();
        final options = snapshot.requireData
            .where((value) => _label(l10n, value).toLowerCase().contains(query))
            .toList();
        if (options.isEmpty) {
          return Center(child: Text(query.isEmpty ? l10n.statusNoFilterOptionsAvailable : l10n.searchNoResults));
        }

        return ListView.builder(
          itemCount: options.length,
          itemBuilder: (context, index) {
            final value = options[index];
            return CheckboxListTile(
              value: _selected.containsKey((facet, value.key)),
              title: Text(_label(l10n, value)),
              secondary: Text(value.bookCount.toString()),
              onChanged: (_) => _toggle(value),
            );
          },
        );
      },
    );
  }

  String _title(AppLocalizations l10n, LibraryFacet facet) {
    return switch (facet) {
      LibraryFacet.shelves => l10n.facetShelves,
      LibraryFacet.authors => l10n.fieldAuthors,
      LibraryFacet.narrators => l10n.fieldNarrators,
      LibraryFacet.translators => l10n.facetTranslators,
      LibraryFacet.series => l10n.fieldSeries,
      LibraryFacet.tags => l10n.fieldTags,
      LibraryFacet.collections => l10n.navCollections,
      LibraryFacet.statuses => l10n.fieldStatus,
      LibraryFacet.publicationYears => l10n.facetYears,
      LibraryFacet.ratings => l10n.facetRatings,
      LibraryFacet.formats => l10n.facetFormats,
      LibraryFacet.identifiers => l10n.facetIdentifiers,
      LibraryFacet.alignmentGrades => l10n.facetGrades,
    };
  }

  String _label(AppLocalizations l10n, LibraryFacetValue value) {
    if (value.missing) {
      return l10n.facetMissing;
    }
    if (value.facet != LibraryFacet.formats) {
      return value.name;
    }
    return switch (value.key) {
      'ebook' => l10n.facetEbook,
      'audiobook' => l10n.facetAudio,
      'readaloud' => l10n.facetSynced,
      'ebook-only' => l10n.facetOnlyEbook,
      'audiobook-only' => l10n.facetOnlyAudio,
      'readaloud-only' => l10n.facetOnlySynced,
      'missing-readaloud' => l10n.facetNoSynced,
      'missing-files' => l10n.facetMissingFiles,
      'no-media' => l10n.facetNoMedia,
      _ => value.name,
    };
  }
}
