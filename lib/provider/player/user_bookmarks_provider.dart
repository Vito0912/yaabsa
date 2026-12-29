import 'package:backend_abs/api/me/bookmark.dart';
import 'package:backend_core/backend_core.dart'
    show
        BackendBookmarksService,
        BackendNetworkException,
        BackendNotFoundException,
        BackendServerException,
        MediaBookmark;
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/logger.dart';

part 'user_bookmarks_provider.g.dart';

@Riverpod(keepAlive: true)
class UserBookmarksNotifier extends _$UserBookmarksNotifier {
  static const double _timeMatchToleranceSeconds = 0.001;
  static const Uuid _uuid = Uuid();

  String? _activeUserId() {
    final currentUserId = ref.read(currentUserProvider).value?.id;
    if (currentUserId != null && currentUserId.isNotEmpty) {
      return currentUserId;
    }

    final apiUserId = ref.read(absApiProvider)?.user?.id;
    if (apiUserId != null && apiUserId.isNotEmpty) {
      return apiUserId;
    }

    return null;
  }

  String? _normalizeLabel(String? rawLabel) {
    final trimmed = rawLabel?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }
    return trimmed;
  }

  bool _isSameBookmark(MediaBookmark left, MediaBookmark right) {
    if (left.id != null && left.id!.isNotEmpty && right.id != null && right.id!.isNotEmpty) {
      return left.id == right.id;
    }

    if (left.clientId != null && left.clientId!.isNotEmpty && right.clientId != null && right.clientId!.isNotEmpty) {
      return left.clientId == right.clientId;
    }

    return left.supportsOfflineMutations &&
        right.supportsOfflineMutations &&
        left.itemId == right.itemId &&
        (left.timeSeconds - right.timeSeconds).abs() < _timeMatchToleranceSeconds;
  }

  bool _isNotFoundError(Object error) {
    return error is BackendNotFoundException || (error is DioException && error.response?.statusCode == 404);
  }

  bool _isMissingBookmarkForUpdateError(Object error) {
    return _isNotFoundError(error) ||
        error is BackendServerException ||
        (error is DioException && error.response?.statusCode == 500);
  }

  bool _isConnectivityError(Object error) {
    if (error is BackendNetworkException) {
      return true;
    }
    if (error is! DioException) {
      return false;
    }
    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError ||
      DioExceptionType.unknown => true,
      _ => false,
    };
  }

  Future<List<StoredBookmarkSyncEntry>> _pendingEntriesForUser(String userId) async {
    try {
      return await ref.read(appDatabaseProvider).getStoredBookmarkSyncByUser(userId);
    } catch (e, s) {
      logger(
        'Failed to load pending bookmark sync entries for user $userId: $e\n$s',
        tag: 'UserBookmarksProvider',
        level: InfoLevel.warning,
      );
      return <StoredBookmarkSyncEntry>[];
    }
  }

  int _indexMatchingPending(List<MediaBookmark> bookmarks, StoredBookmarkSyncEntry pending) {
    for (var index = 0; index < bookmarks.length; index++) {
      final candidate = bookmarks[index];
      if (candidate.supportsOfflineMutations &&
          candidate.itemId == pending.itemId &&
          candidate.timeSeconds.round() == pending.time) {
        return index;
      }
    }
    return -1;
  }

  List<MediaBookmark> _applyPendingMutations(
    List<MediaBookmark> bookmarks,
    List<StoredBookmarkSyncEntry> pendingEntries,
  ) {
    final merged = List<MediaBookmark>.from(bookmarks);
    final sortedPending = [...pendingEntries]..sort((left, right) => left.updatedAt.compareTo(right.updatedAt));

    for (final pending in sortedPending) {
      if (pending.time <= 0) {
        continue;
      }

      final matchIndex = _indexMatchingPending(merged, pending);
      if (pending.deleted) {
        if (matchIndex >= 0) {
          merged.removeAt(matchIndex);
        }
        continue;
      }

      final title = pending.title?.trim();
      if (title == null || title.isEmpty) {
        continue;
      }

      final existing = matchIndex >= 0 ? merged[matchIndex] : null;
      final updatedBookmark = MediaBookmark(
        id: existing?.id,
        itemId: pending.itemId,
        timeSeconds: existing?.timeSeconds ?? pending.time.toDouble(),
        title: title,
        label: existing?.label,
        clientId: existing?.clientId,
        createdAtEpochMs: existing?.createdAtEpochMs ?? pending.updatedAt.millisecondsSinceEpoch,
      );

      if (matchIndex >= 0) {
        merged[matchIndex] = updatedBookmark;
      } else {
        merged.add(updatedBookmark);
      }
    }

    merged.sort((left, right) {
      final itemCompare = left.itemId.compareTo(right.itemId);
      if (itemCompare != 0) {
        return itemCompare;
      }
      return left.timeSeconds.compareTo(right.timeSeconds);
    });

    return merged;
  }

  Future<void> _queueMutation({
    required String? userId,
    required String itemId,
    required double timeSeconds,
    String? title,
    required bool deleted,
  }) async {
    final roundedTime = timeSeconds.round();
    if (userId == null || roundedTime <= 0) {
      return;
    }

    await ref
        .read(appDatabaseProvider)
        .upsertStoredBookmarkSync(
          userId: userId,
          itemId: itemId,
          time: roundedTime,
          title: title,
          deleted: deleted,
          updatedAt: DateTime.now(),
        );
  }

  Future<void> _clearQueuedEntry({required String? userId, required String itemId, required double timeSeconds}) async {
    final roundedTime = timeSeconds.round();
    if (userId == null || roundedTime <= 0) {
      return;
    }

    await ref.read(appDatabaseProvider).deleteStoredBookmarkSync(userId, itemId, roundedTime);
  }

  void _upsertBookmarkInState(MediaBookmark bookmark) {
    final bookmarks = state.asData?.value ?? const <MediaBookmark>[];
    final updated = <MediaBookmark>[];
    var replaced = false;

    for (final existing in bookmarks) {
      if (_isSameBookmark(existing, bookmark)) {
        if (!replaced) {
          updated.add(bookmark);
          replaced = true;
        }
        continue;
      }
      updated.add(existing);
    }

    if (!replaced) {
      updated.add(bookmark);
    }
    state = AsyncData(updated);
  }

  void _removeBookmarkFromState({
    required String itemId,
    required double timeSeconds,
    String? bookmarkId,
    String? clientId,
  }) {
    final target = MediaBookmark(
      id: bookmarkId,
      itemId: itemId,
      timeSeconds: timeSeconds,
      title: '',
      clientId: clientId,
    );
    final bookmarks = state.asData?.value ?? const <MediaBookmark>[];
    state = AsyncData(bookmarks.where((existing) => !_isSameBookmark(existing, target)).toList(growable: false));
  }

  MediaBookmark _fromAbsBookmark(Bookmark bookmark) {
    return MediaBookmark(
      itemId: bookmark.libraryItemId,
      timeSeconds: bookmark.time.toDouble(),
      title: bookmark.title,
      createdAtEpochMs: bookmark.createdAt,
    );
  }

  @override
  Future<List<MediaBookmark>> build() async {
    final canReachServer = ref.watch(serverReachabilityProvider);
    final user = ref.watch(currentUserProvider).value;
    if (user == null) {
      return const <MediaBookmark>[];
    }

    final localBookmarks = (user.bookmarks ?? const <Bookmark>[]).map(_fromAbsBookmark).toList(growable: false);
    final pendingEntries = await _pendingEntriesForUser(user.id);
    final optimisticLocal = _applyPendingMutations(localBookmarks, pendingEntries);
    state = AsyncData(optimisticLocal);

    if (canReachServer) {
      try {
        await syncPendingMutations(userId: user.id);
      } catch (e, s) {
        logger(
          'Failed to sync pending bookmark mutations during build: $e\n$s',
          tag: 'UserBookmarksProvider',
          level: InfoLevel.warning,
        );
      }
    }

    try {
      return await _fetchBookmarks(userId: user.id);
    } catch (e, s) {
      logger('Failed to fetch bookmarks during build: $e\n$s', tag: 'UserBookmarksProvider', level: InfoLevel.warning);
      return optimisticLocal;
    }
  }

  Future<MediaBookmark> _updateOrCreateRemote(
    BackendBookmarksService service, {
    required String itemId,
    required double timeSeconds,
    required String title,
    String? label,
    String? bookmarkId,
    String? clientId,
    bool clearLabel = false,
  }) async {
    try {
      return await service.updateBookmark(
        itemId: itemId,
        timeSeconds: timeSeconds,
        title: title,
        label: clearLabel ? null : label,
        bookmarkId: bookmarkId,
        clearLabel: clearLabel,
      );
    } catch (error) {
      if (!_isMissingBookmarkForUpdateError(error)) {
        rethrow;
      }

      return service.createBookmark(
        itemId: itemId,
        timeSeconds: timeSeconds,
        title: title,
        label: clearLabel ? null : label,
        clientId: clientId ?? _uuid.v4(),
      );
    }
  }

  Future<void> _syncBackendBookmark(BackendBookmarksService service, StoredBookmarkSyncEntry pending) async {
    final bookmarks = state.asData?.value ?? const <MediaBookmark>[];
    final matchIndex = _indexMatchingPending(bookmarks, pending);
    final existing = matchIndex >= 0 ? bookmarks[matchIndex] : null;
    final timeSeconds = existing?.timeSeconds ?? pending.time.toDouble();

    if (pending.deleted) {
      await service.deleteBookmark(itemId: pending.itemId, timeSeconds: timeSeconds, bookmarkId: existing?.id);
      return;
    }

    final title = pending.title?.trim();
    if (title == null || title.isEmpty) {
      return;
    }

    await _updateOrCreateRemote(
      service,
      itemId: pending.itemId,
      timeSeconds: timeSeconds,
      title: title,
      label: existing?.label,
      bookmarkId: existing?.id,
      clientId: existing?.clientId,
    );
  }

  Future<List<MediaBookmark>> _fetchBookmarks({required String userId}) async {
    final pendingEntries = await _pendingEntriesForUser(userId);
    final localBookmarks = state.asData?.value ?? const <MediaBookmark>[];
    final optimisticLocal = _applyPendingMutations(localBookmarks, pendingEntries);

    if (!ref.read(serverReachabilityProvider)) {
      state = AsyncData(optimisticLocal);
      return optimisticLocal;
    }

    final service = ref.read(activeBackendProvider)?.bookmarks;
    if (service == null) {
      return optimisticLocal;
    }

    final remoteBookmarks = await service.fetchBookmarks();
    if (!ref.mounted || _activeUserId() != userId) {
      return optimisticLocal;
    }

    final merged = _applyPendingMutations(remoteBookmarks, pendingEntries);
    state = AsyncData(merged);
    return merged;
  }

  Future<void> refresh() async {
    final userId = _activeUserId();
    if (userId == null) {
      state = const AsyncData(<MediaBookmark>[]);
      return;
    }

    try {
      await syncPendingMutations(userId: userId);
      await _fetchBookmarks(userId: userId);
    } catch (e, s) {
      logger('Failed to refresh bookmarks: $e\n$s', tag: 'UserBookmarksProvider', level: InfoLevel.error);
    }
  }

  Future<int> syncPendingMutations({String? userId}) async {
    final effectiveUserId = userId ?? _activeUserId();
    final service = ref.read(activeBackendProvider)?.bookmarks;
    if (effectiveUserId == null ||
        effectiveUserId.isEmpty ||
        !ref.read(serverReachabilityProvider) ||
        service == null) {
      return 0;
    }

    final db = ref.read(appDatabaseProvider);
    final pendingEntries = await _pendingEntriesForUser(effectiveUserId);
    if (pendingEntries.isEmpty) {
      return 0;
    }

    final sortedPending = [...pendingEntries]..sort((left, right) => left.updatedAt.compareTo(right.updatedAt));
    var syncedCount = 0;

    for (final pending in sortedPending) {
      if (pending.time <= 0) {
        await db.deleteStoredBookmarkSync(pending.userId, pending.itemId, pending.time);
        continue;
      }

      if (!ref.mounted || _activeUserId() != effectiveUserId) {
        break;
      }

      try {
        await _syncBackendBookmark(service, pending);
        await db.deleteStoredBookmarkSync(pending.userId, pending.itemId, pending.time);
        syncedCount++;
      } catch (e, s) {
        if (_isNotFoundError(e)) {
          await db.deleteStoredBookmarkSync(pending.userId, pending.itemId, pending.time);
          syncedCount++;
          continue;
        }

        logger(
          'Failed to sync pending bookmark mutation for ${pending.itemId}@${pending.time}: $e\n$s',
          tag: 'UserBookmarksProvider',
          level: InfoLevel.warning,
        );
        if (_isConnectivityError(e)) {
          break;
        }
      }
    }

    return syncedCount;
  }

  Future<MediaBookmark?> createBookmark({
    required String itemId,
    required double timeSeconds,
    required String title,
    String? label,
  }) async {
    final trimmedTitle = title.trim();
    if (timeSeconds <= 0 || trimmedTitle.isEmpty) {
      return null;
    }

    final normalizedLabel = _normalizeLabel(label);
    final clientId = _uuid.v4();
    final optimistic = MediaBookmark(
      itemId: itemId,
      timeSeconds: timeSeconds,
      title: trimmedTitle,
      label: normalizedLabel,
      clientId: clientId,
      createdAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );
    _upsertBookmarkInState(optimistic);

    final userId = _activeUserId();
    final service = ref.read(activeBackendProvider)?.bookmarks;
    if (service == null || !ref.read(serverReachabilityProvider)) {
      await _queueMutation(
        userId: userId,
        itemId: itemId,
        timeSeconds: timeSeconds,
        title: trimmedTitle,
        deleted: false,
      );
      return optimistic;
    }

    try {
      final created = await service.createBookmark(
        itemId: itemId,
        timeSeconds: timeSeconds,
        title: trimmedTitle,
        label: normalizedLabel,
        clientId: clientId,
      );
      await _clearQueuedEntry(userId: userId, itemId: itemId, timeSeconds: timeSeconds);
      _upsertBookmarkInState(created);
      return created;
    } catch (e, s) {
      if (_isNotFoundError(e)) {
        await _clearQueuedEntry(userId: userId, itemId: itemId, timeSeconds: timeSeconds);
        _removeBookmarkFromState(itemId: itemId, timeSeconds: timeSeconds, clientId: clientId);
        return null;
      }

      await _queueMutation(
        userId: userId,
        itemId: itemId,
        timeSeconds: timeSeconds,
        title: trimmedTitle,
        deleted: false,
      );
      logger('Failed to create bookmark remotely, keeping queued mutation: $e\n$s', tag: 'UserBookmarksProvider');
      return optimistic;
    }
  }

  Future<MediaBookmark?> updateBookmark({
    required MediaBookmark bookmark,
    required String title,
    String? label,
    bool clearLabel = false,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty || (bookmark.supportsOfflineMutations && bookmark.timeSeconds <= 0)) {
      return null;
    }

    final effectiveLabel = clearLabel ? null : _normalizeLabel(label ?? bookmark.label);
    final userId = _activeUserId();
    final service = ref.read(activeBackendProvider)?.bookmarks;
    final canReachServer = ref.read(serverReachabilityProvider);

    if (!bookmark.supportsOfflineMutations) {
      if (service == null || !canReachServer) {
        return null;
      }

      final updated = await service.updateBookmark(
        itemId: bookmark.itemId,
        timeSeconds: bookmark.timeSeconds,
        title: trimmedTitle,
        bookmarkId: bookmark.id,
      );
      if (ref.mounted && _activeUserId() == userId) {
        _upsertBookmarkInState(updated);
      }
      return updated;
    }

    final optimistic = MediaBookmark(
      id: bookmark.id,
      itemId: bookmark.itemId,
      timeSeconds: bookmark.timeSeconds,
      title: trimmedTitle,
      label: effectiveLabel,
      clientId: bookmark.clientId,
      createdAtEpochMs: bookmark.createdAtEpochMs,
    );
    _upsertBookmarkInState(optimistic);

    if (service == null || !canReachServer) {
      await _queueMutation(
        userId: userId,
        itemId: bookmark.itemId,
        timeSeconds: bookmark.timeSeconds,
        title: trimmedTitle,
        deleted: false,
      );
      return optimistic;
    }

    try {
      final updated = await _updateOrCreateRemote(
        service,
        itemId: bookmark.itemId,
        timeSeconds: bookmark.timeSeconds,
        title: trimmedTitle,
        label: effectiveLabel,
        bookmarkId: bookmark.id,
        clientId: bookmark.clientId,
        clearLabel: clearLabel,
      );
      await _clearQueuedEntry(userId: userId, itemId: bookmark.itemId, timeSeconds: bookmark.timeSeconds);
      _upsertBookmarkInState(updated);
      return updated;
    } catch (e, s) {
      await _queueMutation(
        userId: userId,
        itemId: bookmark.itemId,
        timeSeconds: bookmark.timeSeconds,
        title: trimmedTitle,
        deleted: false,
      );
      logger('Failed to update bookmark remotely, keeping queued mutation: $e\n$s', tag: 'UserBookmarksProvider');
      return optimistic;
    }
  }

  Future<bool> deleteBookmark(MediaBookmark bookmark) async {
    final itemId = bookmark.itemId;
    final timeSeconds = bookmark.timeSeconds;
    final bookmarkId = bookmark.id;
    if (bookmark.supportsOfflineMutations && timeSeconds <= 0) {
      return false;
    }

    final userId = _activeUserId();
    final service = ref.read(activeBackendProvider)?.bookmarks;
    final canReachServer = ref.read(serverReachabilityProvider);
    if (!bookmark.supportsOfflineMutations) {
      if (service == null || !canReachServer) {
        return false;
      }

      try {
        await service.deleteBookmark(itemId: itemId, timeSeconds: timeSeconds, bookmarkId: bookmarkId);
      } on BackendNotFoundException {
        logger('Bookmark was already removed from the server.', tag: 'UserBookmarksProvider', level: InfoLevel.debug);
      }
      if (ref.mounted && _activeUserId() == userId) {
        _removeBookmarkFromState(itemId: itemId, timeSeconds: timeSeconds, bookmarkId: bookmarkId);
      }
      return true;
    }

    _removeBookmarkFromState(itemId: itemId, timeSeconds: timeSeconds, bookmarkId: bookmarkId);

    if (service == null || !canReachServer) {
      await _queueMutation(userId: userId, itemId: itemId, timeSeconds: timeSeconds, deleted: true);
      return true;
    }

    try {
      await service.deleteBookmark(itemId: itemId, timeSeconds: timeSeconds, bookmarkId: bookmarkId);
      await _clearQueuedEntry(userId: userId, itemId: itemId, timeSeconds: timeSeconds);
      return true;
    } catch (e, s) {
      if (_isNotFoundError(e)) {
        await _clearQueuedEntry(userId: userId, itemId: itemId, timeSeconds: timeSeconds);
        return true;
      }

      await _queueMutation(userId: userId, itemId: itemId, timeSeconds: timeSeconds, deleted: true);
      logger('Failed to delete bookmark remotely, keeping queued mutation: $e\n$s', tag: 'UserBookmarksProvider');
      return true;
    }
  }
}
