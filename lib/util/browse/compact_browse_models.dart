import 'package:backend_core/backend_core.dart' show LibraryFilter;

enum CompactBrowseSection {
  libraries,
  library,
  items,
  recent,
  authors,
  series,
  episodes,
  latestEpisodes,
  continueListening,
  downloads,
}

typedef CompactBrowseQuery = ({
  CompactBrowseSection section,
  String? libraryId,
  String? itemId,
  LibraryFilter? filter,
  String? cursor,
  bool podcast,
  int page,
});

CompactBrowseQuery compactBrowseQuery(
  CompactBrowseSection section, {
  String? libraryId,
  String? itemId,
  LibraryFilter? filter,
  String? cursor,
  bool podcast = false,
  int page = 0,
}) {
  return (
    section: section,
    libraryId: libraryId,
    itemId: itemId,
    filter: filter,
    page: page,
    cursor: cursor,
    podcast: podcast,
  );
}

class CompactBrowseEntry {
  const CompactBrowseEntry({
    required this.title,
    this.subtitle,
    this.destination,
    this.itemId,
    this.episodeId,
    this.coverUri,
    this.libraryIcon,
  });

  final String title;
  final String? subtitle;
  final CompactBrowseQuery? destination;
  final String? itemId;
  final String? episodeId;
  final Uri? coverUri;
  final String? libraryIcon;
}

class CompactBrowsePage {
  CompactBrowsePage({required Iterable<CompactBrowseEntry> entries, this.hasMore = false, this.nextCursor})
    : entries = List.unmodifiable(entries);

  final List<CompactBrowseEntry> entries;
  final bool hasMore;
  final String? nextCursor;
}
