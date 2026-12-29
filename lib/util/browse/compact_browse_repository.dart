import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';
import 'package:yaabsa/util/browse/compact_browse_models.dart';
import 'package:yaabsa/util/l10n.dart';

const compactBrowsePageSize = 20;

class CompactBrowseRepository {
  const CompactBrowseRepository(this.backend, this.capabilities, {this.cancelled});

  final Future<void>? cancelled;
  final MediaBackend backend;
  final EffectiveCapabilities capabilities;

  bool get _podcasts => capabilities.canUsePodcasts && backend.podcastDirectory != null;
  bool get _latest => _podcasts && capabilities.canShowLatestEpisodes && backend.podcasts != null;
  bool get _authors => capabilities.canShowAuthors && backend.catalogEntities != null;
  bool get _series => capabilities.canShowSeries && backend.catalogEntities != null;

  Future<CompactBrowsePage> load(CompactBrowseQuery query) async {
    if (query.page < 0) {
      throw ArgumentError.value(query.page, 'page');
    }
    if (query.section == CompactBrowseSection.libraries) {
      return _libraries(query);
    }
    if (query.section == CompactBrowseSection.continueListening) {
      final service = backend.shelves;
      if (service != null) {
        final results = await service.continueListening(limit: compactBrowsePageSize, cancelled: cancelled);
        return CompactBrowsePage(
          entries: [
            for (final result in results)
              if (_playable(result.item)) _entry(result.item, episodeId: result.episodeId),
          ],
        );
      }
      return CompactBrowsePage(entries: const []);
    }

    if (query.libraryId == null || query.libraryId!.isEmpty) {
      return CompactBrowsePage(entries: const []);
    }

    switch (query.section) {
      case CompactBrowseSection.library:
        return _categories(query);
      case CompactBrowseSection.latestEpisodes when _latest:
        return _latestEpisodes(query);
      case CompactBrowseSection.episodes when _podcasts && query.itemId != null:
        return _episodes(query);
      case CompactBrowseSection.items when query.podcast && _podcasts:
        return _shows(query);
      case CompactBrowseSection.items || CompactBrowseSection.recent when !query.podcast || _podcasts:
        return _items(query);
      case CompactBrowseSection.authors when _authors:
      case CompactBrowseSection.series when _series:
        return _entities(query);
      default:
        return CompactBrowsePage(entries: const []);
    }
  }

  Future<CompactBrowsePage> _libraries(CompactBrowseQuery query) async {
    final libraries = await backend.libraries.listLibraries();
    final audio = libraries.where((library) {
      if (library.primaryKind == MediaKind.podcast) {
        return _podcasts;
      }
      return capabilities.canUseAudiobooks && library.supportsKind(MediaKind.audiobook);
    }).toList()..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
    final page = PagedResult<MediaLibrary>.fromSlice(audio, page: query.page, limit: compactBrowsePageSize);
    return CompactBrowsePage(
      entries: [
        for (final library in page.items)
          CompactBrowseEntry(
            title: library.name,
            libraryIcon: library.iconHint,
            destination: compactBrowseQuery(
              CompactBrowseSection.library,
              libraryId: library.id,
              podcast: library.primaryKind == MediaKind.podcast,
            ),
          ),
      ],
      hasMore: page.hasMore,
    );
  }

  CompactBrowsePage _categories(CompactBrowseQuery query) {
    final l10n = currentAppLocalizations();
    CompactBrowseEntry category(String title, CompactBrowseSection section) {
      return CompactBrowseEntry(
        title: title,
        destination: compactBrowseQuery(section, libraryId: query.libraryId, podcast: query.podcast),
      );
    }

    final sorts = capabilities.backend.browse.supportedItemSorts;
    return CompactBrowsePage(
      entries: [
        if (sorts.contains(LibrarySortField.addedAt) || (!query.podcast && sorts.contains(LibrarySortField.recent)))
          category(l10n.shelfRecentlyAdded, CompactBrowseSection.recent),
        category(query.podcast ? l10n.mediaTypePodcasts : l10n.filterAllAudiobooks, CompactBrowseSection.items),
        if (query.podcast && _latest) category(l10n.shelfLatestEpisodes, CompactBrowseSection.latestEpisodes),
        if (!query.podcast && _authors) category(l10n.navAuthors, CompactBrowseSection.authors),
        if (!query.podcast && _series) category(l10n.navSeries, CompactBrowseSection.series),
      ],
    );
  }

  bool _playable(MediaItem item) {
    if (item.id.isEmpty) {
      return false;
    }
    if (item.kind == MediaKind.podcast) {
      return _podcasts;
    }
    return capabilities.canUseAudiobooks && item.hasAudio;
  }

  CompactBrowseEntry _entry(MediaItem item, {String? episodeId}) {
    final show = item.kind == MediaKind.podcast && episodeId == null;
    return CompactBrowseEntry(
      title: item.title,
      subtitle: item.creatorDisplay ?? item.subtitle,
      itemId: show ? null : item.id,
      episodeId: episodeId,
      destination: show
          ? compactBrowseQuery(CompactBrowseSection.episodes, libraryId: item.libraryId, itemId: item.id)
          : null,
      coverUri: item.cover?.resolvedUri(width: 144, height: 144),
    );
  }

  Future<CompactBrowsePage> _items(CompactBrowseQuery query) async {
    final recent = query.section == CompactBrowseSection.recent;
    final sorts = capabilities.backend.browse.supportedItemSorts;
    var sort = LibrarySortField.title;
    if (recent) {
      sort = sorts.contains(LibrarySortField.addedAt) ? LibrarySortField.addedAt : LibrarySortField.recent;
    } else if (query.filter is SeriesLibraryFilter && sorts.contains(LibrarySortField.sequence)) {
      sort = LibrarySortField.sequence;
    }
    final page = await backend.libraries.listItems(
      LibraryItemsQuery(
        libraryId: query.libraryId!,
        page: query.page,
        cursor: query.cursor,
        filter: query.filter,
        limit: compactBrowsePageSize,
        sort: sort,
        descending: recent,
      ),
    );
    return CompactBrowsePage(
      entries: page.items.where(_playable).map(_entry),
      hasMore: page.hasMore,
      nextCursor: page.nextCursor,
    );
  }

  Future<CompactBrowsePage> _entities(CompactBrowseQuery query) async {
    final service = backend.catalogEntities!;
    final authors = query.section == CompactBrowseSection.authors;
    final id = query.libraryId!;
    final page = authors
        ? await service.listAuthors(
            id,
            page: query.page,
            limit: compactBrowsePageSize,
            sort: AuthorSortField.nameFirstLast,
          )
        : await service.listSeries(id, page: query.page, limit: compactBrowsePageSize, sort: SeriesSortField.name);
    final entries = <CompactBrowseEntry>[];
    for (final entity in page.items) {
      if (entity.id.isEmpty) {
        continue;
      }
      final filter = authors ? LibraryFilter.byCreator(entity.id) : LibraryFilter.bySeries(entity.id);
      entries.add(
        CompactBrowseEntry(
          title: entity.name,
          subtitle: entity.itemCount?.toString(),
          destination: compactBrowseQuery(CompactBrowseSection.items, libraryId: id, filter: filter),
        ),
      );
    }
    return CompactBrowsePage(entries: entries, hasMore: page.hasMore);
  }

  Future<CompactBrowsePage> _shows(CompactBrowseQuery query) async {
    final libraryId = query.libraryId!;
    final result = await backend.podcastDirectory!.listShows(
      libraryId,
      page: query.page,
      limit: compactBrowsePageSize,
      cursor: query.cursor,
    );
    return CompactBrowsePage(
      entries: [
        for (final show in result.items)
          if (show.id.isNotEmpty)
            CompactBrowseEntry(
              title: show.title,
              subtitle: show.author,
              coverUri: show.cover?.resolvedUri(width: 144, height: 144),
              destination: compactBrowseQuery(CompactBrowseSection.episodes, libraryId: libraryId, itemId: show.id),
            ),
      ],
      nextCursor: result.nextCursor,
      hasMore: result.hasMore,
    );
  }

  Future<CompactBrowsePage> _episodes(CompactBrowseQuery query) async {
    final page = await backend.podcastDirectory!.listShowEpisodes(
      query.libraryId!,
      query.itemId!,
      cancelled: cancelled,
      page: query.page,
      limit: compactBrowsePageSize,
      cursor: query.cursor,
    );
    return CompactBrowsePage(entries: _entries(page.items), hasMore: page.hasMore, nextCursor: page.nextCursor);
  }

  Future<CompactBrowsePage> _latestEpisodes(CompactBrowseQuery query) async {
    final episodes = await backend.podcasts!.fetchLatestEpisodes(
      query.libraryId!,
      cancelled: cancelled,
      page: query.page,
      limit: compactBrowsePageSize,
    );
    return CompactBrowsePage(entries: _entries(episodes), hasMore: episodes.length == compactBrowsePageSize);
  }

  Iterable<CompactBrowseEntry> _entries(List<PodcastEpisodeItem> episodes) sync* {
    for (final episode in episodes) {
      if (episode.id.isEmpty || episode.itemId.isEmpty) {
        continue;
      }
      final target = backend.podcastDirectory!.playbackTarget(episode);
      yield CompactBrowseEntry(
        title: episode.title.isEmpty ? currentAppLocalizations().untitledEpisode : episode.title,
        subtitle: episode.subtitle,
        itemId: target.itemId,
        episodeId: target.episodeId,
        coverUri: backend
            .resolveItemCover(episode.itemId, width: 144, height: 144)
            ?.resolvedUri(width: 144, height: 144),
      );
    }
  }
}
