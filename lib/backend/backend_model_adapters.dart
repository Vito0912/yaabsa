import 'package:backend_abs/backend_abs.dart' show restoreAbsLibrarySnapshot;
import 'package:backend_abs/api/list/playlist_item.dart';
import 'package:backend_abs/api/list/playlist.dart';
import 'package:backend_abs/api/library_items/podcast_metadata.dart';
import 'package:backend_abs/api/library_items/podcast_media.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_abs/api/library/collapsed_series.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_data.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_named_entity.dart';
import 'package:backend_abs/api/library/library.dart';
import 'package:backend_abs/api/library/library_author.dart';
import 'package:backend_abs/api/library/request/library_filter.dart' as legacy_filter;
import 'package:backend_abs/api/library/search_library.dart';
import 'package:backend_abs/api/library/search_library_author.dart';
import 'package:backend_abs/api/library/search_series.dart';
import 'package:backend_abs/api/library_items/audio_file.dart';
import 'package:backend_abs/api/library_items/author.dart';
import 'package:backend_abs/api/library_items/book_media.dart';
import 'package:backend_abs/api/library_items/chapter.dart';
import 'package:backend_abs/api/library_items/library_file_metadata.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/media.dart';
import 'package:backend_abs/api/library_items/media_metadata.dart';
import 'package:backend_abs/api/library_items/series.dart';
import 'package:backend_abs/api/list/collection.dart';
import 'package:backend_abs/api/me/media_item_type.dart';
import 'package:backend_abs/api/me/media_progress.dart';

MediaLibrary restoreLibrarySnapshot(Map<String, dynamic> snapshot) {
  if (snapshot.containsKey('backendType')) {
    return MediaLibrary.fromJson(snapshot);
  }
  return restoreAbsLibrarySnapshot(snapshot);
}

extension MediaLibraryAdapter on MediaLibrary {
  String get legacyMediaType {
    switch (primaryKind) {
      case MediaKind.podcast:
        return 'podcast';
      case MediaKind.music:
        return 'music';
      case MediaKind.video:
        return 'video';
      case MediaKind.ebook:
        return 'ebook';
      case MediaKind.audiobook:
      case MediaKind.unknown:
        return 'book';
    }
  }

  Library toLegacyLibrary() {
    return Library.fromJson({
      ...extras,
      'id': id,
      'name': name,
      'displayOrder': displayOrder,
      'icon': iconHint ?? 'audiobookshelf',
      'mediaType': legacyMediaType,
      'provider': extras['provider'] ?? backendType,
      'settings': extras['settings'] ?? const <String, Object?>{},
      'createdAt': extras['createdAt'] ?? 0,
    });
  }
}

extension LegacyLibraryAdapter on Library {
  MediaLibrary toMediaLibrary({required String backendType}) {
    final kind = switch (mediaType.toLowerCase()) {
      'podcast' => MediaKind.podcast,
      'music' => MediaKind.music,
      'video' => MediaKind.video,
      'ebook' => MediaKind.ebook,
      _ => MediaKind.audiobook,
    };

    return MediaLibrary(
      id: id,
      backendType: backendType,
      name: name,
      displayOrder: displayOrder,
      iconHint: icon,
      primaryKind: kind,
      supportedKinds: <MediaKind>{kind},
      extras: {
        ...toJson(),
        'settings': settings.toJson(),
        'folders': folders?.map((folder) => folder.toJson()).toList(growable: false),
        'stats': stats?.toJson(),
      },
    );
  }
}

extension LegacyItemPresentationAdapter on LibraryItem {
  MediaItem toMediaItem({CoverAsset? cover, required String backendType}) {
    final book = media?.bookMedia;
    final podcast = media?.podcastMedia;
    final metadata = book?.metadata;
    final hasAudio = media?.hasAudio ?? false;
    final hasEbook = media?.hasBook ?? false;
    final kind = podcast != null || mediaType == 'podcast'
        ? MediaKind.podcast
        : hasEbook && !hasAudio
        ? MediaKind.ebook
        : MediaKind.audiobook;
    final group = collapsedSeries;
    final creators = metadata?.authors?.map((author) => PersonReference(id: author.id, name: author.name)).toList();
    final displayCreator = authorString?.trim();
    final seriesReferences = metadata?.series
        ?.map((entry) => SeriesReference(id: entry.id, name: entry.name, sequence: entry.sequence))
        .toList(growable: false);
    return MediaItem(
      id: id,
      libraryId: libraryId ?? '',
      backendType: backendType,
      kind: kind,
      title: title,
      subtitle: subtitle,
      facets: {if (hasAudio) MediaFacet.audio, if (hasEbook) MediaFacet.ebook},
      creators: creators?.isNotEmpty == true
          ? creators!
          : [if (displayCreator != null && displayCreator.isNotEmpty) PersonReference(name: displayCreator)],
      narrators: [for (final name in metadata?.narrators ?? const <String>[]) PersonReference(name: name)],
      series: seriesReferences ?? const [],
      seriesGroup: group == null
          ? null
          : SeriesGroupSummary(
              id: group.id,
              name: group.name ?? title,
              itemCount: group.numBooks ?? 0,
              itemIds: group.libraryItemIds ?? const [],
              sequenceRange: group.sequence,
            ),
      description: metadata?.description ?? podcast?.metadata.description,
      language: metadata?.language ?? podcast?.metadata.language,
      publisher: metadata?.publisher,
      publishedYear: metadata?.publishedYear,
      genres: metadata?.genres ?? podcast?.metadata.genres ?? const [],
      tags: book?.tags ?? podcast?.tags ?? const [],
      durationSeconds: media?.duration(),
      sizeBytes: book?.size ?? size,
      addedAtEpochMs: addedAt,
      updatedAtEpochMs: updatedAt,
      fileCreatedAtEpochMs: birthtimeMs,
      fileModifiedAtEpochMs: mtimeMs,
      coverVersion: updatedAt?.toString(),
      cover: cover,
      availability: isMissing == true
          ? ItemAvailabilityStatus.missing
          : isInvalid == true
          ? ItemAvailabilityStatus.invalid
          : ItemAvailabilityStatus.available,
      audio: book == null
          ? null
          : AudioFacetDetails(
              durationSeconds: book.duration ?? 0,
              trackCount: book.numTracks ?? book.audioFiles?.length ?? 0,
              chapters: [
                for (final chapter in book.chapters ?? const <Chapter>[])
                  MediaChapter(
                    id: chapter.id,
                    title: chapter.title,
                    startSeconds: chapter.start,
                    endSeconds: chapter.end,
                  ),
              ],
            ),
      ebook: hasEbook ? EbookFacetDetails(format: book?.ebookFormat ?? '') : null,
      podcast: podcast == null
          ? null
          : PodcastFacetDetails(episodeCount: podcast.numEpisodes ?? podcast.episodes?.length ?? 0),
    );
  }
}

extension MediaItemAdapter on MediaItem {
  LibraryItem toLegacyLibraryItem() {
    final authors = creators
        .map((person) => Author(id: person.id ?? person.name, name: person.name))
        .toList(growable: false);
    final legacySeries = series
        .map((entry) => Series(id: entry.id ?? entry.name, name: entry.name, sequence: entry.sequence))
        .toList(growable: false);
    final legacyChapters = (audio?.chapters ?? const <MediaChapter>[])
        .map(
          (chapter) =>
              Chapter(id: chapter.id, start: chapter.startSeconds, end: chapter.endSeconds, title: chapter.title),
        )
        .toList(growable: false);
    final legacyAudioFiles = (audio?.tracks ?? const <MediaTrack>[])
        .map(
          (track) => AudioFile(
            index: track.index,
            ino: track.fileId ?? '${track.index}',
            metadata: LibraryFileMetadata(
              filename: track.title,
              ext: '',
              path: '',
              relPath: '',
              size: track.sizeBytes ?? 0,
              mtimeMs: 0,
              ctimeMs: 0,
              birthtimeMs: 0,
            ),
            addedAt: 0,
            duration: track.durationSeconds,
            mimeType: track.mimeType ?? 'audio/mpeg',
            codec: track.codec,
          ),
        )
        .toList(growable: false);

    final bookMedia = BookMedia(
      id: id,
      libraryItemId: id,
      metadata: MediaMetadata(
        title: title,
        subtitle: subtitle,
        authors: authors,
        narrators: narrators.map((person) => person.name).toList(growable: false),
        series: legacySeries,
        authorName: creatorDisplay,
        narratorName: narratorDisplay,
        seriesName: primarySeries?.name,
        genres: genres,
        publishedYear: publishedYear,
        publisher: publisher,
        description: description,
        language: language,
      ),
      coverPath: cover?.uri,
      tags: tags,
      audioFiles: legacyAudioFiles,
      chapters: legacyChapters,
      numTracks: audio?.trackCount ?? legacyAudioFiles.length,
      numChapters: legacyChapters.length,
      numAudioFiles: legacyAudioFiles.length,
      duration: durationSeconds ?? audio?.durationSeconds,
      size: sizeBytes,
      ebookFormat: ebook?.format,
    );

    final podcastDetails = podcast;
    final podcastMedia = podcastDetails == null
        ? null
        : PodcastMedia(
            id: id,
            libraryItemId: id,
            metadata: PodcastMetadata(
              title: title,
              author: creatorDisplay,
              description: description,
              feedUrl: podcastDetails.feedUrl,
              genres: genres,
              language: language,
            ),
            coverPath: cover?.uri,
            tags: tags,
            episodes: podcastDetails.episodes.map((episode) => episode.toLegacyEpisode()).toList(growable: false),
            numEpisodes: podcastDetails.episodeCount,
            duration: durationSeconds,
          );
    final group = seriesGroup;
    return LibraryItem(
      id: id,
      ino: id,
      libraryId: libraryId,
      addedAt: addedAtEpochMs,
      updatedAt: updatedAtEpochMs,
      birthtimeMs: fileCreatedAtEpochMs,
      mtimeMs: fileModifiedAtEpochMs,
      isMissing: availability == ItemAvailabilityStatus.missing,
      isInvalid: availability == ItemAvailabilityStatus.invalid,
      mediaType: kind == MediaKind.podcast ? 'podcast' : 'book',
      media: Media(bookMedia: podcastMedia == null ? bookMedia : null, podcastMedia: podcastMedia),
      libraryFiles: const [],
      size: sizeBytes,
      collapsedSeries: group == null
          ? null
          : CollapsedSeries(
              id: group.id,
              name: group.name,
              numBooks: group.itemCount,
              libraryItemIds: group.itemIds,
              sequence: group.sequenceRange,
            ),
    );
  }
}

extension CatalogEntityAdapter on CatalogEntitySummary {
  LibraryAuthor toLegacyAuthor({required String libraryId}) {
    return LibraryAuthor(
      id: id,
      name: name,
      description: description,
      imagePath: image?.uri,
      libraryId: libraryId,
      addedAt: addedAtEpochMs ?? 0,
      updatedAt: updatedAtEpochMs ?? 0,
      numBooks: itemCount ?? 0,
    );
  }

  Series toLegacySeries() {
    return Series(
      id: id,
      name: name,
      description: description,
      numBooks: itemCount,
      totalDuration: totalDurationSeconds,
      addedAt: addedAtEpochMs,
      updatedAt: updatedAtEpochMs,
      libraryItemIds: previewItemIds,
    );
  }
}

extension PodcastEpisodeAdapter on PodcastEpisodeItem {
  Episode toLegacyEpisode() {
    return Episode(
      id: id,
      libraryItemId: itemId,
      title: title,
      subtitle: subtitle,
      description: description,
      season: season,
      episode: episodeNumber,
      publishedAt: publishedAtEpochMs,
      duration: durationSeconds,
    );
  }
}

extension MediaPlaylistAdapter on MediaPlaylist {
  Playlist toLegacyPlaylist({required String fallbackLibraryId, required List<MediaPlaylistEntry> entries}) {
    final ordered = [...entries]..sort((left, right) => left.position.compareTo(right.position));
    final items = ordered
        .map(
          (entry) => PlaylistItem(
            itemId: entry.itemId,
            episodeId: entry.episodeId,
            episode: entry.episode?.toLegacyEpisode(),
            libraryItem: entry.item?.toLegacyLibraryItem(),
          ),
        )
        .toList(growable: false);
    return Playlist(
      id: id,
      libraryId: libraryId ?? fallbackLibraryId,
      userId: ownerId,
      name: name,
      description: description,
      items: items,
      createdAt: createdAtEpochMs ?? 0,
      lastUpdate: updatedAtEpochMs ?? 0,
    );
  }
}

extension MediaCollectionAdapter on MediaCollection {
  Collection toLegacyCollection({required String fallbackLibraryId, List<MediaItem> items = const []}) {
    return Collection(
      id: id,
      libraryId: libraryId ?? fallbackLibraryId,
      name: name,
      description: description,
      items: items.map((item) => item.toLegacyLibraryItem()).toList(growable: false),
      numBooks: itemCount,
      lastUpdate: updatedAtEpochMs ?? 0,
      createdAt: createdAtEpochMs ?? 0,
    );
  }
}

extension LibrarySearchResultAdapter on LibrarySearchResult {
  SearchLibrary toLegacySearchLibrary({required String libraryId}) {
    return SearchLibrary(
      book: items.map((item) => SearchLibraryResult(libraryItem: item.toLegacyLibraryItem())).toList(growable: false),
      authors: authors
          .map(
            (author) => SearchLibraryAuthor(
              id: author.id,
              asin: null,
              name: author.name,
              description: author.description,
              imagePath: author.image?.uri,
              libraryId: libraryId,
              addedAt: 0,
              updatedAt: 0,
              numBooks: author.itemCount ?? 0,
            ),
          )
          .toList(growable: false),
      series: series
          .map((entry) => SearchSeries(series: entry.toLegacySeries(), books: const <LibraryItem>[]))
          .toList(growable: false),
      narrators: narrators
          .map((narrator) => SearchResultNarrator(name: narrator.name, numBooks: narrator.itemCount))
          .toList(growable: false),
    );
  }
}

extension LibraryFilterMetadataAdapter on LibraryFilterMetadata {
  LibraryFilterData toLegacyFilterData() {
    return LibraryFilterData(
      authors: authors.map(namedEntityFromCatalog).toList(growable: false),
      series: series.map(namedEntityFromCatalog).toList(growable: false),
      genres: genres,
      tags: tags,
      narrators: narrators,
      languages: languages,
      publishers: publishers,
      publishedDecades: publishedDecades,
      bookCount: bookCount,
      authorCount: authorCount,
      seriesCount: seriesCount,
      podcastCount: podcastCount,
      numIssues: numIssues,
      loadedAt: DateTime.now().millisecondsSinceEpoch,
    );
  }
}

LibrarySortField? mapLegacySortToField(String? rawSort) {
  return switch (rawSort) {
    'media.metadata.title' => LibrarySortField.title,
    'media.metadata.author' => LibrarySortField.author,
    'media.metadata.authorName' => LibrarySortField.authorFirstLast,
    'media.metadata.authorNameLF' => LibrarySortField.authorLastFirst,
    'media.metadata.publishedYear' => LibrarySortField.publishedYear,
    'addedAt' => LibrarySortField.addedAt,
    'size' => LibrarySortField.size,
    'media.duration' => LibrarySortField.duration,
    'media.numTracks' => LibrarySortField.tracks,
    'birthtimeMs' => LibrarySortField.birthtime,
    'mtimeMs' => LibrarySortField.modified,
    'progress' => LibrarySortField.progressUpdated,
    'progress.createdAt' => LibrarySortField.progressStarted,
    'progress.finishedAt' => LibrarySortField.progressFinished,
    'random' => LibrarySortField.random,
    'sequence' => LibrarySortField.sequence,
    'recent' => LibrarySortField.recent,
    _ => null,
  };
}

LibraryFilterNamedEntity namedEntityFromCatalog(CatalogEntitySummary entity) {
  return LibraryFilterNamedEntity(id: entity.id, name: entity.name);
}

LibraryFilter? mapLegacyFilterToBackend(String? rawFilter) {
  final normalized = rawFilter?.trim();
  if (normalized == null || normalized.isEmpty) {
    return null;
  }

  if (normalized == 'issues') {
    return const LibraryFilter.issues();
  }

  if (normalized == 'feed-open') {
    return const LibraryFilter.feedOpen();
  }

  final grouped = legacy_filter.parseGroupedLibraryFilterQuery(normalized);
  if (grouped == null) {
    return LibraryFilter.rawFallback(normalized);
  }

  switch (grouped.group) {
    case legacy_filter.LibraryFilterGroup.genres:
      return LibraryFilter.byGenre(grouped.value);
    case legacy_filter.LibraryFilterGroup.tags:
      return LibraryFilter.byTag(grouped.value);
    case legacy_filter.LibraryFilterGroup.series:
      return LibraryFilter.bySeries(grouped.value);
    case legacy_filter.LibraryFilterGroup.authors:
      return LibraryFilter.byCreator(grouped.value);
    case legacy_filter.LibraryFilterGroup.narrators:
      return LibraryFilter.byNarrator(grouped.value);
    case legacy_filter.LibraryFilterGroup.languages:
      return LibraryFilter.byLanguage(grouped.value);
    case legacy_filter.LibraryFilterGroup.progress:
      final progress = switch (grouped.value) {
        'in-progress' => ProgressFilterValue.inProgress,
        'finished' => ProgressFilterValue.finished,
        'not-started' => ProgressFilterValue.notStarted,
        'not-finished' => ProgressFilterValue.notFinished,
        _ => null,
      };
      return progress == null ? LibraryFilter.rawFallback(normalized) : LibraryFilter.byProgress(progress);
    case legacy_filter.LibraryFilterGroup.missing:
      for (final field in LibraryMissingField.values) {
        if (field.name == grouped.value) {
          return LibraryFilter.byMissing(field);
        }
      }
      return LibraryFilter.rawFallback(normalized);
    case legacy_filter.LibraryFilterGroup.tracks:
      final mode = switch (grouped.value) {
        'single' => LibraryTracksMode.single,
        'multi' => LibraryTracksMode.multi,
        _ => null,
      };
      return mode == null ? LibraryFilter.rawFallback(normalized) : LibraryFilter.byTracks(mode);
  }
}

MediaProgress mediaProgressFromRecord(MediaProgressRecord record, {required String userId}) {
  final nowMs = DateTime.now().millisecondsSinceEpoch;
  return MediaProgress(
    id: record.id ?? record.progressKey,
    userId: userId,
    libraryItemId: record.itemId,
    episodeId: record.episodeId,
    mediaItemType: record.episodeId != null && record.episodeId!.isNotEmpty
        ? MediaItemType.PODCAST_EPISODE
        : MediaItemType.BOOK,
    mediaItemId: record.episodeId ?? record.itemId,
    duration: record.durationSeconds,
    progress: record.fraction,
    currentTime: record.positionSeconds,
    isFinished: record.isFinished,
    hideFromContinueListening: record.hideFromContinueListening,
    ebookLocation: record.document?.location,
    ebookProgress: record.document?.fraction,
    lastUpdate: record.updatedAtEpochMs ?? nowMs,
    startedAt: record.startedAtEpochMs ?? nowMs,
    finishedAt: record.finishedAtEpochMs,
  );
}
