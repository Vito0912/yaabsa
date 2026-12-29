import 'package:backend_core/backend_core.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_file.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/models/internal_media.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yaabsa/util/file_formats.dart';
import 'package:yaabsa/util/download_destination.dart';

part 'internal_download.freezed.dart';
part 'internal_download.g.dart';

@unfreezed
abstract class InternalDownload with _$InternalDownload {
  InternalDownload._();

  factory InternalDownload({
    @JsonKey(name: "item") required LibraryItem? item,
    @JsonKey(name: "episode") required Episode? episode,
    @JsonKey(name: "mediaItem") MediaItem? mediaItem,
    @JsonKey(name: "backendType") String? backendType,
    @JsonKey(name: "tracks") required List<InternalTrack> tracks,
    @JsonKey(name: "expectedFileCount") int? expectedFileCount,
    @JsonKey(name: "auxiliaryFilePaths") @Default(<String>[]) List<String> auxiliaryFilePaths,
    @JsonKey(name: "saf", defaultValue: false) required bool saf,
    @JsonKey(name: "coverPath") String? coverPath,
    @JsonKey(name: "sidecarPaths") @Default(<String>[]) List<String> sidecarPaths,
    @JsonKey(name: "downloadType") @Default('both') String downloadType,
    @JsonKey(name: 'downloadBasePath') String? downloadBasePath,
    @JsonKey(name: 'downloadOrigin') @Default('manual') String downloadOrigin,
    @JsonKey(name: 'smartProfileIds') @Default(<String>[]) List<String> smartProfileIds,
    @JsonKey(name: 'managedBytes') int? managedBytes,
    @JsonKey(name: 'completedAt') int? completedAt,
  }) = _InternalDownload;

  bool get isPodcast {
    assert(item != null || episode != null, 'Either item or episode must be provided');
    // This just means podcast. Maybe a better name, because I ran into my own confusion why item was nullable.
    return episode != null;
  }

  int get numberOfTracks {
    if (isPodcast) {
      return 1;
    }

    final absCount = item?.media?.bookMedia?.audioFiles?.length;
    if (absCount != null) {
      return absCount;
    }

    return mediaItem?.audio?.trackCount ?? tracks.length;
  }

  int get numberOfDownloadedTracks {
    return tracks.where((track) => track.url != null && track.url!.trim().isNotEmpty).length;
  }

  int get numberOfFiles {
    final expected = expectedFileCount;
    if (expected != null && expected > 0) {
      return expected;
    }

    final resolvedItem = item;
    if (resolvedItem == null) {
      return numberOfTracks;
    }

    if (isPodcast) {
      return 1;
    }

    final hasAudio = downloadType == 'audiobook' || downloadType == 'both';
    final hasEbook = downloadType == 'ebook' || downloadType == 'both';

    final fileInodes = <String>{};
    void addFile(String inode, String filename, String extension) {
      final normalizedInode = inode.trim();
      if (normalizedInode.isEmpty ||
          extension.trim().toLowerCase().replaceFirst(RegExp(r'^\.'), '') == 'json' ||
          filename.trim().toLowerCase().endsWith('.json')) {
        return;
      }
      fileInodes.add(normalizedInode);
    }

    if (hasAudio) {
      for (final audioFile in resolvedItem.media?.bookMedia?.audioFiles ?? []) {
        addFile(audioFile.ino, audioFile.metadata.filename, audioFile.metadata.ext);
      }
    }
    final ebookFile = resolvedItem.media?.bookMedia?.ebookFile;
    if (hasEbook) {
      if (ebookFile != null) {
        addFile(ebookFile.ino, ebookFile.metadata.filename, ebookFile.metadata.ext);
      }
    }
    for (final libraryFile in resolvedItem.libraryFiles ?? const <LibraryFile>[]) {
      final metadata = libraryFile.metadata;
      final isEbook =
          libraryFile.ino == ebookFile?.ino ||
          libraryFile.fileType == 'ebook' ||
          FileFormats.isEbook(metadata.ext) ||
          FileFormats.isEbook(metadata.filename) ||
          FileFormats.isEbook(metadata.path) ||
          FileFormats.isEbook(metadata.relPath);
      if (isEbook ? hasEbook : hasAudio) {
        addFile(libraryFile.ino, metadata.filename, metadata.ext);
      }
    }
    return fileInodes.isNotEmpty ? fileInodes.length : numberOfTracks;
  }

  int get numberOfDownloadedFiles {
    return <String>{
      ...tracks.map((track) => track.url).whereType<String>().where((path) => path.trim().isNotEmpty),
      ...auxiliaryFilePaths.where((path) => path.trim().isNotEmpty),
    }.length;
  }

  bool get isComplete {
    if (downloadType == 'ebook') {
      final hasEbook = auxiliaryFilePaths.any(FileFormats.isEbook);
      return hasEbook;
    }

    if (downloadType == 'audiobook') {
      return numberOfDownloadedTracks == numberOfTracks && numberOfTracks > 0;
    }

    final hasEbook = auxiliaryFilePaths.any(FileFormats.isEbook);

    final ebookAvailable = item?.media?.bookMedia?.ebookFile != null || mediaItem?.hasEbook == true;
    final audioAvailable =
        (item?.media?.bookMedia?.audioFiles?.isNotEmpty ?? false) || (mediaItem?.hasAudio == true) || (episode != null);

    bool audioComplete = true;
    if (audioAvailable) {
      audioComplete = numberOfDownloadedTracks == numberOfTracks && numberOfTracks > 0;
    }

    bool ebookComplete = true;
    if (ebookAvailable) {
      ebookComplete = hasEbook;
    }

    return audioComplete && ebookComplete;
  }

  bool isCompleteForType(String requestedType) {
    if (requestedType == downloadType) {
      return isComplete;
    }

    return copyWith(downloadType: requestedType).isComplete;
  }

  Future<InternalDownload> resolvePaths() async {
    final basePath = downloadBasePath;
    if (basePath == null || basePath.isEmpty) {
      return this;
    }

    final resolvedBasePath = await resolveDownloadBasePath(basePath);

    final resolvedTracks = await Future.wait(
      tracks.map((track) async => track.copyWith(url: await resolveStoredDownloadPath(track.url, resolvedBasePath))),
    );
    final resolvedAuxiliaryPaths = await Future.wait(
      auxiliaryFilePaths.map((path) => resolveStoredDownloadPath(path, resolvedBasePath)),
    );
    final resolvedSidecarPaths = await Future.wait(
      sidecarPaths.map((path) => resolveStoredDownloadPath(path, resolvedBasePath)),
    );

    return copyWith(
      tracks: resolvedTracks,
      auxiliaryFilePaths: resolvedAuxiliaryPaths.whereType<String>().toList(growable: false),
      sidecarPaths: resolvedSidecarPaths.whereType<String>().toList(growable: false),
      coverPath: await resolveStoredDownloadPath(coverPath, resolvedBasePath),
    );
  }

  factory InternalDownload.fromJson(Map<String, dynamic> json) => _$InternalDownloadFromJson(json);
}
