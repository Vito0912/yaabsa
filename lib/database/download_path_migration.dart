part of 'app_database.dart';

extension DownloadPathMigration on AppDatabase {
  Future<InternalDownload?> _decodeStoredDownloadBase(StoredDownloadsEntry entry) async {
    if (_isNormalizedStoredDownload(entry.download)) {
      return _decodeNormalizedStoredDownloadBase(entry);
    }

    return _decodeDownloadJsonOrNull(
      entry.download,
      itemId: entry.itemId,
      userId: entry.userId,
      episodeId: entry.episodeId,
    );
  }

  InternalTrack? _decodeTrackJsonOrNull(String? trackJson) {
    if (trackJson == null) {
      return null;
    }

    try {
      return InternalTrack.fromJson(jsonDecode(trackJson) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<int> migrateDefaultDownloadPathsToLowercase({
    required List<({String baseToken, String basePath})> baseRoots,
  }) async {
    if (kIsWeb) {
      return 0;
    }

    var updatedRows = 0;

    await transaction(() async {
      final downloadEntries = await select(storedDownloads).get();
      final basePathsByKey = <String, String?>{};

      for (final entry in downloadEntries) {
        final isNormalized = _isNormalizedStoredDownload(entry.download);
        final decoded = await _decodeStoredDownloadBase(entry);
        if (decoded == null) {
          continue;
        }

        basePathsByKey[_storedDownloadCacheKey(entry)] = decoded.downloadBasePath;
        final rewritten = _rewriteInternalDownloadPaths(decoded, baseRoots: baseRoots);
        if (rewritten == null) {
          continue;
        }

        final encoded = isNormalized
            ? _encodeNormalizedStoredDownload(
                rewritten,
                includeInlineFiles:
                    rewritten.tracks.isNotEmpty ||
                    rewritten.auxiliaryFilePaths.isNotEmpty ||
                    rewritten.sidecarPaths.isNotEmpty,
              )
            : jsonEncode(rewritten.toJson());

        final whereClause = _storedDownloadWhereExpression(
          itemId: entry.itemId,
          userId: entry.userId,
          episodeId: entry.episodeId,
        );
        await (update(
          storedDownloads,
        )..where((_) => whereClause)).write(StoredDownloadsCompanion(download: Value(encoded)));
        updatedRows++;
      }

      if (_storedDownloadFilesAvailable != false) {
        try {
          final fileEntries = await select(storedDownloadFiles).get();
          for (final fileEntry in fileEntries) {
            final parentKey = '${fileEntry.userId}\u0000${fileEntry.itemId}\u0000${fileEntry.episodeId ?? ''}';
            final downloadBasePath = basePathsByKey[parentKey];
            String? rewrite(String? path) {
              return rewriteDefaultMediaPathToLowercase(path, downloadBasePath: downloadBasePath, baseRoots: baseRoots);
            }

            var changed = false;
            var nextTrackJson = fileEntry.trackJson;
            final track = _decodeTrackJsonOrNull(fileEntry.trackJson);
            if (track != null) {
              final nextUrl = rewrite(track.url);
              if (nextUrl != null && nextUrl != track.url) {
                nextTrackJson = jsonEncode(track.copyWith(url: nextUrl).toJson());
                changed = true;
              }
            }

            final nextAuxiliary = rewrite(fileEntry.auxiliaryPath);
            final nextSidecar = rewrite(fileEntry.sidecarPath);
            if (nextAuxiliary != fileEntry.auxiliaryPath || nextSidecar != fileEntry.sidecarPath) {
              changed = true;
            }
            if (!changed) {
              continue;
            }

            final whereClause =
                _storedDownloadFileWhereExpression(
                  itemId: fileEntry.itemId,
                  userId: fileEntry.userId,
                  episodeId: fileEntry.episodeId,
                ) &
                storedDownloadFiles.fileKey.equals(fileEntry.fileKey);
            await (update(storedDownloadFiles)..where((_) => whereClause)).write(
              StoredDownloadFilesCompanion(
                trackJson: Value(nextTrackJson),
                auxiliaryPath: Value(nextAuxiliary),
                sidecarPath: Value(nextSidecar),
              ),
            );
            updatedRows++;
          }
        } catch (error) {
          if (!_isStoredDownloadFilesUnavailable(error)) {
            rethrow;
          }
          _storedDownloadFilesAvailable = false;
        }
      }
    });

    _storedDownloadCache.clear();
    _storedDownloadBaseCache.clear();
    _storedPathExistenceCache.clear();
    return updatedRows;
  }

  InternalDownload? _rewriteInternalDownloadPaths(
    InternalDownload download, {
    required List<({String baseToken, String basePath})> baseRoots,
  }) {
    var changed = false;
    final basePath = download.downloadBasePath;

    String? rewrite(String? path) {
      final next = rewriteDefaultMediaPathToLowercase(path, downloadBasePath: basePath, baseRoots: baseRoots);
      if (next != path) {
        changed = true;
      }
      return next;
    }

    List<String> rewriteList(List<String> paths) {
      return paths.map((path) => rewrite(path) ?? path).toList(growable: false);
    }

    final nextTracks = download.tracks
        .map((track) {
          final nextUrl = rewrite(track.url);
          if (nextUrl == null || nextUrl == track.url) {
            return track;
          }
          return track.copyWith(url: nextUrl);
        })
        .toList(growable: false);

    final nextAuxiliary = rewriteList(download.auxiliaryFilePaths);
    final nextSidecars = rewriteList(download.sidecarPaths);
    final nextCoverPath = rewrite(download.coverPath);

    if (!changed) {
      return null;
    }

    return download.copyWith(
      tracks: nextTracks,
      auxiliaryFilePaths: nextAuxiliary,
      sidecarPaths: nextSidecars,
      coverPath: nextCoverPath,
    );
  }
}

String? rewriteDefaultMediaPathToLowercase(
  String? rawPath, {
  required String? downloadBasePath,
  required List<({String baseToken, String basePath})> baseRoots,
}) {
  if (rawPath == null || rawPath.trim().isEmpty) {
    return rawPath;
  }

  final isWindows = !kIsWeb && Platform.isWindows;
  final isWindowsDrivePath = isWindows && RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(rawPath);
  final uri = isWindowsDrivePath ? null : Uri.tryParse(rawPath);

  if (uri != null && uri.scheme.isNotEmpty && uri.scheme != 'file') {
    return rawPath;
  }

  final hasFileScheme = uri?.scheme == 'file';
  if (!hasFileScheme && !isWindowsDrivePath && !p.isAbsolute(rawPath)) {
    if (rawPath == legacyUppercaseDownloadDirectoryName) {
      return defaultDownloadDirectoryName;
    }
    if (rawPath.startsWith('$legacyUppercaseDownloadDirectoryName/') ||
        rawPath.startsWith('$legacyUppercaseDownloadDirectoryName\\')) {
      return '$defaultDownloadDirectoryName${rawPath.substring(legacyUppercaseDownloadDirectoryName.length)}';
    }
    return rawPath;
  }

  final filePath = hasFileScheme ? uri!.toFilePath(windows: isWindows) : rawPath;
  final fileSegments = p.split(p.normalize(filePath));

  String replaceSegmentAt(int index) {
    final updatedSegments = List<String>.from(fileSegments);
    updatedSegments[index] = defaultDownloadDirectoryName;
    final nextPath = p.joinAll(updatedSegments);
    return hasFileScheme ? Uri.file(nextPath, windows: isWindows).toString() : nextPath;
  }

  for (final root in baseRoots) {
    final normalizedRoot = p.normalize(root.basePath);
    final rootSegments = p.split(normalizedRoot);
    if (fileSegments.length <= rootSegments.length) {
      continue;
    }

    if (fileSegments[rootSegments.length] == legacyUppercaseDownloadDirectoryName &&
        p.equals(p.joinAll(fileSegments.take(rootSegments.length)), normalizedRoot)) {
      return replaceSegmentAt(rootSegments.length);
    }
  }

  if (downloadBasePath == applicationDocumentsDownloadBase) {
    for (var i = 1; i < fileSegments.length; i++) {
      if (fileSegments[i - 1] == 'Documents' && fileSegments[i] == legacyUppercaseDownloadDirectoryName) {
        return replaceSegmentAt(i);
      }
    }
  }

  return rawPath;
}
