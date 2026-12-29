import 'dart:convert';
import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:yaabsa/backend/account_record.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/models/internal_download.dart';
import 'package:yaabsa/models/internal_media.dart';
import 'package:yaabsa/util/android_saf.dart';
import 'package:yaabsa/util/download_destination.dart';
import 'package:yaabsa/util/download_recovery/download_recovery_scanner.dart';
import 'package:yaabsa/util/download_recovery/download_recovery_sidecar_fallback.dart';
import 'package:yaabsa/util/download_source_files.dart';
import 'package:yaabsa/util/file_formats.dart';
import 'package:yaabsa/util/interceptors/auth_refresh_interceptor.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/network/dio_factory.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:yaabsa/provider/core/user_providers.dart' show handleBackendAuthFailed;

class DownloadRecoveryService {
  bool canScanServer(DownloadRecoveryCandidate candidate) {
    return canScanServerForCandidate(candidate);
  }

  Future<({DownloadRecoveryScanReport report, bool matched})> resolveUnverifiedUuidCandidate({
    required AppDatabase db,
    required ProviderContainer container,
    required DownloadRecoveryScanReport report,
    required String candidateKey,
  }) {
    return resolveSidecarlessUuidCandidate(
      db: db,
      container: container,
      report: report,
      candidateKey: candidateKey,
      fetchItem: (owner, itemId) => _fetchItemForOwner(db: db, container: container, owner: owner, itemId: itemId),
    );
  }

  Future<bool> restoreCandidate({
    required AppDatabase db,
    required ProviderContainer container,
    required DownloadRecoveryCandidate candidate,
  }) async {
    if (kIsWeb || candidate.ownership != DownloadRecoveryOwnership.recoverable) {
      return false;
    }

    final userId = candidate.userId;
    final itemId = candidate.itemId;
    if (userId == null || itemId == null || candidate.files.isEmpty) {
      return false;
    }

    final reauthReason = await db.getReauthenticationReason(userId);
    if (reauthReason != null && reauthReason.isNotEmpty) {
      return false;
    }

    final owner = await db.getStoredUser(userId);
    if (owner == null || owner.server == null) {
      return false;
    }

    var resolved = _resolveSnapshotsFromSidecars(candidate.files);
    var item = resolved.item;
    var episode = resolved.episode;
    item ??= await _fetchItemForOwner(
      db: db,
      container: container,
      owner: owner,
      itemId: itemId,
      backendTypeHint: candidate.files.map((file) => file.sidecar?.resolvedBackendType).whereType<String>().firstOrNull,
    );
    if (item != null && candidate.episodeId != null) {
      episode ??= _findEpisode(item, candidate.episodeId!);
    }

    if (item == null && episode == null) {
      return false;
    }

    final downloadType = _inferDownloadType(candidate.files);
    final sourceFiles = item == null
        ? const <DownloadSourceFile>[]
        : collectDownloadSourceFiles(item, episodeId: candidate.episodeId, downloadType: downloadType);
    final downloadBasePath = candidate.files.first.downloadBasePath;
    final isSaf = candidate.files.any((file) => file.isSaf);
    final expectedCountForSidecar = sourceFiles.isNotEmpty ? sourceFiles.length : candidate.files.length;

    final filesByKey = <String, ({InternalTrack? track, String? auxiliaryPath, String? sidecarPath})>{};
    final matchedTracks = <InternalTrack>[];
    final matchedAuxiliary = <String>[];
    final matchedSidecars = <String>[];

    Future<String?> toStoredPath(String? rawPath) async {
      if (rawPath == null || isSaf) {
        return rawPath;
      }
      return (await storeDownloadPath(rawPath, downloadBasePath)) ?? rawPath;
    }

    for (var i = 0; i < candidate.files.length; i++) {
      final recovered = candidate.files[i];
      if (!await _verifyRecoveredFilePresent(recovered)) {
        continue;
      }

      final storedPath = (await toStoredPath(recovered.uriOrPath))!;
      final matchedSource = _matchSourceFile(recovered, sourceFiles);
      var rawSidecarPath = recovered.sidecarUriOrPath;
      if (rawSidecarPath == null && matchedSource != null) {
        rawSidecarPath = await writeRecoveredFileSidecar(
          recovered: recovered,
          owner: owner,
          itemId: itemId,
          episodeId: candidate.episodeId,
          item: item,
          episode: episode,
          matchedSource: matchedSource,
          downloadType: downloadType,
          expectedFileCount: expectedCountForSidecar,
          coverUriOrPath: candidate.coverUriOrPath,
        );
      }
      final storedSidecarPath = await toStoredPath(rawSidecarPath);
      final fileKey = matchedSource != null
          ? _scopedRecoveryFileKey(
              userId: userId,
              itemId: itemId,
              episodeId: candidate.episodeId,
              inode: matchedSource.ino,
            )
          : 'recovered_${userId}_${itemId}_${candidate.episodeId ?? 'item'}_${recovered.fileName}_$i';

      final isAudioFile = FileFormats.isAudio(recovered.fileName) || recovered.sidecar?.fileKind == 'audio';
      final baseTrack = isAudioFile ? (matchedSource?.track ?? recovered.sidecar?.track) : null;
      if (storedSidecarPath != null) {
        matchedSidecars.add(storedSidecarPath);
      }

      if (isAudioFile && baseTrack != null) {
        final track = baseTrack.copyWith(url: storedPath);
        matchedTracks.add(track);
        filesByKey[fileKey] = (track: track, auxiliaryPath: null, sidecarPath: storedSidecarPath);
      } else {
        matchedAuxiliary.add(storedPath);
        filesByKey[fileKey] = (track: null, auxiliaryPath: storedPath, sidecarPath: storedSidecarPath);
      }
    }

    if (filesByKey.isEmpty) {
      return false;
    }

    final storedCoverPath = await toStoredPath(candidate.coverUriOrPath);
    final expectedCount = sourceFiles.isNotEmpty
        ? sourceFiles.length
        : (candidate.files
                  .map((file) => file.sidecar?.expectedFileCount)
                  .whereType<int>()
                  .fold<int>(0, (maxVal, value) => value > maxVal ? value : maxVal))
              .clamp(filesByKey.length, 10000);

    final download = InternalDownload(
      item: item,
      episode: episode,
      tracks: matchedTracks,
      expectedFileCount: expectedCount,
      auxiliaryFilePaths: matchedAuxiliary,
      saf: isSaf,
      coverPath: storedCoverPath,
      sidecarPaths: matchedSidecars,
      downloadType: downloadType,
      downloadBasePath: downloadBasePath,
      downloadOrigin: 'manual',
      smartProfileIds: const <String>[],
      managedBytes: candidate.totalBytes,
    );

    await db.importRecoveredDownloadFiles(
      itemId: itemId,
      userId: userId,
      episodeId: candidate.episodeId,
      download: download,
      filesByKey: filesByKey,
      managedBytes: candidate.totalBytes,
    );
    return true;
  }

  Future<void> setCandidateIgnored(AppDatabase db, String candidateKey, {required bool ignored}) async {
    final ignoredSet = await loadIgnoredRecoveryKeys(db);
    final changed = ignored ? ignoredSet.add(candidateKey) : ignoredSet.remove(candidateKey);
    if (changed) {
      await db.setGlobalSetting(SettingKeys.downloadRecoveryIgnored, jsonEncode(ignoredSet.toList()..sort()));
    }
  }

  Future<({int deletedFiles, int failedFiles})> deleteCandidate({
    required AppDatabase db,
    required DownloadRecoveryCandidate candidate,
    required List<TaskRecord> activeTasks,
    required List<String> scannedRoots,
  }) async {
    if (kIsWeb) {
      return (deletedFiles: 0, failedFiles: 0);
    }

    final authorizedRoots = <String>{
      ...scannedRoots,
      ...(await collectAuthorizedRecoveryRoots(db)).map((root) => root.rootId),
    };
    final trackedIdentifiers = await db.getAllRawDownloadFileIdentifiers();
    final activeIds = await collectActiveDownloadTaskIdentifiers(activeTasks);

    var deletedFiles = 0;
    var failedFiles = 0;
    String? itemDirectoryToCheckCover;

    for (final file in candidate.files) {
      final fileId = normalizeDownloadFileIdentifier(file.uriOrPath);
      if (!_isUnderAuthorizedRoot(file, authorizedRoots) ||
          trackedIdentifiers.contains(fileId) ||
          activeIds.contains(fileId)) {
        failedFiles++;
        continue;
      }

      if (!file.isSaf) {
        itemDirectoryToCheckCover ??= p.dirname(file.uriOrPath);
        if (await FileSystemEntity.type(file.uriOrPath, followLinks: false) == FileSystemEntityType.link) {
          failedFiles++;
          continue;
        }
      }

      if (!await _deleteTarget(isSaf: file.isSaf, uriOrPath: file.uriOrPath)) {
        failedFiles++;
        continue;
      }
      deletedFiles++;

      final sidecarTarget = file.sidecarUriOrPath;
      if (sidecarTarget != null && !trackedIdentifiers.contains(normalizeDownloadFileIdentifier(sidecarTarget))) {
        if (await _deleteTarget(isSaf: file.isSaf, uriOrPath: sidecarTarget)) {
          deletedFiles++;
        } else {
          failedFiles++;
        }
      }
    }

    final coverTarget = candidate.coverUriOrPath;
    if (failedFiles == 0 &&
        coverTarget != null &&
        !trackedIdentifiers.contains(normalizeDownloadFileIdentifier(coverTarget))) {
      final isSafCover = coverTarget.startsWith('content://');
      final canDeleteCover =
          isSafCover ||
          itemDirectoryToCheckCover == null ||
          await _directoryHasNoRemainingMedia(Directory(itemDirectoryToCheckCover));
      if (canDeleteCover && await _deleteTarget(isSaf: isSafCover, uriOrPath: coverTarget)) {
        deletedFiles++;
      }
    }

    return (deletedFiles: deletedFiles, failedFiles: failedFiles);
  }

  Future<bool> _directoryHasNoRemainingMedia(Directory dir) async {
    try {
      if (!await dir.exists()) {
        return true;
      }
      await for (final entity in dir.list(followLinks: false)) {
        final name = p.basename(entity.path);
        if (FileFormats.isAudio(name) || FileFormats.isEbook(name) || name.toLowerCase().endsWith('.yaabsa.json')) {
          return false;
        }
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  bool _isUnderAuthorizedRoot(RecoveredFileEntry file, Set<String> authorizedRoots) {
    if (!authorizedRoots.contains(file.rootUriOrPath)) {
      return false;
    }
    if (file.isSaf) {
      return file.uriOrPath.startsWith('content://');
    }
    return p.isWithin(p.normalize(file.rootUriOrPath), p.normalize(file.uriOrPath));
  }

  Future<bool> _deleteTarget({required bool isSaf, required String uriOrPath}) async {
    try {
      if (isSaf) {
        final uri = Uri.tryParse(uriOrPath);
        if (uri == null || uri.scheme != 'content') {
          return false;
        }
        return await AndroidSafHelper.deleteDocumentUri(documentUri: uri);
      }

      final file = File(uriOrPath);
      if (!await file.exists()) {
        return true;
      }
      await file.delete();
      return true;
    } catch (error) {
      logger('Failed to delete recovery file $uriOrPath: $error', tag: 'DownloadRecovery', level: InfoLevel.warning);
      return false;
    }
  }

  Future<bool> _verifyRecoveredFilePresent(RecoveredFileEntry entry) async {
    if (entry.isSaf) {
      return entry.uriOrPath.startsWith('content://') && entry.sizeBytes > 0;
    }
    try {
      final file = File(entry.uriOrPath);
      return await file.exists() && await file.length() > 0;
    } catch (_) {
      return false;
    }
  }

  ({LibraryItem? item, Episode? episode}) _resolveSnapshotsFromSidecars(List<RecoveredFileEntry> files) {
    LibraryItem? item;
    Episode? episode;
    for (final file in files) {
      final sidecar = file.sidecar;
      if (sidecar == null) {
        continue;
      }
      if (item == null && sidecar.itemSnapshot != null) {
        try {
          item = LibraryItem.fromJson(sidecar.itemSnapshot!);
        } catch (_) {}
      }
      if (item == null && sidecar.mediaItemSnapshot != null) {
        try {
          final mediaItem = MediaItem.fromJson(sidecar.mediaItemSnapshot!);
          item = mediaItem.toLegacyLibraryItem();
        } catch (_) {}
      }
      if (episode == null && sidecar.episodeSnapshot != null) {
        try {
          episode = Episode.fromJson(sidecar.episodeSnapshot!);
        } catch (_) {}
      }
    }
    return (item: item, episode: episode);
  }

  Future<LibraryItem?> _fetchItemForOwner({
    required AppDatabase db,
    required ProviderContainer container,
    required User owner,
    required String itemId,
    String? backendTypeHint,
  }) async {
    final token = owner.preferredAuthToken;
    final server = owner.server;
    if (token == null || server == null) {
      return null;
    }

    final resolvedBackendType = backendTypeHint ?? await db.getStoredUserBackendType(owner.id);
    final backendTypeId = BackendTypeId(resolvedBackendType);
    final registry = container.read(backendRegistryProvider);
    final descriptor = registry.descriptorFor(backendTypeId);
    final dio = createNativeDio(
      options: BaseOptions(
        baseUrl: server.url,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 15),
        headers: server.headers,
      ),
    );
    MediaBackend? createdBackend;
    dio.interceptors.add(
      AuthRefreshInterceptor(
        container,
        ownerUserId: owner.id,
        expectedServerUrl: server.externalUrl,
        supportsSessionRefresh: descriptor?.defaultCapabilities.auth.supportsSessionRefresh ?? false,
        onAuthFailed: handleBackendAuthFailed,
        onTokenRefreshed: (newToken) {
          createdBackend?.updateAuthToken(newToken);
        },
      ),
    );
    final account = LocalAccountRecord(
      localAccountId: owner.id,
      backendType: backendTypeId,
      remoteUserId: owner.id,
      username: owner.username,
      server: server,
      permissions: const AccountPermissions(),
    );
    final backend = registry.createBackend(account: account, dio: dio, authToken: token);
    createdBackend = backend;

    try {
      final mediaItem = await backend.libraries.getItemDetails(itemId);
      return mediaItem.toLegacyLibraryItem();
    } catch (error) {
      logger(
        'Could not fetch item $itemId for recovery (owner=${owner.id}, backend=$resolvedBackendType): $error',
        tag: 'DownloadRecovery',
        level: InfoLevel.warning,
      );
      return null;
    } finally {
      await backend.dispose();
    }
  }

  Episode? _findEpisode(LibraryItem item, String episodeId) {
    for (final candidate in item.media?.podcastMedia?.episodes ?? const <Episode>[]) {
      if (candidate.id == episodeId) {
        return candidate;
      }
    }
    return null;
  }

  String _inferDownloadType(List<RecoveredFileEntry> files) {
    String? explicitType;
    var hasAudio = false;
    var hasEbook = false;
    for (final file in files) {
      final explicit = file.sidecar?.downloadType;
      if (explicit == 'audiobook' || explicit == 'ebook' || explicit == 'both') {
        explicitType = (explicitType != null && explicitType != explicit) ? 'both' : explicit;
      }
      if (FileFormats.isAudio(file.fileName)) {
        hasAudio = true;
      }
      if (FileFormats.isEbook(file.fileName)) {
        hasEbook = true;
      }
    }
    if ((hasAudio && hasEbook) || (hasAudio && explicitType == 'ebook') || (hasEbook && explicitType == 'audiobook')) {
      return 'both';
    }
    if (explicitType != null) {
      return explicitType;
    }
    if (hasEbook) {
      return 'ebook';
    }
    return 'audiobook';
  }

  DownloadSourceFile? _matchSourceFile(RecoveredFileEntry recoveredFile, List<DownloadSourceFile> sourceFiles) {
    final expectAudio = FileFormats.isAudio(recoveredFile.fileName) || recoveredFile.sidecar?.fileKind == 'audio';
    final kindMatched = sourceFiles
        .where((source) => expectAudio ? source.track != null : source.track == null)
        .toList(growable: false);

    final inode = recoveredFile.sidecar?.fileInode?.trim();
    if (inode != null && inode.isNotEmpty) {
      for (final source in kindMatched) {
        if (source.ino == inode) {
          return source;
        }
      }
    }

    final lowerName = recoveredFile.fileName.toLowerCase();
    for (final source in kindMatched) {
      final sanitized = sanitizeDownloadFilename(
        source.filename,
        fileIndex: source.fileIndex,
        fallbackExtension: source.extension,
      ).toLowerCase();
      if (sanitized == lowerName || source.filename.toLowerCase() == lowerName) {
        return source;
      }
    }

    final index = recoveredFile.sidecar?.fileIndex;
    if (index != null) {
      for (final source in kindMatched) {
        if (source.fileIndex == index || source.track?.index == index) {
          return source;
        }
      }
    }
    return null;
  }

  String _scopedRecoveryFileKey({
    required String userId,
    required String itemId,
    required String? episodeId,
    required String inode,
  }) {
    final prefix = userId.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    final raw = '${itemId}_${episodeId ?? 'item'}_$inode'.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    return '${prefix}_$raw';
  }
}
