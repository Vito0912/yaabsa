import 'package:backend_core/backend_core.dart' show MediaItem, MediaKind, CatalogEntityKind;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library/request/library_filter.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/components/common/multi_book_entry_widget.dart';
import 'package:yaabsa/components/common/desktop_page_shortcuts.dart';
import 'package:yaabsa/components/common/scroll_to_top_button.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/library_search_provider.dart';
import 'package:yaabsa/util/item_view_navigation.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class SearchView extends HookConsumerWidget {
  const SearchView({required this.query, this.limit = 5, super.key});

  final String query;
  final int? limit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    final searchProvider = backendLibrarySearchProvider((query: query, limit: limit, libraryId: null));
    final searchAsync = ref.watch(searchProvider);

    final content = searchAsync.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      data: (searchResult) {
        final seenIds = <String>{};
        final resultItems = searchResult.items.where((item) => seenIds.add(item.id)).toList(growable: false);
        final tags = searchResult.entities.where((entry) => entry.kind == CatalogEntityKind.tag).toList();
        final genres = searchResult.entities.where((entry) => entry.kind == CatalogEntityKind.genre).toList();
        final hasMetadataResults =
            searchResult.series.isNotEmpty ||
            searchResult.authors.isNotEmpty ||
            searchResult.narrators.isNotEmpty ||
            tags.isNotEmpty ||
            genres.isNotEmpty;

        if (resultItems.isEmpty && !hasMetadataResults) {
          return Center(child: Text(context.l10n.searchNoResultsFor(query)));
        }

        return Stack(
          children: [
            Positioned.fill(
              child: CustomScrollView(
                controller: scrollController,
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    sliver: SliverToBoxAdapter(
                      child: Text(
                        context.l10n.searchResultsFor(query),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverList.builder(
                      itemCount: resultItems.length,
                      itemBuilder: (context, index) =>
                          _SearchResultItem(key: ValueKey(resultItems[index].id), item: resultItems[index]),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(16, 0, 16, 20 + MediaQuery.paddingOf(context).bottom),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (searchResult.series.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            _TokenSection(
                              title: context.l10n.navSeries,
                              tokens: searchResult.series
                                  .map(
                                    (series) => _SearchToken(
                                      label: context.l10n.searchResultCount(
                                        series.name,
                                        context.l10n.bookCount(series.itemCount ?? 0),
                                      ),
                                      onTap: () => context.push(
                                        '/series/${Uri.encodeComponent(series.id)}',
                                        extra: MultiBookEntryData.fromSeriesEntity(series),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                          if (searchResult.authors.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            _TokenSection(
                              title: context.l10n.navAuthors,
                              tokens: searchResult.authors
                                  .map(
                                    (author) => _SearchToken(
                                      label: context.l10n.searchResultCount(
                                        author.name,
                                        context.l10n.bookCount(author.itemCount ?? 0),
                                      ),
                                      onTap: () => context.push('/author/${Uri.encodeComponent(author.id)}'),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                          if (searchResult.narrators.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            _TokenSection(
                              title: context.l10n.navNarrators,
                              tokens: searchResult.narrators
                                  .map(
                                    (narrator) => _SearchToken(
                                      label: context.l10n.searchResultCount(
                                        narrator.name,
                                        context.l10n.bookCount(narrator.itemCount ?? 0),
                                      ),
                                      onTap: () => context.push('/narrator/${Uri.encodeComponent(narrator.name)}'),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                          if (tags.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            _TokenSection(
                              title: context.l10n.fieldTags,
                              tokens: tags
                                  .map(
                                    (tag) => _SearchToken(
                                      label: context.l10n.searchResultCount(
                                        tag.name,
                                        context.l10n.itemCount(tag.itemCount ?? 0),
                                      ),
                                      onTap: () {
                                        openLibraryWithFilter(
                                          context,
                                          ref,
                                          filter: LibraryFilter.grouped(LibraryFilterGroup.tags, tag.name).queryValue,
                                        );
                                      },
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                          if (genres.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            _TokenSection(
                              title: context.l10n.fieldGenres,
                              tokens: genres
                                  .map(
                                    (genre) => _SearchToken(
                                      label: context.l10n.searchResultCount(
                                        genre.name,
                                        context.l10n.itemCount(genre.itemCount ?? 0),
                                      ),
                                      onTap: () {
                                        openLibraryWithFilter(
                                          context,
                                          ref,
                                          filter: LibraryFilter.grouped(
                                            LibraryFilterGroup.genres,
                                            genre.name,
                                          ).queryValue,
                                        );
                                      },
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ScrollToTopButton(controller: scrollController),
          ],
        );
      },
      loading: () => const Center(child: YaabsaCircularProgressIndicator()),
      error: (err, stack) => Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(context.l10n.errorUnableToLoadContent, textAlign: TextAlign.center),
        ),
      ),
    );
    return DesktopPageShortcuts(
      onRefresh: () async {
        ref.invalidate(searchProvider);
        await ref.read(searchProvider.future);
      },
      child: content,
    );
  }
}

class _SearchResultItem extends StatelessWidget {
  const _SearchResultItem({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context) {
    final coverSize = (56 * MediaQuery.devicePixelRatioOf(context)).ceil();
    final coverWidget = BackendCoverImage(
      cover: item.cover,
      requestWidth: coverSize,
      requestHeight: coverSize,
      borderRadius: 0,
    );
    final mediaLabel = switch (item.kind) {
      MediaKind.audiobook => context.l10n.mediaTypeAudiobook,
      MediaKind.podcast => context.l10n.mediaTypePodcast,
      MediaKind.ebook => context.l10n.optionEbookOnly,
      _ => context.l10n.statusUnknown,
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/item/${item.id}'),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(width: 56, height: 56, child: coverWidget),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      mediaLabel,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _TokenSection extends StatelessWidget {
  const _TokenSection({required this.title, required this.tokens});

  final String title;
  final List<_SearchToken> tokens;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: tokens
              .map(
                (token) => token.onTap == null
                    ? Chip(label: Text(token.label), visualDensity: VisualDensity.compact)
                    : ActionChip(
                        label: Text(token.label),
                        visualDensity: VisualDensity.compact,
                        onPressed: token.onTap,
                      ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _SearchToken {
  const _SearchToken({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;
}
