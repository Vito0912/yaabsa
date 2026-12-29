import 'package:yaabsa/ui/components/dialogs/dialog_actions.dart';
import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/features/library/tools/labels.dart';
import 'package:yaabsa/features/library/tools/tool_controls.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class RuleConditionDialog extends StatefulWidget {
  const RuleConditionDialog({
    super.key,
    required this.options,
    required this.facets,
    required this.ratings,
    this.initial,
  });
  final Map<RuleField, Set<RuleOperator>> options;
  final BackendLibraryFacetsService facets;
  final BackendDimensionRatings? ratings;
  final ShelfRuleCondition? initial;

  @override
  State<RuleConditionDialog> createState() => _ConditionState();
}

class _ConditionState extends State<RuleConditionDialog> {
  static const _relations = {
    RuleField.author: LibraryFacet.authors,
    RuleField.narrator: LibraryFacet.narrators,
    RuleField.translator: LibraryFacet.translators,
    RuleField.tags: LibraryFacet.tags,
    RuleField.series: LibraryFacet.series,
    RuleField.collections: LibraryFacet.collections,
    RuleField.status: LibraryFacet.statuses,
    RuleField.format: LibraryFacet.formats,
    RuleField.alignmentGrade: LibraryFacet.alignmentGrades,
  };
  static const _numeric = {
    RuleField.pageCount,
    RuleField.duration,
    RuleField.fileSize,
    RuleField.seriesPosition,
    RuleField.rating,
    RuleField.progress,
    RuleField.confidence,
    RuleField.sentenceCoverage,
    RuleField.audioCoverage,
  };
  static const _dates = {
    RuleField.publicationDate,
    RuleField.releaseDate,
    RuleField.added,
    RuleField.modified,
    RuleField.lastRead,
    RuleField.alignedAt,
  };
  static const _sets = {
    RuleOperator.includes,
    RuleOperator.includesAll,
    RuleOperator.excludes,
    RuleOperator.anyOf,
    RuleOperator.noneOf,
  };
  final _first = TextEditingController();
  final _second = TextEditingController();
  final _search = TextEditingController();
  final _chosen = <String>{};
  late RuleField _field = widget.initial?.field ?? widget.options.keys.first;
  late RuleOperator _op = widget.initial?.operator ?? widget.options[_field]!.first;
  late String _qualifier = widget.initial?.qualifier ?? '';
  List<LibraryFacetValue> _items = const [];
  Map<String, String> _qualifiers = {};
  bool _loading = false;
  bool _failed = false;
  bool _invalid = false;
  int _revision = 0;

  bool get _unary => _op == RuleOperator.empty || _op == RuleOperator.present;

  @override
  void initState() {
    super.initState();
    final value = widget.initial?.value;
    if (value != null) {
      final values = value is List ? value : [value];
      if (_relations.containsKey(_field)) {
        _chosen.addAll(values.map((v) => v.toString()));
      } else if (_op == RuleOperator.between && values.length == 2) {
        _first.text = values.first.toString();
        _second.text = values.last.toString();
      } else {
        _first.text = values.join('\n');
      }
    }
    _load();
  }

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final revision = ++_revision;
    _failed = false;
    _items = const [];
    _qualifiers = {};
    final facet = _relations[_field];
    _loading = true;
    try {
      if (facet != null) {
        final items = await widget.facets.listFacetValues(facet);
        if (mounted && revision == _revision) {
          _items = items.where((item) => !item.missing).toList();
        }
      } else if (_field == RuleField.rating) {
        final axes = await widget.ratings?.axes() ?? const <RatingAxis>[];
        if (mounted && revision == _revision) {
          _qualifiers = {for (final axis in axes) axis.id: axis.label};
        }
      } else if (_field == RuleField.identifiers) {
        final types = await widget.facets.listFacetValues(LibraryFacet.identifiers);
        if (mounted && revision == _revision) {
          _qualifiers = {
            for (final type in types)
              if (!type.missing) type.key: type.name,
          };
        }
      }
    } catch (_) {
      if (mounted && revision == _revision) {
        _failed = true;
      }
    } finally {
      if (mounted && revision == _revision) {
        setState(() => _loading = false);
      }
    }
  }

  Object _parse(String text) {
    if (text.isEmpty) {
      throw const FormatException();
    }
    if (_numeric.contains(_field)) {
      final number = num.parse(text);
      final max = switch (_field) {
        RuleField.rating => 5,
        RuleField.progress => 1,
        RuleField.confidence || RuleField.sentenceCoverage || RuleField.audioCoverage => 100,
        _ => double.infinity,
      };
      if (!number.isFinite || number < 0 || number > max) {
        throw const FormatException();
      }
      return number;
    }
    if (_dates.contains(_field)) {
      final date = DateTime.tryParse(text);
      if (date == null || date.toIso8601String().substring(0, 10) != text) {
        throw const FormatException();
      }
    }
    return text;
  }

  Object? _value() {
    if (_unary) {
      return null;
    }
    if (_relations.containsKey(_field)) {
      if (_chosen.isEmpty) {
        throw const FormatException();
      }
      return _sets.contains(_op) ? _chosen.toList() : _chosen.single;
    }
    final text = _first.text.trim();
    if (_sets.contains(_op)) {
      final values = text.split('\n').map((line) => line.trim()).where((line) => line.isNotEmpty).toList();
      if (values.isEmpty) {
        throw const FormatException();
      }
      return values;
    }
    final first = _parse(text);
    if (_op == RuleOperator.between) {
      final last = _parse(_second.text.trim());
      if (first is num && last is num && first > last ||
          first is String && last is String && first.compareTo(last) > 0) {
        throw const FormatException();
      }
      return [first, last];
    }
    return first;
  }

  void _save() {
    try {
      final condition = ShelfRuleNode.condition(
        field: _field,
        operator: _op,
        value: _value(),
        qualifier: _qualifier.isEmpty ? null : _qualifier,
        format: widget.initial?.field == _field ? widget.initial?.format : null,
      );
      Navigator.pop(context, condition);
    } on FormatException {
      setState(() => _invalid = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final options = {for (final item in _items) item.key: item.name};
    for (final key in _chosen) {
      options.putIfAbsent(key, () => key);
    }
    final query = _search.text.toLowerCase();
    final visible = options.entries.where((entry) => entry.value.toLowerCase().contains(query)).toList();
    final qualifiers = {'': _field == RuleField.rating ? l.toolsOverall : l.toolsAll, ..._qualifiers};
    qualifiers.putIfAbsent(_qualifier, () => _qualifier);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l.toolsCondition, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              toolChoice(l.toolsField, _field, widget.options.keys, (v) => v.label(l), (field) {
                setState(() {
                  _field = field;
                  _op = widget.options[field]!.first;
                  _qualifier = '';
                  _chosen.clear();
                  _first.clear();
                  _second.clear();
                  _search.clear();
                  _invalid = false;
                });
                _load();
              }),
              if (qualifiers.length > 1)
                toolChoice(
                  _field == RuleField.rating ? l.toolsAxis : l.facetIdentifiers,
                  _qualifier,
                  qualifiers.keys,
                  (key) => qualifiers[key]!,
                  (key) => setState(() => _qualifier = key),
                ),
              toolChoice(
                l.toolsComparison,
                _op,
                widget.options[_field]!,
                (op) => op.label(l),
                (op) => setState(() {
                  _op = op;
                  if (!_sets.contains(op) && _chosen.length > 1) {
                    _chosen.clear();
                  }
                }),
              ),
              if (_loading)
                const YaabsaCircularProgressIndicator()
              else if (_failed)
                TextButton(onPressed: _load, child: Text(l.actionRetry))
              else if (!_unary && _relations.containsKey(_field)) ...[
                StyledTextField(controller: _search, label: l.actionSearch, onChanged: (_) => setState(() {})),
                SizedBox(
                  height: 200,
                  width: 420,
                  child: ListView.builder(
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final entry = visible[index];
                      return CheckboxListTile(
                        title: Text(entry.value),
                        value: _chosen.contains(entry.key),
                        onChanged: (checked) => setState(() {
                          if (!_sets.contains(_op)) {
                            _chosen.clear();
                          }
                          if (checked == true) {
                            _chosen.add(entry.key);
                          } else {
                            _chosen.remove(entry.key);
                          }
                        }),
                      );
                    },
                  ),
                ),
              ] else if (!_unary) ...[
                StyledTextField(
                  controller: _first,
                  label: _dates.contains(_field) ? l.toolsDate : l.toolsValue,
                  maxLines: _sets.contains(_op) ? 4 : 1,
                  helperText: _sets.contains(_op) ? l.toolsLines : null,
                ),
                if (_op == RuleOperator.between) StyledTextField(controller: _second, label: l.toolsUpper),
              ],
              if (_invalid) Text(l.toolsInvalid, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              const SizedBox(height: 16),
              YaabsaDialogActions(
                cancelLabel: l.actionCancel,
                actionLabel: l.actionApply,
                actionIcon: Icons.check_rounded,
                onCancel: () => Navigator.pop(context),
                onAction: _loading || _failed ? null : _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
