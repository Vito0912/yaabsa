import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:background_downloader/background_downloader.dart';
import 'package:backend_core/backend_core.dart' show MediaBackend, MediaItem;
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:backend_abs/api/routes/interceptors/bearer_auth_interceptor.dart';
import 'package:backend_abs/api/routes/interceptors/o_auth_interceptor.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/models/download_sidecar.dart';
import 'package:yaabsa/models/download_task_metadata.dart';
import 'package:yaabsa/models/internal_download.dart';
import 'package:yaabsa/models/smart_download.dart';
import 'package:yaabsa/models/queue_source.dart';
import 'package:yaabsa/models/download_file_entry.dart';
import 'package:yaabsa/models/internal_media.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/library/smart_download_provider.dart';
import 'package:yaabsa/util/android_saf.dart';
import 'package:yaabsa/util/audio_file_download_mode.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/util/globals.dart' show audioHandler, isAudioHandlerInitialized;
import 'package:yaabsa/util/download_destination.dart';
import 'package:yaabsa/util/download_source_files.dart';
import 'package:yaabsa/util/interceptors/auth_refresh_interceptor.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/network/dio_factory.dart';
import 'package:yaabsa/util/network/request_headers.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:yaabsa/util/storage_migration.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoDownloadableFilesException implements Exception {
  const NoDownloadableFilesException(this.itemId);

  final String itemId;

  @override
  String toString() => currentAppLocalizations().errorNoDownloadableFiles;
}

class AutomaticDownloadTasks {
  AutomaticDownloadTasks({required this.activeReferences, required this.smartReservations});

  final Set<String> activeReferences;
  final Map<String, int> smartReservations;
}

class _DownloadBatchProgress {
  _DownloadBatchProgress(this.expectedFileCount, {this.item, this.mediaItem});

  int expectedFileCount;
  LibraryItem? item;
  MediaItem? mediaItem;
  Future<String?>? coverStorage;
  final Set<String> completedTaskIds = <String>{};
}

class DownloadHandler {
  final ProviderContainer _ref;
  late final FileDownloader? _downloader;
  late final Future<void> _initialization;
  Future<void>? _settingsUpdate;
  Timer? _taskQueueRefreshTimer;
  Future<void>? _taskQueueRefresh;
  final Map<String, ({String key, Future<bool> future})> _pendingDownloadPersistence = {};
  final Set<String> _preparingDownloads = <String>{};
  final Map<String, TaskRecord> _activeTaskRecords = <String, TaskRecord>{};
  Map<String, TaskRecord>? _taskQueueUpdatesDuringRefresh;
  List<TaskRecord> _taskQueueSnapshot = const <TaskRecord>[];
  final Map<String, int> _completedFileCounts = <String, int>{};
  final Map<String, String> _completedTaskBatchKeys = <String, String>{};
  final Set<String> _handledCompletionTaskIds = <String>{};
  final Map<String, _DownloadBatchProgress> _downloadBatchProgress = <String, _DownloadBatchProgress>{};
  final Map<String, Future<String?>> _coverStorageInFlight = <String, Future<String?>>{};
  final _progressUpdateController = StreamController<TaskProgressUpdate>.broadcast();
  final _taskQueueController = StreamController<List<TaskRecord>>.broadcast();

  Stream<TaskRecord> get dbUpdates => _downloader?.database.updates ?? const Stream.empty();

  Stream<TaskProgressUpdate> get progressUpdateStream => _progressUpdateController.stream;

  Stream<List<TaskRecord>> get taskQueueStream => _taskQueueController.stream;

  List<TaskRecord> get taskQueueSnapshot => _taskQueueSnapshot;

  int completedFilesInBatch(String itemId, {String? episodeId, String? userId}) {
    final resolvedUserId = userId ?? _ref.read(currentUserProvider).value?.id ?? '';
    return _completedFileCounts[_downloadBatchKey(itemId, episodeId, userId: resolvedUserId)] ?? 0;
  }

  Stream<List<TaskRecord>> taskQueueStreamForItem(String itemId, {String? episodeId, String? userId}) async* {
    yield _tasksForItem(_taskQueueSnapshot, itemId, episodeId: episodeId, userId: userId);
    yield* taskQueueStream
        .map((tasks) => _tasksForItem(tasks, itemId, episodeId: episodeId, userId: userId))
        .distinct(_sameTaskRecords);
  }

  Stream<List<TaskRecord>> taskQueueStreamForItemAndEpisodes(String itemId, {String? userId}) async* {
    yield _tasksForItemAndEpisodes(_taskQueueSnapshot, itemId, userId: userId);
    yield* taskQueueStream
        .map((tasks) => _tasksForItemAndEpisodes(tasks, itemId, userId: userId))
        .distinct(_sameTaskRecords);
  }

  DownloadHandler(this._ref) {
    if (kIsWeb) {
      _downloader = null;
      return;
    }
    _downloader = FileDownloader();

    _initialization = _init();

    _ref.listen<AsyncValue<User?>>(currentUserProvider, (previous, next) {
      if (previous?.value?.id == next.value?.id) {
        return;
      }
      unawaited(_applyDownloadSettingsForUser(next.value?.id));
    }, fireImmediately: true);

    _scheduleTaskQueueRefresh();

    dbUpdates.listen(
      (update) async {
        _updateTaskQueueRecord(update);
        _taskQueueUpdatesDuringRefresh?[update.taskId] = update;
        _scheduleTaskQueueRefresh();
        if (update.status != TaskStatus.complete) {
          if (update.status.isNotFinalState) {
            _handledCompletionTaskIds.remove(update.taskId);
          }
          if (update.status == TaskStatus.failed || update.status == TaskStatus.canceled) {
            final metadata = _parseMetaData(update.task.metaData);
            if (metadata != null) {
              _downloadBatchProgress[_downloadBatchKey(metadata.itemId, metadata.episodeId, userId: metadata.userId)]
                      ?.item =
                  null;
            }
            if (update.status == TaskStatus.failed && metadata?.acquisitionOrigin == 'smart') {
              _ref
                  .read(smartDownloadManagerProvider.notifier)
                  .recordAutomaticDownloadFailure(
                    userId: metadata!.userId,
                    itemId: metadata.itemId,
                    episodeId: metadata.episodeId,
                  );
            }
          }
          return;
        }

        if (!_handledCompletionTaskIds.add(update.taskId)) {
          return;
        }
        final metadata = _parseMetaData(update.task.metaData);
        final persistence = _storeCompletedDownload(update);
        if (metadata != null) {
          _pendingDownloadPersistence[update.taskId] = (
            key: '${metadata.userId}::${metadata.itemId}::${metadata.episodeId ?? ''}',
            future: persistence,
          );
        }
        try {
          if (!await persistence) _handledCompletionTaskIds.remove(update.taskId);
        } finally {
          _pendingDownloadPersistence.remove(update.taskId);
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        logger('Download update stream failed: $error\n$stackTrace', tag: 'DownloadHandler', level: InfoLevel.error);
      },
    );

    _downloader!.updates.listen(
      (update) {
        if (update is TaskProgressUpdate) {
          _progressUpdateController.add(update);
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        logger('Download progress stream failed: $error\n$stackTrace', tag: 'DownloadHandler', level: InfoLevel.error);
      },
    );
  }

  Future<void> _init() async {
    if (kIsWeb || _downloader == null) {
      return;
    }
    await _ref.read(settingsManagerProvider.notifier).ensureInitialized();
    await StorageMigration.ensureDefaultMediaMigration(_ref.read(appDatabaseProvider));

    User? user;
    try {
      user = await _ref.read(currentUserProvider.future).timeout(const Duration(seconds: 5));
    } catch (e) {
      logger('Could not resolve the active user before configuring downloads: $e', tag: 'DownloadHandler');
    }

    List<String> ids = [];
    await _downloader.database.allRecordsWithStatus(TaskStatus.failed).then((failedTasks) {
      for (final task in failedTasks) {
        logger(
          'Failed task found: ${task.taskId} with status ${task.status}',
          tag: 'DownloadHandler',
          level: InfoLevel.warning,
        );
        ids.add(task.taskId);
      }
    });
    await _downloader.database.deleteRecordsWithIds(ids);

    await _configureDownloadSettings(user?.id);

    await _downloader.trackTasks();

    await _downloader.start();

    await _refreshTaskQueue();
  }

  Future<void> _configureDownloadSettings(String? userId) async {
    if (kIsWeb || _downloader == null) {
      return;
    }

    final settings = _ref.read(settingsManagerProvider.notifier);
    final maxParallel = settings
        .getUserSetting<int>(userId, SettingKeys.downloadMaxParallel, defaultValue: 3)
        .clamp(1, 10)
        .toInt();
    final onlyOnWifi = settings.getUserSetting<bool>(userId, SettingKeys.downloadOnlyOnWifi, defaultValue: true);

    await _downloader.configure(
      globalConfig: (Config.holdingQueue, (maxParallel, null, 1)),
      androidConfig: !kIsWeb && Platform.isAndroid ? [(Config.runInForeground, Config.always)] : null,
    );
    await _downloader.requireWiFi(
      onlyOnWifi ? RequireWiFi.forAllTasks : RequireWiFi.forNoTasks,
      rescheduleRunningTasks: true,
    );
  }

  Future<void> _applyDownloadSettingsForUser(String? userId) {
    final previous = _settingsUpdate ?? Future<void>.value();
    final next = previous.then((_) async {
      await _initialization;
      try {
        await _configureDownloadSettings(userId);
      } catch (e, s) {
        logger('Could not apply download settings: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.warning);
      }
    });
    _settingsUpdate = next;
    return next;
  }

  /// Re-applies settings after a user changes a download preference.
  Future<void> applyDownloadSettings() {
    return _applyDownloadSettingsForUser(_ref.read(currentUserProvider).value?.id);
  }

  void _scheduleTaskQueueRefresh() {
    if (kIsWeb || _downloader == null) {
      return;
    }

    if (_taskQueueRefreshTimer != null) {
      return;
    }

    _taskQueueRefreshTimer = Timer(const Duration(milliseconds: 100), () {
      _taskQueueRefreshTimer = null;
      _publishTaskQueue();
    });
  }

  Future<void> _refreshTaskQueue() {
    final activeRefresh = _taskQueueRefresh;
    if (activeRefresh != null) {
      return activeRefresh;
    }

    final refresh = _refreshTaskQueueInternal();
    _taskQueueRefresh = refresh;
    return refresh.whenComplete(() {
      if (!identical(_taskQueueRefresh, refresh)) {
        return;
      }

      _taskQueueRefresh = null;
    });
  }

  Future<void> _refreshTaskQueueInternal() async {
    final updates = _taskQueueUpdatesDuringRefresh = <String, TaskRecord>{};
    try {
      final records = await _downloader!.database.allRecords();
      final activeGroups = records
          .where((record) => record.status.isNotFinalState)
          .map((record) => record.group)
          .toSet();
      activeGroups.addAll(updates.values.map((record) => record.group));
      _activeTaskRecords.clear();
      _completedFileCounts.clear();
      _completedTaskBatchKeys.clear();
      for (final record in records) {
        if (record.status.isNotFinalState || activeGroups.contains(record.group)) {
          _updateTaskQueueRecord(record);
        }
      }
      for (final update in updates.values) {
        _updateTaskQueueRecord(update);
      }
      _publishTaskQueue();
    } finally {
      _taskQueueUpdatesDuringRefresh = null;
    }
  }

  void _updateTaskQueueRecord(TaskRecord record) {
    if (record.status.isNotFinalState) {
      _activeTaskRecords[record.taskId] = record;
    } else {
      _activeTaskRecords.remove(record.taskId);
    }
    if (record.status == TaskStatus.complete) {
      if (!_completedTaskBatchKeys.containsKey(record.taskId)) {
        final metadata = _parseMetaData(record.task.metaData);
        final key = _downloadBatchKey(
          metadata?.itemId ?? record.group,
          metadata?.episodeId,
          userId: metadata?.userId ?? '',
        );
        _completedTaskBatchKeys[record.taskId] = key;
        _completedFileCounts.update(key, (count) => count + 1, ifAbsent: () => 1);
      }
    } else {
      final key = _completedTaskBatchKeys.remove(record.taskId);
      if (key != null) {
        final remaining = (_completedFileCounts[key] ?? 1) - 1;
        if (remaining == 0) {
          _completedFileCounts.remove(key);
        } else {
          _completedFileCounts[key] = remaining;
        }
      }
    }
  }

  void _publishTaskQueue() {
    _taskQueueSnapshot = _activeTaskRecords.values.toList(growable: false);
    _taskQueueController.add(_taskQueueSnapshot);
  }

  List<TaskRecord> _tasksForItem(List<TaskRecord> tasks, String itemId, {String? episodeId, String? userId}) {
    final activeUserId = userId ?? _ref.read(currentUserProvider).value?.id;
    return tasks
        .where((task) => taskBelongsToItem(task, itemId, episodeId: episodeId, userId: activeUserId))
        .toList(growable: false);
  }

  List<TaskRecord> _tasksForItemAndEpisodes(List<TaskRecord> tasks, String itemId, {String? userId}) {
    final activeUserId = userId ?? _ref.read(currentUserProvider).value?.id;
    return tasks
        .where((task) {
          if (!task.status.isNotFinalState || task.group != itemId) {
            return false;
          }
          if (activeUserId == null) {
            return true;
          }
          final metadata = _parseMetaData(task.task.metaData);
          return metadata == null || metadata.userId == activeUserId;
        })
        .toList(growable: false);
  }

  bool _sameTaskRecords(List<TaskRecord> left, List<TaskRecord> right) {
    if (left.length != right.length) {
      return false;
    }

    for (var index = 0; index < left.length; index++) {
      final leftTask = left[index];
      final rightTask = right[index];
      if (leftTask.taskId != rightTask.taskId ||
          leftTask.status != rightTask.status ||
          leftTask.progress != rightTask.progress) {
        return false;
      }
    }

    return true;
  }

  Future<bool> cancelTask(String taskId) async {
    if (kIsWeb || _downloader == null) {
      return false;
    }
    final canceled = await _downloader.cancelTaskWithId(taskId);
    await _refreshTaskQueue();
    return canceled;
  }

  Future<bool> cancelDownloadForItem(String itemId, {String? episodeId, String? userId}) async {
    if (kIsWeb || _downloader == null) {
      return false;
    }
    final resolvedUserId = userId ?? _ref.read(currentUserProvider).value?.id;
    if (resolvedUserId == null) {
      return false;
    }
    final records = await _downloader.database.allRecords();
    final taskIds = records
        .where((record) {
          if (!record.status.isNotFinalState) {
            return false;
          }
          final metadata = _parseMetaData(record.task.metaData);
          return metadata != null &&
              metadata.userId == resolvedUserId &&
              metadata.itemId == itemId &&
              metadata.episodeId == episodeId;
        })
        .map((record) => record.taskId)
        .toList(growable: false);
    if (taskIds.isEmpty) {
      await _refreshTaskQueue();
      return false;
    }
    final canceled = await _downloader.cancelTasksWithIds(taskIds);
    await _refreshTaskQueue();
    return canceled;
  }

  Future<int> cancelSmartTasksForProfile(String profileId, {String? userId}) async {
    if (kIsWeb || _downloader == null) {
      return 0;
    }
    final records = await _downloader.database.allRecords();
    var canceled = 0;
    for (final record in records.where((record) => record.status.isNotFinalState)) {
      final metadata = _parseMetaData(record.task.metaData);
      if (metadata?.acquisitionOrigin != 'smart' ||
          (userId != null && metadata?.userId != userId) ||
          metadata?.smartProfileIds.length != 1 ||
          metadata?.smartProfileIds.first != profileId) {
        continue;
      }
      if (await cancelTask(record.task.taskId)) {
        canceled++;
      }
    }
    return canceled;
  }

  Future<int> cancelSmartTasksForReferences({
    required String userId,
    required Set<String> references,
    String? profileId,
  }) async {
    if (kIsWeb || _downloader == null || references.isEmpty) {
      return 0;
    }
    final records = await _downloader.database.allRecords();
    var canceled = 0;
    for (final record in records.where((record) => record.status.isNotFinalState)) {
      final metadata = _parseMetaData(record.task.metaData);
      if (metadata == null ||
          metadata.userId != userId ||
          metadata.acquisitionOrigin != 'smart' ||
          (profileId != null &&
              (metadata.smartProfileIds.length != 1 || metadata.smartProfileIds.first != profileId))) {
        continue;
      }
      final reference = '${metadata.itemId}::${metadata.episodeId ?? ''}';
      if (!references.contains(reference)) {
        continue;
      }
      if (await cancelTask(record.task.taskId)) {
        canceled++;
      }
    }
    return canceled;
  }

  Future<AutomaticDownloadTasks> automaticDownloadTasks(String userId) async {
    final activeReferences = <String>{};
    final reservations = <String, int>{};
    if (kIsWeb || _downloader == null) {
      return AutomaticDownloadTasks(activeReferences: activeReferences, smartReservations: reservations);
    }

    await _initialization;
    final records = await _downloader.database.allRecords();
    for (final record in records.where((record) => record.status.isNotFinalState)) {
      final metadata = _parseMetaData(record.task.metaData);
      if (metadata == null || metadata.userId != userId) {
        continue;
      }

      final reference = '${metadata.itemId}::${metadata.episodeId ?? ''}';
      activeReferences.add(reference);
      if (metadata.acquisitionOrigin != 'smart') {
        continue;
      }

      final estimatedBytes = metadata.estimatedBytes ?? 0;
      final current = reservations[reference] ?? 0;
      reservations[reference] = estimatedBytes > current ? estimatedBytes : current;
    }

    return AutomaticDownloadTasks(activeReferences: activeReferences, smartReservations: reservations);
  }

  Future<Map<String, int>> activeSmartDownloadReservations(String userId) async {
    return (await automaticDownloadTasks(userId)).smartReservations;
  }

  bool taskBelongsToItem(TaskRecord task, String itemId, {String? episodeId, String? userId}) {
    if (!task.status.isNotFinalState) {
      return false;
    }

    final metadata = _parseMetaData(task.task.metaData);
    if (metadata != null) {
      if (metadata.itemId != itemId || metadata.episodeId != episodeId) {
        return false;
      }
      if (userId != null && metadata.userId != userId) {
        return false;
      }
      return true;
    }

    if (task.group != itemId) {
      return false;
    }

    final normalizedItemId = itemId.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    final normalizedEpisodeId = (episodeId ?? 'item').replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    final legacyPrefix = '${normalizedItemId}_${normalizedEpisodeId}_';
    if (userId != null) {
      final scopedPrefix = '${_sanitizedUserPrefix(userId)}_$legacyPrefix';
      if (task.taskId.startsWith(scopedPrefix)) {
        return true;
      }
    }
    return task.taskId.startsWith(legacyPrefix);
  }

  Future<bool> hasActiveTask(String itemId, {String? episodeId, String? userId}) async {
    if (kIsWeb || _downloader == null) {
      return false;
    }
    final activeUserId = userId ?? _ref.read(currentUserProvider).value?.id;
    final records = await _downloader.database.allRecords();
    return records.any((task) {
      if (!task.status.isNotFinalState) {
        return false;
      }
      return taskBelongsToItem(task, itemId, episodeId: episodeId, userId: activeUserId);
    });
  }

  String _sanitizedUserPrefix(String userId) {
    return userId.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
  }

  String _downloadBatchKey(String itemId, String? episodeId, {required String userId}) {
    return '${_sanitizedUserPrefix(userId)}::$itemId::${episodeId ?? ''}';
  }

  bool _isFinalFileInDownloadBatch(DownloadTaskMetadata metadata, String taskId) {
    final expectedFileCount = metadata.expectedFileCount;
    final key = _downloadBatchKey(metadata.itemId, metadata.episodeId, userId: metadata.userId);
    if (expectedFileCount <= 1) {
      _downloadBatchProgress.remove(key);
      return true;
    }

    final progress = _downloadBatchProgress.putIfAbsent(key, () => _DownloadBatchProgress(expectedFileCount));
    if (expectedFileCount > progress.expectedFileCount) {
      progress.expectedFileCount = expectedFileCount;
    }
    progress.completedTaskIds.add(taskId);

    if (progress.completedTaskIds.length < progress.expectedFileCount) {
      return false;
    }

    _downloadBatchProgress.remove(key);
    return true;
  }

  Future<void> prepareAutomaticDownloads() async {
    await _initialization;
    await _ensureNotificationPermissionForDownloads();
  }

  Future<void> _ensureNotificationPermissionForDownloads({bool requestPermission = true}) async {
    if (kIsWeb || _downloader == null || (!Platform.isAndroid && !Platform.isIOS)) {
      return;
    }

    final permissionType = PermissionType.notifications;
    var status = await _downloader.permissions.status(permissionType);
    if (status == PermissionStatus.granted || status == PermissionStatus.partial) {
      return;
    }

    if (!requestPermission) {
      throw Exception(currentAppLocalizations().errorNotificationsPermissionRequired);
    }

    if (await _downloader.permissions.shouldShowRationale(permissionType)) {
      logger(
        'Notification permission rationale should be shown before requesting downloads notifications.',
        tag: 'DownloadHandler',
        level: InfoLevel.info,
      );
    }

    status = await _downloader.permissions.request(permissionType);
    if (status == PermissionStatus.granted || status == PermissionStatus.partial) {
      return;
    }

    throw Exception(currentAppLocalizations().errorNotificationsPermissionRequired);
  }

  Future<void> downloadFile(
    String itemId, {
    String? episodeId,
    String? downloadType,
    AudioFileDownloadMode audioFileMode = AudioFileDownloadMode.all,
    int? audioFileCount,
    Set<String>? fileInodes,
    String acquisitionOrigin = 'manual',
    List<String> smartProfileIds = const <String>[],
    int? estimatedBytes,
    String? requiredUserId,
    bool requestNotificationPermission = true,
  }) async {
    final userId = _ref.read(currentUserProvider).value?.id;
    final key = '$userId::$itemId::${episodeId ?? ''}';
    if (!_preparingDownloads.add(key)) return;
    try {
      await _downloadFile(
        itemId,
        episodeId: episodeId,
        downloadType: downloadType,
        audioFileMode: audioFileMode,
        audioFileCount: audioFileCount,
        fileInodes: fileInodes,
        acquisitionOrigin: acquisitionOrigin,
        smartProfileIds: smartProfileIds,
        estimatedBytes: estimatedBytes,
        requiredUserId: requiredUserId,
        requestNotificationPermission: requestNotificationPermission,
      );
    } finally {
      _preparingDownloads.remove(key);
    }
  }

  Future<void> _downloadFile(
    String itemId, {
    String? episodeId,
    String? downloadType,
    AudioFileDownloadMode audioFileMode = AudioFileDownloadMode.all,
    int? audioFileCount,
    Set<String>? fileInodes,
    String acquisitionOrigin = 'manual',
    List<String> smartProfileIds = const <String>[],
    int? estimatedBytes,
    String? requiredUserId,
    bool requestNotificationPermission = true,
  }) async {
    if (kIsWeb || _downloader == null) {
      throw UnsupportedError(currentAppLocalizations().errorDownloadsUnavailableWeb);
    }
    await _initialization;
    final User? user = _ref.read(currentUserProvider).value;
    if (user == null) {
      throw Exception(currentAppLocalizations().errorUserRequired);
    }
    if (requiredUserId != null && user.id != requiredUserId) {
      throw StateError(currentAppLocalizations().errorDownloadSessionChanged);
    }

    if (await hasActiveTask(itemId, episodeId: episodeId, userId: user.id)) {
      return;
    }

    final activeBackend = _ref.read(activeBackendProvider);
    if (activeBackend != null && activeBackend.downloads != null && _ref.read(absApiProvider) == null) {
      await _downloadFileFromBackend(
        backend: activeBackend,
        itemId: itemId,
        user: user,
        episodeId: episodeId,
        acquisitionOrigin: acquisitionOrigin,
        smartProfileIds: smartProfileIds,
        requestNotificationPermission: requestNotificationPermission,
      );
      return;
    }

    final persistenceKey = '${user.id}::$itemId::${episodeId ?? ''}';
    await Future.wait(
      _pendingDownloadPersistence.values.where((entry) => entry.key == persistenceKey).map((entry) => entry.future),
    );
    final existingDownload = await _ref
        .read(appDatabaseProvider)
        .getStoredDownload(itemId, user.id, episodeId: episodeId);
    LibraryItem? item = _ref.read(libraryItemProvider(itemId)).asData?.value ?? existingDownload?.item;
    if (item == null) {
      try {
        item = await _ref.read(libraryItemProvider(itemId).future);
      } catch (_) {
        // Keep fallback null and throw the existing not-found error below.
      }
    }

    if (item == null) {
      throw Exception(currentAppLocalizations().errorDownloadMediaNotFound);
    }
    if (item.hasIssue) {
      final issueLabel = item.issueLabel;
      final message = issueLabel == null || issueLabel.trim().isEmpty
          ? currentAppLocalizations().errorDownloadMediaUnavailable
          : currentAppLocalizations().errorDownloadMediaIssue(issueLabel);
      throw StateError(message);
    }

    final resolvedItem = item;

    if (resolvedItem.mediaType == 'podcast' && episodeId == null) {
      throw Exception(currentAppLocalizations().errorPodcastEpisodeRequired);
    }

    if (_ref.read(currentUserProvider).value?.id != user.id) {
      throw StateError(currentAppLocalizations().errorDownloadSessionChanged);
    }

    final effectiveDownloadType = downloadType ?? _defaultDownloadType(resolvedItem, user.id);
    final onlyOnWifi = _ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<bool>(user.id, SettingKeys.downloadOnlyOnWifi, defaultValue: true);

    final sourceFiles = collectDownloadSourceFiles(
      resolvedItem,
      episodeId: episodeId,
      downloadType: effectiveDownloadType,
    );
    if (sourceFiles.isEmpty) {
      throw NoDownloadableFilesException(itemId);
    }
    final orderedSourceFiles = await _orderAudioDownloadFiles(
      sourceFiles,
      itemId: itemId,
      userId: user.id,
      mode: episodeId == null ? audioFileMode : AudioFileDownloadMode.all,
      fileCount: audioFileCount,
    );
    final downloadedKeys = existingDownload == null
        ? <String>{}
        : await _ref.read(appDatabaseProvider).downloadedFileKeys(existingDownload, userId: user.id);
    final downloadedIndices = existingDownload?.tracks.map((track) => track.index).toSet() ?? <int>{};
    final auxiliaryNames = _downloadedAuxiliaryNames(existingDownload);
    orderedSourceFiles.removeWhere(
      (source) =>
          (fileInodes != null && !fileInodes.contains(source.ino)) ||
          _sourceIsDownloaded(
            source,
            user.id,
            resolvedItem.id,
            episodeId,
            downloadedKeys,
            downloadedIndices,
            auxiliaryNames,
          ),
    );
    if (orderedSourceFiles.isEmpty) return;
    await _ensureNotificationPermissionForDownloads(requestPermission: requestNotificationPermission);
    final expectedFileCount = orderedSourceFiles.length;
    final actualSourceBytes = orderedSourceFiles.fold<int>(0, (total, source) => total + (source.size ?? 0));
    final effectiveEstimatedBytes = actualSourceBytes > (estimatedBytes ?? 0) ? actualSourceBytes : estimatedBytes;

    final server = user.server;
    if (server == null || server.url.isEmpty) {
      throw Exception(currentAppLocalizations().errorServerUnavailable);
    }

    final authToken = user.preferredAuthToken;
    if (authToken == null || authToken.isEmpty) {
      throw Exception(currentAppLocalizations().errorAuthenticationRequired);
    }
    final requestHeaders = buildRequestHeaders(serverHeaders: server.headers, bearerToken: authToken);

    final String customDownloadLocation = _ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<String>(user.id, SettingKeys.downloadPath, defaultValue: '');

    DownloadTaskDestination? existingDestination;
    if (existingDownload?.downloadBasePath != null && existingDownload!.numberOfDownloadedFiles > 0) {
      final storedPaths = [
        ...existingDownload.tracks.map((track) => track.url).whereType<String>(),
        ...existingDownload.auxiliaryFilePaths,
      ];
      for (final path in storedPaths) {
        final uri = Uri.tryParse(path);
        if (uri != null && (uri.scheme.isEmpty || uri.scheme == 'file')) {
          final localPath = uri.scheme == 'file' ? uri.toFilePath(windows: Platform.isWindows) : path;
          if (!p.isAbsolute(localPath)) continue;
          existingDestination = DownloadTaskDestination.path(
            baseDirectory: BaseDirectory.root,
            directory: p.dirname(localPath),
            storageBasePath: existingDownload.downloadBasePath,
          );
          break;
        }
      }
    }

    final destination =
        existingDestination ??
        await resolveDownloadTaskDestination(_downloader, customDownloadLocation, resolvedItem.id);
    final List<Task> downloadTasks = <Task>[];
    for (final (sourceOrder, source) in orderedSourceFiles.indexed) {
      final taskId = _taskIdFor(source.ino, resolvedItem.id, episodeId, userId: user.id);
      final filename = sanitizeDownloadFilename(
        source.filename,
        fileIndex: source.fileIndex,
        fallbackExtension: source.extension,
      );
      final metaData = jsonEncode(
        DownloadTaskMetadata(
          itemId: resolvedItem.id,
          userId: user.id,
          episodeId: episodeId,
          track: source.track,
          expectedFileCount: expectedFileCount,
          fileInode: source.ino,
          fileIndex: source.fileIndex,
          fileKind: source.fileKind,
          fileName: filename,
          fileMimeType: source.mimeType,
          saf: destination.saf,
          downloadBasePath: destination.storageBasePath,
          libraryId: resolvedItem.libraryId,
          serverUrl: server.url,
          serverHost: server.host,
          serverPort: server.port,
          serverSsl: server.ssl,
          title: resolvedItem.title,
          downloadType: effectiveDownloadType,
          acquisitionOrigin: acquisitionOrigin,
          smartProfileIds: smartProfileIds,
          estimatedBytes: effectiveEstimatedBytes,
        ).toJson(),
      );

      final downloadUrl = '${server.url}/api/items/${resolvedItem.id}/file/${source.ino}/download';

      if (destination.usesUriTask) {
        downloadTasks.add(
          await _buildUriDownloadTask(
            destination: destination,
            item: resolvedItem,
            source: source,
            taskId: taskId,
            filename: filename,
            requestHeaders: requestHeaders,
            metaData: metaData,
            downloadUrl: downloadUrl,
            requiresWifi: onlyOnWifi,
            creationTime: DateTime.now().add(Duration(milliseconds: sourceOrder)),
          ),
        );
        continue;
      }

      downloadTasks.add(
        DownloadTask(
          group: resolvedItem.id,
          taskId: taskId,
          url: downloadUrl,
          filename: filename,
          displayName: resolvedItem.title,
          headers: requestHeaders,
          baseDirectory: destination.baseDirectory!,
          directory: destination.directory!,
          updates: Updates.statusAndProgress,
          metaData: metaData,
          retries: 3,
          allowPause: true,
          requiresWiFi: onlyOnWifi,
          creationTime: DateTime.now().add(Duration(milliseconds: sourceOrder)),
        ),
      );
    }

    final notificationGroupId = _notificationGroupId(itemId, episodeId);
    if (downloadTasks.length == 1) {
      _downloader.configureNotificationForGroup(
        resolvedItem.id,
        running: TaskNotification(
          currentAppLocalizations().downloadNotificationRunningTitle('{displayName}'),
          currentAppLocalizations().downloadNotificationSingleRunningBody(
            '{progress}',
            '{timeRemaining}',
            '{networkSpeed}',
            '{filename}',
          ),
        ),
        complete: TaskNotification(
          currentAppLocalizations().statusDownloadComplete,
          currentAppLocalizations().downloadNotificationCompleteBody('{displayName}', '{filename}'),
        ),
        canceled: TaskNotification(
          currentAppLocalizations().statusDownloadCanceled,
          currentAppLocalizations().downloadNotificationCanceledBody('{displayName}', '{filename}'),
        ),
        error: TaskNotification(
          currentAppLocalizations().statusDownloadFailed,
          currentAppLocalizations().downloadNotificationFailedBody('{displayName}', '{filename}'),
        ),
        paused: TaskNotification(
          currentAppLocalizations().statusDownloadPaused,
          currentAppLocalizations().downloadNotificationPausedBody('{displayName}', '{progress}', '{networkSpeed}'),
        ),
        progressBar: true,
        tapOpensFile: false,
      );
    } else {
      _downloader.configureNotificationForGroup(
        resolvedItem.id,
        running: TaskNotification(
          currentAppLocalizations().downloadNotificationRunningTitle('{displayName}'),
          currentAppLocalizations().downloadNotificationBatchRunningBody('{numFinished}', '{numTotal}', '{progress}'),
        ),
        complete: TaskNotification(
          currentAppLocalizations().statusDownloadComplete,
          currentAppLocalizations().downloadNotificationBatchCompleteBody('{displayName}'),
        ),
        canceled: TaskNotification(
          currentAppLocalizations().statusDownloadCanceled,
          currentAppLocalizations().downloadNotificationBatchCanceledBody('{displayName}'),
        ),
        error: TaskNotification(
          currentAppLocalizations().statusDownloadFailed,
          currentAppLocalizations().downloadNotificationBatchFailedBody('{displayName}'),
        ),
        paused: TaskNotification(
          currentAppLocalizations().statusDownloadPaused,
          currentAppLocalizations().downloadNotificationBatchPausedBody('{displayName}', '{progress}'),
        ),
        progressBar: true,
        tapOpensFile: false,
        groupNotificationId: notificationGroupId,
      );
    }

    if (_ref.read(currentUserProvider).value?.id != user.id) {
      throw StateError(currentAppLocalizations().errorDownloadSessionChanged);
    }

    Episode? episode;
    if (episodeId != null) {
      for (final candidate in resolvedItem.media?.podcastMedia?.episodes ?? const <Episode>[]) {
        if (candidate.id == episodeId) {
          episode = candidate;
          break;
        }
      }
    }
    await _ref
        .read(appDatabaseProvider)
        .ensureStoredDownloadEntry(
          itemId: itemId,
          userId: user.id,
          episodeId: episodeId,
          download: InternalDownload(
            item: resolvedItem,
            episode: episode,
            tracks: const <InternalTrack>[],
            expectedFileCount: sourceFiles.length,
            saf: destination.saf,
            downloadBasePath: destination.storageBasePath,
            downloadType: effectiveDownloadType,
            downloadOrigin: acquisitionOrigin,
            smartProfileIds: smartProfileIds,
            managedBytes: effectiveEstimatedBytes,
          ),
        );
    final batchKey = _downloadBatchKey(itemId, episodeId, userId: user.id);
    _downloadBatchProgress[batchKey] = _DownloadBatchProgress(expectedFileCount, item: resolvedItem);
    final enqueueResults = await _downloader.enqueueAll(downloadTasks);
    final queuedTasks = enqueueResults.where((result) => result).length;
    if (queuedTasks == 0) {
      _downloadBatchProgress.remove(batchKey);
      throw Exception(currentAppLocalizations().errorDownloadQueueUnavailable);
    }
    if (queuedTasks != downloadTasks.length) {
      for (var index = 0; index < enqueueResults.length; index++) {
        if (enqueueResults[index]) {
          await _downloader.cancelTaskWithId(downloadTasks[index].taskId);
        }
      }
      _downloadBatchProgress.remove(batchKey);
      logger(
        'Only $queuedTasks/${downloadTasks.length} download task(s) were queued for item $itemId. '
        'The partial batch was canceled.',
        tag: 'DownloadHandler',
        level: InfoLevel.warning,
      );
      _scheduleTaskQueueRefresh();
      throw Exception(currentAppLocalizations().errorDownloadQueueIncomplete);
    }

    _scheduleTaskQueueRefresh();
  }

  Set<String> _downloadedAuxiliaryNames(InternalDownload? download) {
    return {
      for (final path in download?.auxiliaryFilePaths ?? const <String>[]) p.basename(Uri.tryParse(path)?.path ?? path),
    };
  }

  bool _sourceIsDownloaded(
    DownloadSourceFile source,
    String userId,
    String itemId,
    String? episodeId,
    Set<String> downloadedKeys,
    Set<int> downloadedIndices,
    Set<String> auxiliaryNames,
  ) {
    if (downloadedKeys.contains(_taskIdFor(source.ino, itemId, episodeId, userId: userId)) ||
        downloadedKeys.contains(_legacyTaskIdFor(source.ino, itemId, episodeId))) {
      return true;
    }
    if (source.track != null) return downloadedIndices.contains(source.track!.index);
    return auxiliaryNames.contains(
      sanitizeDownloadFilename(source.filename, fileIndex: source.fileIndex, fallbackExtension: source.extension),
    );
  }

  Future<List<DownloadFileEntry>> downloadFiles(InternalDownload download, {required String userId}) async {
    final item = download.item;
    if (item == null) return const <DownloadFileEntry>[];
    final downloadedKeys = await _ref.read(appDatabaseProvider).downloadedFileKeys(download, userId: userId);
    final indices = download.tracks.map((track) => track.index).toSet();
    final auxiliaryNames = _downloadedAuxiliaryNames(download);
    final sources = collectDownloadSourceFiles(
      item,
      episodeId: download.episode?.id,
      downloadType: download.downloadType,
    );
    final audio = sources.where((source) => source.track != null).toList()
      ..sort((left, right) => left.fileIndex.compareTo(right.fileIndex));
    return [
      for (final source in [...audio, ...sources.where((source) => source.track == null)])
        DownloadFileEntry(
          inode: source.ino,
          name: source.filename,
          kind: source.fileKind,
          size: source.size,
          audioIndex: source.track?.index,
          downloaded: _sourceIsDownloaded(
            source,
            userId,
            item.id,
            download.episode?.id,
            downloadedKeys,
            indices,
            auxiliaryNames,
          ),
        ),
    ];
  }

  Future<List<DownloadSourceFile>> _orderAudioDownloadFiles(
    List<DownloadSourceFile> sources, {
    required String itemId,
    required String userId,
    required AudioFileDownloadMode mode,
    int? fileCount,
  }) async {
    final audio = sources.where((source) => source.track != null).toList()
      ..sort((left, right) => left.track!.index.compareTo(right.track!.index));
    final other = sources.where((source) => source.track == null).toList();
    if (audio.isEmpty || mode == AudioFileDownloadMode.all) return [...audio, ...other];

    final progress = await _ref
        .read(mediaProgressProvider.notifier)
        .fetchOrRefreshIndividualProgress(itemId, userId: userId);
    var position = progress?.isFinished == true ? 0.0 : (progress?.currentTime ?? 0.0);
    if (isAudioHandlerInitialized &&
        audioHandler.currentMediaItem?.itemId == itemId &&
        audioHandler.currentMediaItem?.episodeId == null) {
      position = audioHandler.position.inMicroseconds / Duration.microsecondsPerSecond;
    }
    var current = audio.indexWhere((source) => position < (source.track!.end ?? 0));
    if (current < 0) current = audio.length - 1;
    if (mode == AudioFileDownloadMode.custom) {
      if (fileCount == null || fileCount < 1) {
        throw ArgumentError.value(fileCount, 'audioFileCount', currentAppLocalizations().errorAudioFileCountRequired);
      }
      final end = (current + fileCount).clamp(0, audio.length);
      return [...audio.sublist(current, end), ...other.where((source) => source.fileKind == 'ebook')];
    }
    return [...audio.skip(current), ...audio.take(current), ...other];
  }

  Future<int?> estimateDownloadBytes(String itemId, {String? episodeId, String downloadType = 'both'}) async {
    LibraryItem? item = _ref.read(libraryItemProvider(itemId)).asData?.value;
    if (item == null) {
      try {
        item = await _ref.read(libraryItemProvider(itemId).future);
      } catch (_) {
        return null;
      }
    }
    if (item == null) {
      return null;
    }
    final sources = collectDownloadSourceFiles(item, episodeId: episodeId, downloadType: downloadType);
    final total = sources.fold<int>(0, (sum, source) => sum + (source.size ?? 0));
    return total > 0 ? total : null;
  }

  Future<UriDownloadTask> _buildUriDownloadTask({
    required DownloadTaskDestination destination,
    required LibraryItem item,
    required DownloadSourceFile source,
    required String taskId,
    required String filename,
    required Map<String, String> requestHeaders,
    required String metaData,
    required String downloadUrl,
    required bool requiresWifi,
    required DateTime creationTime,
  }) async {
    final baseTask = UriDownloadTask(
      group: item.id,
      taskId: taskId,
      url: downloadUrl,
      filename: filename,
      displayName: item.title,
      headers: requestHeaders,
      updates: Updates.statusAndProgress,
      metaData: metaData,
      retries: 3,
      allowPause: true,
      requiresWiFi: requiresWifi,
      creationTime: creationTime,
      directoryUri: destination.directoryUri!,
    );

    if (!_supportsAndroidSafPreparedFiles(destination)) {
      return baseTask;
    }

    final preparedFileUri = await AndroidSafHelper.prepareDownloadFile(
      rootTreeUri: destination.directoryUri!,
      relativeDirectory: item.id,
      filename: filename,
      mimeType: source.mimeType,
    );

    if (preparedFileUri == null) {
      throw Exception(currentAppLocalizations().errorSafFolderUnavailable);
    }

    final taskJson = Map<String, dynamic>.from(baseTask.toJson())
      ..['filename'] = AndroidSafHelper.packFilenameWithUri(filename, preparedFileUri);
    return UriDownloadTask.fromJson(taskJson);
  }

  bool _supportsAndroidSafPreparedFiles(DownloadTaskDestination destination) {
    final directoryUri = destination.directoryUri;
    return !kIsWeb && Platform.isAndroid && destination.saf && directoryUri != null && directoryUri.scheme == 'content';
  }

  Future<MediaItem?> _resolveMediaItemForCompletedDownload({
    required DownloadTaskMetadata metaData,
    required _DownloadBatchProgress batch,
  }) async {
    if (batch.mediaItem != null) {
      return batch.mediaItem;
    }

    final db = _ref.read(appDatabaseProvider);
    final existing = await db.getStoredDownload(
      metaData.itemId,
      metaData.userId,
      episodeId: metaData.episodeId,
      allowIncomplete: true,
    );
    if (existing?.mediaItem != null) {
      return existing!.mediaItem;
    }

    final backend = _ref.read(activeBackendProvider);
    if (backend != null) {
      try {
        return await backend.libraries.getItemDetails(metaData.itemId);
      } catch (e, s) {
        logger(
          'Could not resolve media item ${metaData.itemId} from backend: $e\n$s',
          tag: 'DownloadHandler',
          level: InfoLevel.warning,
        );
      }
    }

    return null;
  }

  Future<void> _downloadFileFromBackend({
    required MediaBackend backend,
    required String itemId,
    required User user,
    String? episodeId,
    required String acquisitionOrigin,
    required List<String> smartProfileIds,
    required bool requestNotificationPermission,
  }) async {
    final downloadsService = backend.downloads;
    if (downloadsService == null || _downloader == null) {
      throw UnsupportedError(currentAppLocalizations().errorDownloadsUnavailableWeb);
    }

    final mediaItem = await backend.libraries.getItemDetails(itemId);
    final descriptors = await downloadsService.resolveDownloadFiles(itemId: itemId, episodeId: episodeId);
    if (descriptors.isEmpty) {
      throw NoDownloadableFilesException(itemId);
    }

    await _ensureNotificationPermissionForDownloads(requestPermission: requestNotificationPermission);
    final onlyOnWifi = _ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<bool>(user.id, SettingKeys.downloadOnlyOnWifi, defaultValue: true);
    final customDownloadLocation = _ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<String>(user.id, SettingKeys.downloadPath, defaultValue: '');
    final destination = await resolveDownloadTaskDestination(_downloader, customDownloadLocation, mediaItem.id);
    final tracks = mediaItem.audio?.tracks ?? const [];
    final server = user.server;
    final baseHeaders = buildRequestHeaders(serverHeaders: server?.headers);
    final downloadTasks = <Task>[];

    for (final (index, descriptor) in descriptors.indexed) {
      final matchingTrack = index < tracks.length ? tracks[index] : null;
      final extension = p.extension(descriptor.fileName).replaceFirst('.', '');
      final filename = sanitizeDownloadFilename(
        descriptor.fileName,
        fileIndex: index,
        fallbackExtension: extension.isNotEmpty ? extension : 'mp3',
      );
      final taskId = _taskIdFor(descriptor.fileId, mediaItem.id, episodeId, userId: user.id);
      final metaData = jsonEncode(
        DownloadTaskMetadata(
          itemId: mediaItem.id,
          userId: user.id,
          episodeId: episodeId,
          backendType: backend.typeId.value,
          track: matchingTrack == null
              ? InternalTrack(
                  index: index,
                  duration: 0,
                  url: descriptor.downloadUri,
                  mimeType: descriptor.mimeType ?? 'audio/mpeg',
                )
              : InternalTrack(
                  index: matchingTrack.index,
                  duration: matchingTrack.durationSeconds,
                  url: descriptor.downloadUri,
                  mimeType: matchingTrack.mimeType ?? descriptor.mimeType ?? 'audio/mpeg',
                  start: matchingTrack.startOffsetSeconds,
                  end: matchingTrack.startOffsetSeconds + matchingTrack.durationSeconds,
                ),
          expectedFileCount: descriptors.length,
          fileInode: descriptor.fileId,
          fileIndex: index,
          fileKind: 'audio',
          fileName: filename,
          fileMimeType: descriptor.mimeType,
          saf: destination.saf,
          downloadBasePath: destination.storageBasePath,
          libraryId: mediaItem.libraryId,
          serverUrl: server?.url,
          serverHost: server?.host,
          serverPort: server?.port,
          serverSsl: server?.ssl,
          title: mediaItem.title,
          downloadType: 'audiobook',
          acquisitionOrigin: acquisitionOrigin,
          smartProfileIds: smartProfileIds,
          estimatedBytes: descriptor.sizeBytes,
        ).toJson(),
      );

      final mergedHeaders = <String, String>{...baseHeaders, ...descriptor.headers};
      downloadTasks.add(
        DownloadTask(
          group: mediaItem.id,
          taskId: taskId,
          url: descriptor.downloadUri,
          filename: filename,
          displayName: mediaItem.title,
          headers: mergedHeaders,
          baseDirectory: destination.baseDirectory!,
          directory: destination.directory!,
          updates: Updates.statusAndProgress,
          metaData: metaData,
          retries: 3,
          allowPause: true,
          requiresWiFi: onlyOnWifi,
          creationTime: DateTime.now().add(Duration(milliseconds: index)),
        ),
      );
    }

    final batchKey = _downloadBatchKey(mediaItem.id, episodeId, userId: user.id);
    _downloadBatchProgress[batchKey] = _DownloadBatchProgress(descriptors.length, mediaItem: mediaItem);
    await _downloader.enqueueAll(downloadTasks);
  }

  Future<LibraryItem?> _resolveItemForCompletedDownload({
    required DownloadTaskMetadata metaData,
    required _DownloadBatchProgress batch,
  }) async {
    if (batch.item != null) {
      return batch.item;
    }

    final db = _ref.read(appDatabaseProvider);
    final existing = await db.getStoredDownload(
      metaData.itemId,
      metaData.userId,
      episodeId: metaData.episodeId,
      allowIncomplete: true,
    );
    if (existing?.item != null) {
      return existing!.item;
    }

    final activeUserId = _ref.read(currentUserProvider).value?.id;
    if (activeUserId == metaData.userId) {
      final cached = _ref.read(libraryItemProvider(metaData.itemId)).asData?.value;
      if (cached != null) {
        return cached;
      }
      try {
        return await _ref.read(libraryItemProvider(metaData.itemId).future);
      } catch (e, s) {
        logger(
          'Could not resolve library item ${metaData.itemId} for active user: $e\n$s',
          tag: 'DownloadHandler',
          level: InfoLevel.warning,
        );
        return null;
      }
    }

    final owner = await _resolveUserForDownload(metaData.userId);
    final token = owner?.preferredAuthToken;
    final server = owner?.server;
    if (owner == null || token == null || server == null) {
      return null;
    }

    final bearer = BearerAuthInterceptor();
    final oauth = OAuthInterceptor();
    final api = ABSApi(
      dio: createNativeDio(
        options: BaseOptions(
          baseUrl: server.url,
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 15),
          headers: server.headers,
        ),
      ),
      interceptors: [
        bearer,
        oauth,
        AuthRefreshInterceptor(
          _ref,
          ownerUserId: owner.id,
          expectedServerUrl: server.externalUrl,
          bearerAuthInterceptor: bearer,
          oAuthInterceptor: oauth,
        ),
      ],
      basePathOverride: server.url,
      user: owner,
    )..setBearerAuth('BearerAuth', token);

    try {
      final response = await api.getLibraryItemApi().getLibraryItem(itemId: metaData.itemId);
      return response.data;
    } catch (e, s) {
      logger(
        'Could not resolve library item ${metaData.itemId} for owner ${metaData.userId}: $e\n$s',
        tag: 'DownloadHandler',
        level: InfoLevel.warning,
      );
      return null;
    } finally {
      api.dio.close(force: true);
    }
  }

  Future<int?> _resolveLocalFileSize(Uri? fileUri) async {
    final file = _trackFileFromUri(fileUri);
    if (file == null) {
      return null;
    }
    try {
      if (await file.exists()) {
        return await file.length();
      }
    } catch (_) {}
    return null;
  }

  Future<bool> _storeCompletedDownload(TaskRecord update) async {
    try {
      await _initialization;
      final parsedMetaData = _parseMetaData(update.task.metaData);
      if (parsedMetaData == null) {
        return false;
      }

      final batch = _downloadBatchProgress.putIfAbsent(
        _downloadBatchKey(parsedMetaData.itemId, parsedMetaData.episodeId, userId: parsedMetaData.userId),
        () => _DownloadBatchProgress(parsedMetaData.expectedFileCount),
      );

      final storedTrackUrl = await _resolveStoredTrackUrl(update.task);
      if (storedTrackUrl == null) {
        logger(
          'Skipping completed task ${update.task.taskId} because no stored track URL could be resolved.',
          tag: 'DownloadHandler',
          level: InfoLevel.warning,
        );
        return false;
      }

      final trackUri = _trackUriFromStoredUrl(storedTrackUrl);
      final actualFileSize = await _resolveLocalFileSize(trackUri);

      await _writeFileSidecar(
        fileUri: trackUri,
        item: batch.item,
        episode: null,
        metaData: parsedMetaData,
        coverPath: null,
        fileSize: actualFileSize,
      );

      final item = await _resolveItemForCompletedDownload(metaData: parsedMetaData, batch: batch);

      Episode? resolvedEpisode;
      if (item != null && parsedMetaData.episodeId != null) {
        final episodes = item.media?.podcastMedia?.episodes;
        if (episodes != null) {
          for (final episode in episodes) {
            if (episode.id == parsedMetaData.episodeId) {
              resolvedEpisode = episode;
              break;
            }
          }
        }
      }

      if (item == null && resolvedEpisode == null) {
        final nonAbsType = parsedMetaData.backendType;
        if (nonAbsType != null && nonAbsType != 'abs') {
          final mediaItem = await _resolveMediaItemForCompletedDownload(metaData: parsedMetaData, batch: batch);
          if (mediaItem == null) {
            logger(
              'Deferring non-ABS download indexing for ${parsedMetaData.itemId} because media metadata is unavailable.',
              tag: 'DownloadHandler',
              level: InfoLevel.warning,
            );
            return false;
          }

          batch.mediaItem = mediaItem;
          final storedTrackPath = await storeDownloadPath(storedTrackUrl, parsedMetaData.downloadBasePath);
          final downloadedTrack = parsedMetaData.track?.copyWith(url: storedTrackPath);
          final completedDownload = InternalDownload(
            item: null,
            episode: null,
            mediaItem: mediaItem,
            backendType: nonAbsType,
            saf: parsedMetaData.saf,
            downloadBasePath: parsedMetaData.downloadBasePath,
            tracks: downloadedTrack == null ? const <InternalTrack>[] : <InternalTrack>[downloadedTrack],
            expectedFileCount: parsedMetaData.expectedFileCount,
            auxiliaryFilePaths: downloadedTrack == null
                ? <String>[storedTrackPath ?? storedTrackUrl]
                : const <String>[],
            downloadType: parsedMetaData.downloadType,
          );

          await _ref
              .read(appDatabaseProvider)
              .addOrUpdateStoredDownloadFile(
                itemId: parsedMetaData.itemId,
                userId: parsedMetaData.userId,
                episodeId: parsedMetaData.episodeId,
                fileKey: update.task.taskId,
                download: completedDownload,
                downloadOrigin: parsedMetaData.acquisitionOrigin,
                smartProfileIds: parsedMetaData.smartProfileIds,
                managedBytes: parsedMetaData.estimatedBytes,
                completedAt: DateTime.now().millisecondsSinceEpoch,
              );
          return true;
        }

        logger(
          'Deferring download indexing for ${parsedMetaData.itemId} because item metadata is unavailable; kept recovery sidecar on disk.',
          tag: 'DownloadHandler',
          level: InfoLevel.warning,
        );
        return false;
      }
      batch.item = item;

      final storedTrackPath = await storeDownloadPath(storedTrackUrl, parsedMetaData.downloadBasePath);
      final downloadedTrack = parsedMetaData.track?.copyWith(url: storedTrackPath);
      final auxiliaryFilePaths = downloadedTrack == null
          ? <String>[storedTrackPath ?? storedTrackUrl]
          : const <String>[];

      final completedDownload = InternalDownload(
        item: item,
        episode: resolvedEpisode,
        saf: parsedMetaData.saf,
        downloadBasePath: parsedMetaData.downloadBasePath,
        tracks: downloadedTrack == null ? const <InternalTrack>[] : <InternalTrack>[downloadedTrack],
        expectedFileCount: item == null
            ? parsedMetaData.expectedFileCount
            : collectDownloadSourceFiles(
                item,
                episodeId: parsedMetaData.episodeId,
                downloadType: parsedMetaData.downloadType,
              ).length,
        auxiliaryFilePaths: auxiliaryFilePaths,
        downloadType: parsedMetaData.downloadType,
      );

      logger(
        'Download complete for item ${parsedMetaData.itemId}, episode ${parsedMetaData.episodeId}, file ${parsedMetaData.fileName ?? parsedMetaData.fileInode}',
        tag: 'DownloadHandler',
      );

      await _ref
          .read(appDatabaseProvider)
          .addOrUpdateStoredDownloadFile(
            itemId: parsedMetaData.itemId,
            userId: parsedMetaData.userId,
            episodeId: parsedMetaData.episodeId,
            fileKey: update.task.taskId,
            download: completedDownload,
            downloadOrigin: parsedMetaData.acquisitionOrigin,
            smartProfileIds: parsedMetaData.smartProfileIds,
            managedBytes: parsedMetaData.estimatedBytes,
            completedAt: DateTime.now().millisecondsSinceEpoch,
          );
      if (_isFinalFileInDownloadBatch(parsedMetaData, update.task.taskId)) {
        _ref
            .read(smartDownloadManagerProvider.notifier)
            .requestReconcile(reason: 'download completed', refreshSources: false);
        final smartProfiles = _ref.read(smartDownloadManagerProvider).profiles;
        final profileIds = parsedMetaData.smartProfileIds.toSet();
        final isListeningDownload = smartProfiles.any((profile) {
          if (!profile.enabled || !profileIds.contains(profile.id)) {
            return false;
          }

          return profile.sources.any((source) => source.type == MediaSourceType.listeningThreshold);
        });

        if (isAudioHandlerInitialized && isListeningDownload) {
          unawaited(audioHandler.useDownloadedAudio(parsedMetaData.itemId, parsedMetaData.userId));
        }
      }

      final resolvedUser = await _resolveUserForDownload(parsedMetaData.userId);
      final coverPath = await (batch.coverStorage ??= _storeCoverLocallyOnce(
        item: item,
        user: resolvedUser,
        trackUri: trackUri,
        metaData: parsedMetaData,
      ));
      final sidecarPath = await _writeFileSidecar(
        fileUri: trackUri,
        item: item,
        episode: resolvedEpisode,
        metaData: parsedMetaData,
        coverPath: coverPath,
        fileSize: actualFileSize,
      );
      final storedCoverPath = await storeDownloadPath(coverPath, parsedMetaData.downloadBasePath);
      final storedSidecarPath = await storeDownloadPath(sidecarPath, parsedMetaData.downloadBasePath);
      if (storedCoverPath != null || storedSidecarPath != null) {
        await _ref
            .read(appDatabaseProvider)
            .updateStoredDownloadAssets(
              itemId: parsedMetaData.itemId,
              userId: parsedMetaData.userId,
              episodeId: parsedMetaData.episodeId,
              fileKey: update.task.taskId,
              coverPath: storedCoverPath,
              sidecarPath: storedSidecarPath,
            );
      }
      return true;
    } catch (e, s) {
      logger('Failed to persist completed download: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.error);
      return false;
    }
  }

  Future<bool> deleteDownloadedFile(InternalDownload download, String inode, {required String userId}) async {
    final item = download.item;
    if (item == null || _ref.read(currentUserProvider).value?.id != userId) return false;
    final sources = collectDownloadSourceFiles(
      item,
      episodeId: download.episode?.id,
      downloadType: download.downloadType,
    );
    final matches = sources.where((source) => source.ino == inode);
    if (matches.isEmpty) return false;
    final source = matches.first;
    final db = _ref.read(appDatabaseProvider);
    var location = await db.downloadFileLocation(
      download,
      userId: userId,
      fileKey: _taskIdFor(inode, item.id, download.episode?.id, userId: userId),
      audioIndex: source.track?.index,
      filename: sanitizeDownloadFilename(
        source.filename,
        fileIndex: source.fileIndex,
        fallbackExtension: source.extension,
      ),
    );
    location ??= await db.downloadFileLocation(
      download,
      userId: userId,
      fileKey: _legacyTaskIdFor(inode, item.id, download.episode?.id),
      audioIndex: source.track?.index,
      filename: sanitizeDownloadFilename(
        source.filename,
        fileIndex: source.fileIndex,
        fallbackExtension: source.extension,
      ),
    );
    if (location == null) return false;
    final uri = _trackUriFromStoredUrl(location.path);
    if (uri == null || !await _deleteTrackedFileUri(uri)) return false;
    final sidecar = _trackUriFromStoredUrl(location.sidecarPath);
    if (sidecar != null) {
      try {
        await _deleteTrackedFileUri(sidecar);
      } catch (error) {
        logger('Could not delete file sidecar: $error', tag: 'DownloadHandler', level: InfoLevel.warning);
      }
    }
    await db.removeStoredDownloadFile(download, userId: userId, location: location, audioIndex: source.track?.index);
    return true;
  }

  Future<DeleteStoredDownloadResult> deleteDownloadedItem(InternalDownload download, {required String userId}) async {
    final itemId = download.item?.id ?? download.episode?.libraryItemId;
    if (itemId == null) {
      throw Exception(currentAppLocalizations().errorDownloadMediaNotFound);
    }

    final episodeId = download.episode?.id;
    await cancelDownloadForItem(itemId, episodeId: episodeId, userId: userId);
    final persistenceKey = '$userId::$itemId::${episodeId ?? ''}';
    await Future.wait(
      _pendingDownloadPersistence.values.where((entry) => entry.key == persistenceKey).map((entry) => entry.future),
    );
    final db = _ref.read(appDatabaseProvider);
    final latestDownload = await db.getStoredDownload(itemId, userId, episodeId: episodeId, allowIncomplete: true);
    download = latestDownload ?? download;
    _downloadBatchProgress.remove(_downloadBatchKey(itemId, episodeId, userId: userId));

    final mediaUris = <Uri>{};
    for (final track in download.tracks) {
      final parsedUri = _trackUriFromStoredUrl(track.url);
      if (parsedUri != null) {
        mediaUris.add(parsedUri);
      }
    }
    for (final auxiliaryPath in download.auxiliaryFilePaths) {
      final parsedUri = _trackUriFromStoredUrl(auxiliaryPath);
      if (parsedUri != null) {
        mediaUris.add(parsedUri);
      }
    }

    final sidecarUris = <Uri>{};
    for (final sidecarPath in download.sidecarPaths) {
      final parsedUri = _trackUriFromStoredUrl(sidecarPath);
      if (parsedUri != null) {
        sidecarUris.add(parsedUri);
      }
    }

    final parsedCoverUri = _trackUriFromStoredUrl(download.coverPath);
    var deleteCover = false;
    if (parsedCoverUri != null && download.coverPath != null) {
      final referencedElsewhere = await db.isCoverPathReferencedByOtherDownload(
        coverPath: download.coverPath!,
        userId: userId,
        itemId: itemId,
        episodeId: episodeId,
      );
      deleteCover = !referencedElsewhere;
    }

    final totalAttempts = mediaUris.length + sidecarUris.length + (deleteCover ? 1 : 0);
    logger(
      'Deleting local download files for item $itemId (episode: ${episodeId ?? 'none'}) with $totalAttempts file target(s).',
      tag: 'DownloadHandler',
      level: InfoLevel.warning,
    );

    var deletedFiles = 0;
    var failedFiles = 0;
    final deletedPaths = <String>{};
    final failedMediaIdentifiers = <String>{};

    void recordDeletedUri(Uri uri) {
      deletedPaths.add(uri.toString());
      if (uri.scheme == 'file') {
        try {
          deletedPaths.add(File.fromUri(uri).path);
        } catch (_) {}
      }
    }

    for (final mediaUri in mediaUris) {
      try {
        final deleted = await _deleteTrackedFileUri(mediaUri);
        if (deleted) {
          deletedFiles++;
          recordDeletedUri(mediaUri);
        } else {
          failedFiles++;
          failedMediaIdentifiers.add(normalizeDownloadFileIdentifier(mediaUri.toString()));
          logger('Could not delete downloaded media file: $mediaUri', tag: 'DownloadHandler', level: InfoLevel.warning);
        }
      } catch (e, s) {
        failedFiles++;
        failedMediaIdentifiers.add(normalizeDownloadFileIdentifier(mediaUri.toString()));
        logger('Failed to delete media URI $mediaUri: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.warning);
      }
    }

    for (final sidecarUri in sidecarUris) {
      final sidecarId = normalizeDownloadFileIdentifier(sidecarUri.toString());
      final sidecarBase = sidecarId.endsWith('.yaabsa.json')
          ? sidecarId.substring(0, sidecarId.length - '.yaabsa.json'.length)
          : sidecarId;
      final belongsToFailedMedia = failedMediaIdentifiers.any(
        (failed) => failed == sidecarBase || p.basename(failed) == p.basename(sidecarBase),
      );
      if (belongsToFailedMedia) {
        continue;
      }

      try {
        final deleted = await _deleteTrackedFileUri(sidecarUri);
        if (deleted) {
          deletedFiles++;
          recordDeletedUri(sidecarUri);
        } else {
          failedFiles++;
          logger('Could not delete sidecar file: $sidecarUri', tag: 'DownloadHandler', level: InfoLevel.warning);
        }
      } catch (e, s) {
        failedFiles++;
        logger('Failed to delete sidecar URI $sidecarUri: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.warning);
      }
    }

    var coverDeleted = false;
    if (deleteCover && parsedCoverUri != null && failedFiles == 0) {
      try {
        final deleted = await _deleteTrackedFileUri(parsedCoverUri);
        if (deleted) {
          deletedFiles++;
          coverDeleted = true;
          recordDeletedUri(parsedCoverUri);
        } else {
          failedFiles++;
          logger('Could not delete cover file: $parsedCoverUri', tag: 'DownloadHandler', level: InfoLevel.warning);
        }
      } catch (e, s) {
        failedFiles++;
        logger('Failed to delete cover URI $parsedCoverUri: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.warning);
      }
    }

    if (failedFiles == 0) {
      await db.deleteStoredDownload(itemId, userId, episodeId: episodeId);
    } else if (deletedPaths.isNotEmpty || coverDeleted) {
      await db.removeStoredDownloadFilesByPaths(
        itemId: itemId,
        userId: userId,
        episodeId: episodeId,
        deletedPaths: deletedPaths,
        clearCover: coverDeleted,
      );
    }

    return DeleteStoredDownloadResult(
      itemId: itemId,
      episodeId: episodeId,
      attemptedFiles: totalAttempts,
      deletedFiles: deletedFiles,
      failedFiles: failedFiles,
    );
  }

  Future<bool> _deleteTrackedFileUri(Uri originalUri) async {
    if (kIsWeb || _downloader == null) {
      return false;
    }
    Uri targetUri = originalUri;

    if (originalUri.scheme == 'content') {
      targetUri =
          await _downloader.uri.activate(originalUri).timeout(const Duration(seconds: 8), onTimeout: () => null) ??
          originalUri;
    }

    if (targetUri.scheme == 'file') {
      try {
        final file = File.fromUri(targetUri);
        if (!await file.exists()) {
          logger('File already deleted: $targetUri', tag: 'DownloadHandler', level: InfoLevel.warning);
          return true;
        }
        await file.delete();
        return true;
      } catch (_) {
        return false;
      }
    }

    final deleted = await _downloader.uri
        .deleteFile(targetUri)
        .timeout(const Duration(seconds: 8), onTimeout: () => false);
    return deleted;
  }

  Future<User?> _resolveUserForDownload(String userId) async {
    final activeUser = _ref.read(currentUserProvider).value;
    if (activeUser != null && activeUser.id == userId) {
      return activeUser;
    }

    try {
      return await _ref.read(appDatabaseProvider).getStoredUser(userId);
    } catch (e, s) {
      logger(
        'Failed to resolve stored user $userId for download metadata: $e\n$s',
        tag: 'DownloadHandler',
        level: InfoLevel.warning,
      );
      return null;
    }
  }

  File? _trackFileFromUri(Uri? trackUri) {
    if (trackUri == null || trackUri.scheme != 'file') {
      return null;
    }

    try {
      return File.fromUri(trackUri);
    } catch (_) {
      return null;
    }
  }

  Future<String?> _storeCoverLocallyOnce({
    required LibraryItem? item,
    required User? user,
    required Uri? trackUri,
    required DownloadTaskMetadata metaData,
  }) {
    final key = '${metaData.userId}\u0000${metaData.itemId}\u0000${metaData.downloadBasePath ?? ''}';
    final existing = _coverStorageInFlight[key];
    if (existing != null) {
      return existing;
    }

    final future = _storeCoverLocally(item: item, user: user, trackUri: trackUri, metaData: metaData);
    _coverStorageInFlight[key] = future;
    unawaited(
      future.then<void>(
        (_) {
          if (identical(_coverStorageInFlight[key], future)) {
            _coverStorageInFlight.remove(key);
          }
        },
        onError: (Object error, StackTrace stackTrace) {
          if (identical(_coverStorageInFlight[key], future)) {
            _coverStorageInFlight.remove(key);
          }
        },
      ),
    );
    return future;
  }

  Future<String?> _storeCoverLocally({
    required LibraryItem? item,
    required User? user,
    required Uri? trackUri,
    required DownloadTaskMetadata metaData,
  }) async {
    if (item == null || !item.hasCover || user == null) {
      return null;
    }

    final safRootUri = _resolveAndroidSafRootUri(trackUri: trackUri, userId: metaData.userId);
    if (!kIsWeb && Platform.isAndroid && metaData.saf && trackUri?.scheme == 'content' && safRootUri != null) {
      final coverBytes = await _downloadCoverBytes(user: user, itemId: item.id);
      if (coverBytes == null || coverBytes.isEmpty) {
        return null;
      }

      final extension = _coverExtensionFor(item, coverBytes: coverBytes);
      final coverUri = await AndroidSafHelper.prepareDownloadFile(
        rootTreeUri: safRootUri,
        relativeDirectory: metaData.itemId,
        filename: 'cover$extension',
        mimeType: mimeTypeForDownloadExtension(extension),
      );
      if (coverUri == null) {
        return null;
      }

      final saved = await _writeBytesToUri(coverUri, coverBytes);
      return saved ? coverUri.toString() : null;
    }

    final trackFile = _trackFileFromUri(trackUri);
    if (trackFile == null) {
      return null;
    }

    final itemDirectory = trackFile.parent;
    final existingCover = _findExistingCoverInDirectory(itemDirectory.path);
    if (existingCover != null) {
      return existingCover;
    }

    final coverBytes = await _downloadCoverBytes(user: user, itemId: item.id);
    if (coverBytes == null || coverBytes.isEmpty) {
      return null;
    }

    final extension = _coverExtensionFor(item, coverBytes: coverBytes);
    final coverFile = File(p.join(itemDirectory.path, 'cover$extension'));

    try {
      await coverFile.parent.create(recursive: true);
      await coverFile.writeAsBytes(coverBytes, flush: true);
      return coverFile.path;
    } catch (e, s) {
      logger('Failed to store cover for item ${item.id}: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.warning);
      return null;
    }
  }

  String? _findExistingCoverInDirectory(String directoryPath) {
    const candidates = <String>['cover.jpg', 'cover.jpeg', 'cover.png', 'cover.webp'];
    for (final filename in candidates) {
      final candidate = File(p.join(directoryPath, filename));
      if (candidate.existsSync()) {
        return candidate.path;
      }
    }
    return null;
  }

  String _coverExtensionFor(LibraryItem item, {required Uint8List coverBytes}) {
    final fromCoverPath = p.extension(item.coverPath ?? '').toLowerCase();
    if (fromCoverPath == '.jpg' || fromCoverPath == '.jpeg' || fromCoverPath == '.png' || fromCoverPath == '.webp') {
      return fromCoverPath;
    }

    if (coverBytes.length >= 12 &&
        coverBytes[0] == 0x52 &&
        coverBytes[1] == 0x49 &&
        coverBytes[2] == 0x46 &&
        coverBytes[3] == 0x46 &&
        coverBytes[8] == 0x57 &&
        coverBytes[9] == 0x45 &&
        coverBytes[10] == 0x42 &&
        coverBytes[11] == 0x50) {
      return '.webp';
    }

    if (coverBytes.length >= 8 &&
        coverBytes[0] == 0x89 &&
        coverBytes[1] == 0x50 &&
        coverBytes[2] == 0x4E &&
        coverBytes[3] == 0x47) {
      return '.png';
    }

    return '.jpg';
  }

  Future<Uint8List?> _downloadCoverBytes({required User user, required String itemId}) async {
    final server = user.server;
    final authToken = user.preferredAuthToken;
    if (server == null || authToken == null || authToken.isEmpty) {
      return null;
    }
    final requestHeaders = buildRequestHeaders(serverHeaders: server.headers, bearerToken: authToken);

    final client = HttpClient();
    try {
      final uri = Uri.parse('${server.url}/api/items/$itemId/cover');
      final request = await client.getUrl(uri);
      for (final entry in requestHeaders.entries) {
        request.headers.set(entry.key, entry.value);
      }
      final response = await request.close();

      if (response.statusCode < 200 || response.statusCode >= 300) {
        logger(
          'Cover download failed for item $itemId with status ${response.statusCode}',
          tag: 'DownloadHandler',
          level: InfoLevel.warning,
        );
        return null;
      }

      final bytesBuilder = BytesBuilder(copy: false);
      await for (final chunk in response) {
        bytesBuilder.add(chunk);
      }
      return bytesBuilder.toBytes();
    } catch (e, s) {
      logger('Failed to download cover for item $itemId: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.warning);
      return null;
    } finally {
      client.close(force: true);
    }
  }

  Future<String?> _writeFileSidecar({
    required Uri? fileUri,
    required LibraryItem? item,
    required Episode? episode,
    required DownloadTaskMetadata metaData,
    required String? coverPath,
    int? fileSize,
  }) async {
    final downloadedFileName = _resolveDownloadedFileName(fileUri: fileUri, metaData: metaData);
    final sanitizedCover = coverPath == null ? null : p.basename(Uri.tryParse(coverPath)?.path ?? coverPath);

    final payload = DownloadSidecar(
      schemaVersion: 2,
      itemId: metaData.itemId,
      episodeId: metaData.episodeId,
      libraryId: metaData.libraryId ?? item?.libraryId,
      userId: metaData.userId,
      serverId: computeDownloadServerId(
        serverUrl: metaData.serverUrl,
        serverHost: metaData.serverHost,
        serverPort: metaData.serverPort,
        serverSsl: metaData.serverSsl,
      ),
      serverUrl: metaData.serverUrl,
      serverHost: metaData.serverHost,
      serverPort: metaData.serverPort,
      serverSsl: metaData.serverSsl,
      title: metaData.title ?? episode?.title ?? item?.title,
      backendType: metaData.backendType,
      fileInode: metaData.fileInode,
      fileId: metaData.fileInode.isNotEmpty ? metaData.fileInode : null,
      fileIndex: metaData.fileIndex,
      fileKind: metaData.fileKind,
      fileName: downloadedFileName,
      fileMimeType: metaData.fileMimeType ?? metaData.track?.mimeType,
      coverPath: sanitizedCover,
      createdAtEpochMs: DateTime.now().millisecondsSinceEpoch,
      downloadType: metaData.downloadType,
      expectedFileCount: item == null
          ? metaData.expectedFileCount
          : collectDownloadSourceFiles(item, episodeId: metaData.episodeId, downloadType: metaData.downloadType).length,
      fileSize: fileSize,
      track: metaData.track?.copyWith(url: null),
      itemSnapshot: item?.toJson(),
      episodeSnapshot: episode?.toJson(),
    );

    final encodedPayload = jsonEncode(payload.toJson());
    final safRootUri = _resolveAndroidSafRootUri(trackUri: fileUri, userId: metaData.userId);
    if (!kIsWeb && Platform.isAndroid && metaData.saf && fileUri?.scheme == 'content' && safRootUri != null) {
      final sidecarFilename = '$downloadedFileName.yaabsa.json';
      final sidecarUri = await AndroidSafHelper.prepareDownloadFile(
        rootTreeUri: safRootUri,
        relativeDirectory: metaData.itemId,
        filename: sidecarFilename,
        mimeType: 'application/json',
      );
      if (sidecarUri == null) {
        return null;
      }

      final saved = await _writeBytesToUri(sidecarUri, Uint8List.fromList(utf8.encode(encodedPayload)));
      return saved ? sidecarUri.toString() : null;
    }

    final downloadedFile = _trackFileFromUri(fileUri);
    if (downloadedFile == null) {
      return null;
    }

    final sidecarFile = File('${downloadedFile.path}.yaabsa.json');
    final tempSidecarFile = File('${sidecarFile.path}.tmp');

    try {
      await sidecarFile.parent.create(recursive: true);
      await tempSidecarFile.writeAsString(encodedPayload, flush: true);
      await tempSidecarFile.rename(sidecarFile.path);
      return sidecarFile.path;
    } catch (e, s) {
      try {
        if (await tempSidecarFile.exists()) {
          await tempSidecarFile.delete();
        }
      } catch (_) {}
      logger(
        'Failed to write sidecar for file ${metaData.fileName ?? metaData.fileInode} of item ${metaData.itemId}: $e\n$s',
        tag: 'DownloadHandler',
        level: InfoLevel.warning,
      );
      return null;
    }
  }

  Uri? _resolveAndroidSafRootUri({required Uri? trackUri, required String userId}) {
    final fromTrack = _deriveAndroidSafRootFromTrackUri(trackUri);
    if (fromTrack != null) {
      return fromTrack;
    }
    return _resolveAndroidSafRootUriForUser(userId);
  }

  Uri? _deriveAndroidSafRootFromTrackUri(Uri? trackUri) {
    if (kIsWeb || !Platform.isAndroid || trackUri == null || trackUri.scheme != 'content') {
      return null;
    }

    final path = trackUri.path;
    final treeMarker = '/tree/';
    final documentMarker = '/document/';
    final treeIndex = path.indexOf(treeMarker);
    if (treeIndex < 0) {
      return null;
    }

    final treeIdStart = treeIndex + treeMarker.length;
    final documentIndex = path.indexOf(documentMarker, treeIdStart);
    if (documentIndex < 0 || documentIndex <= treeIdStart) {
      return null;
    }

    final encodedTreeId = path.substring(treeIdStart, documentIndex);
    if (encodedTreeId.isEmpty) {
      return null;
    }

    return trackUri.replace(path: '/tree/$encodedTreeId/document/$encodedTreeId');
  }

  Uri? _resolveAndroidSafRootUriForUser(String userId) {
    if (kIsWeb || !Platform.isAndroid) {
      return null;
    }

    final rawLocation = _ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<String>(userId, SettingKeys.downloadPath, defaultValue: '');
    final parsed = parseDownloadLocationSetting(rawLocation);
    if (parsed == null || parsed.scheme != 'content') {
      return null;
    }
    return parsed;
  }

  String _resolveDownloadedFileName({required Uri? fileUri, required DownloadTaskMetadata metaData}) {
    if (fileUri?.scheme == 'file') {
      final fromUri = p.basename(fileUri?.path ?? '');
      if (fromUri.isNotEmpty && fromUri != '.') {
        return fromUri;
      }
    }

    final fromMetaData = (metaData.fileName ?? '').trim();
    if (fromMetaData.isNotEmpty) {
      return fromMetaData;
    }

    final fromInode = metaData.fileInode.trim();
    if (fromInode.isNotEmpty) {
      return fromInode;
    }

    return 'download_${metaData.fileIndex + 1}';
  }

  Future<bool> _writeBytesToUri(Uri destinationUri, Uint8List bytes) async {
    if (kIsWeb || _downloader == null) {
      return false;
    }
    final tempFile = File(
      p.join(
        Directory.systemTemp.path,
        'yaabsa_saf_${DateTime.now().microsecondsSinceEpoch}_${destinationUri.hashCode}.tmp',
      ),
    );

    try {
      await tempFile.parent.create(recursive: true);
      await tempFile.writeAsBytes(bytes, flush: true);
      final copiedUri = await _downloader.uri.copyFile(tempFile.uri, destinationUri);
      return copiedUri != null;
    } catch (e, s) {
      logger('Failed to write bytes to URI $destinationUri: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.warning);
      return false;
    } finally {
      try {
        if (await tempFile.exists()) {
          await tempFile.delete();
        }
      } catch (_) {}
    }
  }

  Uri? _trackUriFromStoredUrl(String? rawUrl) {
    if (rawUrl == null) {
      return null;
    }

    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    if (!kIsWeb && Platform.isWindows && RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(trimmed)) {
      return Uri.file(trimmed, windows: true);
    }

    final parsed = Uri.tryParse(trimmed);
    if (parsed == null) {
      return null;
    }

    if (parsed.scheme.isEmpty) {
      return Uri.file(trimmed, windows: !kIsWeb && Platform.isWindows);
    }

    return parsed;
  }

  DownloadTaskMetadata? _parseMetaData(String rawMetaData) {
    try {
      final decoded = jsonDecode(rawMetaData);
      if (decoded is Map) {
        final metadata = DownloadTaskMetadata.fromJson(Map<String, dynamic>.from(decoded));
        final profileIds = metadata.smartProfileIds
            .map((id) {
              return normalizeSmartDownloadProfileId(id, metadata.userId);
            })
            .toSet()
            .toList(growable: false);

        return metadata.copyWith(smartProfileIds: profileIds);
      }

      if (decoded is! List<dynamic> || decoded.length < 4) {
        throw const FormatException('Invalid metadata payload for completed task');
      }

      final itemId = decoded[0] as String?;
      final userId = decoded[1] as String?;
      final episodeId = decoded[2] as String?;
      final trackJson = decoded[3];
      final saf = decoded.length > 4 && decoded[4] == true;

      if (itemId == null || userId == null) {
        throw const FormatException('Metadata payload contains invalid fields');
      }

      final track = trackJson is Map ? InternalTrack.fromJson(Map<String, dynamic>.from(trackJson)) : null;

      return DownloadTaskMetadata(
        itemId: itemId,
        userId: userId,
        episodeId: episodeId,
        track: track,
        expectedFileCount: 1,
        fileInode: '',
        fileIndex: track?.index ?? 0,
        fileKind: track == null ? 'file' : 'audio',
        fileName: null,
        fileMimeType: track?.mimeType,
        saf: saf,
        libraryId: decoded.length > 5 ? decoded[5] as String? : null,
        serverUrl: decoded.length > 6 ? decoded[6] as String? : null,
        serverHost: decoded.length > 7 ? decoded[7] as String? : null,
        serverPort: decoded.length > 8 && decoded[8] is num ? (decoded[8] as num).toInt() : null,
        serverSsl: decoded.length > 9 && decoded[9] is bool ? decoded[9] as bool : null,
        title: decoded.length > 10 ? decoded[10] as String? : null,
      );
    } catch (e, s) {
      logger('Could not parse completed task metadata: $e\n$s', tag: 'DownloadHandler', level: InfoLevel.warning);
      return null;
    }
  }

  Future<String?> _resolveStoredTrackUrl(Task task) async {
    if (task is UriTask) {
      final uriTask = task as UriTask;
      if (uriTask.fileUri != null) {
        return uriTask.fileUri.toString();
      }
    }

    try {
      return await task.filePath();
    } catch (e, s) {
      logger(
        'Could not resolve file path for task ${task.taskId}: $e\n$s',
        tag: 'DownloadHandler',
        level: InfoLevel.warning,
      );
      return null;
    }
  }

  String _legacyTaskIdFor(String fileInode, String itemId, String? episodeId) {
    final raw = '${itemId}_${episodeId ?? 'item'}_$fileInode';
    return raw.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
  }

  String _taskIdFor(String fileInode, String itemId, String? episodeId, {required String userId}) {
    return '${_sanitizedUserPrefix(userId)}_${_legacyTaskIdFor(fileInode, itemId, episodeId)}';
  }

  String _notificationGroupId(String itemId, String? episodeId) {
    final seed = '$itemId::${episodeId ?? ''}::${DateTime.now().microsecondsSinceEpoch}';
    final digest = sha256.convert(utf8.encode(seed));
    return 'yaabsa-${digest.toString()}';
  }

  String _defaultDownloadType(LibraryItem item, String userId) {
    if (item.mediaType == 'podcast') {
      return 'audiobook';
    }

    final preference = _ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<String>(userId, SettingKeys.downloadTypePreference, defaultValue: 'askEveryTime');

    switch (preference) {
      case 'audiobook':
      case 'ebook':
      case 'both':
        return preference;
      case 'askEveryTime':
      default:
        return 'both';
    }
  }
}

class DeleteStoredDownloadResult {
  const DeleteStoredDownloadResult({
    required this.itemId,
    required this.episodeId,
    required this.attemptedFiles,
    required this.deletedFiles,
    required this.failedFiles,
  });

  final String itemId;
  final String? episodeId;
  final int attemptedFiles;
  final int deletedFiles;
  final int failedFiles;
}
