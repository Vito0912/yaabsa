import 'package:yaabsa/ui/components/cards/surface_card.dart';
import 'package:yaabsa/components/settings/settings_section_title.dart';
import 'package:yaabsa/screens/settings/settings_page_scaffold.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';

import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/features/library/tools/labels.dart';
import 'package:yaabsa/features/library/tools/shelf_icons.dart';
import 'package:yaabsa/features/library/tools/rule_condition.dart';
import 'package:yaabsa/features/library/tools/tool_controls.dart';
import 'package:yaabsa/features/library/library_facet_selection.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

class RuleEditorButton extends ConsumerWidget {
  const RuleEditorButton({super.key, this.shelf, this.activeFilter, this.onSaved});
  final DynamicShelf? shelf;
  final String? activeFilter;
  final VoidCallback? onSaved;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backend = ref.watch(activeBackendProvider);
    final capabilities = ref.watch(effectiveCapabilitiesProvider).backend;
    final service = backend?.dynamicShelves;
    final facets = backend?.catalogEntities;
    final ratings = backend?.ratings;
    if (capabilities.browse.ruleFields.isEmpty ||
        service is! BackendRuleEditor ||
        facets is! BackendLibraryFacetsService) {
      return const SizedBox.shrink();
    }
    final rules = service as BackendRuleEditor;
    final fields = {
      for (final entry in rules.operators.entries)
        if (capabilities.browse.ruleFields.contains(entry.key) && entry.value.isNotEmpty) entry.key: entry.value,
    };
    if (fields.isEmpty) {
      return const SizedBox.shrink();
    }
    Future<void> open() async {
      final result = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (_) => _RuleEditor(
            onSaved: () {
              if (context.mounted && identical(backend, ref.read(activeBackendProvider))) {
                refreshCustomShelves(ref);
              }
            },
            service: rules,
            facets: facets as BackendLibraryFacetsService,
            options: fields,
            ratings: capabilities.playback.supportsRatingDimensions && ratings is BackendDimensionRatings
                ? ratings as BackendDimensionRatings
                : null,
            shelf: shelf,
            initial: shelf?.filter ?? decodeLibraryRules(activeFilter),
          ),
        ),
      );
      if (!context.mounted || result == null || !identical(backend, ref.read(activeBackendProvider))) {
        return;
      }
      if (shelf != null) {
        onSaved?.call();
      } else {
        Navigator.pop(context, result);
      }
    }

    final l = context.l10n;
    if (shelf != null) {
      return IconButton(
        tooltip: shelf!.editableRules ? l.toolsAdvanced : l.toolsUnsupported,
        onPressed: shelf!.editableRules ? open : null,
        icon: const Icon(Icons.tune),
      );
    }
    return ListTile(
      leading: const Icon(Icons.tune),
      title: Text(l.toolsAdvanced),
      trailing: const Icon(Icons.chevron_right),
      selected: decodeLibraryRules(activeFilter) != null,
      onTap: open,
    );
  }
}

class _RuleEditor extends StatefulWidget {
  const _RuleEditor({
    required this.onSaved,
    required this.service,
    required this.facets,
    required this.ratings,
    required this.options,
    this.shelf,
    this.initial,
  });
  final VoidCallback onSaved;
  final BackendRuleEditor service;
  final BackendLibraryFacetsService facets;
  final BackendDimensionRatings? ratings;
  final Map<RuleField, Set<RuleOperator>> options;
  final DynamicShelf? shelf;
  final ShelfRuleNode? initial;
  @override
  State<_RuleEditor> createState() => _RuleEditorState();
}

class _RuleEditorState extends State<_RuleEditor> {
  late final _name = TextEditingController(text: widget.shelf?.name);
  late final _limit = TextEditingController(text: widget.shelf?.limitCount?.toString());
  late String? _icon = widget.shelf?.icon;
  late final _color = TextEditingController(text: widget.shelf?.color);
  late bool _descending = widget.shelf?.descending ?? true;
  late String _sort = widget.shelf?.orderBy ?? widget.service.sortFields.keys.first;
  late ShelfRuleNode _root = widget.initial ?? const ShelfRuleNode.group(combinator: ShelfRuleCombinator.and);
  Timer? _timer;
  int _revision = 0;
  bool _saving = false;
  bool _failed = false;
  bool _invalid = false;
  ({int count, List<MediaItem> items})? _preview;

  @override
  void initState() {
    super.initState();
    if (_root is ShelfRuleCondition) {
      _root = ShelfRuleNode.group(combinator: ShelfRuleCombinator.and, children: [_root]);
    }
    _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final controller in [_name, _limit, _color]) {
      controller.dispose();
    }
    super.dispose();
  }

  bool _valid(ShelfRuleNode node) {
    if (node is ShelfRuleGroup) {
      return node.children.isNotEmpty &&
          node.children.every(_valid) &&
          (node.combinator != ShelfRuleCombinator.not || node.children.length == 1);
    }
    return true;
  }

  void _schedule() {
    _timer?.cancel();
    final revision = ++_revision;
    _preview = null;
    _failed = false;
    if (!_valid(_root)) {
      return;
    }
    _timer = Timer(const Duration(milliseconds: 450), () async {
      try {
        final preview = await widget.service.preview(_root);
        if (mounted && revision == _revision) {
          setState(() => _preview = preview);
        }
      } catch (_) {
        if (mounted && revision == _revision) {
          setState(() => _failed = true);
        }
      }
    });
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    final limit = int.tryParse(_limit.text.trim());
    final color = _color.text.trim();
    if (name.isEmpty ||
        (_limit.text.isNotEmpty && (limit == null || limit < 1)) ||
        (color.isNotEmpty && color != widget.shelf?.color && !RegExp(r'^#[a-fA-F0-9]{6}$').hasMatch(color))) {
      setState(() => _invalid = true);
      return;
    }
    final shelf = widget.shelf ?? DynamicShelf(id: '', name: name);
    setState(() => _saving = true);
    try {
      await widget.service.saveRules(
        shelf.copyWith(
          filter: _root,
          limitCount: limit,
          orderBy: _sort,
          descending: _descending,
          icon: (_icon == null || _icon!.trim().isEmpty) ? null : _icon!.trim(),
          color: color.isEmpty ? null : color,
        ),
      );
      widget.onSaved();
      if (mounted) {
        Navigator.pop(context, encodeLibraryRules(_root));
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _failed = true;
        });
      }
    }
  }

  Future<void> _condition(ValueChanged<ShelfRuleNode> change, [ShelfRuleCondition? node]) async {
    final result = await showDialog<ShelfRuleNode>(
      context: context,
      builder: (_) =>
          RuleConditionDialog(options: widget.options, facets: widget.facets, ratings: widget.ratings, initial: node),
    );
    if (mounted && result != null) {
      change(result);
    }
  }

  Widget _node(ShelfRuleNode node, ValueChanged<ShelfRuleNode> change, {VoidCallback? remove, int depth = 0}) {
    final l = context.l10n;
    final deletion = IconButton(
      tooltip: l.actionRemove,
      icon: const Icon(Icons.remove_circle_outline),
      onPressed: remove,
    );
    if (node is ShelfRuleCondition) {
      final value = node.value;
      final display = value is List ? value.join(', ') : value?.toString();
      return ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(node.field.label(l)),
        subtitle: Text(
          [node.operator.label(l), ?node.qualifier, ?node.format, ?display].join(' · '),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: remove == null ? null : deletion,
        onTap: () => _condition(change, node),
      );
    }
    final group = node as ShelfRuleGroup;
    final canAdd = group.combinator != ShelfRuleCombinator.not || group.children.isEmpty;
    void append(ShelfRuleNode child) {
      change(group.copyWith(children: [...group.children, child]));
    }

    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: YaabsaSurfaceCard(
        padding: EdgeInsets.symmetric(horizontal: depth < 2 ? 12 : 4, vertical: 10),
        color: depth.isEven ? colors.surfaceContainerLow : colors.surfaceContainerHigh,
        borderColor: colors.outlineVariant,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            toolChoice(
              l.toolsGroup,
              group.combinator,
              ShelfRuleCombinator.values.where((op) => op != ShelfRuleCombinator.not || group.children.length <= 1),
              (op) => op.label(l),
              (op) => change(group.copyWith(combinator: op)),
            ),
            for (final (index, child) in group.children.indexed)
              _node(
                child,
                (updated) {
                  final children = [...group.children];
                  children[index] = updated;
                  change(group.copyWith(children: children));
                },
                depth: depth + 1,
                remove: () => change(group.copyWith(children: [...group.children]..removeAt(index))),
              ),
            Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 4,
              children: [
                if (canAdd)
                  FilledButton.tonalIcon(
                    onPressed: () => _condition(append),
                    icon: const Icon(Icons.add),
                    label: Text(l.toolsCondition),
                  ),
                if (canAdd && depth < 7)
                  TextButton.icon(
                    onPressed: () => append(const ShelfRuleNode.group(combinator: ShelfRuleCombinator.and)),
                    icon: const Icon(Icons.account_tree_outlined),
                    label: Text(l.toolsGroup),
                  ),
                if (remove != null) deletion,
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final preview = _preview;
    final sorts = widget.service.sortFields;
    final existing = widget.shelf != null;
    return SettingsPageScaffold(
      title: widget.shelf?.name ?? l.toolsAdvanced,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        AbsorbPointer(
          absorbing: _saving,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              _node(
                _root,
                (value) => setState(() {
                  _root = value;
                  _schedule();
                }),
              ),
              if (_failed)
                TextButton(onPressed: () => setState(_schedule), child: Text('${l.toolsFailed} · ${l.actionRetry}')),
              if (preview != null)
                ExpansionTile(
                  title: Text('${l.toolsMatches} · ${preview.count}'),
                  children: [for (final book in preview.items) ListTile(title: Text(book.title))],
                ),
              if (!existing)
                FilledButton(
                  onPressed: preview == null ? null : () => Navigator.pop(context, encodeLibraryRules(_root)),
                  child: Text(l.actionApply),
                ),
              SettingsSectionTitle(title: existing ? l.dynamicShelvesTitle : l.facetSave),
              YaabsaSurfaceCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!existing) StyledTextField(controller: _name, label: l.dynamicShelvesNameLabel),
                    toolChoice(
                      l.actionSort,
                      _sort,
                      {_sort, ...sorts.keys},
                      (key) => sorts[key]?.label(l) ?? key,
                      (key) => setState(() => _sort = key),
                    ),
                    SwitchListTile(
                      title: Text(l.toolsDescending),
                      value: _descending,
                      onChanged: (value) => setState(() => _descending = value),
                    ),
                    StyledTextField(controller: _limit, label: l.toolsLimit, keyboardType: TextInputType.number),
                    const SizedBox(height: 10),
                    ShelfIconPickerField(
                      value: _icon,
                      label: l.toolsIcon,
                      onChanged: (value) => setState(() => _icon = value),
                    ),
                    const SizedBox(height: 10),
                    StyledTextField(controller: _color, label: l.toolsColor),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              if (_invalid) Text(l.toolsInvalid, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              FilledButton.tonal(
                onPressed: preview == null ? null : _save,
                child: Text(existing ? l.actionSave : l.facetSave),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
