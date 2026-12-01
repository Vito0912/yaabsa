import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart'
    show getApplicationCacheDirectory, getApplicationDocumentsDirectory, getApplicationSupportDirectory;

import 'development_identity.dart';

String get _storageDirectoryName => isLinuxDevelopmentBuild ? 'yaabsaDev' : 'yaabsa';
String get _legacyUppercaseStorageDirectoryName => isLinuxDevelopmentBuild ? 'YaabsaDev' : 'Yaabsa';

String? _resolveLinuxBasePath({required String envKey, required String dotFolderName}) {
  if (kIsWeb) {
    return null;
  }
  final envPath = Platform.environment[envKey];
  if (envPath != null && envPath.isNotEmpty) {
    return envPath;
  }

  final homePath = Platform.environment['HOME'];
  if (homePath == null || homePath.isEmpty) {
    return null;
  }

  return p.join(homePath, dotFolderName);
}

({Directory lowercase, Directory uppercase}) _dirPair(String basePath, [String? child]) {
  final lowerPath = child == null
      ? p.join(basePath, _storageDirectoryName)
      : p.join(basePath, _storageDirectoryName, child);
  final upperPath = child == null
      ? p.join(basePath, _legacyUppercaseStorageDirectoryName)
      : p.join(basePath, _legacyUppercaseStorageDirectoryName, child);

  return (lowercase: Directory(lowerPath), uppercase: Directory(upperPath));
}

Future<({Directory lowercase, Directory uppercase})> resolveCacheDirectoryPair() async {
  if (kIsWeb) {
    throw UnsupportedError('resolveCacheDirectoryPair is not supported on Web');
  }

  if (Platform.isLinux) {
    final basePath = _resolveLinuxBasePath(envKey: 'XDG_CACHE_HOME', dotFolderName: '.cache');
    if (basePath != null) {
      return _dirPair(basePath);
    }
  }

  try {
    final cacheDirectory = await getApplicationCacheDirectory();
    return _dirPair(cacheDirectory.path);
  } catch (_) {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return _dirPair(documentsDirectory.path, 'cache');
  }
}

Future<Directory> resolveDefaultCacheDirectory() async {
  if (kIsWeb) {
    throw UnsupportedError('resolveDefaultCacheDirectory is not supported on Web');
  }

  final pair = await resolveCacheDirectoryPair();
  return pair.lowercase;
}

Future<({Directory lowercase, Directory uppercase})> resolveConfigDirectoryPair() async {
  if (kIsWeb) {
    throw UnsupportedError('resolveConfigDirectoryPair is not supported on Web');
  }

  if (Platform.isLinux) {
    final basePath = _resolveLinuxBasePath(envKey: 'XDG_CONFIG_HOME', dotFolderName: '.config');
    if (basePath != null) {
      return _dirPair(basePath);
    }
  }

  try {
    final supportDirectory = await getApplicationSupportDirectory();
    return _dirPair(supportDirectory.path);
  } catch (_) {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return _dirPair(documentsDirectory.path, 'config');
  }
}

Future<Directory> resolveDefaultConfigDirectory() async {
  if (kIsWeb) {
    throw UnsupportedError('resolveDefaultConfigDirectory is not supported on Web');
  }

  final pair = await resolveConfigDirectoryPair();
  return pair.lowercase;
}

Future<Set<String>> resolveProtectedStorageDirectories() async {
  if (kIsWeb) {
    return const <String>{};
  }

  final dirs = <String>{};
  for (final loader in <Future<({Directory lowercase, Directory uppercase})> Function()>[
    resolveConfigDirectoryPair,
    resolveCacheDirectoryPair,
  ]) {
    try {
      final pair = await loader();
      dirs.add(p.normalize(pair.lowercase.path));
      dirs.add(p.normalize(pair.uppercase.path));
    } catch (_) {}
  }

  return dirs;
}
