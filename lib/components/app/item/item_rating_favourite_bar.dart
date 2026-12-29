import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/app/item/rating_axes.dart';
import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/provider/item/item_engagement_providers.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

class ItemRatingFavouriteBar extends ConsumerWidget {
  const ItemRatingFavouriteBar({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final state = ref.watch(itemRatingProvider(itemId));
    final rating = state.value;
    final note = rating?.note?.trim() ?? '';
    final score = rating?.displayScore;

    final scoreText = score == null || rating == null ? null : '${ratingText(score)} / ${rating.maxRating}';

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(l10n.itemRatingTitle),
      subtitle: note.isEmpty ? null : Text(note),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (scoreText != null) ...[
            Text(scoreText, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            const SizedBox(width: 8),
          ],
          Icon(Icons.edit_outlined, size: 18, color: theme.colorScheme.onSurfaceVariant),
        ],
      ),
      onTap: state.isLoading
          ? null
          : () async {
              if (state.hasError) {
                ref.invalidate(itemRatingProvider(itemId));
                return;
              }
              try {
                await _openRatingDialog(context, ref, rating: rating);
              } catch (_) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.toolsFailed)));
                }
              }
            },
    );
  }

  Future<void> _openRatingDialog(BuildContext context, WidgetRef ref, {required ItemRating? rating}) async {
    final owner = ref.read(activeBackendProvider);
    final service = owner?.ratings;
    final enabled = ref.read(effectiveCapabilitiesProvider).backend.playback.supportsRatingDimensions;
    final dimensions = enabled && service is BackendDimensionRatings ? service as BackendDimensionRatings : null;
    final List<RatingAxis> axes;
    try {
      axes = await dimensions?.axes() ?? const <RatingAxis>[];
    } catch (_) {
      if (context.mounted && identical(owner, ref.read(activeBackendProvider))) {
        final l10n = context.l10n;
        final message = l10n.errorLoadingNamedContent(l10n.itemRatingTitle);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      }
      return;
    }

    if (!context.mounted || !identical(owner, ref.read(activeBackendProvider))) {
      return;
    }
    final result = await showDialog<_RatingDialogResult>(
      context: context,
      builder: (dialogContext) => _ItemRatingDialog(initial: rating, axes: axes, service: dimensions),
    );
    if (!context.mounted || result == null || !identical(owner, ref.read(activeBackendProvider))) {
      return;
    }

    final l10n = context.l10n;
    final notifier = ref.read(itemRatingProvider(itemId).notifier);

    try {
      if (result.clear) {
        await notifier.deleteRating();
        if (!context.mounted) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.itemRatingCleared)));
        return;
      }

      if (dimensions != null) {
        await dimensions.saveReview(itemId, overall: result.rating, scores: result.scores, review: result.note);
        if (context.mounted && identical(owner, ref.read(activeBackendProvider))) {
          ref.invalidate(itemRatingProvider(itemId));
        }
      } else {
        await notifier.setRating(rating: result.rating!.toInt(), note: result.note);
      }
      if (!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.itemRatingSaved)));
    } catch (_) {
      if (!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.errorNamedEntityUpdateFailed(l10n.itemRatingTitle))));
    }
  }
}

class _RatingDialogResult {
  const _RatingDialogResult({this.rating, this.note, this.scores = const {}, this.clear = false});

  final double? rating;
  final Map<String, double> scores;
  final String? note;
  final bool clear;
}

class _ItemRatingDialog extends StatefulWidget {
  const _ItemRatingDialog({required this.initial, required this.axes, required this.service});
  final ItemRating? initial;
  final List<RatingAxis> axes;
  final BackendDimensionRatings? service;

  @override
  State<_ItemRatingDialog> createState() => _ItemRatingDialogState();
}

class _ItemRatingDialogState extends State<_ItemRatingDialog> {
  late double? _selectedRating;
  late List<RatingAxis> _axes = widget.axes;
  late final _scores = <String, double>{...?widget.initial?.dimensions};
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _selectedRating = widget.initial?.displayScore;
    if (widget.service == null) {
      _selectedRating = (_selectedRating ?? 5).clamp(1.0, 5.0);
    }
    _noteController = TextEditingController(text: widget.initial?.note ?? '');
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    final service = widget.service;
    final canSave = _selectedRating != null || _scores.isNotEmpty || _noteController.text.trim().isNotEmpty;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.itemRatingTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints.tightFor(width: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (service != null)
              RatingScores(
                axes: _axes,
                scores: _scores,
                overall: _selectedRating,
                onChanged: (id, value) {
                  setState(() {
                    if (id == null) {
                      _selectedRating = value;
                    } else {
                      _selectedRating = null;
                      if (value == null) {
                        _scores.remove(id);
                      } else {
                        _scores[id] = value;
                      }
                    }
                  });
                },
                onConfigure: () async {
                  final axes = await showDialog<List<RatingAxis>>(
                    context: context,
                    builder: (_) => RatingAxisEditor(axes: _axes, service: service),
                  );
                  if (mounted && axes != null) {
                    setState(() => _axes = axes);
                  }
                },
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var star = 1; star <= 5; star++)
                    IconButton(
                      iconSize: 36,
                      onPressed: () {
                        setState(() {
                          _selectedRating = star.toDouble();
                        });
                      },
                      icon: Icon(
                        star <= _selectedRating! ? Icons.star_rounded : Icons.star_border_rounded,
                        color: star <= _selectedRating! ? colorScheme.primary : colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            const SizedBox(height: 12),
            StyledTextField(
              onChanged: (_) => setState(() {}),
              controller: _noteController,
              label: l10n.itemRatingNoteLabel,
              minLines: 2,
              maxLines: 5,
            ),
          ],
        ),
      ),
      actions: [
        if (widget.initial != null)
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(const _RatingDialogResult(rating: 0, clear: true));
            },
            child: Text(l10n.itemRatingClear),
          ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: !canSave
              ? null
              : () {
                  final note = _noteController.text.trim();
                  Navigator.of(context).pop(
                    _RatingDialogResult(
                      rating: _selectedRating,
                      scores: Map.unmodifiable(_scores),
                      note: note.isEmpty ? null : note,
                    ),
                  );
                },
          child: Text(l10n.actionSave),
        ),
      ],
    );
  }
}
