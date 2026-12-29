import 'dart:async';
import 'dart:convert';

import 'package:backend_core/backend_core.dart' show MediaBackend;
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:backend_abs/api/me/media_progress.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/me/media_item_type.dart';
import 'package:flutter/foundation.dart' show compute, visibleForTesting;
import 'package:yaabsa/backend/backend_model_adapters.dart' show mediaProgressFromRecord;
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:drift/drift.dart' show Value;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'media_progress_provider.g.dart';

const int _progressIsolateDecodeThreshold = 200;

@visibleForTesting
List<MediaProgress> decodeStoredMediaProgressJsonList(List<String> rawJsonList) {
  final results = <MediaProgress>[];
  for (final rawJson in rawJsonList) {
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is Map<String, dynamic>) {
        results.add(MediaProgress.fromJson(decoded));
      } else if (decoded is Map) {
        results.add(MediaProgress.fromJson(Map<String, dynamic>.from(decoded)));
      }
    } catch (_) {
      continue;
    }
  }

  return results;
}

@visibleForTesting
bool shouldPersistMediaProgressChange(MediaProgress? previous, MediaProgress next) {
  if (previous == null) {
    return true;
  }

  return (previous.lastUpdate ?? 0) != (next.lastUpdate ?? 0) ||
      previous.currentTime != next.currentTime ||
      previous.progress != next.progress ||
      previous.isFinished != next.isFinished ||
      previous.hideFromContinueListening != next.hideFromContinueListening ||
      previous.ebookLocation != next.ebookLocation ||
      previous.ebookProgress != next.ebookProgress ||
      previous.startedAt != next.startedAt ||
      previous.finishedAt != next.finishedAt;
}

String mediaProgressKey(String libraryItemId, [String? episodeId]) {
  if (episodeId == null || episodeId.isEmpty) {
    return libraryItemId;
  }
  return '$libraryItemId::$episodeId';
}

@riverpod
MediaProgress? mediaProgressByKey(Ref ref, String key) {
  ref.read(mediaProgressProvider);
  return ref.read(mediaProgressStoreProvider).progressByKey[key];
}

@riverpod
List<MediaProgress> mediaProgressForLibraryItem(Ref ref, String libraryItemId) {
  ref.read(mediaProgressProvider);
  return List<MediaProgress>.unmodifiable(
    ref.read(mediaProgressStoreProvider).progressByLibraryItemId[libraryItemId]?.values ?? const <MediaProgress>[],
  );
}

class MediaProgressStore {
  User? progressProfile;
  Map<String, MediaProgress> profileProgressByKey = <String, MediaProgress>{};
  String? userId;
  Map<String, MediaProgress> progressByKey = <String, MediaProgress>{};
  Map<String, Map<String, MediaProgress>> progressByLibraryItemId = <String, Map<String, MediaProgress>>{};
  final Set<String> deletedProgressKeys = <String>{};
  bool isInitialized = false;
  bool startupFetchAttempted = false;
}

@Riverpod(keepAlive: true)
MediaProgressStore mediaProgressStore(Ref ref) {
  return MediaProgressStore();
}

@Riverpod(keepAlive: true)
class MediaProgressRevision extends _$MediaProgressRevision {
  @override
  int build() => 0;

  void advance() {
    state++;
  }
}

@Riverpod(keepAlive: true)
class MediaProgressNotifier extends _$MediaProgressNotifier {
  MediaBackend? _progressRefreshBackend;
  String? _progressRefreshUserId;
  Ref? _progressRefreshRef;
  Future<void>? _progressRefresh;
  MediaProgressStore get _store => ref.read(mediaProgressStoreProvider);

  Map<String, MediaProgress> get _progressByKey => _store.progressByKey;

  set _progressByKey(Map<String, MediaProgress> value) {
    _store.progressByKey = value;
  }

  Map<String, Map<String, MediaProgress>> get _progressByLibraryItemId => _store.progressByLibraryItemId;

  set _progressByLibraryItemId(Map<String, Map<String, MediaProgress>> value) {
    _store.progressByLibraryItemId = value;
  }

  bool get isInitialized => _store.isInitialized;

  int get progressCount => _progressByKey.length;

  Map<String, MediaProgress> get snapshot => Map<String, MediaProgress>.unmodifiable(_progressByKey);

  MediaProgress? progressForKey(String key) => _progressByKey[key];

  List<MediaProgress> progressForLibraryItem(String libraryItemId) {
    return List<MediaProgress>.unmodifiable(_progressByLibraryItemId[libraryItemId]?.values ?? const <MediaProgress>[]);
  }

  bool _isMeaningfulGlobalChange(MediaProgress? previous, MediaProgress? next) {
    if (previous == null || next == null) {
      return previous != next;
    }
    return previous.isFinished != next.isFinished ||
        previous.hideFromContinueListening != next.hideFromContinueListening ||
        (previous.progress - next.progress).abs() >= 0.01;
  }

  void _notifyChangedKeys(Iterable<String> keys, {required bool notifyGlobalListeners}) {
    final changedKeys = keys.toSet();
    if (changedKeys.isEmpty) {
      return;
    }

    final changedLibraryItemIds = <String>{};
    for (final key in changedKeys) {
      ref.invalidate(mediaProgressByKeyProvider(key));
      final progress = _progressByKey[key];
      final separatorIndex = key.indexOf('::');
      final libraryItemId = progress?.libraryItemId ?? (separatorIndex < 0 ? key : key.substring(0, separatorIndex));
      changedLibraryItemIds.add(libraryItemId);
    }
    for (final libraryItemId in changedLibraryItemIds) {
      ref.invalidate(mediaProgressForLibraryItemProvider(libraryItemId));
    }
    if (notifyGlobalListeners) {
      ref.read(mediaProgressRevisionProvider.notifier).advance();
    }
  }

  void _replaceProgressMap(Map<String, MediaProgress> next) {
    final visibleNext = <String, MediaProgress>{
      for (final entry in next.entries)
        if (!_store.deletedProgressKeys.contains(entry.key)) entry.key: entry.value,
    };
    final changedKeys = <String>{};
    var notifyGlobalListeners = false;
    for (final key in _progressByKey.keys) {
      if (!visibleNext.containsKey(key)) {
        changedKeys.add(key);
        notifyGlobalListeners = true;
      }
    }
    for (final entry in visibleNext.entries) {
      if (_progressByKey[entry.key] != entry.value) {
        changedKeys.add(entry.key);
        notifyGlobalListeners =
            notifyGlobalListeners || _isMeaningfulGlobalChange(_progressByKey[entry.key], entry.value);
      }
    }

    _progressByKey = Map<String, MediaProgress>.of(visibleNext);
    _progressByLibraryItemId = <String, Map<String, MediaProgress>>{};
    for (final entry in _progressByKey.entries) {
      _progressByLibraryItemId.putIfAbsent(entry.value.libraryItemId, () => <String, MediaProgress>{})[entry.key] =
          entry.value;
    }
    _notifyChangedKeys(changedKeys, notifyGlobalListeners: notifyGlobalListeners);
  }

  void _setProgress(String key, MediaProgress progress) {
    _store.deletedProgressKeys.remove(key);
    final existing = _progressByKey[key];
    if (existing == progress) {
      return;
    }
    if (existing != null && existing.libraryItemId != progress.libraryItemId) {
      final previousItemProgress = _progressByLibraryItemId[existing.libraryItemId];
      previousItemProgress?.remove(key);
      if (previousItemProgress?.isEmpty ?? false) {
        _progressByLibraryItemId.remove(existing.libraryItemId);
      }
    }
    _progressByKey[key] = progress;
    _progressByLibraryItemId.putIfAbsent(progress.libraryItemId, () => <String, MediaProgress>{})[key] = progress;
    _notifyChangedKeys(<String>[key], notifyGlobalListeners: _isMeaningfulGlobalChange(existing, progress));
  }

  bool _removeProgress(String key) {
    final removed = _progressByKey.remove(key);
    if (removed == null) {
      return false;
    }
    final itemProgress = _progressByLibraryItemId[removed.libraryItemId];
    itemProgress?.remove(key);
    if (itemProgress?.isEmpty ?? false) {
      _progressByLibraryItemId.remove(removed.libraryItemId);
    }
    _notifyChangedKeys(<String>[key], notifyGlobalListeners: true);
    return true;
  }

  Future<void> removeProgressRecordLocally(String libraryItemId, {String? episodeId, required String userId}) async {
    if (_activeUserId() != userId) {
      return;
    }

    final key = _progressKey(libraryItemId, episodeId);
    _store.deletedProgressKeys.add(key);
    _removeProgress(key);

    final db = ref.read(appDatabaseProvider);
    final currentUser = ref.read(currentUserProvider).value;
    if (currentUser?.id == userId && currentUser?.mediaProgress != null) {
      final remainingProgress = currentUser!.mediaProgress!
          .where((progress) => _progressKeyFromMediaProgress(progress) != key)
          .toList(growable: false);
      await db.updateStoredUserMetadata(currentUser.copyWith(mediaProgress: remainingProgress));
    }

    await _deleteCachedProgress(userId: userId, libraryItemId: libraryItemId, episodeId: episodeId);
    try {
      await db.clearMediaProgressFromSyncs(userId, libraryItemId, episodeId: episodeId);
    } catch (error, stackTrace) {
      logger(
        'Failed to clear queued media progress for $key: $error\n$stackTrace',
        tag: 'MediaProgressProvider',
        level: InfoLevel.warning,
      );
    }
  }

  String _progressKey(String libraryItemId, [String? episodeId]) {
    return mediaProgressKey(libraryItemId, episodeId);
  }

  String _progressKeyFromMediaProgress(MediaProgress progress) {
    return _progressKey(progress.libraryItemId, progress.episodeId);
  }

  String? _activeUserId() {
    final activeUserId = ref.read(activeUserIdProvider).value;
    if (activeUserId != null && activeUserId.isNotEmpty) {
      return activeUserId;
    }

    final currentUserId = ref.read(currentUserProvider).value?.id;
    if (currentUserId != null && currentUserId.isNotEmpty) {
      return currentUserId;
    }

    return null;
  }

  int _lastUpdatedMillis(MediaProgress? progress) {
    return progress?.lastUpdate ?? 0;
  }

  MediaProgress _preferMostRecentProgress(
    MediaProgress existing,
    MediaProgress incoming, {
    bool preferIncomingOnTie = false,
  }) {
    final existingUpdatedAt = _lastUpdatedMillis(existing);
    final incomingUpdatedAt = _lastUpdatedMillis(incoming);

    if (incomingUpdatedAt > existingUpdatedAt) {
      return incoming;
    }
    if (incomingUpdatedAt == existingUpdatedAt && preferIncomingOnTie) {
      return incoming;
    }
    return existing;
  }

  Map<String, MediaProgress> _mergeProgressMaps(
    Map<String, MediaProgress> base,
    Map<String, MediaProgress> incoming, {
    bool preferIncomingOnTie = false,
  }) {
    if (incoming.isEmpty) {
      return <String, MediaProgress>{...base};
    }

    final merged = <String, MediaProgress>{...base};
    for (final entry in incoming.entries) {
      final existing = merged[entry.key];
      if (existing == null) {
        merged[entry.key] = entry.value;
        continue;
      }

      merged[entry.key] = _preferMostRecentProgress(existing, entry.value, preferIncomingOnTie: preferIncomingOnTie);
    }

    return merged;
  }

  Map<String, MediaProgress> _listToMap(List<MediaProgress>? progressList) {
    if (progressList == null || progressList.isEmpty) {
      return {};
    }
    final Map<String, MediaProgress> result = {};
    for (var p in progressList) {
      final key = _progressKeyFromMediaProgress(p);
      if (!result.containsKey(key) || (_lastUpdatedMillis(p) > _lastUpdatedMillis(result[key]))) {
        result[key] = p;
      }
    }
    return result;
  }

  MediaProgress? _decodeProgressJsonOrNull(String rawJson, {required String source}) {
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is Map<String, dynamic>) {
        if (decoded.isEmpty) {
          return null;
        }
        return MediaProgress.fromJson(decoded);
      }
      if (decoded is Map) {
        final progressJson = Map<String, dynamic>.from(decoded);
        if (progressJson.isEmpty) {
          return null;
        }
        return MediaProgress.fromJson(progressJson);
      }
      throw const FormatException('Stored media progress payload is not a JSON object');
    } catch (e, s) {
      logger(
        'Failed to decode media progress from $source: $e\n$s',
        tag: 'MediaProgressProvider',
        level: InfoLevel.warning,
      );
      return null;
    }
  }

  Future<Map<String, MediaProgress>> _loadLocalProgressMap({String? userId, String? itemId, String? episodeId}) async {
    if (userId == null || userId.isEmpty) {
      return <String, MediaProgress>{};
    }

    final db = ref.read(appDatabaseProvider);
    final user = ref.read(currentUserProvider).value;
    if (!identical(_store.progressProfile, user)) {
      _store.progressProfile = user;
      _store.profileProgressByKey = _listToMap(user?.mediaProgress);
    }
    final profileProgress = user?.id == userId ? _store.profileProgressByKey : const <String, MediaProgress>{};
    final Map<String, MediaProgress> initialProgress;
    if (itemId == null) {
      initialProgress = profileProgress;
    } else {
      final key = mediaProgressKey(itemId, episodeId);
      final progress = profileProgress[key];
      initialProgress = progress == null ? <String, MediaProgress>{} : {key: progress};
    }
    var localMap = Map<String, MediaProgress>.of(initialProgress);

    try {
      final List<StoredSyncEntry> syncEntries;
      if (itemId == null) {
        syncEntries = await db.getAllSyncsByUser(userId);
      } else {
        syncEntries = await db.getSyncsForItem(userId: userId, itemId: itemId, episodeId: episodeId);
      }

      final Map<String, MediaProgress> syncProgressMap = <String, MediaProgress>{};
      for (final entry in syncEntries) {
        final progress = _decodeProgressJsonOrNull(entry.mediaProgress, source: 'storedSyncs:${entry.sessionId}');
        if (progress == null) {
          continue;
        }

        final key = _progressKeyFromMediaProgress(progress);
        final existing = syncProgressMap[key];
        if (existing == null) {
          syncProgressMap[key] = progress;
        } else {
          syncProgressMap[key] = _preferMostRecentProgress(existing, progress);
        }
      }

      localMap = _mergeProgressMaps(localMap, syncProgressMap);
      final List<StoredMediaProgressEntry> cachedEntries;
      if (itemId == null) {
        cachedEntries = await db.getStoredMediaProgressByUser(userId);
      } else {
        cachedEntries = await db.getStoredMediaProgressForItem(userId: userId, itemId: itemId, episodeId: episodeId);
      }
      final Map<String, MediaProgress> cachedProgressMap = <String, MediaProgress>{};
      final List<MediaProgress> decodedEntries;
      if (cachedEntries.length > _progressIsolateDecodeThreshold) {
        final rawJsonList = cachedEntries.map((entry) => entry.mediaProgress).toList(growable: false);
        decodedEntries = await compute(decodeStoredMediaProgressJsonList, rawJsonList);
      } else {
        decodedEntries = <MediaProgress>[];
        for (final entry in cachedEntries) {
          final progress = _decodeProgressJsonOrNull(
            entry.mediaProgress,
            source: 'storedMediaProgress:${entry.progressId}',
          );
          if (progress != null) {
            decodedEntries.add(progress);
          }
        }
      }

      for (final progress in decodedEntries) {
        final key = _progressKeyFromMediaProgress(progress);
        final existing = cachedProgressMap[key];
        if (existing == null) {
          cachedProgressMap[key] = progress;
        } else {
          cachedProgressMap[key] = _preferMostRecentProgress(existing, progress);
        }
      }

      return _mergeProgressMaps(cachedProgressMap, localMap);
    } catch (e, s) {
      logger(
        'Failed to load cached progress for user $userId. Keeping existing progress. Cause: $e\n$s',
        tag: 'MediaProgressProvider',
        level: InfoLevel.error,
      );
      return localMap;
    }
  }

  Future<void> _persistProgress(MediaProgress progress) async {
    final userId = progress.userId.trim();
    if (userId.isEmpty) {
      return;
    }

    final lastUpdate = DateTime.fromMillisecondsSinceEpoch(_lastUpdatedMillis(progress));

    try {
      await ref
          .read(appDatabaseProvider)
          .addOrUpdateStoredMediaProgress(
            userId: userId,
            itemId: progress.libraryItemId,
            episodeId: progress.episodeId,
            lastUpdated: lastUpdate,
            mediaProgress: jsonEncode(progress.toJson()),
          );
    } catch (e, s) {
      logger(
        'Failed to persist media progress for key ${_progressKeyFromMediaProgress(progress)}: $e\n$s',
        tag: 'MediaProgressProvider',
        level: InfoLevel.warning,
      );
    }
  }

  Future<void> _persistProgressList(Iterable<MediaProgress> progressList) async {
    if (!ref.mounted) return;
    try {
      await ref
          .read(appDatabaseProvider)
          .addOrUpdateStoredMediaProgressEntries(
            progressList
                .where((progress) => progress.userId.trim().isNotEmpty)
                .map(
                  (progress) => StoredMediaProgressCompanion(
                    userId: Value(progress.userId.trim()),
                    itemId: Value(progress.libraryItemId),
                    episodeId: Value(progress.episodeId),
                    lastUpdated: Value(DateTime.fromMillisecondsSinceEpoch(_lastUpdatedMillis(progress))),
                    mediaProgress: Value(jsonEncode(progress.toJson())),
                  ),
                ),
          );
    } catch (e, s) {
      logger('Failed to persist progress batch: $e\n$s', tag: 'MediaProgressProvider', level: InfoLevel.warning);
    }
  }

  Future<void> _deleteCachedProgress({required String userId, required String libraryItemId, String? episodeId}) async {
    try {
      await ref.read(appDatabaseProvider).deleteStoredMediaProgress(userId, libraryItemId, episodeId: episodeId);
    } catch (e, s) {
      logger(
        'Failed to delete cached media progress for ${_progressKey(libraryItemId, episodeId)}: $e\n$s',
        tag: 'MediaProgressProvider',
        level: InfoLevel.warning,
      );
    }
  }

  @override
  Future<void> build() async {
    final operationRef = ref;
    final canReachServer = ref.watch(serverReachabilityProvider);
    final backend = ref.watch(activeBackendProvider);
    final userId = ref.watch(activeUserIdProvider).value ?? ref.watch(currentUserProvider).value?.id;
    if (_store.userId != userId) {
      _store.userId = userId;
      _store.isInitialized = false;
      _store.startupFetchAttempted = false;
      _store.deletedProgressKeys.clear();
      _replaceProgressMap(const <String, MediaProgress>{});
    }

    if (!canReachServer) {
      _store.startupFetchAttempted = false;
    }

    final localMap = await _loadLocalProgressMap(userId: userId);
    if (!operationRef.mounted) {
      return;
    }
    _replaceProgressMap(_mergeProgressMaps(localMap, _progressByKey));
    _store.isInitialized = true;
    logger(
      'Loaded ${localMap.length} local progress entries. Retaining $progressCount entries in memory.',
      tag: 'MediaProgressProvider',
      level: InfoLevel.debug,
    );

    if (backend == null || ref.read(activeAccountProvider).value?.localAccountId != userId) {
      return;
    }

    if (!canReachServer) {
      logger(
        'Server is unreachable. Keeping cached progress and waiting to retry when it becomes reachable.',
        tag: 'MediaProgressProvider',
        level: InfoLevel.debug,
      );
      return;
    }

    if (!_store.startupFetchAttempted) {
      unawaited(refreshAllProgress());
    }
  }

  Future<void> refreshAllProgress({bool clearBefore = false}) {
    final backend = ref.read(activeBackendProvider);
    final userId = _activeUserId();
    final pending = _progressRefresh;
    if (pending != null &&
        identical(_progressRefreshBackend, backend) &&
        _progressRefreshUserId == userId &&
        identical(_progressRefreshRef, ref)) {
      return pending;
    }

    _progressRefreshBackend = backend;
    _progressRefreshUserId = userId;
    _progressRefreshRef = ref;

    late final Future<void> refresh;
    refresh = _refreshAllProgress().whenComplete(() {
      if (identical(_progressRefresh, refresh)) {
        _progressRefresh = null;
        _progressRefreshBackend = null;
        _progressRefreshUserId = null;
        _progressRefreshRef = null;
      }
    });
    _progressRefresh = refresh;
    return refresh;
  }

  Future<void> _refreshAllProgress() async {
    final elapsed = Stopwatch()..start();
    final operationRef = ref;
    final previousMap = Map<String, MediaProgress>.of(_progressByKey);

    final userId = _activeUserId();
    final localMap = await _loadLocalProgressMap(userId: userId);
    if (!operationRef.mounted || _activeUserId() != userId) {
      return;
    }
    final baseMap = _mergeProgressMaps(previousMap, localMap);
    _replaceProgressMap(_mergeProgressMaps(baseMap, _progressByKey));

    final backend = ref.read(activeBackendProvider);
    if (backend == null ||
        userId == null ||
        ref.read(activeAccountProvider).value?.localAccountId != userId ||
        !backend.capabilities.playback.supportsProgressSync ||
        !backend.capabilities.playback.supportsBulkProgressSync) {
      return;
    }

    try {
      final records = await backend.progress.fetchAllProgress();
      if (!operationRef.mounted || _activeUserId() != userId) {
        return;
      }

      final remoteProgress = records
          .where((record) => record.itemId.isNotEmpty)
          .map((record) => mediaProgressFromRecord(record, userId: userId))
          .toList(growable: false);
      if (_store.userId == userId) {
        _store.startupFetchAttempted = true;
      }
      final previousMap = Map<String, MediaProgress>.of(_progressByKey);
      final remoteMap = _listToMap(remoteProgress);
      final mergedMap = _mergeProgressMaps(previousMap, remoteMap);
      _replaceProgressMap(mergedMap);
      final changedEntries = <MediaProgress>[];
      for (final key in remoteMap.keys) {
        final mergedEntry = mergedMap[key];
        if (mergedEntry != null && shouldPersistMediaProgressChange(previousMap[key], mergedEntry)) {
          changedEntries.add(mergedEntry);
        }
      }
      if (changedEntries.isNotEmpty) {
        await _persistProgressList(changedEntries);
      }
      if (!operationRef.mounted || _activeUserId() != userId) {
        return;
      }
      logger(
        'Refreshed ${remoteMap.length} progress entries (persisted ${changedEntries.length} changed) '
        'for user $userId in ${elapsed.elapsedMilliseconds}ms. Retaining $progressCount entries.',
        tag: 'MediaProgressProvider',
        level: InfoLevel.info,
      );
    } catch (e, s) {
      if (!operationRef.mounted || _activeUserId() != userId) {
        return;
      }
      if (_store.userId == userId) {
        _store.startupFetchAttempted = false;
      }
      logger(
        'Progress refresh failed for user $userId. Keeping $progressCount existing entries. Cause: $e\n$s',
        tag: 'MediaProgressProvider',
        level: InfoLevel.error,
      );
      _replaceProgressMap(_mergeProgressMaps(baseMap, _progressByKey));
    }
  }

  Future<MediaProgress?> fetchOrRefreshIndividualProgress(
    String libraryItemId, {
    String? episodeId,
    String? userId,
    bool refreshRemote = true,
  }) async {
    final operationRef = ref;
    final key = _progressKey(libraryItemId, episodeId);
    final existingMap = _progressByKey;
    final effectiveUserId = userId ?? _activeUserId();
    MediaProgress? localProgress = existingMap[key]?.userId == effectiveUserId ? existingMap[key] : null;

    final localMap = await _loadLocalProgressMap(userId: effectiveUserId, itemId: libraryItemId, episodeId: episodeId);
    if (!operationRef.mounted || _activeUserId() != effectiveUserId) {
      return localMap[key] ?? localProgress;
    }
    final currentProgress = _progressByKey[key];
    final cachedProgress = localMap[key];
    if (currentProgress != null && currentProgress.userId == effectiveUserId) {
      localProgress = cachedProgress == null
          ? currentProgress
          : _preferMostRecentProgress(cachedProgress, currentProgress);
    } else {
      localProgress = cachedProgress;
    }
    if (localProgress != null && !_store.deletedProgressKeys.contains(key)) {
      _setProgress(key, localProgress);
    } else if (_store.deletedProgressKeys.contains(key)) {
      localProgress = null;
    }

    if (!refreshRemote) {
      return localProgress;
    }

    final backend = ref.read(activeBackendProvider);
    if (backend == null ||
        effectiveUserId == null ||
        ref.read(activeAccountProvider).value?.localAccountId != effectiveUserId ||
        !backend.capabilities.playback.supportsProgressSync ||
        !ref.read(serverReachabilityProvider)) {
      return localProgress;
    }

    try {
      final record = await backend.progress.fetchItemProgress(itemId: libraryItemId, episodeId: episodeId);
      if (!operationRef.mounted || _activeUserId() != effectiveUserId) {
        return localProgress;
      }
      if (_store.deletedProgressKeys.contains(key)) {
        return null;
      }

      localProgress = _progressByKey[key] ?? localProgress;
      if (record == null || record.progressKey != key) {
        return localProgress;
      }

      final remoteProgress = mediaProgressFromRecord(record, userId: effectiveUserId);
      final resolved = localProgress == null
          ? remoteProgress
          : _preferMostRecentProgress(localProgress, remoteProgress);
      _setProgress(key, resolved);
      await _persistProgress(resolved);
      return resolved;
    } catch (error, stackTrace) {
      logger(
        'Backend item progress refresh failed for $libraryItemId. Keeping local progress. Cause: $error\n$stackTrace',
        tag: 'MediaProgressProvider',
        level: InfoLevel.warning,
      );
      return localProgress;
    }
  }

  Future<MediaProgress?> updateMediaProgress(String libraryItemId, double currentTime, PlaybackSession session) async {
    try {
      final key = _progressKey(libraryItemId, session.episodeId);

      final effectiveUserId = session.userId;
      MediaProgress? updatedProgress = _progressByKey[key];
      if (updatedProgress?.userId != effectiveUserId) {
        updatedProgress = (await _loadLocalProgressMap(userId: effectiveUserId))[key];
      }

      if (updatedProgress == null) {
        updatedProgress = session.toMediaProgress(null, effectiveUserId, 0, 0);
        logger(
          'No existing media progress found for $libraryItemId. Creating.',
          tag: 'MediaProgressProvider',
          level: InfoLevel.warning,
        );
      }
      final double duration = updatedProgress.duration <= 0 ? (session.duration ?? 0) : updatedProgress.duration;
      if (duration <= 0) {
        if (updatedProgress.mediaItemType == MediaItemType.BOOK) {
          var nextLastUpdate = DateTime.now().millisecondsSinceEpoch;
          final previousLastUpdate = updatedProgress.lastUpdate;
          if (previousLastUpdate != null && previousLastUpdate >= nextLastUpdate) {
            nextLastUpdate = previousLastUpdate + 1;
          }
          updatedProgress = updatedProgress.copyWith(
            userId: effectiveUserId,
            currentTime: currentTime,
            lastUpdate: nextLastUpdate,
          );
          if (_activeUserId() == effectiveUserId) _setProgress(key, updatedProgress);
          await _persistProgress(updatedProgress);
          return updatedProgress;
        }

        logger(
          'Invalid duration ($duration) for libraryItemId: $libraryItemId. Skipping update.',
          tag: 'MediaProgressProvider',
          level: InfoLevel.error,
        );
        return null;
      }

      final double progress = (currentTime / duration).clamp(0.0, 1.0);

      var nextLastUpdate = DateTime.now().millisecondsSinceEpoch;
      final previousLastUpdate = updatedProgress.lastUpdate;
      if (previousLastUpdate != null && previousLastUpdate >= nextLastUpdate) {
        nextLastUpdate = previousLastUpdate + 1;
      }

      final isFinished = progress >= 0.999;
      updatedProgress = updatedProgress.copyWith(
        userId: effectiveUserId,
        currentTime: currentTime,
        progress: progress,
        isFinished: isFinished,
        finishedAt: isFinished
            ? (updatedProgress.isFinished ? updatedProgress.finishedAt ?? nextLastUpdate : nextLastUpdate)
            : null,
        lastUpdate: nextLastUpdate,
      );

      if (_activeUserId() == effectiveUserId) _setProgress(key, updatedProgress);
      await _persistProgress(updatedProgress);
      return updatedProgress;
    } catch (e, s) {
      logger(
        'Error updating media progress for $libraryItemId: $e\n$s',
        tag: 'MediaProgressProvider',
        level: InfoLevel.error,
      );
    }
    return null;
  }

  bool applyRemoteProgressUpdate(MediaProgress progress) {
    final key = _progressKeyFromMediaProgress(progress);
    final existingProgress = _progressByKey[key];

    final incomingLastUpdated = _lastUpdatedMillis(progress);
    final existingLastUpdated = _lastUpdatedMillis(existingProgress);
    if (progress.userId != _activeUserId()) {
      return false;
    }

    if (incomingLastUpdated <= existingLastUpdated && existingProgress != null) {
      logger(
        'Ignoring stale remote progress update for key $key '
        '(incoming=$incomingLastUpdated, existing=$existingLastUpdated).',
        tag: 'MediaProgressProvider',
        level: InfoLevel.debug,
      );

      return false;
    }

    _setProgress(key, progress);
    unawaited(_persistProgress(progress));
    return true;
  }

  void applyLocalEbookProgressUpdate({
    required String libraryItemId,
    required String ebookLocation,
    required double ebookProgress,
    String? episodeId,
  }) {
    final key = _progressKey(libraryItemId, episodeId);
    final existingProgress = _progressByKey[key];
    if (existingProgress == null) {
      return;
    }

    var nextLastUpdate = DateTime.now().millisecondsSinceEpoch;
    final previousLastUpdate = existingProgress.lastUpdate;
    if (previousLastUpdate != null && previousLastUpdate >= nextLastUpdate) {
      nextLastUpdate = previousLastUpdate + 1;
    }

    final updatedProgress = existingProgress.copyWith(
      ebookLocation: ebookLocation,
      ebookProgress: ebookProgress,
      lastUpdate: nextLastUpdate,
    );

    _setProgress(key, updatedProgress);
    unawaited(_persistProgress(updatedProgress));
  }

  List<MediaProgress> getAllProgressForLibraryItem(String libraryItemId) {
    return progressForLibraryItem(libraryItemId);
  }
}
