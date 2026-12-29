import 'dart:convert';
import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;
import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/models/download_sidecar.dart';
import 'package:yaabsa/util/android_saf.dart';
import 'package:yaabsa/util/app_paths.dart';
import 'package:yaabsa/util/download_destination.dart';
import 'package:yaabsa/util/download_recovery/download_recovery_models.dart';
import 'package:yaabsa/util/download_source_files.dart';
import 'package:yaabsa/util/file_formats.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/setting_key.dart';

export 'package:yaabsa/util/download_recovery/download_recovery_models.dart';

const int _maxSidecarBytes = 2 * 1024 * 1024;
const int _maxScanDepth = 4;
const String _sidecarSuffix = '.yaabsa.json';
const Set<String> _coverNames = <String>{'cover.jpg', 'cover.jpeg', 'cover.png', 'cover.webp'};

typedef _DiscoveredEntry = ({RecoveredFileEntry file, String folderKey, String? siblingCover});
typedef _ListedFile = ({
  String uriOrPath,
  String name,
  String folderKey,
  String matchKey,
  int sizeBytes,
  Future<String?> Function() readText,
});

Future<Set<String>> loadIgnoredRecoveryKeys(AppDatabase db) async {
  final raw = (await db.getGlobalSetting(SettingKeys.downloadRecoveryIgnored))?.value;
  if (raw == null || raw.trim().isEmpty) {
    return <String>{};
  }

  try {
    final decoded = jsonDecode(raw);
    if (decoded is List) {
      return decoded.whereType<String>().where((value) => value.trim().isNotEmpty).toSet();
    }
  } catch (_) {}
  return <String>{};
}

Future<Set<String>> collectActiveDownloadTaskIdentifiers(List<TaskRecord> tasks) async {
  final ids = <String>{};
  for (final record in tasks) {
    if (!record.status.isNotFinalState) {
      continue;
    }

    final task = record.task;
    if (task is UriTask) {
      final uriTask = task as UriTask;
      if (uriTask.fileUri != null) {
        ids.add(normalizeDownloadFileIdentifier(uriTask.fileUri.toString()));
        continue;
      }
    }

    try {
      final path = await task.filePath();
      if (path.isNotEmpty) {
        ids.add(normalizeDownloadFileIdentifier(path));
      }
    } catch (_) {}
  }
  return ids;
}

Future<List<RecoveryScanRoot>> collectAuthorizedRecoveryRoots(AppDatabase db) async {
  if (kIsWeb) {
    return const <RecoveryScanRoot>[];
  }

  final roots = <RecoveryScanRoot>[];
  final seen = <String>{};
  final caseInsensitiveFs = Platform.isWindows || Platform.isMacOS;

  void addFilesystemRoot(String rawPath, {String? downloadBasePath}) {
    final normalized = p.normalize(rawPath);
    if (normalized.isEmpty) {
      return;
    }
    final dedupeKey = caseInsensitiveFs ? normalized.toLowerCase() : normalized;
    if (seen.add(dedupeKey)) {
      roots.add((rootId: normalized, isSaf: false, downloadBasePath: downloadBasePath));
    }
  }

  for (final base in await resolveDefaultDownloadBaseRoots()) {
    addFilesystemRoot(p.join(base.basePath, defaultDownloadDirectoryName), downloadBasePath: base.baseToken);
    addFilesystemRoot(p.join(base.basePath, legacyUppercaseDownloadDirectoryName), downloadBasePath: base.baseToken);
  }

  final userSettings = await db.getAllUserSettings();
  for (final map in userSettings.values) {
    final parsed = parseDownloadLocationSetting(map[SettingKeys.downloadPath]);
    if (parsed == null) {
      continue;
    }
    if (parsed.scheme == 'content') {
      final uriString = parsed.toString();
      if (seen.add(uriString)) {
        roots.add((rootId: uriString, isSaf: true, downloadBasePath: uriString));
      }
    } else if (parsed.scheme == 'file') {
      try {
        addFilesystemRoot(parsed.toFilePath(windows: Platform.isWindows), downloadBasePath: parsed.toString());
      } catch (_) {}
    }
  }

  return roots;
}

class DownloadRecoveryScanner {
  Future<DownloadRecoveryScanReport> scan({required AppDatabase db, required List<TaskRecord> activeTasks}) async {
    if (kIsWeb) {
      return const DownloadRecoveryScanReport(
        candidates: <DownloadRecoveryCandidate>[],
        scannedRoots: <String>[],
        inaccessibleRoots: <String>[],
      );
    }

    final roots = await collectAuthorizedRecoveryRoots(db);
    final trackedIds = await db.getAllRawDownloadFileIdentifiers();
    final activeIds = await collectActiveDownloadTaskIdentifiers(activeTasks);
    final protectedDirs = await resolveProtectedStorageDirectories();
    final storedUsers = await db.getAllStoredUsersMetadata();
    final usersById = <String, User>{for (final user in storedUsers) user.id: user};
    final reauthByUser = <String, String?>{
      for (final user in storedUsers) user.id: await db.getReauthenticationReason(user.id),
    };
    final ignoredKeys = await loadIgnoredRecoveryKeys(db);

    final scannedRoots = <String>[];
    final inaccessibleRoots = <String>[];
    final discovered = <_DiscoveredEntry>[];
    final seenFileIds = <String>{};

    for (final root in roots) {
      final listed = root.isSaf ? await _listSafRoot(root.rootId) : await _listFsRoot(root.rootId, protectedDirs);
      if (listed.inaccessible) {
        inaccessibleRoots.add(root.rootId);
        continue;
      }
      if (!listed.existed) {
        continue;
      }

      scannedRoots.add(root.rootId);
      discovered.addAll(await _extractOrphaned(root, listed.files, trackedIds, activeIds, seenFileIds));
    }

    final candidates = _buildCandidates(discovered, usersById, reauthByUser, ignoredKeys);
    return DownloadRecoveryScanReport(
      candidates: candidates,
      scannedRoots: scannedRoots,
      inaccessibleRoots: inaccessibleRoots,
    );
  }

  Future<({bool existed, bool inaccessible, List<_ListedFile> files})> _listFsRoot(
    String rootPath,
    Set<String> protectedDirs,
  ) async {
    final rootDir = Directory(rootPath);
    try {
      if (!await rootDir.exists()) {
        return (existed: false, inaccessible: false, files: const <_ListedFile>[]);
      }
    } catch (_) {
      return (existed: false, inaccessible: true, files: const <_ListedFile>[]);
    }

    final files = <_ListedFile>[];

    Future<void> walk(Directory current, int depth) async {
      if (depth > _maxScanDepth) {
        return;
      }
      final normalizedDir = p.normalize(current.path);
      if (protectedDirs.any((dirPath) => p.equals(normalizedDir, dirPath) || p.isWithin(dirPath, normalizedDir))) {
        return;
      }

      late final List<FileSystemEntity> children;
      try {
        children = await current.list(followLinks: false).toList();
      } catch (error) {
        logger(
          'Skipping unreadable directory ${current.path}: $error',
          tag: 'DownloadRecovery',
          level: InfoLevel.debug,
        );
        return;
      }

      for (final entity in children) {
        final type = await FileSystemEntity.type(entity.path, followLinks: false);
        if (type == FileSystemEntityType.directory) {
          await walk(Directory(entity.path), depth + 1);
          continue;
        }
        if (type != FileSystemEntityType.file) {
          continue;
        }

        final name = p.basename(entity.path);
        final lowerName = name.toLowerCase();
        final isMeta = _coverNames.contains(lowerName) || lowerName.endsWith(_sidecarSuffix);
        if (!isMeta && _isIgnoredFile(lowerName)) {
          continue;
        }

        var sizeBytes = 0;
        if (!isMeta) {
          try {
            final stat = await File(entity.path).stat();
            if (stat.size <= 0) {
              continue;
            }
            sizeBytes = stat.size;
          } catch (_) {
            continue;
          }
        }

        files.add((
          uriOrPath: entity.path,
          name: name,
          folderKey: normalizedDir,
          matchKey: p.normalize(entity.path),
          sizeBytes: sizeBytes,
          readText: () async {
            final file = File(entity.path);
            final stat = await file.stat();
            return (stat.size <= 0 || stat.size > _maxSidecarBytes) ? null : file.readAsString();
          },
        ));
      }
    }

    try {
      await walk(rootDir, 0);
      return (existed: true, inaccessible: false, files: files);
    } catch (_) {
      return (existed: true, inaccessible: true, files: const <_ListedFile>[]);
    }
  }

  Future<({bool existed, bool inaccessible, List<_ListedFile> files})> _listSafRoot(String rootUriString) async {
    final rootUri = Uri.tryParse(rootUriString);
    if (rootUri == null) {
      return (existed: true, inaccessible: true, files: const <_ListedFile>[]);
    }

    try {
      final entries = await AndroidSafHelper.listTreeEntries(rootTreeUri: rootUri, maxDepth: _maxScanDepth);
      final files = entries
          .where((entry) => !entry.isDirectory)
          .map(
            (entry) => (
              uriOrPath: entry.uri.toString(),
              name: entry.name,
              folderKey: p.posix.dirname(entry.relativePath),
              matchKey: entry.relativePath,
              sizeBytes: entry.size,
              readText: () => AndroidSafHelper.readTextFile(documentUri: entry.uri, maxBytes: _maxSidecarBytes),
            ),
          )
          .toList(growable: false);
      return (existed: true, inaccessible: false, files: files);
    } catch (error) {
      logger('SAF scan unavailable for $rootUriString: $error', tag: 'DownloadRecovery', level: InfoLevel.warning);
      return (existed: true, inaccessible: true, files: const <_ListedFile>[]);
    }
  }

  Future<List<_DiscoveredEntry>> _extractOrphaned(
    RecoveryScanRoot root,
    List<_ListedFile> listedFiles,
    Set<String> trackedIds,
    Set<String> activeIds,
    Set<String> seenFileIds,
  ) async {
    final coverByFolder = <String, String>{};
    final sidecarsByKey = <String, _ListedFile>{};
    final mediaFiles = <_ListedFile>[];

    for (final file in listedFiles) {
      final lowerName = file.name.toLowerCase();
      if (_coverNames.contains(lowerName)) {
        coverByFolder.putIfAbsent(file.folderKey, () => file.uriOrPath);
      } else if (lowerName.endsWith(_sidecarSuffix)) {
        sidecarsByKey[file.matchKey.substring(0, file.matchKey.length - _sidecarSuffix.length)] = file;
      } else if (file.sizeBytes > 0 && !_isIgnoredFile(lowerName)) {
        mediaFiles.add(file);
      }
    }

    final discovered = <_DiscoveredEntry>[];
    for (final media in mediaFiles) {
      final sidecarFile = sidecarsByKey[media.matchKey];
      if (sidecarFile == null && !_isCandidateMedia(media.name, media.name.toLowerCase())) {
        continue;
      }
      final normalizedId = normalizeDownloadFileIdentifier(media.uriOrPath);
      if (trackedIds.contains(normalizedId) || activeIds.contains(normalizedId) || !seenFileIds.add(normalizedId)) {
        continue;
      }

      DownloadSidecar? sidecar;
      if (sidecarFile != null) {
        try {
          sidecar = _decodeSidecarJson(await sidecarFile.readText());
        } catch (_) {}
      }

      discovered.add((
        file: RecoveredFileEntry(
          uriOrPath: media.uriOrPath,
          sidecarUriOrPath: sidecarFile?.uriOrPath,
          fileName: media.name,
          sizeBytes: media.sizeBytes,
          isSaf: root.isSaf,
          rootUriOrPath: root.rootId,
          downloadBasePath: root.downloadBasePath,
          sidecar: sidecar,
        ),
        folderKey: media.folderKey,
        siblingCover: coverByFolder[media.folderKey],
      ));
    }
    return discovered;
  }

  List<DownloadRecoveryCandidate> _buildCandidates(
    List<_DiscoveredEntry> discovered,
    Map<String, User> usersById,
    Map<String, String?> reauthByUser,
    Set<String> ignoredKeys,
  ) {
    final byKey = <String, DownloadRecoveryCandidate>{};

    for (final item in discovered) {
      final entry = item.file;
      final sidecar = entry.sidecar;
      final info = _classifyFile(entry, item.folderKey, usersById, reauthByUser);
      final existing = byKey[info.key];

      if (existing != null) {
        existing.files.add(entry);
        if (existing.coverUriOrPath == null && item.siblingCover != null) {
          byKey[info.key] = existing.copyWith(coverUriOrPath: item.siblingCover);
        }
      } else {
        byKey[info.key] = DownloadRecoveryCandidate(
          candidateKey: info.key,
          ownership: info.ownership,
          userId: info.userId,
          serverLabel: info.serverLabel,
          itemId: sidecar?.itemId,
          episodeId: sidecar?.episodeId,
          title: info.title,
          files: <RecoveredFileEntry>[entry],
          coverUriOrPath: item.siblingCover,
          isIgnored: ignoredKeys.contains(info.key),
        );
      }
    }

    return byKey.values.toList(growable: false)..sort((left, right) {
      final cmp = left.ownership.index.compareTo(right.ownership.index);
      return cmp != 0 ? cmp : left.title.toLowerCase().compareTo(right.title.toLowerCase());
    });
  }

  DownloadSidecar? _decodeSidecarJson(String? raw) {
    if (raw == null || raw.isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return null;
      }
      final sidecar = DownloadSidecar.fromJson(decoded);
      if ((sidecar.schemaVersion != 1 && sidecar.schemaVersion != 2) ||
          sidecar.itemId.trim().isEmpty ||
          sidecar.userId.trim().isEmpty) {
        return null;
      }
      return sidecar;
    } catch (_) {
      return null;
    }
  }

  ({String key, DownloadRecoveryOwnership ownership, String? userId, String? serverLabel, String title}) _classifyFile(
    RecoveredFileEntry entry,
    String folderKey,
    Map<String, User> usersById,
    Map<String, String?> reauthByUser,
  ) {
    final sidecar = entry.sidecar;
    if (sidecar == null) {
      final folderName = entry.isSaf ? p.posix.basename(folderKey) : p.basename(folderKey);
      return (
        key: 'unverified::${entry.isSaf ? '${entry.rootUriOrPath}::' : ''}$folderKey',
        ownership: DownloadRecoveryOwnership.unverified,
        userId: null,
        serverLabel: null,
        title: (folderName.isEmpty || folderName == '.') ? entry.fileName : folderName,
      );
    }

    final user = usersById[sidecar.userId];
    final sidecarLabel = _formatServerLabel(
      rawUrl: sidecar.serverUrl,
      host: sidecar.serverHost,
      port: sidecar.serverPort,
    );
    final displayTitle = (sidecar.title ?? '').trim().isNotEmpty ? sidecar.title!.trim() : sidecar.itemId;
    if (user == null || !_sidecarMatchesServer(sidecar, user.server)) {
      return (
        key: 'missing::${sidecar.userId}::${sidecarLabel ?? 'unknown'}::${sidecar.itemId}::${sidecar.episodeId ?? ''}',
        ownership: DownloadRecoveryOwnership.missingAccount,
        userId: sidecar.userId,
        serverLabel: sidecarLabel,
        title: displayTitle,
      );
    }

    final needsReauth = (reauthByUser[user.id] ?? '').isNotEmpty;
    final userServerLabel = _formatServerLabel(rawUrl: user.server?.externalUrl) ?? sidecarLabel;
    return (
      key: '${needsReauth ? 'reauth' : 'recoverable'}::${user.id}::${sidecar.itemId}::${sidecar.episodeId ?? ''}',
      ownership: needsReauth
          ? DownloadRecoveryOwnership.reauthenticationRequired
          : DownloadRecoveryOwnership.recoverable,
      userId: user.id,
      serverLabel: userServerLabel,
      title: displayTitle,
    );
  }

  bool _sidecarMatchesServer(DownloadSidecar sidecar, Server? server) {
    if (server == null) {
      return false;
    }

    final rawUrl = sidecar.serverUrl?.trim();
    if (rawUrl != null && rawUrl.isNotEmpty) {
      final parsed = Uri.tryParse(rawUrl);
      if (parsed != null && parsed.hasScheme && parsed.host.isNotEmpty) {
        return server.matchesUri(parsed, allowSubpath: false, matchPath: true);
      }
    }

    final host = sidecar.serverHost?.trim();
    if (host != null && host.isNotEmpty) {
      final ssl = sidecar.serverSsl ?? true;
      final hostUri = Uri(scheme: ssl ? 'https' : 'http', host: host, port: sidecar.serverPort ?? (ssl ? 443 : 80));
      return server.matchesUri(hostUri, allowSubpath: false, matchPath: false);
    }
    return false;
  }

  bool _isIgnoredFile(String lowerName) =>
      lowerName.endsWith('.tmp') || lowerName.endsWith('.migrating') || lowerName.endsWith('.json');

  bool _isCandidateMedia(String name, String lowerName) =>
      FileFormats.isAudio(name) ||
      FileFormats.isEbook(name) ||
      lowerName.endsWith('.vtt') ||
      lowerName.endsWith('.srt');

  String? _formatServerLabel({String? rawUrl, String? host, int? port}) {
    final uri = rawUrl == null ? null : Uri.tryParse(rawUrl.trim());
    if (uri != null && uri.host.isNotEmpty) {
      final cleanPath = uri.pathSegments.where((segment) => segment.isNotEmpty).join('/');
      final suffix = cleanPath.isEmpty ? '' : '/$cleanPath';
      return '${uri.host}${uri.hasPort ? ':${uri.port}' : ''}$suffix';
    }

    final trimmedHost = host?.trim();
    if (trimmedHost == null || trimmedHost.isEmpty) {
      return null;
    }
    return port != null ? '$trimmedHost:$port' : trimmedHost;
  }
}
