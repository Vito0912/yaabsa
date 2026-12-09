part of 'app_database.dart';

extension DownloadRecoveryDb on AppDatabase {
  Future<Set<String>> getAllRawDownloadFileIdentifiers() async {
    final identifiers = <String>{};
    final basePathCache = <String, String?>{};

    Future<String?> resolveBase(String? token) async {
      if (token == null || token.isEmpty) {
        return null;
      }
      if (basePathCache.containsKey(token)) {
        return basePathCache[token];
      }
      final resolved = await resolveDownloadBasePath(token);
      basePathCache[token] = resolved;
      return resolved;
    }

    Future<void> addResolved(String? rawPath, String? basePath) async {
      if (rawPath == null || rawPath.trim().isEmpty) {
        return;
      }
      final resolved = await resolveStoredDownloadPath(rawPath, basePath);
      if (resolved == null || resolved.trim().isEmpty) {
        return;
      }
      final normalized = normalizeDownloadFileIdentifier(resolved);
      if (normalized.isNotEmpty) {
        identifiers.add(normalized);
      }
    }

    final entries = await select(storedDownloads).get();
    final basePathsByKey = <String, String?>{};

    for (final entry in entries) {
      final decoded = await _decodeStoredDownloadBase(entry);
      if (decoded == null) {
        continue;
      }

      final basePath = await resolveBase(decoded.downloadBasePath);
      basePathsByKey[_storedDownloadCacheKey(entry)] = basePath;

      for (final path in <String?>[
        for (final track in decoded.tracks) track.url,
        ...decoded.auxiliaryFilePaths,
        ...decoded.sidecarPaths,
        decoded.coverPath,
      ]) {
        await addResolved(path, basePath);
      }
    }

    if (_storedDownloadFilesAvailable != false) {
      try {
        final files = await select(storedDownloadFiles).get();
        for (final file in files) {
          final key = '${file.userId}\u0000${file.itemId}\u0000${file.episodeId ?? ''}';
          final basePath = basePathsByKey[key];
          final track = _decodeTrackJsonOrNull(file.trackJson);
          await addResolved(track?.url, basePath);
          await addResolved(file.auxiliaryPath, basePath);
          await addResolved(file.sidecarPath, basePath);
        }
      } catch (error) {
        if (!_isStoredDownloadFilesUnavailable(error)) {
          rethrow;
        }
        _storedDownloadFilesAvailable = false;
      }
    }

    return identifiers;
  }

  Future<bool> isCoverPathReferencedByOtherDownload({
    required String coverPath,
    required String userId,
    required String itemId,
    String? episodeId,
  }) async {
    final targetId = normalizeDownloadFileIdentifier(coverPath);
    if (targetId.isEmpty) {
      return false;
    }

    final entries = await select(storedDownloads).get();
    for (final entry in entries) {
      if (entry.userId == userId && entry.itemId == itemId && entry.episodeId == episodeId) {
        continue;
      }

      final decoded = await _decodeStoredDownloadBase(entry);
      if (decoded?.coverPath == null) {
        continue;
      }

      final basePath = await resolveDownloadBasePath(decoded!.downloadBasePath);
      final resolved = await resolveStoredDownloadPath(decoded.coverPath, basePath);
      if (resolved != null && normalizeDownloadFileIdentifier(resolved) == targetId) {
        return true;
      }
    }

    return false;
  }

  Future<bool> removeStoredDownloadFilesByPaths({
    required String itemId,
    required String userId,
    required String? episodeId,
    required Set<String> deletedPaths,
    bool clearCover = false,
  }) async {
    final deletedIds = deletedPaths.map(normalizeDownloadFileIdentifier).where((id) => id.isNotEmpty).toSet();
    if (deletedIds.isEmpty && !clearCover) {
      return false;
    }

    var removedParent = false;
    await transaction(() async {
      final whereClause = _storedDownloadWhereExpression(itemId: itemId, userId: userId, episodeId: episodeId);
      final entry = await (select(storedDownloads)..where((_) => whereClause)).getSingleOrNull();
      if (entry == null) {
        removedParent = true;
        return;
      }

      final stored = await _downloadForStorageMerge(entry);
      if (stored == null) {
        await (delete(storedDownloads)..where((_) => whereClause)).go();
        removedParent = true;
        return;
      }

      final basePath = await resolveDownloadBasePath(stored.downloadBasePath);
      Future<bool> isDeleted(String? rawPath) async {
        if (rawPath == null || rawPath.trim().isEmpty) {
          return false;
        }
        final resolved = await resolveStoredDownloadPath(rawPath, basePath);
        return resolved != null && deletedIds.contains(normalizeDownloadFileIdentifier(resolved));
      }

      Future<List<String>> keepRemaining(List<String> paths) async {
        final kept = <String>[];
        for (final path in paths) {
          if (!await isDeleted(path)) {
            kept.add(path);
          }
        }
        return kept;
      }

      final remainingTracks = <InternalTrack>[];
      for (final track in stored.tracks) {
        if (!await isDeleted(track.url)) {
          remainingTracks.add(track);
        }
      }
      final remainingAuxiliary = await keepRemaining(stored.auxiliaryFilePaths);
      final remainingSidecars = await keepRemaining(stored.sidecarPaths);
      final removeCover = clearCover || await isDeleted(stored.coverPath);

      if (_storedDownloadFilesAvailable != false) {
        try {
          final files = await _getStoredDownloadFiles(itemId: itemId, userId: userId, episodeId: episodeId);
          final keysToDelete = <String>{};
          for (final file in files) {
            final trackUrl = _decodeTrackJsonOrNull(file.trackJson)?.url;
            if (await isDeleted(trackUrl) || await isDeleted(file.auxiliaryPath) || await isDeleted(file.sidecarPath)) {
              keysToDelete.add(file.fileKey);
            }
          }
          if (keysToDelete.isNotEmpty) {
            await (delete(storedDownloadFiles)..where(
                  (table) =>
                      _storedDownloadFileWhereExpression(itemId: itemId, userId: userId, episodeId: episodeId) &
                      table.fileKey.isIn(keysToDelete),
                ))
                .go();
          }
        } catch (error) {
          if (!_isStoredDownloadFilesUnavailable(error)) {
            rethrow;
          }
          _storedDownloadFilesAvailable = false;
        }
      }

      if (remainingTracks.isEmpty && remainingAuxiliary.isEmpty) {
        await (delete(storedDownloads)..where((_) => whereClause)).go();
        if (_storedDownloadFilesAvailable != false) {
          try {
            await (delete(storedDownloadFiles)..where(
                  (_) => _storedDownloadFileWhereExpression(itemId: itemId, userId: userId, episodeId: episodeId),
                ))
                .go();
          } catch (_) {}
        }
        removedParent = true;
      } else {
        final updated = stored.copyWith(
          tracks: remainingTracks,
          auxiliaryFilePaths: remainingAuxiliary,
          sidecarPaths: remainingSidecars,
          coverPath: removeCover ? null : stored.coverPath,
        );
        final encoded = _isNormalizedStoredDownload(entry.download)
            ? _encodeNormalizedStoredDownload(updated, includeInlineFiles: true)
            : jsonEncode(updated.toJson());
        await (update(
          storedDownloads,
        )..where((_) => whereClause)).write(StoredDownloadsCompanion(download: Value(encoded)));
      }

      _storedDownloadBaseCache.remove(entry.download);
      _storedDownloadCache.remove(_storedDownloadCacheKey(entry));
    });

    for (final path in deletedPaths) {
      _storedPathExistenceCache.remove(path);
    }
    return removedParent;
  }

  Future<void> importRecoveredDownloadFiles({
    required String itemId,
    required String userId,
    required String? episodeId,
    required InternalDownload download,
    required Map<String, ({InternalTrack? track, String? auxiliaryPath, String? sidecarPath})> filesByKey,
    int? managedBytes,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await transaction(() async {
      final existing =
          await (select(storedDownloads)
                ..where((_) => _storedDownloadWhereExpression(itemId: itemId, userId: userId, episodeId: episodeId)))
              .getSingleOrNull();
      final effectiveManagedBytes = (existing?.managedBytes != null && managedBytes != null)
          ? existing!.managedBytes! + managedBytes
          : (managedBytes ?? existing?.managedBytes);

      for (final entry in filesByKey.entries) {
        final fileDownload = download.copyWith(
          tracks: entry.value.track == null ? const <InternalTrack>[] : <InternalTrack>[entry.value.track!],
          auxiliaryFilePaths: entry.value.auxiliaryPath == null
              ? const <String>[]
              : <String>[entry.value.auxiliaryPath!],
          sidecarPaths: entry.value.sidecarPath == null ? const <String>[] : <String>[entry.value.sidecarPath!],
        );

        await addOrUpdateStoredDownloadFile(
          itemId: itemId,
          userId: userId,
          episodeId: episodeId,
          fileKey: entry.key,
          download: fileDownload,
          downloadOrigin: 'manual',
          smartProfileIds: const <String>[],
          managedBytes: effectiveManagedBytes,
          completedAt: now,
        );
      }
    });
  }
}
