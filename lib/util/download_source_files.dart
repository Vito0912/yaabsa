import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;
import 'package:backend_abs/api/library_items/audio_file.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_file.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/models/internal_media.dart';
import 'package:yaabsa/util/file_formats.dart';

class DownloadSourceFile {
  const DownloadSourceFile({
    required this.ino,
    required this.filename,
    required this.fileKind,
    required this.fileIndex,
    this.track,
    this.mimeType,
    this.extension,
    this.size,
  });

  final String ino;
  final String filename;
  final String fileKind;
  final int fileIndex;
  final InternalTrack? track;
  final String? mimeType;
  final String? extension;
  final int? size;
}

List<DownloadSourceFile> collectDownloadSourceFiles(
  LibraryItem item, {
  String? episodeId,
  String downloadType = 'both',
}) {
  final files = <DownloadSourceFile>[];
  final seenInodes = <String>{};
  var fallbackIndex = 0;

  if (item.mediaType == 'podcast') {
    if (downloadType == 'ebook') {
      return files;
    }

    Episode? episode;
    for (final candidate in item.media?.podcastMedia?.episodes ?? const <Episode>[]) {
      if (candidate.id == episodeId) {
        episode = candidate;
        break;
      }
    }

    final audioFile = episode?.audioFile;
    if (audioFile == null) {
      return files;
    }

    if (!isIgnoredDownloadSourceFile(filename: audioFile.metadata.filename, extension: audioFile.metadata.ext)) {
      final index = audioFile.index ?? fallbackIndex;
      _addDownloadSourceFile(
        files,
        seenInodes,
        DownloadSourceFile(
          ino: audioFile.ino,
          filename: audioFile.metadata.filename,
          extension: audioFile.metadata.ext,
          fileKind: 'audio',
          fileIndex: index,
          mimeType: audioFile.mimeType ?? mimeTypeForDownloadExtension(audioFile.metadata.ext),
          track: InternalTrack(
            index: index,
            duration: audioFile.duration ?? 0,
            url: null,
            mimeType: audioFile.mimeType ?? mimeTypeForDownloadExtension(audioFile.metadata.ext),
          ),
          size: audioFile.metadata.size,
        ),
      );
    }

    return files;
  }

  final hasAudio = downloadType == 'audiobook' || downloadType == 'both';
  final hasEbook = downloadType == 'ebook' || downloadType == 'both';

  if (hasAudio) {
    final audioFiles = item.media?.bookMedia?.audioFiles ?? const <AudioFile>[];
    var start = 0.0;
    final sortedAudioFiles = audioFiles.toList()..sort((left, right) => (left.index ?? 0).compareTo(right.index ?? 0));

    for (final audioFile in sortedAudioFiles) {
      if (isIgnoredDownloadSourceFile(filename: audioFile.metadata.filename, extension: audioFile.metadata.ext)) {
        continue;
      }

      final index = audioFile.index ?? fallbackIndex;
      _addDownloadSourceFile(
        files,
        seenInodes,
        DownloadSourceFile(
          ino: audioFile.ino,
          filename: audioFile.metadata.filename,
          extension: audioFile.metadata.ext,
          fileKind: 'audio',
          fileIndex: index,
          mimeType: audioFile.mimeType ?? mimeTypeForDownloadExtension(audioFile.metadata.ext),
          size: audioFile.metadata.size,
          track: InternalTrack(
            index: index,
            duration: audioFile.duration ?? 0,
            url: null,
            mimeType: audioFile.mimeType ?? mimeTypeForDownloadExtension(audioFile.metadata.ext),
            start: start,
            end: start + (audioFile.duration ?? 0),
          ),
        ),
      );
      start += audioFile.duration ?? 0;
      fallbackIndex = index + 1;
    }
  }

  if (hasEbook) {
    final ebookFile = item.media?.bookMedia?.ebookFile;
    if (ebookFile != null &&
        !isIgnoredDownloadSourceFile(filename: ebookFile.metadata.filename, extension: ebookFile.metadata.ext)) {
      _addDownloadSourceFile(
        files,
        seenInodes,
        DownloadSourceFile(
          ino: ebookFile.ino,
          filename: ebookFile.metadata.filename,
          extension: ebookFile.metadata.ext,
          fileKind: 'ebook',
          fileIndex: fallbackIndex,
          mimeType: mimeTypeForDownloadExtension(ebookFile.metadata.ext),
          size: ebookFile.metadata.size,
        ),
      );
      fallbackIndex += 1;
    }
  }

  final ebookFileInode = item.media?.bookMedia?.ebookFile?.ino;
  final libraryFiles = item.libraryFiles ?? const <LibraryFile>[];
  for (final libraryFile in libraryFiles) {
    if (isIgnoredDownloadSourceFile(filename: libraryFile.metadata.filename, extension: libraryFile.metadata.ext)) {
      continue;
    }

    final isEbook = _isEbookLibraryFile(libraryFile, ebookFileInode: ebookFileInode);
    if (isEbook && !hasEbook) {
      continue;
    }
    if (!isEbook && !hasAudio) {
      continue;
    }

    _addDownloadSourceFile(
      files,
      seenInodes,
      DownloadSourceFile(
        ino: libraryFile.ino,
        filename: libraryFile.metadata.filename,
        extension: libraryFile.metadata.ext,
        fileKind: isEbook ? 'ebook' : 'file',
        fileIndex: fallbackIndex,
        mimeType: mimeTypeForDownloadExtension(libraryFile.metadata.ext),
        size: libraryFile.metadata.size,
      ),
    );
    fallbackIndex += 1;
  }

  return files;
}

bool _isEbookLibraryFile(LibraryFile file, {String? ebookFileInode}) {
  if (file.ino == ebookFileInode || file.fileType == 'ebook') {
    return true;
  }

  return FileFormats.isEbook(file.metadata.ext) ||
      FileFormats.isEbook(file.metadata.filename) ||
      FileFormats.isEbook(file.metadata.path) ||
      FileFormats.isEbook(file.metadata.relPath);
}

void _addDownloadSourceFile(List<DownloadSourceFile> files, Set<String> seenInodes, DownloadSourceFile candidate) {
  final normalizedInode = candidate.ino.trim();
  if (normalizedInode.isEmpty || seenInodes.contains(normalizedInode)) {
    return;
  }
  seenInodes.add(normalizedInode);
  files.add(candidate);
}

bool isIgnoredDownloadSourceFile({required String filename, String? extension}) {
  final normalizedExtension = normalizeDownloadExtension(extension);
  if (normalizedExtension == 'json') {
    return true;
  }
  return filename.toLowerCase().trim().endsWith('.json');
}

String normalizeDownloadExtension(String? rawExtension) {
  if (rawExtension == null) {
    return '';
  }
  final trimmed = rawExtension.trim().toLowerCase();
  if (trimmed.isEmpty) {
    return '';
  }
  return trimmed.startsWith('.') ? trimmed.substring(1) : trimmed;
}

String sanitizeDownloadFilename(String originalFilename, {required int fileIndex, String? fallbackExtension}) {
  final cleaned = originalFilename.split(RegExp(r'[\\/]')).last.trim();
  if (cleaned.isNotEmpty) {
    return cleaned;
  }

  final normalizedExtension = normalizeDownloadExtension(fallbackExtension);
  final extensionSuffix = normalizedExtension.isEmpty ? '.bin' : '.$normalizedExtension';
  return 'file_${fileIndex + 1}$extensionSuffix';
}

String mimeTypeForDownloadExtension(String? extension) {
  switch (normalizeDownloadExtension(extension)) {
    case 'epub':
      return 'application/epub+zip';
    case 'pdf':
      return 'application/pdf';
    case 'm4b':
    case 'm4a':
      return 'audio/mp4';
    case 'aac':
      return 'audio/aac';
    case 'ogg':
    case 'oga':
      return 'audio/ogg';
    case 'opus':
      return 'audio/opus';
    case 'wav':
      return 'audio/wav';
    case 'flac':
      return 'audio/flac';
    case 'mp3':
      return 'audio/mpeg';
    default:
      return 'application/octet-stream';
  }
}

String? computeDownloadServerId({String? serverUrl, String? serverHost, int? serverPort, bool? serverSsl}) {
  final normalizedUrl = (serverUrl ?? '').trim().toLowerCase();
  final normalizedHost = (serverHost ?? '').trim().toLowerCase();
  final normalizedPort = serverPort?.toString() ?? '';
  final normalizedSsl = serverSsl == null ? '' : (serverSsl ? '1' : '0');

  final source = '$normalizedHost|$normalizedUrl|$normalizedPort|$normalizedSsl';
  if (source == '|||') {
    return null;
  }
  return sha256.convert(utf8.encode(source)).toString();
}

String normalizeDownloadFileIdentifier(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) {
    return '';
  }

  if (!kIsWeb && Platform.isWindows && RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(trimmed)) {
    return p.normalize(trimmed);
  }

  final parsed = Uri.tryParse(trimmed);
  if (parsed != null && parsed.scheme == 'file') {
    try {
      return p.normalize(parsed.toFilePath(windows: !kIsWeb && Platform.isWindows));
    } catch (_) {
      return trimmed;
    }
  }

  if (parsed != null && parsed.scheme.isNotEmpty) {
    return trimmed;
  }

  return p.normalize(trimmed);
}
