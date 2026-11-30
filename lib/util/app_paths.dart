import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart'
    show getApplicationCacheDirectory, getApplicationDocumentsDirectory, getApplicationSupportDirectory;

import 'development_identity.dart';

String get _storageDirectoryName => isLinuxDevelopmentBuild ? 'YaabsaDev' : 'Yaabsa';
String get _lowercaseStorageDirectoryName => isLinuxDevelopmentBuild ? 'yaabsaDev' : 'yaabsa';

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

Future<Directory> resolveDefaultCacheDirectory() async {
  if (kIsWeb) {
    throw UnsupportedError('resolveDefaultCacheDirectory is not supported on Web');
  }
  if (Platform.isLinux) {
    final basePath = _resolveLinuxBasePath(envKey: 'XDG_CACHE_HOME', dotFolderName: '.cache');
    if (basePath != null) {
      return Directory(p.join(basePath, _storageDirectoryName));
    }
  }

  try {
    final cacheDirectory = await getApplicationCacheDirectory();
    return Directory(p.join(cacheDirectory.path, _storageDirectoryName));
  } catch (_) {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return Directory(p.join(documentsDirectory.path, _storageDirectoryName, 'cache'));
  }
}

Future<Directory> resolveDefaultConfigDirectory() async {
  if (kIsWeb) {
    throw UnsupportedError('resolveDefaultConfigDirectory is not supported on Web');
  }
  if (Platform.isLinux) {
    final basePath = _resolveLinuxBasePath(envKey: 'XDG_CONFIG_HOME', dotFolderName: '.config');
    if (basePath != null) {
      return _selectConfigDirectory(basePath: basePath);
    }
  }

  final Directory supportDirectory;

  try {
    supportDirectory = await getApplicationSupportDirectory();
  } catch (_) {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return _selectConfigDirectory(basePath: documentsDirectory.path, childDirectory: 'config');
  }

  return _selectConfigDirectory(basePath: supportDirectory.path);
}

Future<Directory> _selectConfigDirectory({required String basePath, String? childDirectory}) async {
  final stableDirectory = Directory(p.join(basePath, _storageDirectoryName, childDirectory));
  final stableDatabase = File(p.join(stableDirectory.path, 'app_db.sqlite'));

  if (await stableDatabase.exists()) {
    return stableDirectory;
  }

  final lowercaseDirectory = Directory(p.join(basePath, _lowercaseStorageDirectoryName, childDirectory));
  final lowercaseDatabase = File(p.join(lowercaseDirectory.path, 'app_db.sqlite'));

  if (await lowercaseDatabase.exists()) {
    return lowercaseDirectory;
  }

  return stableDirectory;
}
