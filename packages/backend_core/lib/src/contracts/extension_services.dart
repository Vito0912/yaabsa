import 'package:backend_core/src/models/catalog_detail_models.dart';
import 'package:backend_core/src/models/collection_models.dart';
import 'package:backend_core/src/models/media_item.dart';
import 'package:backend_core/src/models/media_progress_record.dart';
import 'package:backend_core/src/models/paged_result.dart';
import 'package:backend_core/src/models/podcast_models.dart';
import 'package:backend_core/src/models/server_admin_models.dart';
import 'package:backend_core/src/models/stats_models.dart';

abstract interface class BackendCollectionManagementService {
  Future<MediaCollection> createCollection({
    required String libraryId,
    required String name,
    String? description,
    List<String> itemIds = const <String>[],
    bool? isPublic,
    String? icon,
    String? color,
  });

  Future<MediaCollection> updateCollection(
    String collectionId, {
    String? name,
    String? description,
    bool? isPublic,
    String? icon,
    String? color,
  });

  Future<void> deleteCollection(String collectionId);

  Future<MediaCollection> addCollectionItems(String collectionId, List<String> itemIds);

  Future<MediaCollection> removeCollectionItems(String collectionId, List<String> itemIds);

  Future<MediaCollection> replaceCollectionItems(String collectionId, List<String> itemIds);
}

abstract interface class BackendCollectionSharingService {
  Future<List<ShareTargetUser>> listShareTargets();

  Future<MediaCollection> setCollectionShares(String collectionId, List<String> userIds);
}

abstract interface class BackendListeningHistoryService {
  Future<PagedResult<ListeningSessionRecord>> fetchListeningSessions({int page = 0, int limit = 50, String? cursor});

  Future<PagedResult<ListeningSessionRecord>> fetchItemListeningSessions(
    String itemId, {
    int page = 0,
    int limit = 50,
    String? cursor,
  });

  Future<YearInReviewSummary> fetchYearInReview(int year);

  Future<void> deleteListeningSession(String sessionId);

  Future<ListeningGoalStatus> fetchListeningGoal();

  Future<ListeningGoalStatus> setListeningGoal({required int targetBooksPerYear});

  Future<void> deleteListeningGoal();
}

abstract interface class BackendDailyListeningService {
  Future<DailyListeningRange> fetchDailyListening({String range = '30d'});
}

abstract interface class BackendAuthorLibraryService {
  Future<String> resolveAuthorLibrary(String authorId, {Future<void>? cancelled});
}

abstract interface class BackendAuthorDetailService {
  Future<CatalogEntityDetail> getAuthorDetail(String libraryId, String authorId, {bool forceRefresh = false});
}

abstract interface class BackendPodcastDirectoryService {
  ({String itemId, String? episodeId}) playbackTarget(PodcastEpisodeItem episode);

  Future<PagedResult<PodcastShowSummary>> listShows(String libraryId, {int page = 0, int limit = 50, String? cursor});

  Future<PagedResult<PodcastEpisodeItem>> listShowEpisodes(
    String libraryId,
    String showId, {
    Future<void>? cancelled,
    int page = 0,
    int limit = 50,
    String? cursor,
  });

  Future<List<PodcastShowSummary>> listMyPodcasts();

  Future<PodcastFollowRequest> followPodcast({required String feedUrl, String? libraryId, bool isPrivate = false});

  Future<void> unfollowPodcast(String showId);

  Future<void> dismissFollowRequest(String requestId);

  Future<List<PodcastDiscoveryResult>> searchPodcasts(String query, {int limit = 20});

  Future<PodcastEpisodeFetchStatus> fetchEpisodeOnDemand({required String itemId, required String episodeId});

  Future<PodcastEpisodeFetchStatus> getEpisodeFetchStatus({required String itemId, required String episodeId});
}

abstract interface class BackendProgressEditService {
  Future<MediaProgressRecord> editProgress({
    required String itemId,
    String? episodeId,
    double? positionSeconds,
    double? durationSeconds,
    bool? isFinished,
    bool? hideFromContinueListening,
  });

  Future<void> deleteProgress({required String itemId, String? episodeId});
}

abstract interface class BackendServerBackupsService {
  Future<List<ServerBackup>> listBackups();

  /// Returns null when the server accepted the job for background processing.
  Future<ServerBackup?> createBackup();

  Future<void> deleteBackup(String backupId);

  Future<void> restoreBackup(String backupId);
}

abstract interface class BackendItemStatusService {
  Future<List<ItemStatus>> listStatuses();

  Future<ItemStatus?> getItemStatus(String itemId);

  Future<ItemStatus> createStatus({required String name, String? label});

  Future<ItemStatus> renameStatus({required String statusId, required String name, String? label});

  Future<void> deleteStatus(String statusId);

  Future<void> setItemStatus({required String itemId, String? statusId});

  Future<void> setItemsStatus({required List<String> itemIds, String? statusId});
}

abstract interface class BackendLibraryStatsService {
  Future<LibraryStatsSummary> fetchLibraryStats({String? libraryId});
}

abstract interface class BackendMediaProcessingService {
  Future<void> startAlignment({
    required String itemId,
    MediaProcessingRestartMode restartMode = MediaProcessingRestartMode.resume,
  });

  Future<void> cancelAlignment(String itemId);

  Future<BatchTranscodeResult> enqueueBatchTranscode();
}

abstract interface class BackendDynamicShelvesService {
  Future<List<DynamicShelf>> listShelves();

  Future<DynamicShelf?> getShelf(String shelfId);

  Future<DynamicShelf> createShelf(DynamicShelf shelf);

  Future<void> replaceShelfBooks(String shelfId, List<String> itemIds);

  Future<void> updateShelfDetails(String shelfId, {required String name, String? description});

  Future<DynamicShelf> updateShelf(DynamicShelf shelf);

  Future<void> deleteShelf(String shelfId);
}

abstract interface class BackendItemMergeService {
  Future<void> mergeItems(MergeItemsRequest request);
}

abstract interface class BackendServerAdminToolsService {
  Future<List<ServerInvite>> listInvites();

  Future<ServerInvite> createInvite({required String email});

  Future<void> deleteInvite(String inviteKey);

  Future<ServerStorageUsage> getStorageUsage();

  Future<ServerPathInfo> getPathInfo();

  Future<PathRewriteResult> rewritePaths({required String from, required String to, bool dryRun = true});
}

class ServerUserRecord {
  const ServerUserRecord({
    required this.id,
    required this.username,
    this.name,
    this.email,
    this.permissions = const <String, bool>{},
  });

  final String id;
  final String username;
  final String? name;
  final String? email;
  final Map<String, bool> permissions;
}

abstract interface class BackendServerUsersService {
  Future<List<ServerUserRecord>> listUsers();

  Future<void> updateUserPermissions({required String userId, required Map<String, bool> permissions});

  Future<void> deleteUser(String userId);
}
