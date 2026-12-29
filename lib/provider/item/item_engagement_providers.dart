import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_core/backend_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/services/external_work_companion/audiosilo_meta_service.dart';
import 'package:yaabsa/util/setting_key.dart';

part 'item_engagement_providers.g.dart';

@riverpod
ExternalWorkCompanionMode externalWorkCompanionMode(Ref ref) {
  final backend = ref.watch(activeBackendProvider);
  if (backend?.workCompanion != null) {
    return ExternalWorkCompanionMode.off;
  }

  final userId = ref.watch(currentUserProvider).value?.id;
  if (userId == null) {
    return ExternalWorkCompanionMode.off;
  }

  ref.watch(userSettingsWatcherProvider);
  final raw = ref
      .read(settingsManagerProvider.notifier)
      .getUserSetting<String>(userId, SettingKeys.externalWorkCompanionMode);
  return ExternalWorkCompanionMode.fromStorageValue(raw);
}

@riverpod
String externalWorkCompanionBaseUrl(Ref ref) {
  final userId = ref.watch(currentUserProvider).value?.id;
  if (userId == null) {
    return defaultAudioSiloMetaBaseUrl;
  }

  ref.watch(userSettingsWatcherProvider);
  final raw = ref
      .read(settingsManagerProvider.notifier)
      .getUserSetting<String>(userId, SettingKeys.externalWorkCompanionBaseUrl);
  final trimmed = raw.trim();
  if (trimmed.isEmpty) {
    return defaultAudioSiloMetaBaseUrl;
  }

  return trimmed;
}

@Riverpod(keepAlive: true)
AudioSiloMetaService audioSiloMetaService(Ref ref) {
  final baseUrl = ref.watch(externalWorkCompanionBaseUrlProvider);
  return AudioSiloMetaService(baseUrl: baseUrl);
}

@riverpod
Future<ExternalWorkMatchInfo?> externalWorkCompanionMatch(Ref ref, String itemId) async {
  final userId = ref.watch(currentUserProvider).value?.id;
  if (userId == null) {
    return null;
  }

  final db = ref.watch(appDatabaseProvider);
  final entry = await db.getExternalWorkMatch(userId: userId, itemId: itemId);
  if (entry == null) {
    return null;
  }

  return ExternalWorkMatchInfo(workId: entry.workId, status: entry.status);
}

@Riverpod(keepAlive: true)
class ExternalWorkCompanionController extends _$ExternalWorkCompanionController {
  @override
  void build() {}

  Future<void> confirmMatch({required String itemId, required String workId}) async {
    final userId = ref.read(currentUserProvider).value?.id;
    if (userId == null) {
      return;
    }

    final db = ref.read(appDatabaseProvider);
    await db.upsertExternalWorkMatch(userId: userId, itemId: itemId, workId: workId, status: 'confirmed');
    _invalidateItem(itemId);
  }

  Future<void> dismissMatch({required String itemId}) async {
    final userId = ref.read(currentUserProvider).value?.id;
    if (userId == null) {
      return;
    }

    final db = ref.read(appDatabaseProvider);
    await db.upsertExternalWorkMatch(userId: userId, itemId: itemId, workId: null, status: 'dismissed');
    _invalidateItem(itemId);
  }

  Future<void> resetMatch({required String itemId}) async {
    final userId = ref.read(currentUserProvider).value?.id;
    if (userId == null) {
      return;
    }

    final db = ref.read(appDatabaseProvider);
    await db.deleteExternalWorkMatch(userId: userId, itemId: itemId);
    _invalidateItem(itemId);
  }

  void _invalidateItem(String itemId) {
    if (!ref.mounted) {
      return;
    }

    ref.invalidate(externalWorkCompanionMatchProvider(itemId));
    ref.invalidate(itemWorkCompanionProvider(itemId));
    ref.invalidate(itemWorkCompanionProvider(itemId, hideSpoilers: false));
  }
}

@riverpod
Future<bool> itemWorkCompanionAvailable(Ref ref) async {
  final backend = ref.watch(activeBackendProvider);
  if (backend == null) {
    return false;
  }

  if (backend.workCompanion == null) {
    return ref.watch(externalWorkCompanionModeProvider) != ExternalWorkCompanionMode.off;
  }

  if (ref.watch(effectiveCapabilitiesProvider).backend.browse.supportsWorkCompanionMetadata) {
    return true;
  }

  ref.listen(serverReachabilityProvider, (previous, next) {
    if (previous == false && next) {
      ref.invalidateSelf();
    }
  });

  try {
    final server = await backend.auth.probeServer();
    return server.capabilities.browse.supportsWorkCompanionMetadata;
  } on BackendNetworkException {
    return false;
  }
}

@riverpod
Future<WorkCompanionMetadata?> itemWorkCompanion(
  Ref ref,
  String itemId, {
  bool hideSpoilers = true,
  bool includePrevious = true,
}) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.workCompanion;
  if (service != null) {
    final available = await ref.watch(itemWorkCompanionAvailableProvider.future);
    if (!ref.mounted || !available) {
      return null;
    }

    return service.fetchWorkMetadata(itemId, hideSpoilers: hideSpoilers, includePrevious: includePrevious);
  }

  final mode = ref.watch(externalWorkCompanionModeProvider);
  if (mode == ExternalWorkCompanionMode.off) {
    return null;
  }

  final userId = ref.watch(currentUserProvider).value?.id;
  if (userId == null) {
    return null;
  }

  final db = ref.watch(appDatabaseProvider);
  final saved = await db.getExternalWorkMatch(userId: userId, itemId: itemId);
  if (!ref.mounted) {
    return null;
  }

  if (saved?.status == 'dismissed') {
    return const WorkCompanionMetadata(matched: false);
  }

  final metaService = ref.watch(audioSiloMetaServiceProvider);
  final savedWorkId = saved?.workId;
  LibraryItem? item;
  try {
    item = await ref.watch(libraryItemProvider(itemId).future);
  } catch (_) {
    item = null;
  }
  final progress = ref.watch(mediaProgressByKeyProvider(itemId));
  if (!ref.mounted) {
    return null;
  }

  final chapters = <MediaChapter>[
    for (final chapter in item?.media?.bookMedia?.chapters ?? const [])
      MediaChapter(id: chapter.id, title: chapter.title, startSeconds: chapter.start, endSeconds: chapter.end),
  ];

  final isFinished = progress?.isFinished ?? false;
  final currentChapter = AudioSiloMetaService.resolveCurrentChapterNumber(
    chapters: chapters,
    currentTimeSeconds: progress?.currentTime ?? 0,
    isFinished: isFinished,
  );

  if (savedWorkId != null && savedWorkId.isNotEmpty) {
    final detail = await metaService.fetchWorkDetail(savedWorkId);
    if (!ref.mounted || detail == null) {
      return const WorkCompanionMetadata(matched: false);
    }

    if (detail.id != savedWorkId) {
      await db.upsertExternalWorkMatch(userId: userId, itemId: itemId, workId: detail.id, status: saved!.status);
      if (!ref.mounted) {
        return null;
      }
    }

    return AudioSiloMetaService.mapToWorkCompanionMetadata(
      detail,
      baseUrl: metaService.baseUrl,
      hideSpoilers: hideSpoilers,
      currentChapter: currentChapter,
      isFinished: isFinished,
    );
  }

  final metadata = item?.media?.bookMedia?.metadata;
  final title = metadata?.title.trim() ?? '';
  if (title.isEmpty) {
    return const WorkCompanionMetadata(matched: false);
  }

  final authors = (metadata?.authors ?? const [])
      .map((author) => author.name)
      .where((name) => name.isNotEmpty)
      .toList();
  final narrators = (metadata?.narrators ?? const []).where((name) => name.isNotEmpty).toList();
  final firstSeries = (metadata?.series?.isNotEmpty ?? false) ? metadata!.series!.first : null;

  final candidate = await metaService.matchWork(
    title: title,
    authors: authors,
    narrators: narrators,
    seriesName: firstSeries?.name,
    seriesPosition: firstSeries?.sequence,
    durationSeconds: item?.media?.bookMedia?.duration,
    language: metadata?.language,
    asin: metadata?.asin,
    isbn: metadata?.isbn,
  );
  if (!ref.mounted || candidate == null) {
    return const WorkCompanionMetadata(matched: false);
  }

  await db.upsertExternalWorkMatch(userId: userId, itemId: itemId, workId: candidate.id, status: 'auto');
  final detail = candidate.work ?? await metaService.fetchWorkDetail(candidate.id);
  if (!ref.mounted || detail == null) {
    return const WorkCompanionMetadata(matched: false);
  }

  return AudioSiloMetaService.mapToWorkCompanionMetadata(
    detail,
    baseUrl: metaService.baseUrl,
    hideSpoilers: hideSpoilers,
    currentChapter: currentChapter,
    isFinished: isFinished,
  );
}

@riverpod
class ItemRatingNotifier extends _$ItemRatingNotifier {
  @override
  Future<ItemRating?> build(String itemId) async {
    final backend = ref.watch(activeBackendProvider);
    final service = backend?.ratings;
    if (backend == null || service == null || !backend.capabilities.playback.supportsItemRatings) {
      return null;
    }

    return service.getRating(itemId);
  }

  Future<ItemRating?> setRating({required int rating, String? note}) async {
    final backend = ref.read(activeBackendProvider);
    final service = backend?.ratings;
    if (backend == null || service == null || !backend.capabilities.playback.supportsItemRatings) {
      return null;
    }

    final normalizedNote = note?.trim();
    final updated = await service.setRating(
      itemId: itemId,
      rating: rating,
      note: (normalizedNote == null || normalizedNote.isEmpty) ? null : normalizedNote,
    );

    if (ref.mounted) {
      state = AsyncData<ItemRating?>(updated);
    }

    return updated;
  }

  Future<void> deleteRating() async {
    final backend = ref.read(activeBackendProvider);
    final service = backend?.ratings;
    if (backend == null || service == null || !backend.capabilities.playback.supportsItemRatings) {
      return;
    }

    await service.deleteRating(itemId);

    if (ref.mounted) {
      state = const AsyncData<ItemRating?>(null);
    }
  }
}

@Riverpod(keepAlive: true)
class FavouriteItemsNotifier extends _$FavouriteItemsNotifier {
  @override
  Future<Set<String>> build() async {
    final backend = ref.watch(activeBackendProvider);
    final service = backend?.favourites;
    if (backend == null || service == null || !backend.capabilities.browse.supportsFavourites) {
      return const <String>{};
    }

    final ids = <String>{};
    String? cursor;
    var page = 0;

    while (page < 50) {
      final result = await service.listFavourites(page: page, limit: 100, cursor: cursor);
      for (final item in result.items) {
        ids.add(item.id);
      }

      if (!result.hasMore) {
        break;
      }

      final nextCursor = result.nextCursor;
      if (nextCursor != null && nextCursor.isNotEmpty) {
        if (nextCursor == cursor) {
          break;
        }
        cursor = nextCursor;
      } else {
        cursor = null;
      }

      page++;
    }

    return Set<String>.unmodifiable(ids);
  }

  Future<void> add(String itemId) async {
    final backend = ref.read(activeBackendProvider);
    final service = backend?.favourites;
    if (backend == null || service == null || !backend.capabilities.browse.supportsFavourites) {
      return;
    }

    final current = await future;
    if (current.contains(itemId)) {
      return;
    }

    await service.addFavourite(itemId);
    final next = Set<String>.from(current)..add(itemId);
    if (ref.mounted) {
      state = AsyncData<Set<String>>(Set<String>.unmodifiable(next));
    }
  }

  Future<void> remove(String itemId) async {
    final backend = ref.read(activeBackendProvider);
    final service = backend?.favourites;
    if (backend == null || service == null || !backend.capabilities.browse.supportsFavourites) {
      return;
    }

    final current = await future;
    if (!current.contains(itemId)) {
      return;
    }

    await service.removeFavourite(itemId);
    final next = Set<String>.from(current)..remove(itemId);
    if (ref.mounted) {
      state = AsyncData<Set<String>>(Set<String>.unmodifiable(next));
    }
  }

  Future<bool> toggle(String itemId) async {
    final current = await future;
    final wasFavourite = current.contains(itemId);

    if (wasFavourite) {
      await remove(itemId);
      return false;
    }

    await add(itemId);
    return true;
  }
}

@riverpod
Future<NextItemRecommendation?> itemNextRecommendation(Ref ref, String itemId) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.nextItem;
  if (backend == null || service == null || !backend.capabilities.browse.supportsNextItemRecommendation) {
    return null;
  }

  try {
    return await service.fetchNextItem(itemId);
  } on BackendNotFoundException {
    return null;
  }
}

@riverpod
Future<EbookAsset?> itemEbookAsset(Ref ref, String itemId) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.ebooks;
  if (backend == null || service == null || !backend.capabilities.media.supportsEbooks) {
    return null;
  }

  try {
    return await service.resolveEbookAsset(itemId);
  } on BackendNotFoundException {
    return null;
  }
}
