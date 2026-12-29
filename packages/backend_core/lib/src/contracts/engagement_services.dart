import 'package:backend_core/src/models/media_item.dart';
import 'package:backend_core/src/models/paged_result.dart';
import 'package:backend_core/src/models/user_engagement_models.dart';

abstract interface class BackendRatingsService {
  Future<ItemRating?> getRating(String itemId);

  Future<ItemRating> setRating({required String itemId, required int rating, String? note});

  Future<void> deleteRating(String itemId);

  Future<void> deleteExternalRating({required String itemId, required String ratingId});

  Future<PagedResult<ItemRating>> listRatings({int page = 0, int limit = 50, String? cursor});
}

abstract interface class BackendFavouritesService {
  Future<PagedResult<MediaItem>> listFavourites({int page = 0, int limit = 50, String? cursor});

  Future<void> addFavourite(String itemId);

  Future<void> removeFavourite(String itemId);
}

abstract interface class BackendPlayQueueService {
  Future<List<PlayQueueEntry>> getQueue();

  Future<List<PlayQueueEntry>> replaceQueue(List<String> itemIds);

  Future<List<PlayQueueEntry>> addToQueue(String itemId, {int? position});

  Future<List<PlayQueueEntry>> removeFromQueue(String itemId);
}

abstract interface class BackendNextItemService {
  Future<NextItemRecommendation> fetchNextItem(String itemId);
}

abstract interface class BackendUpcomingReleasesService {
  Future<List<UpcomingRelease>> listUpcoming({String? libraryId});

  Future<CalendarFeedStatus> getCalendarFeedStatus();

  Future<CalendarFeedStatus> mintCalendarFeed();

  Future<void> revokeCalendarFeed();
}
