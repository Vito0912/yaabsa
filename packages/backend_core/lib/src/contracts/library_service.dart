import 'package:backend_core/src/models/media_item.dart';
import 'package:backend_core/src/models/media_library.dart';
import 'package:backend_core/src/models/paged_result.dart';
import 'package:backend_core/src/models/query_models.dart';

abstract interface class BackendLibraryService {
  Future<List<MediaLibrary>> listLibraries({bool forceRefresh = false, Future<void>? cancelled});

  Future<PagedResult<MediaItem>> listItems(LibraryItemsQuery query, {bool forceRefresh = false});

  Future<MediaItem> getItemDetails(String itemId, {bool forceRefresh = false, Future<void>? cancelled});

  Future<LibrarySearchResult> search({required String libraryId, required String query, int limit = 25});
}
