import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_engagement_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

typedef AudioSiloCoverResolver = CoverAsset? Function(String itemId, {String? coverToken});

MediaItem mapAudioSiloBookDto(
  AudioSiloBookDto dto, {
  AudioSiloCoverResolver? coverResolver,
  String Function()? baseUrlProvider,
  Map<String, String> Function()? authHeadersProvider,
}) {
  final libraryId = dto.libraryId ?? '';
  final relPath = dto.relPath ?? '';
  final itemId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath);

  final creators = _splitCredits(dto.author).map((name) => PersonReference(name: name)).toList(growable: false);
  final narrators = _splitCredits(dto.narrator).map((name) => PersonReference(name: name)).toList(growable: false);
  final series = _buildSeriesReferences(dto);
  final addedAtMs = parseIsoEpochMs(dto.addedAt);
  final chapters = mapAudioSiloChapterDtos(dto.chapters);
  final tracks = _buildTracksFromFiles(
    libraryId: libraryId,
    files: dto.files,
    fallbackCodec: dto.codec,
    baseUrlProvider: baseUrlProvider,
    authHeadersProvider: authHeadersProvider,
  );

  final duration = dto.duration ?? 0;
  final audioDetails = AudioFacetDetails(
    durationSeconds: duration,
    trackCount: tracks.isNotEmpty ? tracks.length : dto.files.length,
    tracks: tracks,
    chapters: chapters,
    codec: dto.codec,
  );

  final ebookDetails = _buildEbookFacet(dto.ebook);
  final facets = <MediaFacet>{MediaFacet.audio, if (ebookDetails != null) MediaFacet.ebook};

  return MediaItem(
    id: itemId,
    libraryId: libraryId,
    backendType: BackendTypeId.audiosilo.value,
    kind: MediaKind.audiobook,
    facets: facets,
    title: dto.title ?? 'Untitled',
    subtitle: dto.subtitle,
    creators: creators,
    narrators: narrators,
    series: series,
    description: dto.description,
    language: dto.language,
    publisher: dto.publisher,
    publishedYear: dto.published,
    genres: dto.genres,
    tags: dto.tags,
    durationSeconds: dto.duration,
    sizeBytes: dto.size,
    addedAtEpochMs: addedAtMs,
    coverVersion: dto.coverVersion,
    cover: coverResolver?.call(itemId, coverToken: dto.coverVersion),
    workId: jsonNonEmptyString(dto.workId),
    isAbridged: dto.abridged,
    hasGeneratedCompanion: dto.generated,
    readAlongState: jsonNonEmptyString(dto.readalong?.state),
    audio: audioDetails,
    ebook: ebookDetails,
  );
}

List<MediaChapter> mapAudioSiloChapterDtos(List<AudioSiloChapterDto> dtos) {
  final chapters = <MediaChapter>[];

  for (final dto in dtos) {
    final chapterLength = dto.end > dto.start ? dto.end - dto.start : 0.0;
    final startSeconds = dto.bookOffset;
    final endSeconds = startSeconds + chapterLength;

    chapters.add(
      MediaChapter(
        id: dto.index,
        title: dto.title ?? 'Chapter ${dto.index + 1}',
        startSeconds: startSeconds,
        endSeconds: endSeconds,
      ),
    );
  }

  return chapters;
}

List<MediaTrack> buildAudioSiloTracks({
  required String libraryId,
  required List<AudioSiloBookFileDto> files,
  required String baseUrl,
  required Map<String, String> headers,
  String? fallbackCodec,
  bool transcode = false,
  double? startTimeSeconds,
}) {
  final normalizedBase = trimTrailingSlash(baseUrl);
  final sortedFiles = [...files]..sort((left, right) => left.seq.compareTo(right.seq));

  final tracks = <MediaTrack>[];
  var runningOffset = 0.0;

  for (var i = 0; i < sortedFiles.length; i++) {
    final file = sortedFiles[i];
    final filePath = file.relPath ?? '';
    if (filePath.isEmpty) {
      continue;
    }

    final queryParameters = <String, String>{
      'path': filePath,
      if (transcode) 'transcode': '1',
      if (transcode && startTimeSeconds != null && startTimeSeconds > 0) 't': startTimeSeconds.toString(),
    };

    final streamUri = Uri.parse('$normalizedBase/api/v1/libraries/${Uri.encodeComponent(libraryId)}/stream')
        .replace(queryParameters: queryParameters);

    tracks.add(
      MediaTrack(
        index: i,
        title: _fileNameFromPath(filePath),
        streamUri: streamUri.toString(),
        headers: headers,
        durationSeconds: file.duration,
        startOffsetSeconds: runningOffset,
        mimeType: transcode ? 'audio/mpeg' : _mimeTypeForFormat(file.format),
        sizeBytes: file.size,
        fileId: filePath,
        codec: transcode ? 'mp3' : fallbackCodec,
      ),
    );

    runningOffset += file.duration;
  }

  return tracks;
}

List<SeriesReference> _buildSeriesReferences(AudioSiloBookDto dto) {
  if (dto.seriesList.isNotEmpty) {
    final refs = <SeriesReference>[];
    for (final entry in dto.seriesList) {
      final name = entry.name?.trim();
      if (name == null || name.isEmpty) {
        continue;
      }

      refs.add(SeriesReference(name: name, sequence: _formatSeriesPosition(entry.position, entry.positionEnd)));
    }

    if (refs.isNotEmpty) {
      return List<SeriesReference>.unmodifiable(refs);
    }
  }

  final primaryName = dto.series?.trim();
  if (primaryName != null && primaryName.isNotEmpty) {
    final startDouble = double.tryParse(dto.seriesIndex ?? '');
    final sequence = _formatSeriesPosition(startDouble, dto.seriesIndexEnd) ?? jsonNonEmptyString(dto.seriesIndex);
    return <SeriesReference>[SeriesReference(name: primaryName, sequence: sequence)];
  }

  return const <SeriesReference>[];
}

String? _formatSeriesPosition(double? start, double? end) {
  if (start == null || start <= 0) {
    return null;
  }

  final startText = _formatNumericSequence(start);
  if (end != null && end > start) {
    return '$startText-${_formatNumericSequence(end)}';
  }

  return startText;
}

String _formatNumericSequence(double value) {
  if (value == value.roundToDouble()) {
    return value.toInt().toString();
  }

  return value.toString();
}

EbookFacetDetails? _buildEbookFacet(AudioSiloEbookDto? ebook) {
  final path = jsonNonEmptyString(ebook?.path);
  if (path == null) {
    return null;
  }

  final dotIndex = path.lastIndexOf('.');
  final format = dotIndex >= 0 && dotIndex + 1 < path.length ? path.substring(dotIndex + 1).toLowerCase() : 'epub';

  return EbookFacetDetails(format: format, fileId: path, sizeBytes: ebook?.size);
}

List<MediaTrack> _buildTracksFromFiles({
  required String libraryId,
  required List<AudioSiloBookFileDto> files,
  required String? fallbackCodec,
  required String Function()? baseUrlProvider,
  required Map<String, String> Function()? authHeadersProvider,
}) {
  if (files.isEmpty || baseUrlProvider == null) {
    return const <MediaTrack>[];
  }

  return buildAudioSiloTracks(
    libraryId: libraryId,
    files: files,
    baseUrl: baseUrlProvider(),
    headers: authHeadersProvider?.call() ?? const <String, String>{},
    fallbackCodec: fallbackCodec,
  );
}

List<String> _splitCredits(String? raw) {
  if (raw == null || raw.trim().isEmpty) {
    return const <String>[];
  }

  return raw.split(',').map((entry) => entry.trim()).where((entry) => entry.isNotEmpty).toList(growable: false);
}

String _fileNameFromPath(String relPath) {
  final lastSlash = relPath.lastIndexOf('/');
  if (lastSlash < 0 || lastSlash + 1 >= relPath.length) {
    return relPath;
  }

  return relPath.substring(lastSlash + 1);
}

String? _mimeTypeForFormat(String? format) {
  switch ((format ?? '').trim().toLowerCase()) {
    case 'm4b':
    case 'm4a':
    case 'mp4':
      return 'audio/mp4';
    case 'mp3':
      return 'audio/mpeg';
    case 'flac':
      return 'audio/flac';
    case 'ogg':
    case 'opus':
      return 'audio/ogg';
    case 'mka':
      return 'audio/x-matroska';
    default:
      return null;
  }
}

List<MediaItem> mapAudioSiloFavourites(
  List<AudioSiloFavouriteDto> rows, {
  required AudioSiloCoverResolver coverResolver,
  String? libraryFilter,
  int? limit,
}) {
  final items = <MediaItem>[];
  for (final row in rows) {
    if (limit != null && items.length >= limit) {
      break;
    }
    if (libraryFilter != null && libraryFilter.isNotEmpty && row.libraryId != libraryFilter) {
      continue;
    }
    final isBook = row.isBook ?? true;
    if (!isBook) {
      continue;
    }

    final libraryId = row.libraryId;
    final relPath = row.path;
    if (libraryId == null || relPath == null) {
      continue;
    }

    final itemId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath);
    final coverVersion = row.coverVersion;
    final seriesName = row.series;
    final author = row.author;

    items.add(
      MediaItem(
        id: itemId,
        libraryId: libraryId,
        backendType: BackendTypeId.audiosilo.value,
        kind: MediaKind.audiobook,
        facets: const <MediaFacet>{MediaFacet.audio},
        title: row.title ?? relPath,
        creators: author == null ? const <PersonReference>[] : <PersonReference>[PersonReference(name: author)],
        series: seriesName == null
            ? const <SeriesReference>[]
            : <SeriesReference>[SeriesReference(name: seriesName, sequence: row.seriesIndex)],
        durationSeconds: row.duration,
        coverVersion: coverVersion,
        cover: coverResolver(itemId, coverToken: coverVersion),
      ),
    );
  }
  return List<MediaItem>.unmodifiable(items);
}
