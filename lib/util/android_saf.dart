import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

class SafTreeEntry {
  const SafTreeEntry({
    required this.uri,
    required this.name,
    required this.relativePath,
    required this.isDirectory,
    required this.size,
  });

  final Uri uri;
  final String name;
  final String relativePath;
  final bool isDirectory;
  final int size;
}

class AndroidSafHelper {
  AndroidSafHelper._();

  static const MethodChannel _channel = MethodChannel('de.vito0912.yaabsa/saf');

  static Future<Uri?> prepareDownloadFile({
    required Uri rootTreeUri,
    required String relativeDirectory,
    required String filename,
    String? mimeType,
  }) async {
    if (kIsWeb || !Platform.isAndroid || rootTreeUri.scheme != 'content') {
      return null;
    }

    final uriString = await _channel.invokeMethod<String>('prepareDownloadFile', {
      'rootTreeUri': rootTreeUri.toString(),
      'relativeDirectory': relativeDirectory,
      'filename': filename,
      'mimeType': mimeType,
    });

    if (uriString == null || uriString.isEmpty) {
      return null;
    }

    return Uri.tryParse(uriString);
  }

  static Future<List<SafTreeEntry>> listTreeEntries({required Uri rootTreeUri, int maxDepth = 4}) async {
    if (kIsWeb || !Platform.isAndroid || rootTreeUri.scheme != 'content') {
      return const <SafTreeEntry>[];
    }

    final rawList = await _channel.invokeMethod<List<dynamic>>('listTreeEntries', {
      'rootTreeUri': rootTreeUri.toString(),
      'maxDepth': maxDepth,
    });
    if (rawList == null) {
      return const <SafTreeEntry>[];
    }

    final entries = <SafTreeEntry>[];
    for (final rawEntry in rawList) {
      if (rawEntry is! Map) {
        continue;
      }

      final uriString = rawEntry['uri'] as String?;
      final name = rawEntry['name'] as String?;
      final relativePath = rawEntry['relativePath'] as String?;
      final uri = uriString == null ? null : Uri.tryParse(uriString);
      if (uri == null || name == null || relativePath == null) {
        continue;
      }

      entries.add(
        SafTreeEntry(
          uri: uri,
          name: name,
          relativePath: relativePath,
          isDirectory: rawEntry['isDirectory'] == true,
          size: (rawEntry['size'] as num?)?.toInt() ?? 0,
        ),
      );
    }

    return entries;
  }

  static Future<String?> readTextFile({required Uri documentUri, int maxBytes = 2097152}) async {
    if (kIsWeb || !Platform.isAndroid || documentUri.scheme != 'content') {
      return null;
    }

    return _channel.invokeMethod<String>('readTextFile', {'documentUri': documentUri.toString(), 'maxBytes': maxBytes});
  }

  static Future<bool> deleteDocumentUri({required Uri documentUri}) async {
    if (kIsWeb || !Platform.isAndroid || documentUri.scheme != 'content') {
      return false;
    }

    final result = await _channel.invokeMethod<bool>('deleteDocumentUri', {'documentUri': documentUri.toString()});
    return result == true;
  }

  static String packFilenameWithUri(String filename, Uri fileUri) {
    return ':::$filename::::::${fileUri.toString()}:::';
  }
}
