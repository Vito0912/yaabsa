import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/ui/components/inputs/yaabsa_slider.dart';
import 'package:yaabsa/util/l10n.dart';

String ratingText(double value) => value.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');

class RatingScores extends StatelessWidget {
  const RatingScores({
    super.key,
    required this.axes,
    required this.scores,
    required this.overall,
    required this.onChanged,
    required this.onConfigure,
  });
  final List<RatingAxis> axes;
  final Map<String, double> scores;
  final double? overall;
  final void Function(String? id, double? value) onChanged;
  final VoidCallback onConfigure;

  @override
  Widget build(BuildContext context) {
    final average = averageRating(scores.values);
    final labels = {for (final axis in axes) axis.id: axis.label};
    for (final id in scores.keys) {
      labels.putIfAbsent(id, () => context.l10n.toolsRating);
    }

    Widget row(String title, String? id, double? value) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.labelLarge),
          Row(
            children: [
              Expanded(
                child: YaabsaSlider(
                  min: 0,
                  max: 5,
                  divisions: 10,
                  value: value ?? 0,
                  label: value == null ? context.l10n.toolsOff : ratingText(value),
                  onChanged: (score) => onChanged(id, score),
                  onChangeEnd: (score) => onChanged(id, score),
                ),
              ),
              Text(value == null ? context.l10n.toolsOff : ratingText(value)),
              IconButton(
                onPressed: value == null ? null : () => onChanged(id, null),
                tooltip: context.l10n.actionClear,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (average == null)
          row(context.l10n.toolsOverall, null, overall)
        else
          Text(
            '${context.l10n.toolsAverage}  ${ratingText(average)} / 5',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        TextButton.icon(onPressed: onConfigure, icon: const Icon(Icons.tune), label: Text(context.l10n.toolsAxes)),
        for (final entry in labels.entries) row(entry.value, entry.key, scores[entry.key]),
      ],
    );
  }
}

class RatingAxisEditor extends StatefulWidget {
  const RatingAxisEditor({super.key, required this.axes, required this.service});
  final List<RatingAxis> axes;
  final BackendDimensionRatings service;
  @override
  State<RatingAxisEditor> createState() => _RatingAxisEditorState();
}

class _RatingAxisEditorState extends State<RatingAxisEditor> {
  late final _axes = [...widget.axes];
  bool _busy = false;
  bool _failed = false;

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      await widget.service.setAxes(List.unmodifiable(_axes));
      if (mounted) {
        Navigator.pop(context, _axes);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _failed = true;
          _busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      scrollable: true,
      title: Text(l.toolsAxes),
      content: SizedBox(
        width: 400,
        child: AbsorbPointer(
          absorbing: _busy,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (index, axis) in _axes.indexed)
                Row(
                  key: ValueKey(axis.id),
                  children: [
                    Expanded(
                      child: StyledTextFormField(
                        initialValue: axis.label,
                        label: l.toolsAxis,
                        onChanged: (value) => setState(() => _axes[index] = (id: axis.id, label: value.trim())),
                      ),
                    ),
                    IconButton(
                      tooltip: l.toolsReorder,
                      onPressed: index == 0
                          ? null
                          : () => setState(() {
                              _axes.insert(index - 1, _axes.removeAt(index));
                            }),
                      icon: const Icon(Icons.arrow_upward),
                    ),
                    IconButton(
                      tooltip: l.actionRemove,
                      onPressed: () => setState(() => _axes.removeAt(index)),
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                  ],
                ),
              TextButton.icon(
                onPressed: () => setState(() => _axes.add((id: const Uuid().v4(), label: ''))),
                icon: const Icon(Icons.add),
                label: Text(l.actionAdd),
              ),
              if (_failed) Text(l.toolsFailed),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l.actionCancel)),
        FilledButton(
          onPressed: _busy || _axes.any((axis) => axis.label.isEmpty) ? null : _save,
          child: Text(l.actionSave),
        ),
      ],
    );
  }
}
