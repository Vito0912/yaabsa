import 'dart:convert';
import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/models/download_sidecar.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/util/android_saf.dart';
import 'package:yaabsa/util/download_recovery/download_recovery_scanner.dart';
import 'package:yaabsa/util/download_source_files.dart';
import 'package:yaabsa/util/logger.dart';

final RegExp _uuidPattern = RegExp(r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$');

typedef _FolderUuidIds = ({String itemId, String? episodeId, String? safRelativeDir});
typedef _SourceGroup = ({Episode? episode, String? episodeId, String title, List<DownloadSourceFile> sources});
typedef _MatchedGroup = ({_SourceGroup group, List<({RecoveredFileEntry entry, DownloadSourceFile source})> pairs});

bool canScanServerForCandidate(DownloadRecoveryCandidate candidate) {
  return candidate.ownership == DownloadRecoveryOwnership.unverified && _extractFolderUuidIds(candidate) != null;
}

Future<({DownloadRecoveryScanReport report, bool matched})> resolveSidecarlessUuidCandidate({
  required AppDatabase db,
  required ProviderContainer container,
  required DownloadRecoveryScanReport report,
  required String candidateKey,
  required Future<LibraryItem?> Function(User owner, String itemId) fetchItem,
}) async {
  final matchingTargets = report.candidates.where((candidate) => candidate.candidateKey == candidateKey);
  final target = matchingTargets.isEmpty ? null : matchingTargets.first;

  if (kIsWeb ||
      target == null ||
      target.ownership != DownloadRecoveryOwnership.unverified ||
      !container.read(serverReachabilityProvider)) {
    return (report: report, matched: false);
  }

  final ids = _extractFolderUuidIds(target);
  if (ids == null) {
    return (report: report, matched: false);
  }

  final readyOwners = await _loadReadyOwners(db);
  if (readyOwners.isEmpty) {
    return (report: report, matched: false);
  }

  final ignoredKeys = await loadIgnoredRecoveryKeys(db);
  final byKey = <String, DownloadRecoveryCandidate>{
    for (final candidate in report.candidates)
      if (candidate.candidateKey != candidateKey)
        candidate.candidateKey: candidate.copyWith(files: List<RecoveredFileEntry>.of(candidate.files)),
  };

  var matched = false;
  for (final owner in readyOwners) {
    final item = await fetchItem(owner, ids.itemId);
    if (item == null) {
      continue;
    }

    matched = _tryPromoteCandidate(
      candidate: target,
      ids: ids,
      owner: owner,
      item: item,
      byKey: byKey,
      ignoredKeys: ignoredKeys,
    );
    if (matched) {
      break;
    }
  }

  if (!matched) {
    return (report: report, matched: false);
  }

  final sorted = byKey.values.toList(growable: false)
    ..sort((left, right) {
      final cmp = left.ownership.index.compareTo(right.ownership.index);
      return cmp != 0 ? cmp : left.title.toLowerCase().compareTo(right.title.toLowerCase());
    });

  return (
    report: DownloadRecoveryScanReport(
      candidates: sorted,
      scannedRoots: report.scannedRoots,
      inaccessibleRoots: report.inaccessibleRoots,
    ),
    matched: true,
  );
}

Future<String?> writeRecoveredFileSidecar({
  required RecoveredFileEntry recovered,
  required User owner,
  required String itemId,
  required String? episodeId,
  required LibraryItem? item,
  required Episode? episode,
  required DownloadSourceFile matchedSource,
  required String downloadType,
  required int expectedFileCount,
  required String? coverUriOrPath,
}) async {
  try {
    final payload = _buildV2Sidecar(
      recovered: recovered,
      owner: owner,
      itemId: itemId,
      episodeId: episodeId,
      item: item,
      episode: episode,
      matchedSource: matchedSource,
      downloadType: downloadType,
      expectedFileCount: expectedFileCount,
      coverUriOrPath: coverUriOrPath,
      itemSnapshot: item?.toJson(),
      episodeSnapshot: episode?.toJson(),
    );
    final encoded = jsonEncode(payload.toJson());

    if (recovered.isSaf) {
      return await _writeSafSidecar(recovered: recovered, itemId: itemId, encodedPayload: encoded);
    }

    final sidecarPath = '${recovered.uriOrPath}.yaabsa.json';
    final tempFile = File('$sidecarPath.tmp');
    try {
      await File(sidecarPath).parent.create(recursive: true);
      await tempFile.writeAsString(encoded, flush: true);
      await tempFile.rename(sidecarPath);
      return sidecarPath;
    } catch (_) {
      await _deleteIfExists(tempFile);
      rethrow;
    }
  } catch (error) {
    logger(
      'Failed to recreate sidecar for ${recovered.fileName}: $error',
      tag: 'DownloadRecovery',
      level: InfoLevel.warning,
    );
    return null;
  }
}

Future<String?> _writeSafSidecar({
  required RecoveredFileEntry recovered,
  required String itemId,
  required String encodedPayload,
}) async {
  final rootTreeUri = Uri.tryParse(recovered.rootUriOrPath);
  if (rootTreeUri == null || rootTreeUri.scheme != 'content') {
    return null;
  }

  final sidecarUri = await AndroidSafHelper.prepareDownloadFile(
    rootTreeUri: rootTreeUri,
    relativeDirectory: recovered.safRelativeDirectory ?? itemId,
    filename: '${recovered.fileName}.yaabsa.json',
    mimeType: 'application/json',
  );
  if (sidecarUri == null) {
    return null;
  }

  final tempFile = File(
    p.join(
      Directory.systemTemp.path,
      'yaabsa_recovery_${DateTime.now().microsecondsSinceEpoch}_${sidecarUri.hashCode}.tmp',
    ),
  );
  try {
    await tempFile.parent.create(recursive: true);
    await tempFile.writeAsString(encodedPayload, flush: true);
    final copiedUri = await FileDownloader().uri.copyFile(tempFile.uri, sidecarUri);
    return copiedUri != null ? sidecarUri.toString() : null;
  } finally {
    await _deleteIfExists(tempFile);
  }
}

Future<void> _deleteIfExists(File file) async {
  try {
    if (await file.exists()) {
      await file.delete();
    }
  } catch (_) {}
}

Future<List<User>> _loadReadyOwners(AppDatabase db) async {
  final activeUserId = (await db.getGlobalSetting('activeUserId'))?.value;
  final metadataList = await db.getAllStoredUsersMetadata();
  final orderedMetadata = <User>[
    ...metadataList.where((user) => user.id == activeUserId),
    ...metadataList.where((user) => user.id != activeUserId),
  ];

  final owners = <User>[];
  for (final meta in orderedMetadata) {
    final reauthReason = await db.getReauthenticationReason(meta.id);
    if (reauthReason != null && reauthReason.isNotEmpty) {
      continue;
    }

    try {
      final stored = await db.getStoredUser(meta.id);
      if (stored != null && stored.server != null && (stored.preferredAuthToken ?? '').isNotEmpty) {
        owners.add(stored);
      }
    } catch (_) {}
  }

  return owners;
}

_FolderUuidIds? _extractFolderUuidIds(DownloadRecoveryCandidate candidate) {
  if (candidate.files.isEmpty) {
    return null;
  }

  final first = candidate.files.first;
  late final List<String> segments;
  String? safRelativeDir;

  if (first.isSaf) {
    final prefix = 'unverified::${first.rootUriOrPath}::';
    if (!candidate.candidateKey.startsWith(prefix)) {
      return null;
    }

    final folderKey = candidate.candidateKey.substring(prefix.length);
    segments = folderKey.split('/').where((part) => part.isNotEmpty && part != '.').toList(growable: false);
    if (segments.isEmpty) {
      return null;
    }
    safRelativeDir = segments.join('/');
  } else {
    final relativeDir = p.relative(p.dirname(first.uriOrPath), from: first.rootUriOrPath);
    segments = p.split(relativeDir).where((part) => part.isNotEmpty && part != '.').toList(growable: false);
  }

  if (segments.isEmpty || segments.length > 2) {
    return null;
  }
  for (final segment in segments) {
    if (!_uuidPattern.hasMatch(segment)) {
      return null;
    }
  }

  return (itemId: segments[0], episodeId: segments.length == 2 ? segments[1] : null, safRelativeDir: safRelativeDir);
}

bool _tryPromoteCandidate({
  required DownloadRecoveryCandidate candidate,
  required _FolderUuidIds ids,
  required User owner,
  required LibraryItem item,
  required Map<String, DownloadRecoveryCandidate> byKey,
  required Set<String> ignoredKeys,
}) {
  final isPodcast = item.mediaType == 'podcast';
  final groups = _buildSourceGroups(item: item, episodeIdFilter: ids.episodeId, isPodcast: isPodcast);
  if (groups.isEmpty) {
    return false;
  }

  final matchesByEpisode = <String?, _MatchedGroup>{};
  final unmatchedEntries = <RecoveredFileEntry>[];

  for (final entry in candidate.files) {
    _SourceGroup? matchedGroup;
    DownloadSourceFile? matchedSource;
    for (final group in groups) {
      final found = _findExactFilenameMatch(entry.fileName, group.sources);
      if (found != null) {
        matchedGroup = group;
        matchedSource = found;
        break;
      }
    }

    if (matchedGroup != null && matchedSource != null) {
      final bucket = matchesByEpisode.putIfAbsent(
        matchedGroup.episodeId,
        () => (group: matchedGroup!, pairs: <({RecoveredFileEntry entry, DownloadSourceFile source})>[]),
      );
      bucket.pairs.add((entry: entry, source: matchedSource));
    } else {
      unmatchedEntries.add(entry);
    }
  }

  if (matchesByEpisode.isEmpty) {
    return false;
  }

  final itemSnapshot = jsonDecode(jsonEncode(item.toJson())) as Map<String, dynamic>;
  final serverLabel = _formatServerLabel(owner.server?.externalUrl);

  for (final matched in matchesByEpisode.values) {
    final group = matched.group;
    final downloadType = isPodcast ? 'audiobook' : _inferMatchedBookDownloadType(matched.pairs);
    final expectedCount = isPodcast
        ? group.sources.length
        : collectDownloadSourceFiles(item, downloadType: downloadType).length;
    final episodeSnapshot = group.episode == null
        ? null
        : jsonDecode(jsonEncode(group.episode!.toJson())) as Map<String, dynamic>;

    for (final pair in matched.pairs) {
      final sidecar = _buildV2Sidecar(
        recovered: pair.entry,
        owner: owner,
        itemId: item.id,
        episodeId: group.episodeId,
        item: item,
        episode: group.episode,
        matchedSource: pair.source,
        downloadType: downloadType,
        expectedFileCount: expectedCount,
        coverUriOrPath: candidate.coverUriOrPath,
        itemSnapshot: itemSnapshot,
        episodeSnapshot: episodeSnapshot,
      );
      final promotedFile = RecoveredFileEntry(
        uriOrPath: pair.entry.uriOrPath,
        sidecarUriOrPath: null,
        fileName: pair.entry.fileName,
        sizeBytes: pair.entry.sizeBytes,
        isSaf: pair.entry.isSaf,
        rootUriOrPath: pair.entry.rootUriOrPath,
        downloadBasePath: pair.entry.downloadBasePath,
        safRelativeDirectory: ids.safRelativeDir ?? pair.entry.safRelativeDirectory,
        sidecar: sidecar,
      );
      final key = 'recoverable::${owner.id}::${item.id}::${group.episodeId ?? ''}';
      final existing = byKey[key];
      if (existing != null) {
        existing.files.add(promotedFile);
        if (existing.coverUriOrPath == null && candidate.coverUriOrPath != null) {
          byKey[key] = existing.copyWith(coverUriOrPath: candidate.coverUriOrPath);
        }
      } else {
        byKey[key] = DownloadRecoveryCandidate(
          candidateKey: key,
          ownership: DownloadRecoveryOwnership.recoverable,
          userId: owner.id,
          serverLabel: serverLabel,
          itemId: item.id,
          episodeId: group.episodeId,
          title: group.title,
          files: <RecoveredFileEntry>[promotedFile],
          coverUriOrPath: candidate.coverUriOrPath,
          isIgnored: ignoredKeys.contains(key),
        );
      }
    }
  }

  if (unmatchedEntries.isNotEmpty) {
    byKey[candidate.candidateKey] = candidate.copyWith(files: unmatchedEntries);
  }
  return true;
}

List<_SourceGroup> _buildSourceGroups({
  required LibraryItem item,
  required String? episodeIdFilter,
  required bool isPodcast,
}) {
  if (!isPodcast) {
    return <_SourceGroup>[
      (
        episode: null,
        episodeId: null,
        title: item.title,
        sources: collectDownloadSourceFiles(item, downloadType: 'both'),
      ),
    ];
  }

  final allEpisodes = item.media?.podcastMedia?.episodes ?? const <Episode>[];
  final targetEpisodes = episodeIdFilter == null
      ? allEpisodes
      : allEpisodes.where((episode) => episode.id == episodeIdFilter);

  return <_SourceGroup>[
    for (final episode in targetEpisodes)
      (
        episode: episode,
        episodeId: episode.id,
        title: (episode.title ?? '').trim().isNotEmpty ? episode.title!.trim() : item.title,
        sources: collectDownloadSourceFiles(item, episodeId: episode.id, downloadType: 'audiobook'),
      ),
  ];
}

String _inferMatchedBookDownloadType(List<({RecoveredFileEntry entry, DownloadSourceFile source})> pairs) {
  final hasAudio = pairs.any((pair) => pair.source.track != null);
  final hasEbook = pairs.any((pair) => pair.source.fileKind == 'ebook');
  if (hasAudio && hasEbook) {
    return 'both';
  }
  if (hasEbook) {
    return 'ebook';
  }
  return 'audiobook';
}

DownloadSourceFile? _findExactFilenameMatch(String localFilename, List<DownloadSourceFile> sources) {
  final target = localFilename.toLowerCase();
  for (final source in sources) {
    final sanitized = sanitizeDownloadFilename(
      source.filename,
      fileIndex: source.fileIndex,
      fallbackExtension: source.extension,
    ).toLowerCase();
    if (sanitized == target || source.filename.toLowerCase() == target) {
      return source;
    }
  }
  return null;
}

DownloadSidecar _buildV2Sidecar({
  required RecoveredFileEntry recovered,
  required User owner,
  required String itemId,
  required String? episodeId,
  required LibraryItem? item,
  required Episode? episode,
  required DownloadSourceFile matchedSource,
  required String downloadType,
  required int expectedFileCount,
  required String? coverUriOrPath,
  required Map<String, dynamic>? itemSnapshot,
  required Map<String, dynamic>? episodeSnapshot,
}) {
  final server = owner.server;
  final sanitizedCover = (!recovered.isSaf && coverUriOrPath != null) ? p.basename(coverUriOrPath) : null;

  return DownloadSidecar(
    schemaVersion: 2,
    itemId: itemId,
    episodeId: episodeId,
    libraryId: item?.libraryId,
    userId: owner.id,
    serverId: computeDownloadServerId(
      serverUrl: server?.url,
      serverHost: server?.host,
      serverPort: server?.port,
      serverSsl: server?.ssl,
    ),
    serverUrl: server?.url,
    serverHost: server?.host,
    serverPort: server?.port,
    serverSsl: server?.ssl,
    title: episode?.title ?? item?.title,
    fileInode: matchedSource.ino,
    fileIndex: matchedSource.fileIndex,
    fileKind: matchedSource.fileKind,
    fileName: recovered.fileName,
    fileMimeType: matchedSource.mimeType,
    coverPath: sanitizedCover,
    createdAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    downloadType: downloadType,
    expectedFileCount: expectedFileCount,
    fileSize: recovered.sizeBytes > 0 ? recovered.sizeBytes : null,
    track: matchedSource.track?.copyWith(url: null),
    itemSnapshot: itemSnapshot,
    episodeSnapshot: episodeSnapshot,
  );
}

String? _formatServerLabel(String? rawUrl) {
  final uri = rawUrl == null ? null : Uri.tryParse(rawUrl.trim());
  if (uri == null || uri.host.isEmpty) {
    return null;
  }

  final cleanPath = uri.pathSegments.where((segment) => segment.isNotEmpty).join('/');
  final suffix = cleanPath.isEmpty ? '' : '/$cleanPath';
  return '${uri.host}${uri.hasPort ? ':${uri.port}' : ''}$suffix';
}
