import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/util/app_paths.dart';
import 'package:yaabsa/util/download_destination.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/setting_key.dart';

class StorageMigration {
  StorageMigration._();

  static const String _preDbMarkerName = '.lowercase_storage_migrated_v1';
  static const List<String> _sqliteCompanions = <String>['-wal', '-shm', '-journal'];

  static Future<void>? _preDbMigration;
  static Future<void>? _mediaMigration;

  static Future<void> ensurePreDatabaseMigration() {
    if (kIsWeb) {
      return Future<void>.value();
    }

    return _preDbMigration ??= _runPreDatabaseMigration();
  }

  static Future<void> ensureDefaultMediaMigration(AppDatabase db) {
    if (kIsWeb) {
      return Future<void>.value();
    }

    return _mediaMigration ??= _runDefaultMediaMigration(db);
  }

  static Future<void> _runPreDatabaseMigration() async {
    try {
      final configPair = await resolveConfigDirectoryPair();
      final marker = File(p.join(configPair.lowercase.path, _preDbMarkerName));
      if (await marker.exists()) {
        return;
      }

      final cachePair = await resolveCacheDirectoryPair();
      final dbOk = await _migrateConfigDatabase(configPair);
      final cacheOk = await _migrateCacheDatabase(cachePair);

      if (dbOk && cacheOk) {
        await marker.parent.create(recursive: true);
        if (!await marker.exists()) {
          await marker.writeAsString('v1', flush: true);
        }
      }
    } catch (error, stackTrace) {
      logger(
        'Pre-database lowercase migration error: $error\n$stackTrace',
        tag: 'StorageMigration',
        level: InfoLevel.warning,
      );
    }
  }

  static Future<bool> _migrateConfigDatabase(({Directory lowercase, Directory uppercase}) pair) async {
    final upperDb = File(p.join(pair.uppercase.path, 'app_db.sqlite'));
    final lowerDb = File(p.join(pair.lowercase.path, 'app_db.sqlite'));

    if (!await upperDb.exists()) {
      return true;
    }

    if (await lowerDb.exists() && await FileSystemEntity.identical(upperDb.path, lowerDb.path)) {
      return true;
    }

    await pair.lowercase.create(recursive: true);
    final filenames = <String>['app_db.sqlite'];
    for (final suffix in _sqliteCompanions) {
      if (await File(p.join(pair.uppercase.path, 'app_db.sqlite$suffix')).exists()) {
        filenames.add('app_db.sqlite$suffix');
      }
    }

    final stagedFiles = <({String filename, File tempFile})>[];
    try {
      for (final filename in filenames) {
        final tempFile = File(p.join(pair.lowercase.path, '$filename.migrating'));
        await _stageVerifiedCopy(File(p.join(pair.uppercase.path, filename)), tempFile);
        stagedFiles.add((filename: filename, tempFile: tempFile));
      }

      await _deleteFileQuietly(lowerDb);
      for (final suffix in _sqliteCompanions) {
        await _deleteFileQuietly(File(p.join(pair.lowercase.path, 'app_db.sqlite$suffix')));
      }

      for (final staged in stagedFiles) {
        await staged.tempFile.rename(p.join(pair.lowercase.path, staged.filename));
      }

      if (!await lowerDb.exists()) {
        throw StateError('Migrated database missing at ${lowerDb.path}');
      }

      for (final filename in filenames) {
        await _deleteFileQuietly(File(p.join(pair.uppercase.path, filename)));
      }
      await _pruneEmptyDirs(pair.uppercase, const <String>{});
      logger('Migrated config DB into ${pair.lowercase.path}', tag: 'StorageMigration', level: InfoLevel.info);
      return true;
    } catch (error, stackTrace) {
      for (final staged in stagedFiles) {
        await _deleteFileQuietly(staged.tempFile);
      }
      logger('Could not migrate config DB: $error\n$stackTrace', tag: 'StorageMigration', level: InfoLevel.warning);
      return false;
    }
  }

  static Future<bool> _migrateCacheDatabase(({Directory lowercase, Directory uppercase}) pair) async {
    final upperCache = File(p.join(pair.uppercase.path, 'cache.db'));
    final lowerCache = File(p.join(pair.lowercase.path, 'cache.db'));
    if (!await upperCache.exists()) {
      return true;
    }

    try {
      if (await lowerCache.exists()) {
        if (await FileSystemEntity.identical(upperCache.path, lowerCache.path)) {
          return true;
        }
        await _deleteFileQuietly(upperCache);
        await _pruneEmptyDirs(pair.uppercase, const <String>{});
        logger('Kept lowercase cache DB and removed uppercase cache', tag: 'StorageMigration', level: InfoLevel.info);
        return true;
      }

      await _copyFileVerified(upperCache, lowerCache);
      if (await lowerCache.exists()) {
        await _deleteFileQuietly(upperCache);
        await _pruneEmptyDirs(pair.uppercase, const <String>{});
      }
      logger('Copied cache DB into ${pair.lowercase.path}', tag: 'StorageMigration', level: InfoLevel.info);
      return true;
    } catch (error, stackTrace) {
      logger('Could not migrate cache DB: $error\n$stackTrace', tag: 'StorageMigration', level: InfoLevel.warning);
      return false;
    }
  }

  static Future<void> _runDefaultMediaMigration(AppDatabase db) async {
    try {
      final done = (await db.getGlobalSetting(SettingKeys.defaultMediaLowercaseMigrated))?.value;
      if (done == 'true') {
        return;
      }

      final baseRoots = await resolveDefaultDownloadBaseRoots();
      if (baseRoots.isEmpty) {
        await db.setGlobalSetting(SettingKeys.defaultMediaLowercaseMigrated, 'true');
        return;
      }

      final protectedDirs = await resolveProtectedStorageDirectories();
      final customRoots = await _resolveCustomDownloadRoots(db);
      final deferredDeletes = <File>[];
      final migratedUpperRoots = <Directory>[];
      var completedAll = true;

      for (final root in baseRoots) {
        final upperRoot = Directory(p.join(root.basePath, legacyUppercaseDownloadDirectoryName));
        final lowerRoot = Directory(p.join(root.basePath, defaultDownloadDirectoryName));
        if (!await upperRoot.exists()) {
          continue;
        }
        if (await lowerRoot.exists() && await FileSystemEntity.identical(upperRoot.path, lowerRoot.path)) {
          continue;
        }
        if (_overlapsAnyPath(upperRoot.path, customRoots, matchChildrenOfCandidate: true) ||
            _overlapsAnyPath(lowerRoot.path, customRoots, matchChildrenOfCandidate: true)) {
          completedAll = false;
          continue;
        }

        migratedUpperRoots.add(upperRoot);
        final rootOk = await _mergeUppercaseMediaTree(
          upperRoot: upperRoot,
          lowerRoot: lowerRoot,
          protectedDirs: protectedDirs,
          customRoots: customRoots,
          deferredDeletes: deferredDeletes,
          baseRoots: baseRoots,
        );
        if (!rootOk) {
          completedAll = false;
        }
      }

      final rewrittenCount = await db.migrateDefaultDownloadPathsToLowercase(baseRoots: baseRoots);

      for (final oldFile in deferredDeletes) {
        try {
          if (await oldFile.exists()) {
            await oldFile.delete();
          }
        } catch (error) {
          completedAll = false;
          logger(
            'Could not remove migrated source ${oldFile.path}: $error',
            tag: 'StorageMigration',
            level: InfoLevel.warning,
          );
        }
      }

      for (final upperRoot in migratedUpperRoots) {
        await _pruneEmptyDirs(upperRoot, protectedDirs);
      }

      if (completedAll) {
        await db.setGlobalSetting(SettingKeys.defaultMediaLowercaseMigrated, 'true');
      }

      if (rewrittenCount > 0 || deferredDeletes.isNotEmpty) {
        logger(
          'Media lowercase migration finished (rewrote=$rewrittenCount, removedOld=${deferredDeletes.length})',
          tag: 'StorageMigration',
          level: InfoLevel.info,
        );
      }
    } catch (error, stackTrace) {
      logger('Default media migration failed: $error\n$stackTrace', tag: 'StorageMigration', level: InfoLevel.warning);
    }
  }

  static Future<bool> _mergeUppercaseMediaTree({
    required Directory upperRoot,
    required Directory lowerRoot,
    required Set<String> protectedDirs,
    required Set<String> customRoots,
    required List<File> deferredDeletes,
    required List<({String baseToken, String basePath})> baseRoots,
  }) async {
    var allSucceeded = true;

    try {
      await for (final entity in upperRoot.list(recursive: true, followLinks: false)) {
        final type = await FileSystemEntity.type(entity.path, followLinks: false);
        if (type != FileSystemEntityType.file) {
          continue;
        }

        final parentNormalized = p.normalize(p.dirname(entity.path));
        if (_overlapsAnyPath(parentNormalized, protectedDirs) || _overlapsAnyPath(parentNormalized, customRoots)) {
          continue;
        }

        final relativePath = p.relative(entity.path, from: upperRoot.path);
        if (relativePath == '.' || p.isAbsolute(relativePath)) {
          continue;
        }

        final sourceFile = File(entity.path);
        final destFile = File(p.join(lowerRoot.path, relativePath));
        try {
          if (await destFile.exists()) {
            if (await destFile.length() > 0) {
              deferredDeletes.add(sourceFile);
            }
            continue;
          }

          await destFile.parent.create(recursive: true);
          try {
            await sourceFile.rename(destFile.path);
          } on FileSystemException {
            await _copyFileVerified(sourceFile, destFile);
            deferredDeletes.add(sourceFile);
          }

          if (destFile.path.endsWith('.yaabsa.json')) {
            await _rewriteMigratedSidecarCoverPath(destFile, baseRoots: baseRoots);
          }
        } catch (error) {
          allSucceeded = false;
          logger('Could not migrate $relativePath: $error', tag: 'StorageMigration', level: InfoLevel.warning);
        }
      }
    } catch (error) {
      allSucceeded = false;
      logger('Failed scanning ${upperRoot.path}: $error', tag: 'StorageMigration', level: InfoLevel.warning);
    }

    return allSucceeded;
  }

  static Future<void> _rewriteMigratedSidecarCoverPath(
    File sidecarFile, {
    required List<({String baseToken, String basePath})> baseRoots,
  }) async {
    try {
      final decoded = jsonDecode(await sidecarFile.readAsString());
      if (decoded is! Map<String, dynamic>) {
        return;
      }

      final coverPath = decoded['coverPath'];
      if (coverPath is! String || coverPath.trim().isEmpty) {
        return;
      }

      final nextCoverPath = rewriteDefaultMediaPathToLowercase(coverPath, downloadBasePath: null, baseRoots: baseRoots);
      if (nextCoverPath == null || nextCoverPath == coverPath) {
        return;
      }

      decoded['coverPath'] = nextCoverPath;
      final tempFile = File('${sidecarFile.path}.migrating');
      await tempFile.writeAsString(jsonEncode(decoded), flush: true);
      await tempFile.rename(sidecarFile.path);
    } catch (_) {}
  }

  static Future<Set<String>> _resolveCustomDownloadRoots(AppDatabase db) async {
    final customRoots = <String>{};
    final allUserSettings = await db.getAllUserSettings();
    for (final userMap in allUserSettings.values) {
      final parsed = parseDownloadLocationSetting(userMap[SettingKeys.downloadPath]);
      if (parsed == null || parsed.scheme != 'file') {
        continue;
      }
      try {
        customRoots.add(p.normalize(parsed.toFilePath(windows: !kIsWeb && Platform.isWindows)));
      } catch (_) {}
    }
    return customRoots;
  }

  static bool _overlapsAnyPath(String candidate, Set<String> roots, {bool matchChildrenOfCandidate = false}) {
    final normalized = p.normalize(candidate);
    for (final root in roots) {
      if (p.equals(normalized, root) || p.isWithin(root, normalized)) {
        return true;
      }
      if (matchChildrenOfCandidate && p.isWithin(normalized, root)) {
        return true;
      }
    }
    return false;
  }

  static Future<void> _pruneEmptyDirs(Directory dir, Set<String> protectedDirs) async {
    if (_overlapsAnyPath(dir.path, protectedDirs) || !await dir.exists()) {
      return;
    }

    try {
      await for (final entity in dir.list(followLinks: false)) {
        if (await FileSystemEntity.type(entity.path, followLinks: false) == FileSystemEntityType.directory) {
          await _pruneEmptyDirs(Directory(entity.path), protectedDirs);
        }
      }
      if (await dir.list(followLinks: false).isEmpty) {
        await dir.delete();
      }
    } catch (_) {}
  }

  static Future<void> _copyFileVerified(File source, File target) async {
    final tempTarget = File('${target.path}.migrating');
    try {
      await _stageVerifiedCopy(source, tempTarget);
      await tempTarget.rename(target.path);
    } catch (_) {
      await _deleteFileQuietly(tempTarget);
      rethrow;
    }
  }

  static Future<void> _stageVerifiedCopy(File source, File tempTarget) async {
    await _deleteFileQuietly(tempTarget);
    await tempTarget.parent.create(recursive: true);
    await source.copy(tempTarget.path);
    final sourceSize = await source.length();
    final tempSize = await tempTarget.length();
    if (sourceSize != tempSize) {
      await _deleteFileQuietly(tempTarget);
      throw StateError('Copy size mismatch for ${p.basename(source.path)} ($sourceSize vs $tempSize)');
    }
  }

  static Future<void> _deleteFileQuietly(File file) async {
    try {
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {}
  }
}
