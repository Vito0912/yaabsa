import 'package:backend_abs/src/wire/abs_media_item_dto.dart';
import 'package:backend_core/backend_core.dart';

typedef AbsCoverResolver = CoverAsset? Function(String itemId, {String? coverToken});

MediaItem mapAbsLibraryItemDto(AbsLibraryItemDto dto, {AbsCoverResolver? coverResolver}) {
  final itemId = dto.id ?? '';
  final media = dto.media ?? const AbsMediaDto();
  final metadata = media.metadata;

  final isPodcast = dto.mediaType?.toLowerCase() == 'podcast' || media.episodes != null || media.numEpisodes != null;

  final hasAudio = isPodcast
      ? ((media.episodes?.isNotEmpty ?? false) || (media.numEpisodes ?? 0) > 0)
      : (media.audioFiles.isNotEmpty ||
            media.numAudioFiles > 0 ||
            (media.numTracks ?? 0) > 0 ||
            media.tracks.isNotEmpty);

  final ebookFormat = media.ebookFormat ?? media.ebookFile?.ebookFormat;
  final hasEbook = !isPodcast && (media.ebookFile != null || (ebookFormat != null && ebookFormat.trim().isNotEmpty));

  final facets = <MediaFacet>{if (hasAudio) MediaFacet.audio, if (hasEbook) MediaFacet.ebook};

  final MediaKind kind;
  if (isPodcast) {
    kind = MediaKind.podcast;
  } else if (hasEbook && !hasAudio) {
    kind = MediaKind.ebook;
  } else {
    kind = MediaKind.audiobook;
  }

  final collapsedTitle = dto.collapsedSeries?.name;
  final title = (collapsedTitle != null && collapsedTitle.isNotEmpty) ? collapsedTitle : (metadata.title ?? 'Untitled');

  final tracks = media.tracks.indexed
      .map((entry) => mapAbsAudioTrackDto(entry.$2, fallbackIndex: entry.$1))
      .toList(growable: false);
  final chapters = mapAbsChapterDtos(media.chapters);

  final AudioFacetDetails? audioDetails;
  if (!isPodcast && hasAudio) {
    final trackCount =
        media.numTracks ??
        (tracks.isNotEmpty
            ? tracks.length
            : (media.audioFiles.isNotEmpty ? media.audioFiles.length : media.numAudioFiles));
    audioDetails = AudioFacetDetails(
      durationSeconds: media.duration ?? 0,
      trackCount: trackCount,
      tracks: tracks,
      chapters: chapters,
    );
  } else {
    audioDetails = null;
  }

  final EbookFacetDetails? ebookDetails;
  if (hasEbook) {
    ebookDetails = EbookFacetDetails(
      format: ebookFormat ?? '',
      fileId: media.ebookFile?.ino,
      sizeBytes: media.ebookFile?.metadata?.size,
    );
  } else {
    ebookDetails = null;
  }

  final PodcastFacetDetails? podcastDetails;
  if (isPodcast) {
    final episodes = (media.episodes ?? const <AbsEpisodeDto>[])
        .map((entry) => mapAbsEpisodeDto(entry, itemId: itemId))
        .toList(growable: false);
    podcastDetails = PodcastFacetDetails(
      episodeCount: media.numEpisodes ?? episodes.length,
      feedUrl: metadata.feedUrl,
      episodes: episodes,
    );
  } else {
    podcastDetails = null;
  }

  final coverToken = dto.updatedAt?.toString();
  final availability = dto.isMissing == true
      ? ItemAvailabilityStatus.missing
      : dto.isInvalid == true
      ? ItemAvailabilityStatus.invalid
      : ItemAvailabilityStatus.available;
  final seriesRefs = <SeriesReference>[
    for (final entry in metadata.series)
      if ((entry.name ?? '').trim().isNotEmpty)
        SeriesReference(id: entry.id, name: entry.name!.trim(), sequence: entry.sequence),
  ];
  if (seriesRefs.isEmpty && (metadata.seriesName?.trim().isNotEmpty ?? false)) {
    seriesRefs.add(SeriesReference(name: metadata.seriesName!.trim()));
  }

  final collapsed = dto.collapsedSeries;
  final seriesGroup =
      (collapsed != null && (collapsed.id?.isNotEmpty ?? false) && (collapsed.name?.isNotEmpty ?? false))
      ? SeriesGroupSummary(
          id: collapsed.id!,
          name: collapsed.name!,
          itemCount: collapsed.numBooks ?? 0,
          itemIds: collapsed.libraryItemIds,
          sequenceRange: collapsed.sequence,
        )
      : null;

  return MediaItem(
    id: itemId,
    libraryId: dto.libraryId ?? '',
    backendType: BackendTypeId.abs.value,
    kind: kind,
    facets: facets,
    title: title,
    subtitle: isPodcast ? null : metadata.subtitle,
    creators: _extractCreators(metadata, isPodcast: isPodcast),
    narrators: _extractNarrators(metadata),
    series: seriesRefs,
    seriesGroup: seriesGroup,
    description: metadata.description,
    language: metadata.language,
    publisher: metadata.publisher,
    publishedYear: metadata.publishedYear,
    genres: metadata.genres,
    tags: media.tags,
    durationSeconds: media.duration,
    sizeBytes: dto.size,
    addedAtEpochMs: dto.addedAt,
    updatedAtEpochMs: dto.updatedAt,
    fileCreatedAtEpochMs: dto.birthtimeMs,
    fileModifiedAtEpochMs: dto.mtimeMs,
    availability: availability,
    coverVersion: coverToken,
    cover: media.coverPath?.trim().isNotEmpty == true ? coverResolver?.call(itemId, coverToken: coverToken) : null,
    audio: audioDetails,
    ebook: ebookDetails,
    podcast: podcastDetails,
  );
}

MediaTrack mapAbsAudioTrackDto(
  AbsAudioTrackDto dto, {
  String? baseUrl,
  String? sessionId,
  int fallbackIndex = 0,
  Map<String, String> headers = const <String, String>{},
}) {
  final index = dto.index ?? fallbackIndex;
  final mimeType = dto.mimeType ?? '';
  final contentUrl = dto.contentUrl ?? '';
  final processedContentUrl = contentUrl.startsWith('/audiobookshelf') ? contentUrl.substring(15) : contentUrl;
  final isHls = mimeType.toLowerCase().contains('mpegurl');

  var streamUri = processedContentUrl;
  if (baseUrl != null && baseUrl.isNotEmpty) {
    final normalizedBase = baseUrl.endsWith('/') ? baseUrl : '$baseUrl/';
    final baseUri = Uri.parse(normalizedBase);
    if (isHls || sessionId == null || sessionId.isEmpty) {
      streamUri = baseUri.resolve(processedContentUrl.replaceFirst(RegExp(r'^/+'), '')).toString();
    } else {
      streamUri = '${normalizedBase}public/session/$sessionId/track/$index';
    }
  }

  return MediaTrack(
    index: index,
    title: dto.title ?? 'Track ${index + 1}',
    streamUri: streamUri,
    headers: headers,
    durationSeconds: dto.duration,
    startOffsetSeconds: dto.startOffset,
    mimeType: mimeType.isEmpty ? null : mimeType,
    sizeBytes: dto.metadata?.size,
    codec: dto.codec,
  );
}

List<MediaChapter> mapAbsChapterDtos(List<AbsChapterDto> dtos) {
  return dtos.indexed
      .map(
        (entry) => MediaChapter(
          id: entry.$2.id ?? entry.$1,
          title: entry.$2.title ?? 'Chapter ${entry.$1 + 1}',
          startSeconds: entry.$2.start,
          endSeconds: entry.$2.end,
        ),
      )
      .toList(growable: false);
}

PodcastEpisodeItem mapAbsEpisodeDto(AbsEpisodeDto dto, {required String itemId}) {
  return PodcastEpisodeItem(
    id: dto.id ?? '',
    itemId: dto.libraryItemId ?? itemId,
    title: dto.title ?? 'Untitled',
    subtitle: dto.subtitle,
    description: dto.description,
    durationSeconds: dto.audioFile?.duration ?? dto.duration,
    publishedAtEpochMs: dto.publishedAt,
    season: dto.season,
    episodeNumber: dto.episode,
  );
}

LibrarySearchResult mapAbsSearchResponseDto(AbsSearchResponseDto dto, {AbsCoverResolver? coverResolver}) {
  final items = <MediaItem>[
    for (final entry in dto.book)
      if (entry.libraryItem != null) mapAbsLibraryItemDto(entry.libraryItem!, coverResolver: coverResolver),
    for (final entry in dto.podcast)
      if (entry.libraryItem != null) mapAbsLibraryItemDto(entry.libraryItem!, coverResolver: coverResolver),
  ];

  final authors = _mapEntityDtos(dto.authors, kind: CatalogEntityKind.author);
  final narrators = _mapEntityDtos(dto.narrators, kind: CatalogEntityKind.narrator, useNameAsId: true);
  final series = <CatalogEntitySummary>[];
  for (final entry in dto.series) {
    final summary = entry.series;
    final name = summary?.name;
    if (summary == null || name == null || name.isEmpty) {
      continue;
    }

    final preview = entry.books
        .take(5)
        .map((book) => mapAbsLibraryItemDto(book, coverResolver: coverResolver))
        .toList();
    series.add(
      CatalogEntitySummary(
        id: summary.id ?? name,
        name: name,
        kind: CatalogEntityKind.series,
        description: summary.description,
        itemCount: entry.books.isEmpty ? summary.numBooks : entry.books.length,
        previewCovers: preview.map((item) => item.cover).whereType<CoverAsset>().toList(growable: false),
        previewItemIds: preview.map((item) => item.id).toList(growable: false),
      ),
    );
  }

  return LibrarySearchResult(
    items: items,
    authors: authors,
    series: series,
    narrators: narrators,
    entities: [
      ..._mapEntityDtos(dto.tags, kind: CatalogEntityKind.tag),
      ..._mapEntityDtos(dto.genres, kind: CatalogEntityKind.genre),
    ],
  );
}

List<PersonReference> _extractCreators(AbsMediaMetadataDto metadata, {required bool isPodcast}) {
  if (isPodcast) {
    final author = metadata.author;
    if (author == null || author.trim().isEmpty) {
      return const <PersonReference>[];
    }

    return author
        .split(',')
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)
        .map((name) => PersonReference(name: name))
        .toList(growable: false);
  }

  final people = <PersonReference>[];
  for (final entry in metadata.authors) {
    if (entry is Map) {
      final rawName = entry['name']?.toString().trim();
      final rawId = entry['id']?.toString().trim();
      if (rawName != null && rawName.isNotEmpty) {
        people.add(PersonReference(id: rawId?.isNotEmpty == true ? rawId : null, name: rawName));
      }
    } else if (entry is String && entry.trim().isNotEmpty) {
      people.add(PersonReference(name: entry.trim()));
    }
  }

  if (people.isNotEmpty) {
    return people;
  }

  final authorName = metadata.authorName;
  if (authorName != null && authorName.trim().isNotEmpty) {
    return authorName
        .split(',')
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)
        .map((name) => PersonReference(name: name))
        .toList(growable: false);
  }

  return const <PersonReference>[];
}

List<PersonReference> _extractNarrators(AbsMediaMetadataDto metadata) {
  if (metadata.narrators.isNotEmpty) {
    return metadata.narrators
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)
        .map((name) => PersonReference(name: name))
        .toList(growable: false);
  }

  final narratorName = metadata.narratorName;
  if (narratorName != null && narratorName.trim().isNotEmpty) {
    return narratorName
        .split(',')
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)
        .map((name) => PersonReference(name: name))
        .toList(growable: false);
  }

  return const <PersonReference>[];
}

List<CatalogEntitySummary> _mapEntityDtos(
  List<AbsSearchEntityDto> dtos, {
  required CatalogEntityKind kind,
  bool useNameAsId = false,
}) {
  final result = <CatalogEntitySummary>[];
  for (final dto in dtos) {
    final name = dto.name ?? '';
    if (name.isEmpty) {
      continue;
    }

    result.add(
      CatalogEntitySummary(
        id: useNameAsId ? name : (dto.id ?? name),
        name: name,
        kind: kind,
        description: dto.description,
        itemCount: dto.numBooks ?? dto.numItems,
      ),
    );
  }

  return result;
}
