import 'package:material_ui/material_ui.dart';
import 'package:backend_core/backend_core.dart' show MetadataSearchMatch;
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/ui/components/media/yaabsa_cover_image.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class ManualMatchResultsPane extends StatelessWidget {
  const ManualMatchResultsPane({
    super.key,
    required this.searching,
    required this.results,
    required this.selectedResult,
    required this.onSelectResult,
  });

  final bool searching;
  final List<MetadataSearchMatch> results;
  final MetadataSearchMatch? selectedResult;
  final ValueChanged<MetadataSearchMatch> onSelectResult;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.manage_search_rounded),
            title: Text(context.l10n.headingMatchCandidates),
            subtitle: Text(
              results.isEmpty ? context.l10n.statusNoMatchResultsYet : context.l10n.matchResultCount(results.length),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: searching
                ? const Center(child: YaabsaCircularProgressIndicator())
                : results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.manage_search_rounded,
                            size: 44,
                            color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            context.l10n.hintRunMetadataMatchSearch,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final result = results[index];
                      final selected = identical(selectedResult, result);
                      return _ManualMatchResultTile(
                        result: result,
                        selected: selected,
                        onTap: () => onSelectResult(result),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ManualMatchResultTile extends StatelessWidget {
  const _ManualMatchResultTile({required this.result, required this.selected, required this.onTap});

  final MetadataSearchMatch result;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final identifierLabel = result.asin != null
        ? context.l10n.matchSearchFieldSummary(context.l10n.fieldAsin, result.asin!)
        : result.isbn != null
        ? context.l10n.matchSearchFieldSummary(context.l10n.fieldIsbn, result.isbn!)
        : null;

    final providerBadgeColor = selected
        ? Theme.of(context).colorScheme.primaryContainer
        : Theme.of(context).colorScheme.surfaceContainerHighest;

    return ListTile(
      selected: selected,
      selectedTileColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
      onTap: onTap,
      leading: YaabsaCoverImage(
        image: result.coverUrl == null ? null : NetworkImage(result.coverUrl!),
        width: 46,
        height: 64,
        borderRadius: BorderRadius.circular(6),
        placeholder: Container(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: const Icon(Icons.menu_book_rounded, size: 20),
        ),
      ),
      title: Text(result.title ?? context.l10n.unknownMediaItem, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (result.authors.isNotEmpty) Text(result.authors.join(', '), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(999), color: providerBadgeColor),
                child: Text(result.providerLabel ?? result.provider, style: Theme.of(context).textTheme.labelSmall),
              ),
              if (result.publishedYear != null)
                Text(
                  result.publishedYear!,
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
              if (result.runtime != null)
                Text(
                  formatDurationLong(result.runtime!),
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
              if (identifierLabel != null)
                Text(
                  identifierLabel,
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
            ],
          ),
        ],
      ),
      trailing: selected ? const Icon(Icons.check_circle_rounded) : const Icon(Icons.chevron_right_rounded),
      isThreeLine: result.authors.isNotEmpty,
    );
  }
}
