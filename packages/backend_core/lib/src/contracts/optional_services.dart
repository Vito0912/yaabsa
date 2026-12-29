import 'package:backend_core/src/models/bookmark_models.dart';
import 'package:backend_core/src/models/collection_models.dart';
import 'package:backend_core/src/models/media_item.dart';
import 'package:backend_core/src/models/paged_result.dart';
import 'package:backend_core/src/models/query_models.dart';
import 'package:backend_core/src/models/reader_annotation.dart';
import 'package:meta/meta.dart';

export 'package:backend_core/src/models/bookmark_models.dart';

@immutable
class ShelfSection {
  const ShelfSection({
    required this.id,
    required this.label,
    required this.type,
    this.items = const <MediaItem>[],
    this.entities = const <CatalogEntitySummary>[],
  });

  final String id;
  final String label;
  final String type;
  final List<MediaItem> items;
  final List<CatalogEntitySummary> entities;
}

@immutable
class FilesystemEntry {
  const FilesystemEntry({
    required this.name,
    required this.path,
    required this.isDirectory,
    this.sizeBytes,
    this.itemId,
  });

  final String name;
  final String path;
  final bool isDirectory;
  final int? sizeBytes;
  final String? itemId;
}

@immutable
class DownloadFileDescriptor {
  const DownloadFileDescriptor({
    required this.fileId,
    required this.fileName,
    required this.downloadUri,
    this.headers = const <String, String>{},
    this.sizeBytes,
    this.mimeType,
  });

  final String fileId;
  final String fileName;
  final String downloadUri;
  final Map<String, String> headers;
  final int? sizeBytes;
  final String? mimeType;
}

typedef ListeningItem = ({MediaItem item, String? episodeId});

abstract interface class BackendPersonalizedShelvesService {
  Future<List<ListeningItem>> continueListening({required int limit, Future<void>? cancelled});

  Future<List<ShelfSection>> fetchShelves(String libraryId, {int limit = 15, bool forceRefresh = false});
}

abstract interface class BackendCatalogEntitiesService {
  Future<PagedResult<CatalogEntitySummary>> listAuthors(
    String libraryId, {
    int page = 0,
    int limit = 50,
    AuthorSortField? sort,
    bool descending = false,
    bool forceRefresh = false,
  });

  Future<PagedResult<CatalogEntitySummary>> listSeries(
    String libraryId, {
    int page = 0,
    int limit = 50,
    SeriesSortField? sort,
    bool descending = false,
    LibraryFilter? filter,
    bool forceRefresh = false,
  });

  Future<CatalogEntitySummary?> getSeriesById(String libraryId, String seriesId, {bool forceRefresh = false});

  Future<List<MediaItem>> getSeriesItems(String libraryId, String seriesId, {bool forceRefresh = false});

  Future<List<MediaItem>> getAuthorItems(String libraryId, String authorId, {bool forceRefresh = false});

  Future<List<CatalogEntitySummary>> listNarrators(String libraryId, {bool forceRefresh = false});

  Future<LibraryFilterMetadata> fetchFilterData(String libraryId, {bool forceRefresh = false});
}

abstract interface class BackendPodcastsService {
  Future<List<PodcastEpisodeItem>> fetchLatestEpisodes(
    String libraryId, {
    int limit = 25,
    int page = 0,
    Future<void>? cancelled,
  });
}

abstract interface class BackendFilesystemService {
  Future<List<FilesystemEntry>> listDirectory({required String libraryId, String path = ''});
}

abstract interface class BackendServerFolderService {
  bool get includesFiles;
  Future<List<FilesystemEntry>> listServerEntries({String path = ''});
}

typedef UploadDestinationStatus = ({bool exists, String? existingItemTitle});

abstract interface class BackendUploadDestinationService {
  Future<UploadDestinationStatus> checkDestination({required String folderPath, required String relativePath});
}

abstract interface class BackendBookmarksService {
  Future<List<MediaBookmark>> fetchBookmarks({String? itemId});

  Future<MediaBookmark> createBookmark({
    required String itemId,
    required double timeSeconds,
    required String title,
    String? label,
    String? clientId,
  });

  Future<MediaBookmark> updateBookmark({
    required String itemId,
    required double timeSeconds,
    required String title,
    String? label,
    String? bookmarkId,
    bool clearLabel = false,
  });

  Future<void> deleteBookmark({required String itemId, required double timeSeconds, String? bookmarkId});
}

abstract interface class BackendReaderAnnotationsService {
  Future<List<ReaderAnnotation>> fetchAnnotations(String itemId);

  Future<void> saveAnnotations(String itemId, List<ReaderAnnotation> annotations);
}

abstract interface class BackendCollectionsService {
  Future<PagedResult<MediaCollection>> listCollections(
    String libraryId, {
    int page = 0,
    int limit = 50,
    bool forceRefresh = false,
  });

  Future<MediaCollection?> getCollection(String collectionId, {bool forceRefresh = false, Future<void>? cancelled});

  Future<List<MediaItem>> getCollectionItems(String collectionId, {bool forceRefresh = false});

  void invalidateCollection(String collectionId);
}

abstract interface class BackendPlaylistsService {
  Future<PagedResult<MediaPlaylist>> listPlaylists(
    String libraryId, {
    int page = 0,
    int limit = 50,
    bool forceRefresh = false,
  });

  Future<MediaPlaylist> getPlaylist(String playlistId, {bool forceRefresh = false, Future<void>? cancelled});

  Future<List<MediaPlaylistEntry>> getPlaylistEntries(String playlistId, {bool forceRefresh = false});

  void invalidatePlaylist(String playlistId);
}

abstract interface class BackendStatsService {
  Future<ListeningStatsSummary> fetchListeningStats();
}

abstract interface class BackendDownloadsService {
  Future<List<DownloadFileDescriptor>> resolveDownloadFiles({required String itemId, String? episodeId});
}

abstract interface class BackendItemManagementService {
  Future<void> deleteItem(String itemId, {bool hardDelete = false});
}

abstract interface class BackendLibraryFacetsService {
  Future<List<LibraryFacetValue>> listFacetValues(LibraryFacet facet);

  Future<void> saveFilteredShelf(String name, List<LibraryFacetValue> facets, {String? description});
}

typedef BookUploadFile = ({String name, int length, Stream<List<int>> Function(int start, int end) openRange});

abstract interface class UploadCheckpointStore {
  Future<({String resource, bool complete})?> read(String name);
  Future<void> save(String name, String resource, {required bool complete});
}

enum UploadTransfer { singleRequest, chunked }

@immutable
final class BookUploadRequest {
  BookUploadRequest({
    required this.id,
    required List<BookUploadFile> files,
    this.libraryId,
    this.folderId,
    this.collectionId,
    this.title,
    this.author,
    this.series,
  }) : files = List.unmodifiable(files);

  final String id;
  final List<BookUploadFile> files;
  final String? libraryId;
  final String? folderId;
  final String? collectionId;
  final String? title;
  final String? author;
  final String? series;
}

abstract interface class BackendBookUploadService {
  UploadTransfer get transfer;
  Set<String> get supportedUploadExtensions;

  Future<void> uploadBook(
    BookUploadRequest request, {
    required Future<void> cancelled,
    required void Function(int completed, int total) onProgress,
    UploadCheckpointStore? checkpoints,
  });
}
