import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/provider/item/item_engagement_providers.dart';
import 'package:yaabsa/services/external_work_companion/audiosilo_meta_models.dart';
import 'package:yaabsa/ui/components/buttons/action_icon_button.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/search_field.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> showExternalWorkCompanionSearchDialog(
  BuildContext context,
  WidgetRef ref, {
  required String itemId,
  required String initialQuery,
  String? currentWorkId,
}) async {
  await showDialog<void>(
    context: context,
    builder: (dialogContext) =>
        _ExternalWorkCompanionSearchDialog(itemId: itemId, initialQuery: initialQuery, currentWorkId: currentWorkId),
  );
}

class _ExternalWorkCompanionSearchDialog extends ConsumerStatefulWidget {
  const _ExternalWorkCompanionSearchDialog({required this.itemId, required this.initialQuery, this.currentWorkId});

  final String itemId;
  final String initialQuery;
  final String? currentWorkId;

  @override
  ConsumerState<_ExternalWorkCompanionSearchDialog> createState() => _ExternalWorkCompanionSearchDialogState();
}

class _ExternalWorkCompanionSearchDialogState extends ConsumerState<_ExternalWorkCompanionSearchDialog> {
  late final TextEditingController _queryController;
  List<AudioSiloMetaWorkCandidateDto> _results = const <AudioSiloMetaWorkCandidateDto>[];
  bool _loading = false;
  bool _hasSearched = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _queryController = TextEditingController(text: widget.initialQuery);
    if (widget.initialQuery.trim().isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _runSearch();
        }
      });
    }
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  Future<void> _runSearch() async {
    final query = _queryController.text.trim();
    if (query.isEmpty) {
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _hasSearched = true;
    });

    try {
      final service = ref.read(audioSiloMetaServiceProvider);
      final results = await service.searchWorks(query);
      if (!mounted) {
        return;
      }

      setState(() {
        _results = results;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = error.toString();
        _results = const <AudioSiloMetaWorkCandidateDto>[];
        _loading = false;
      });
    }
  }

  Future<void> _selectCandidate(AudioSiloMetaWorkCandidateDto candidate) async {
    await ref
        .read(externalWorkCompanionControllerProvider.notifier)
        .confirmMatch(itemId: widget.itemId, workId: candidate.id);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _dismissMatch() async {
    await ref.read(externalWorkCompanionControllerProvider.notifier).dismissMatch(itemId: widget.itemId);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _resetMatch() async {
    await ref.read(externalWorkCompanionControllerProvider.notifier).resetMatch(itemId: widget.itemId);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final savedMatch = ref.watch(externalWorkCompanionMatchProvider(widget.itemId)).value;
    final effectiveCurrentId = widget.currentWorkId ?? savedMatch?.workId;

    return AlertDialog(
      title: Text(l10n.workCompanionSearchTitle),
      content: SizedBox(
        width: 520,
        height: 440,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: YaabsaSearchField(
                    controller: _queryController,
                    hintText: l10n.actionSearch,
                    onSubmitted: (_) => _runSearch(),
                  ),
                ),
                const SizedBox(width: 8),
                YaabsaActionIconButton(
                  icon: Icons.search_rounded,
                  tooltip: l10n.actionSearch,
                  variant: YaabsaActionButtonVariant.filledTonal,
                  shape: YaabsaActionButtonShape.rounded,
                  compact: false,
                  buttonSize: 44,
                  enabled: !_loading,
                  onPressed: _loading ? null : _runSearch,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _buildResultsBody(
                l10n: l10n,
                theme: theme,
                colorScheme: colorScheme,
                currentWorkId: effectiveCurrentId,
              ),
            ),
          ],
        ),
      ),
      actions: [
        if (savedMatch != null) TextButton(onPressed: _resetMatch, child: Text(l10n.actionReset)),
        TextButton(onPressed: _dismissMatch, child: Text(l10n.workCompanionNotThisBook)),
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.actionCancel)),
      ],
    );
  }

  Widget _buildResultsBody({
    required AppLocalizations l10n,
    required ThemeData theme,
    required ColorScheme colorScheme,
    required String? currentWorkId,
  }) {
    if (_loading) {
      return const Center(child: YaabsaLoadingIndicator());
    }

    if (_error != null) {
      return Center(
        child: Text(
          l10n.workCompanionSearchError,
          style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.error),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (!_hasSearched || _results.isEmpty) {
      return Center(
        child: Text(
          l10n.workCompanionSearchNoResults,
          style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.separated(
      itemCount: _results.length,
      separatorBuilder: (_, _) => const SizedBox(height: 4),
      itemBuilder: (context, index) {
        final candidate = _results[index];
        final isSelected = candidate.id == currentWorkId;
        final authors = candidate.authors.map((entry) => entry.name).where((name) => name.isNotEmpty).join(', ');
        final series = candidate.series;
        final details = <String>[
          if (authors.isNotEmpty) authors,
          if (series != null) '${series.name} #${series.position}',
          if (candidate.releaseDate != null && candidate.releaseDate!.isNotEmpty) candidate.releaseDate!,
          if (candidate.language != null && candidate.language!.isNotEmpty) candidate.language!.toUpperCase(),
        ].join(' · ');

        return ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          selected: isSelected,
          selectedTileColor: colorScheme.primaryContainer.withValues(alpha: 0.45),
          title: Text(candidate.title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: details.isEmpty ? null : Text(details, maxLines: 2, overflow: TextOverflow.ellipsis),
          trailing: isSelected ? Icon(Icons.check_rounded, color: colorScheme.primary) : null,
          onTap: () => _selectCandidate(candidate),
        );
      },
    );
  }
}
