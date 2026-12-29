import 'package:backend_core/backend_core.dart';
import 'package:backend_storyteller/src/wire/storyteller_book_dto.dart';

const String kStorytellerDefaultLibraryId = 'storyteller-library';

typedef StorytellerCoverResolver = CoverAsset? Function(
  String itemId, {
  String? coverToken,
  int? width,
  int? height,
  bool raw,
});

MediaItem mapStorytellerBookDto(StorytellerBookDto dto, {required StorytellerCoverResolver coverResolver}) {
  final hasAudio = dto.hasAudiobook;
  final hasEbook = dto.hasEbook || dto.hasReadaloud;

  final facets = <MediaFacet>{if (hasAudio) MediaFacet.audio, if (hasEbook) MediaFacet.ebook};

  final kind = hasAudio ? MediaKind.audiobook : MediaKind.ebook;
  final creators = dto.authors
      .map((author) => PersonReference(id: author.id, name: author.name))
      .toList(growable: false);
  final narrators = dto.narrators
      .map((narrator) => PersonReference(id: narrator.id, name: narrator.name))
      .toList(growable: false);
  final series = dto.series
      .map((entry) => SeriesReference(id: entry.id, name: entry.name, sequence: entry.sequence))
      .toList(growable: false);

  final coverToken = dto.updatedAtEpochMs?.toString();
  final cover = coverResolver(dto.uuid, coverToken: coverToken);

  final publishedYear = _extractYear(dto.publicationDate);

  return MediaItem(
    id: dto.uuid,
    libraryId: kStorytellerDefaultLibraryId,
    backendType: BackendTypeId.storyteller.value,
    kind: kind,
    facets: facets,
    title: dto.title,
    subtitle: dto.subtitle,
    creators: creators,
    narrators: narrators,
    series: series,
    description: dto.description,
    language: dto.language,
    publisher: dto.publisher,
    publishedYear: publishedYear,
    tags: dto.tags,
    durationSeconds: dto.durationSeconds,
    addedAtEpochMs: dto.createdAtEpochMs,
    updatedAtEpochMs: dto.updatedAtEpochMs,
    coverVersion: coverToken,
    cover: cover,
    readAlongState: dto.hasReadaloud ? (dto.isReadaloudReady ? 'ready' : (dto.readaloudStatus ?? 'processing')) : null,
    audio: hasAudio ? AudioFacetDetails(durationSeconds: dto.durationSeconds ?? 0) : null,
    ebook: hasEbook ? EbookFacetDetails(format: 'epub', fileId: dto.hasReadaloud ? 'readaloud' : 'ebook') : null,
  );
}

String? _extractYear(String? dateString) {
  if (dateString == null || dateString.isEmpty) {
    return null;
  }

  final match = RegExp(r'(\d{4})').firstMatch(dateString);
  return match?.group(1);
}
