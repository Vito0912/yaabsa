import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/item/match/manual_match/manual_match_search_card.dart';
import 'package:yaabsa/components/app/item/match/manual_match/manual_match_results_pane.dart';
import 'package:yaabsa/util/l10n.dart';

class MetadataMatchTab extends StatefulWidget {
  const MetadataMatchTab({
    required this.itemId,
    required this.service,
    this.initialQuery,
    this.autoSearch = false,
    super.key,
    required this.onMatched,
  });
  final Future<void> Function() onMatched;

  final String itemId;
  final BackendMetadataProvidersService service;
  final String? initialQuery;
  final bool autoSearch;

  @override
  State<MetadataMatchTab> createState() => _MetadataMatchTabState();
}

class _MetadataMatchTabState extends State<MetadataMatchTab> {
  late final TextEditingController _queryController;
  final TextEditingController _authorController = TextEditingController();

  List<MetadataSearchMatch> _matches = const <MetadataSearchMatch>[];
  MetadataSearchMatch? _selectedMatch;
  final Set<String> _selectedFields = <String>{};

  bool _searching = false;
  bool _applying = false;
  bool _hasSearched = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _queryController = TextEditingController(text: widget.initialQuery ?? '');
    if (widget.autoSearch && _queryController.text.trim().isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _search();
        }
      });
    }
  }

  @override
  void dispose() {
    _queryController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    if (_searching || _applying) {
      return;
    }
    final query = _queryController.text.trim();
    final author = _authorController.text.trim();

    setState(() {
      _searching = true;
      _error = null;
    });

    try {
      final matches = await widget.service.searchMetadata(
        itemId: widget.itemId,
        query: query.isEmpty ? null : query,
        author: author.isEmpty ? null : author,
      );
      if (!mounted) {
        return;
      }

      setState(() {
        _matches = matches;
        _selectedMatch = null;
        _selectedFields.clear();
        _hasSearched = true;
        _searching = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = context.l10n.toolsFailed;
        _hasSearched = true;
        _searching = false;
      });
    }
  }

  Future<void> _selectMatch(MetadataSearchMatch match) async {
    final service = widget.service;
    if (service is BackendMetadataDetails) {
      setState(() {
        _searching = true;
        _error = null;
      });
      try {
        match = await (service as BackendMetadataDetails).loadMatch(match);
      } catch (_) {
        if (mounted) {
          setState(() {
            _error = context.l10n.toolsFailed;
            _searching = false;
          });
        }
        return;
      }
      if (!mounted) {
        return;
      }
      _searching = false;
    }

    final fields = _extractAvailableFields(match);
    setState(() {
      _selectedMatch = match;
      _selectedFields
        ..clear()
        ..addAll(fields.keys);
    });
  }

  void _toggleField(String key, bool selected) {
    setState(() {
      if (selected) {
        _selectedFields.add(key);
      } else {
        _selectedFields.remove(key);
      }
    });
  }

  Future<void> _apply() async {
    final match = _selectedMatch;
    if (match == null || _selectedFields.isEmpty) {
      return;
    }

    final fields = _selectedFields.map(BookFieldSelection.values.byName).toSet();
    setState(() {
      _applying = true;
      _error = null;
    });

    try {
      await widget.service.applyMetadata(itemId: widget.itemId, fields: fields, match: match);
      if (!mounted) {
        return;
      }

      await widget.onMatched();
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = context.l10n.toolsFailed;
        _applying = false;
      });
    }
  }

  Map<String, Object?> _extractAvailableFields(MetadataSearchMatch match) {
    final fields = <String, Object?>{};

    if (match.title != null && match.title!.isNotEmpty) {
      fields['title'] = match.title;
    }

    if (match.subtitle != null && match.subtitle!.isNotEmpty) {
      fields['subtitle'] = match.subtitle;
    }

    if (match.description != null && match.description!.isNotEmpty) {
      fields['description'] = match.description;
    }

    if (match.language != null && match.language!.isNotEmpty) {
      fields['language'] = match.language;
    }

    if (match.publicationDate != null && match.publicationDate!.isNotEmpty) {
      fields['publicationDate'] = match.publicationDate;
    }

    if (match.releaseDate?.isNotEmpty == true) {
      fields['releaseDate'] = match.releaseDate;
    }
    if (match.authors.isNotEmpty) {
      fields['authors'] = match.authors;
    }

    if (match.narrators.isNotEmpty) {
      fields['narrators'] = match.narrators;
    }

    if (match.series.isNotEmpty) {
      fields['series'] = [for (final entry in match.series) entry.name];
    }

    return fields;
  }

  String _fieldLabel(BuildContext context, String key) {
    final l10n = context.l10n;
    switch (key) {
      case 'title':
        return l10n.toolsTitle;
      case 'subtitle':
        return l10n.toolsSubtitle;
      case 'description':
        return l10n.toolsDescription;
      case 'language':
        return l10n.toolsLanguage;
      case 'publicationDate':
        return l10n.toolsPublicationDate;
      case 'releaseDate':
        return l10n.fieldReleaseDate;
      case 'authors':
        return l10n.toolsAuthor;
      case 'narrators':
        return l10n.toolsNarrator;
      case 'series':
        return l10n.toolsSeries;
      default:
        return key;
    }
  }

  String _formatFieldValue(Object? value) {
    if (value is List<String>) {
      return value.join(', ');
    }

    if (value is String) {
      return value;
    }

    return '';
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final selected = _selectedMatch;
    final resultsPane = _hasSearched && !_searching && _matches.isEmpty
        ? Center(child: Text(l.toolsNoEntries))
        : ManualMatchResultsPane(
            searching: _searching,
            results: _matches,
            selectedResult: selected,
            onSelectResult: _selectMatch,
          );

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          ManualMatchSearchCard(
            titleController: _queryController,
            authorController: _authorController,
            searching: _searching,
            onSearch: _search,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 820;
                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 5, child: resultsPane),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 6,
                        child: Card(
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: selected == null
                                ? Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.checklist_rounded,
                                          size: 40,
                                          color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          l.hintRunMetadataMatchSearch,
                                          textAlign: TextAlign.center,
                                          style: Theme.of(context).textTheme.bodyMedium
                                              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                                        ),
                                      ],
                                    ),
                                  )
                                : Column(
                                    children: [
                                      Expanded(child: _buildFieldSelection(context, selected)),
                                      const Divider(height: 1),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 10),
                                        child: OverflowBar(
                                          spacing: 8,
                                          overflowSpacing: 8,
                                          alignment: MainAxisAlignment.end,
                                          children: [
                                            TextButton(
                                              onPressed: _applying
                                                  ? null
                                                  : () {
                                                      setState(() {
                                                        _selectedMatch = null;
                                                        _error = null;
                                                      });
                                                    },
                                              child: Text(l.actionCancel),
                                            ),
                                            FilledButton(
                                              onPressed: _applying || _selectedFields.isEmpty ? null : _apply,
                                              child: Text(_applying ? l.statusApplying : l.actionApply),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                    ],
                  );
                }

                if (selected == null) {
                  return resultsPane;
                }

                return Column(
                  children: [
                    Expanded(child: _buildFieldSelection(context, selected)),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: OverflowBar(
                        spacing: 8,
                        overflowSpacing: 8,
                        alignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: _applying
                                ? null
                                : () {
                                    setState(() {
                                      _selectedMatch = null;
                                      _error = null;
                                    });
                                  },
                            child: Text(l.actionCancel),
                          ),
                          FilledButton(
                            onPressed: _applying || _selectedFields.isEmpty ? null : _apply,
                            child: Text(_applying ? l.statusApplying : l.actionApply),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
        ],
      ),
    );
  }

  Widget _buildFieldSelection(BuildContext context, MetadataSearchMatch match) {
    final l = context.l10n;
    final fields = _extractAvailableFields(match);
    final entries = fields.entries.toList(growable: false);
    final allSelected = entries.isNotEmpty && _selectedFields.length == entries.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${_selectedFields.length} / ${entries.length}',
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
              ),
              TextButton(
                onPressed: _applying
                    ? null
                    : () {
                        setState(() {
                          if (allSelected) {
                            _selectedFields.clear();
                          } else {
                            _selectedFields
                              ..clear()
                              ..addAll(fields.keys);
                          }
                        });
                      },
                child: Text(allSelected ? l.actionClear : l.actionSelectAll),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView.builder(
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              final isSelected = _selectedFields.contains(entry.key);
              final displayValue = _formatFieldValue(entry.value);

              return CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: isSelected,
                title: Text(_fieldLabel(context, entry.key)),
                subtitle: Text(displayValue, maxLines: 3, overflow: TextOverflow.ellipsis),
                onChanged: _applying
                    ? null
                    : (checked) {
                        _toggleField(entry.key, checked ?? false);
                      },
              );
            },
          ),
        ),
      ],
    );
  }
}
