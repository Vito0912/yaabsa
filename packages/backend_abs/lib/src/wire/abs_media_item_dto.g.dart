// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_media_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsAuthorRefDto _$AbsAuthorRefDtoFromJson(Map<String, dynamic> json) =>
    _AbsAuthorRefDto(id: jsonStringFromDynamic(json['id']), name: jsonStringFromDynamic(json['name']));

Map<String, dynamic> _$AbsAuthorRefDtoToJson(_AbsAuthorRefDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_AbsSeriesRefDto _$AbsSeriesRefDtoFromJson(Map<String, dynamic> json) => _AbsSeriesRefDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonStringFromDynamic(json['name']),
  sequence: jsonStringFromDynamic(json['sequence']),
);

Map<String, dynamic> _$AbsSeriesRefDtoToJson(_AbsSeriesRefDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'sequence': instance.sequence,
};

_AbsChapterDto _$AbsChapterDtoFromJson(Map<String, dynamic> json) => _AbsChapterDto(
  id: jsonIntFromDynamic(json['id']),
  start: json['start'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['start']),
  end: json['end'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['end']),
  title: jsonStringFromDynamic(json['title']),
);

Map<String, dynamic> _$AbsChapterDtoToJson(_AbsChapterDto instance) => <String, dynamic>{
  'id': instance.id,
  'start': instance.start,
  'end': instance.end,
  'title': instance.title,
};

_AbsFileMetadataDto _$AbsFileMetadataDtoFromJson(Map<String, dynamic> json) =>
    _AbsFileMetadataDto(size: jsonIntFromDynamic(json['size']));

Map<String, dynamic> _$AbsFileMetadataDtoToJson(_AbsFileMetadataDto instance) => <String, dynamic>{
  'size': instance.size,
};

_AbsAudioTrackDto _$AbsAudioTrackDtoFromJson(Map<String, dynamic> json) => _AbsAudioTrackDto(
  index: jsonIntFromDynamic(json['index']),
  startOffset: json['startOffset'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['startOffset']),
  duration: json['duration'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['duration']),
  title: jsonStringFromDynamic(json['title']),
  contentUrl: jsonStringFromDynamic(json['contentUrl']),
  mimeType: jsonStringFromDynamic(json['mimeType']),
  codec: jsonStringFromDynamic(json['codec']),
  metadata: json['metadata'] == null ? null : AbsFileMetadataDto.fromJson(json['metadata'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbsAudioTrackDtoToJson(_AbsAudioTrackDto instance) => <String, dynamic>{
  'index': instance.index,
  'startOffset': instance.startOffset,
  'duration': instance.duration,
  'title': instance.title,
  'contentUrl': instance.contentUrl,
  'mimeType': instance.mimeType,
  'codec': instance.codec,
  'metadata': instance.metadata,
};

_AbsEbookFileDto _$AbsEbookFileDtoFromJson(Map<String, dynamic> json) => _AbsEbookFileDto(
  ino: jsonStringFromDynamic(json['ino']),
  ebookFormat: jsonStringFromDynamic(json['ebookFormat']),
  metadata: json['metadata'] == null ? null : AbsFileMetadataDto.fromJson(json['metadata'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbsEbookFileDtoToJson(_AbsEbookFileDto instance) => <String, dynamic>{
  'ino': instance.ino,
  'ebookFormat': instance.ebookFormat,
  'metadata': instance.metadata,
};

_AbsEpisodeAudioFileDto _$AbsEpisodeAudioFileDtoFromJson(Map<String, dynamic> json) =>
    _AbsEpisodeAudioFileDto(duration: jsonDoubleFromDynamic(json['duration']));

Map<String, dynamic> _$AbsEpisodeAudioFileDtoToJson(_AbsEpisodeAudioFileDto instance) => <String, dynamic>{
  'duration': instance.duration,
};

_AbsEpisodeDto _$AbsEpisodeDtoFromJson(Map<String, dynamic> json) => _AbsEpisodeDto(
  id: jsonStringFromDynamic(json['id']),
  libraryItemId: jsonStringFromDynamic(json['libraryItemId']),
  title: jsonStringFromDynamic(json['title']),
  subtitle: jsonStringFromDynamic(json['subtitle']),
  description: jsonStringFromDynamic(json['description']),
  duration: jsonDoubleFromDynamic(json['duration']),
  publishedAt: jsonIntFromDynamic(json['publishedAt']),
  season: jsonStringFromDynamic(json['season']),
  episode: jsonStringFromDynamic(json['episode']),
  audioFile: json['audioFile'] == null
      ? null
      : AbsEpisodeAudioFileDto.fromJson(json['audioFile'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbsEpisodeDtoToJson(_AbsEpisodeDto instance) => <String, dynamic>{
  'id': instance.id,
  'libraryItemId': instance.libraryItemId,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'duration': instance.duration,
  'publishedAt': instance.publishedAt,
  'season': instance.season,
  'episode': instance.episode,
  'audioFile': instance.audioFile,
};

_AbsMediaMetadataDto _$AbsMediaMetadataDtoFromJson(Map<String, dynamic> json) => _AbsMediaMetadataDto(
  title: jsonStringFromDynamic(json['title']),
  subtitle: jsonStringFromDynamic(json['subtitle']),
  author: jsonStringFromDynamic(json['author']),
  authorName: jsonStringFromDynamic(json['authorName']),
  authors: json['authors'] as List<dynamic>? ?? const <Object?>[],
  narratorName: jsonStringFromDynamic(json['narratorName']),
  narrators: json['narrators'] == null ? const <String>[] : jsonStringListFromDynamic(json['narrators']),
  seriesName: jsonStringFromDynamic(json['seriesName']),
  series: json['series'] == null ? const <AbsSeriesRefDto>[] : _absSeriesRefListFromDynamic(json['series']),
  description: jsonStringFromDynamic(json['description']),
  language: jsonStringFromDynamic(json['language']),
  publisher: jsonStringFromDynamic(json['publisher']),
  publishedYear: jsonStringFromDynamic(json['publishedYear']),
  genres: json['genres'] == null ? const <String>[] : jsonStringListFromDynamic(json['genres']),
  feedUrl: jsonStringFromDynamic(json['feedUrl']),
);

Map<String, dynamic> _$AbsMediaMetadataDtoToJson(_AbsMediaMetadataDto instance) => <String, dynamic>{
  'title': instance.title,
  'subtitle': instance.subtitle,
  'author': instance.author,
  'authorName': instance.authorName,
  'authors': instance.authors,
  'narratorName': instance.narratorName,
  'narrators': instance.narrators,
  'seriesName': instance.seriesName,
  'series': instance.series,
  'description': instance.description,
  'language': instance.language,
  'publisher': instance.publisher,
  'publishedYear': instance.publishedYear,
  'genres': instance.genres,
  'feedUrl': instance.feedUrl,
};

_AbsMediaDto _$AbsMediaDtoFromJson(Map<String, dynamic> json) => _AbsMediaDto(
  metadata: json['metadata'] == null
      ? const AbsMediaMetadataDto()
      : AbsMediaMetadataDto.fromJson(json['metadata'] as Map<String, dynamic>),
  coverPath: jsonStringFromDynamic(json['coverPath']),
  duration: jsonDoubleFromDynamic(json['duration']),
  tags: json['tags'] == null ? const <String>[] : jsonStringListFromDynamic(json['tags']),
  numAudioFiles: json['numAudioFiles'] == null ? 0 : jsonIntRequiredFromDynamic(json['numAudioFiles']),
  numTracks: jsonIntFromDynamic(json['numTracks']),
  audioFiles: json['audioFiles'] as List<dynamic>? ?? const <Object?>[],
  tracks:
      (json['tracks'] as List<dynamic>?)?.map((e) => AbsAudioTrackDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsAudioTrackDto>[],
  chapters:
      (json['chapters'] as List<dynamic>?)?.map((e) => AbsChapterDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsChapterDto>[],
  ebookFormat: jsonStringFromDynamic(json['ebookFormat']),
  ebookFile: json['ebookFile'] == null ? null : AbsEbookFileDto.fromJson(json['ebookFile'] as Map<String, dynamic>),
  numEpisodes: jsonIntFromDynamic(json['numEpisodes']),
  episodes: (json['episodes'] as List<dynamic>?)
      ?.map((e) => AbsEpisodeDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AbsMediaDtoToJson(_AbsMediaDto instance) => <String, dynamic>{
  'metadata': instance.metadata,
  'coverPath': instance.coverPath,
  'duration': instance.duration,
  'tags': instance.tags,
  'numAudioFiles': instance.numAudioFiles,
  'numTracks': instance.numTracks,
  'audioFiles': instance.audioFiles,
  'tracks': instance.tracks,
  'chapters': instance.chapters,
  'ebookFormat': instance.ebookFormat,
  'ebookFile': instance.ebookFile,
  'numEpisodes': instance.numEpisodes,
  'episodes': instance.episodes,
};

_AbsCollapsedSeriesDto _$AbsCollapsedSeriesDtoFromJson(Map<String, dynamic> json) => _AbsCollapsedSeriesDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonStringFromDynamic(json['name']),
  sequence: jsonStringFromDynamic(json['sequence']),
  libraryItemIds: json['libraryItemIds'] == null ? const <String>[] : jsonStringListFromDynamic(json['libraryItemIds']),
  numBooks: jsonIntFromDynamic(json['numBooks']),
);

Map<String, dynamic> _$AbsCollapsedSeriesDtoToJson(_AbsCollapsedSeriesDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'sequence': instance.sequence,
  'libraryItemIds': instance.libraryItemIds,
  'numBooks': instance.numBooks,
};

_AbsLibraryItemDto _$AbsLibraryItemDtoFromJson(Map<String, dynamic> json) => _AbsLibraryItemDto(
  id: jsonStringFromDynamic(json['id']),
  libraryId: jsonStringFromDynamic(json['libraryId']),
  ino: jsonStringFromDynamic(json['ino']),
  relPath: jsonStringFromDynamic(json['relPath']),
  mediaType: jsonStringFromDynamic(json['mediaType']),
  isMissing: jsonBoolFromDynamic(json['isMissing']),
  isInvalid: jsonBoolFromDynamic(json['isInvalid']),
  size: jsonIntFromDynamic(json['size']),
  addedAt: jsonIntFromDynamic(json['addedAt']),
  birthtimeMs: jsonIntFromDynamic(json['birthtimeMs']),
  mtimeMs: jsonIntFromDynamic(json['mtimeMs']),
  updatedAt: jsonIntFromDynamic(json['updatedAt']),
  media: json['media'] == null ? null : AbsMediaDto.fromJson(json['media'] as Map<String, dynamic>),
  collapsedSeries: json['collapsedSeries'] == null
      ? null
      : AbsCollapsedSeriesDto.fromJson(json['collapsedSeries'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbsLibraryItemDtoToJson(_AbsLibraryItemDto instance) => <String, dynamic>{
  'id': instance.id,
  'libraryId': instance.libraryId,
  'ino': instance.ino,
  'relPath': instance.relPath,
  'mediaType': instance.mediaType,
  'isMissing': instance.isMissing,
  'isInvalid': instance.isInvalid,
  'size': instance.size,
  'addedAt': instance.addedAt,
  'birthtimeMs': instance.birthtimeMs,
  'mtimeMs': instance.mtimeMs,
  'updatedAt': instance.updatedAt,
  'media': instance.media,
  'collapsedSeries': instance.collapsedSeries,
};

_AbsLibraryItemsResponseDto _$AbsLibraryItemsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AbsLibraryItemsResponseDto(
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => AbsLibraryItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AbsLibraryItemDto>[],
      total: jsonIntFromDynamic(json['total']),
      limit: jsonIntFromDynamic(json['limit']),
      page: jsonIntFromDynamic(json['page']),
    );

Map<String, dynamic> _$AbsLibraryItemsResponseDtoToJson(_AbsLibraryItemsResponseDto instance) => <String, dynamic>{
  'results': instance.results,
  'total': instance.total,
  'limit': instance.limit,
  'page': instance.page,
};

_AbsSearchEntryDto _$AbsSearchEntryDtoFromJson(Map<String, dynamic> json) => _AbsSearchEntryDto(
  libraryItem: json['libraryItem'] == null
      ? null
      : AbsLibraryItemDto.fromJson(json['libraryItem'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbsSearchEntryDtoToJson(_AbsSearchEntryDto instance) => <String, dynamic>{
  'libraryItem': instance.libraryItem,
};

_AbsSearchEntityDto _$AbsSearchEntityDtoFromJson(Map<String, dynamic> json) => _AbsSearchEntityDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonStringFromDynamic(json['name']),
  description: jsonStringFromDynamic(json['description']),
  numBooks: jsonIntFromDynamic(json['numBooks']),
  numItems: jsonIntFromDynamic(json['numItems']),
);

Map<String, dynamic> _$AbsSearchEntityDtoToJson(_AbsSearchEntityDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'numBooks': instance.numBooks,
  'numItems': instance.numItems,
};

_AbsSearchSeriesDto _$AbsSearchSeriesDtoFromJson(Map<String, dynamic> json) => _AbsSearchSeriesDto(
  series: json['series'] == null ? null : AbsSearchEntityDto.fromJson(json['series'] as Map<String, dynamic>),
  books:
      (json['books'] as List<dynamic>?)?.map((e) => AbsLibraryItemDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsLibraryItemDto>[],
);

Map<String, dynamic> _$AbsSearchSeriesDtoToJson(_AbsSearchSeriesDto instance) => <String, dynamic>{
  'series': instance.series,
  'books': instance.books,
};

_AbsSearchResponseDto _$AbsSearchResponseDtoFromJson(Map<String, dynamic> json) => _AbsSearchResponseDto(
  book:
      (json['book'] as List<dynamic>?)?.map((e) => AbsSearchEntryDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsSearchEntryDto>[],
  podcast:
      (json['podcast'] as List<dynamic>?)?.map((e) => AbsSearchEntryDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsSearchEntryDto>[],
  authors:
      (json['authors'] as List<dynamic>?)
          ?.map((e) => AbsSearchEntityDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsSearchEntityDto>[],
  narrators:
      (json['narrators'] as List<dynamic>?)
          ?.map((e) => AbsSearchEntityDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsSearchEntityDto>[],
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => AbsSearchEntityDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsSearchEntityDto>[],
  genres:
      (json['genres'] as List<dynamic>?)?.map((e) => AbsSearchEntityDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsSearchEntityDto>[],
  series:
      (json['series'] as List<dynamic>?)?.map((e) => AbsSearchSeriesDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsSearchSeriesDto>[],
);

Map<String, dynamic> _$AbsSearchResponseDtoToJson(_AbsSearchResponseDto instance) => <String, dynamic>{
  'book': instance.book,
  'podcast': instance.podcast,
  'authors': instance.authors,
  'narrators': instance.narrators,
  'tags': instance.tags,
  'genres': instance.genres,
  'series': instance.series,
};
