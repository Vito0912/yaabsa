import 'package:backend_core/backend_core.dart' show ListeningGoalStatus;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/features/statistics/widgets/statistics_components.dart';
import 'package:yaabsa/provider/common/stats_provider.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

class ListeningGoalCard extends ConsumerWidget {
  const ListeningGoalCard({super.key});

  Future<void> _openGoalDialog(BuildContext context, WidgetRef ref, ListeningGoalStatus? current) async {
    final result = await _ListeningGoalDialog.show(context, currentTarget: current?.targetBooksPerYear);
    if (result == null || !context.mounted) {
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    try {
      if (result.cleared) {
        await ref.read(listeningGoalProvider.notifier).clearGoal();
      } else if (result.targetBooksPerYear != null) {
        await ref.read(listeningGoalProvider.notifier).setGoal(result.targetBooksPerYear!);
      }
    } catch (_) {
      if (!context.mounted) {
        return;
      }
      messenger.showSnackBar(SnackBar(content: Text(context.l10n.errorRetryCheckConnection)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goalAsync = ref.watch(listeningGoalProvider);
    final currentGoal = goalAsync.asData?.value;
    final hasTarget = (currentGoal?.targetBooksPerYear ?? 0) > 0;

    return StatsSection(
      title: context.l10n.statsListeningGoalTitle,
      icon: Icons.flag_rounded,
      trailing: goalAsync.hasValue
          ? IconButton(
              tooltip: hasTarget ? context.l10n.statsListeningGoalEdit : context.l10n.statsListeningGoalSet,
              onPressed: () => _openGoalDialog(context, ref, currentGoal),
              icon: Icon(hasTarget ? Icons.edit_outlined : Icons.add_rounded),
            )
          : null,
      child: goalAsync.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: true,
        data: (goal) {
          final year = goal?.year ?? DateTime.now().year;
          final target = goal?.targetBooksPerYear;
          if (target == null || target <= 0) {
            return _EmptyGoalContent(year: year, onSetGoal: () => _openGoalDialog(context, ref, goal));
          }

          return _GoalProgressContent(year: year, finished: goal?.finishedCount ?? 0, target: target);
        },
        loading: () => const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Center(child: YaabsaCircularProgressIndicator()),
        ),
        error: (_, _) => Row(
          children: <Widget>[
            Expanded(
              child: Text(
                context.l10n.errorRetryCheckConnection,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: () => ref.invalidate(listeningGoalProvider),
              icon: const Icon(Icons.refresh_rounded),
              label: Text(context.l10n.actionRetry),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyGoalContent extends StatelessWidget {
  const _EmptyGoalContent({required this.year, required this.onSetGoal});

  final int year;
  final VoidCallback onSetGoal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: <Widget>[
        Text(
          context.l10n.statsListeningGoalEmpty(year.toString()),
          style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        FilledButton.tonalIcon(
          onPressed: onSetGoal,
          icon: const Icon(Icons.add_rounded),
          label: Text(context.l10n.statsListeningGoalSet),
        ),
      ],
    );
  }
}

class _GoalProgressContent extends StatelessWidget {
  const _GoalProgressContent({required this.year, required this.finished, required this.target});

  final int year;
  final int finished;
  final int target;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final ratio = target > 0 ? (finished / target).clamp(0.0, 1.0) : 0.0;
    final percent = target > 0 ? ((finished / target) * 100).round().clamp(0, 999) : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                context.l10n.statsListeningGoalProgress(finished, target, year.toString()),
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: finished >= target ? colors.primaryContainer : colors.secondaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '$percent%',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: finished >= target ? colors.onPrimaryContainer : colors.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: YaabsaLinearProgressIndicator(
            value: ratio,
            minHeight: 12,
            backgroundColor: colors.surfaceContainerHighest,
          ),
        ),
      ],
    );
  }
}

class _GoalDialogResult {
  const _GoalDialogResult({this.targetBooksPerYear, this.cleared = false});

  final int? targetBooksPerYear;
  final bool cleared;
}

class _ListeningGoalDialog extends StatefulWidget {
  const _ListeningGoalDialog({this.currentTarget});

  final int? currentTarget;

  static Future<_GoalDialogResult?> show(BuildContext context, {int? currentTarget}) {
    return showDialog<_GoalDialogResult>(
      context: context,
      builder: (dialogContext) => _ListeningGoalDialog(currentTarget: currentTarget),
    );
  }

  @override
  State<_ListeningGoalDialog> createState() => _ListeningGoalDialogState();
}

class _ListeningGoalDialogState extends State<_ListeningGoalDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final initial = widget.currentTarget;
    _controller = TextEditingController(text: initial != null && initial > 0 ? initial.toString() : '');
    _controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onChanged() {
    setState(() {});
  }

  int? _parsedTarget() {
    final value = int.tryParse(_controller.text.trim());
    if (value == null || value <= 0) {
      return null;
    }
    return value;
  }

  void _submit() {
    final target = _parsedTarget();
    if (target == null) {
      return;
    }
    Navigator.of(context).pop(_GoalDialogResult(targetBooksPerYear: target));
  }

  @override
  Widget build(BuildContext context) {
    final hasExisting = widget.currentTarget != null && widget.currentTarget! > 0;
    final parsedTarget = _parsedTarget();

    return AlertDialog(
      icon: const Icon(Icons.flag_rounded),
      title: Text(hasExisting ? context.l10n.statsListeningGoalEdit : context.l10n.statsListeningGoalSet),
      content: SizedBox(
        width: 360,
        child: StyledTextField(
          controller: _controller,
          autofocus: true,
          label: context.l10n.statsListeningGoalFieldLabel,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
          onSubmitted: (_) => _submit(),
        ),
      ),
      actions: <Widget>[
        if (hasExisting)
          TextButton(
            onPressed: () => Navigator.of(context).pop(const _GoalDialogResult(cleared: true)),
            style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
            child: Text(context.l10n.statsListeningGoalClear),
          ),
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.l10n.actionCancel)),
        FilledButton(onPressed: parsedTarget != null ? _submit : null, child: Text(context.l10n.actionSave)),
      ],
    );
  }
}
