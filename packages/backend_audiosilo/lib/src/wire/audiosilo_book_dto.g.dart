// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_book_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloSeriesRefDto _$AudioSiloSeriesRefDtoFromJson(Map<String, dynamic> json) => _AudioSiloSeriesRefDto(
  name: jsonStringFromDynamic(json['name']),
  position: jsonDoubleFromDynamic(json['position']),
  positionEnd: jsonDoubleFromDynamic(json['position_end']),
);

Map<String, dynamic> _$AudioSiloSeriesRefDtoToJson(_AudioSiloSeriesRefDto instance) => <String, dynamic>{
  'name': instance.name,
  'position': instance.position,
  'position_end': instance.positionEnd,
};

_AudioSiloEbookDto _$AudioSiloEbookDtoFromJson(Map<String, dynamic> json) => _AudioSiloEbookDto(
  path: jsonStringFromDynamic(json['path']),
  size: jsonIntFromDynamic(json['size']),
  source: jsonStringFromDynamic(json['source']),
);

Map<String, dynamic> _$AudioSiloEbookDtoToJson(_AudioSiloEbookDto instance) => <String, dynamic>{
  'path': instance.path,
  'size': instance.size,
  'source': instance.source,
};

_AudioSiloReadalongDto _$AudioSiloReadalongDtoFromJson(Map<String, dynamic> json) => _AudioSiloReadalongDto(
  state: jsonStringFromDynamic(json['state']),
  reason: jsonStringFromDynamic(json['reason']),
  coverage: jsonDoubleFromDynamic(json['coverage']),
  generatedAt: jsonStringFromDynamic(json['generated_at']),
);

Map<String, dynamic> _$AudioSiloReadalongDtoToJson(_AudioSiloReadalongDto instance) => <String, dynamic>{
  'state': instance.state,
  'reason': instance.reason,
  'coverage': instance.coverage,
  'generated_at': instance.generatedAt,
};

_AudioSiloBookFileDto _$AudioSiloBookFileDtoFromJson(Map<String, dynamic> json) => _AudioSiloBookFileDto(
  relPath: jsonStringFromDynamic(json['rel_path']),
  seq: json['seq'] == null ? 0 : jsonIntRequiredFromDynamic(json['seq']),
  duration: json['duration'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['duration']),
  format: jsonStringFromDynamic(json['format']),
  size: jsonIntFromDynamic(json['size']),
);

Map<String, dynamic> _$AudioSiloBookFileDtoToJson(_AudioSiloBookFileDto instance) => <String, dynamic>{
  'rel_path': instance.relPath,
  'seq': instance.seq,
  'duration': instance.duration,
  'format': instance.format,
  'size': instance.size,
};

_AudioSiloChapterDto _$AudioSiloChapterDtoFromJson(Map<String, dynamic> json) => _AudioSiloChapterDto(
  index: json['index'] == null ? 0 : jsonIntRequiredFromDynamic(json['index']),
  title: jsonStringFromDynamic(json['title']),
  fileIndex: json['file_index'] == null ? 0 : jsonIntRequiredFromDynamic(json['file_index']),
  filePath: jsonStringFromDynamic(json['file_path']),
  start: json['start'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['start']),
  end: json['end'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['end']),
  bookOffset: json['book_offset'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['book_offset']),
);

Map<String, dynamic> _$AudioSiloChapterDtoToJson(_AudioSiloChapterDto instance) => <String, dynamic>{
  'index': instance.index,
  'title': instance.title,
  'file_index': instance.fileIndex,
  'file_path': instance.filePath,
  'start': instance.start,
  'end': instance.end,
  'book_offset': instance.bookOffset,
};

_AudioSiloBookDto _$AudioSiloBookDtoFromJson(Map<String, dynamic> json) => _AudioSiloBookDto(
  id: jsonStringFromDynamic(json['id']),
  libraryId: jsonStringFromDynamic(json['library_id']),
  relPath: jsonStringFromDynamic(json['rel_path']),
  isFolder: json['is_folder'] == null ? false : jsonBoolRequiredFromDynamic(json['is_folder']),
  title: jsonStringFromDynamic(json['title']),
  subtitle: jsonStringFromDynamic(json['subtitle']),
  author: jsonStringFromDynamic(json['author']),
  series: jsonStringFromDynamic(json['series']),
  seriesIndex: jsonStringFromDynamic(json['series_index']),
  seriesIndexEnd: jsonDoubleFromDynamic(json['series_index_end']),
  seriesList:
      (json['series_list'] as List<dynamic>?)
          ?.map((e) => AudioSiloSeriesRefDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloSeriesRefDto>[],
  narrator: jsonStringFromDynamic(json['narrator']),
  description: jsonStringFromDynamic(json['description']),
  publisher: jsonStringFromDynamic(json['publisher']),
  language: jsonStringFromDynamic(json['language']),
  published: jsonStringFromDynamic(json['published']),
  abridged: jsonBoolFromDynamic(json['abridged']),
  workId: jsonStringFromDynamic(json['work_id']),
  generated: json['generated'] == null ? false : jsonBoolRequiredFromDynamic(json['generated']),
  genres: json['genres'] == null ? const <String>[] : jsonStringListFromDynamic(json['genres']),
  tags: json['tags'] == null ? const <String>[] : jsonStringListFromDynamic(json['tags']),
  duration: jsonDoubleFromDynamic(json['duration']),
  format: jsonStringFromDynamic(json['format']),
  codec: jsonStringFromDynamic(json['codec']),
  size: jsonIntFromDynamic(json['size']),
  addedAt: jsonStringFromDynamic(json['added_at']),
  coverVersion: jsonStringFromDynamic(json['cover_version']),
  directPlayable: jsonBoolFromDynamic(json['direct_playable']),
  ebook: json['ebook'] == null ? null : AudioSiloEbookDto.fromJson(json['ebook'] as Map<String, dynamic>),
  readalong: json['readalong'] == null
      ? null
      : AudioSiloReadalongDto.fromJson(json['readalong'] as Map<String, dynamic>),
  otherRecordings:
      (json['other_recordings'] as List<dynamic>?)
          ?.map((e) => AudioSiloBookDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloBookDto>[],
  chaptersSource: jsonStringFromDynamic(json['chapters_source']),
  files:
      (json['files'] as List<dynamic>?)
          ?.map((e) => AudioSiloBookFileDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloBookFileDto>[],
  chapters:
      (json['chapters'] as List<dynamic>?)
          ?.map((e) => AudioSiloChapterDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloChapterDto>[],
);

Map<String, dynamic> _$AudioSiloBookDtoToJson(_AudioSiloBookDto instance) => <String, dynamic>{
  'id': instance.id,
  'library_id': instance.libraryId,
  'rel_path': instance.relPath,
  'is_folder': instance.isFolder,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'author': instance.author,
  'series': instance.series,
  'series_index': instance.seriesIndex,
  'series_index_end': instance.seriesIndexEnd,
  'series_list': instance.seriesList,
  'narrator': instance.narrator,
  'description': instance.description,
  'publisher': instance.publisher,
  'language': instance.language,
  'published': instance.published,
  'abridged': instance.abridged,
  'work_id': instance.workId,
  'generated': instance.generated,
  'genres': instance.genres,
  'tags': instance.tags,
  'duration': instance.duration,
  'format': instance.format,
  'codec': instance.codec,
  'size': instance.size,
  'added_at': instance.addedAt,
  'cover_version': instance.coverVersion,
  'direct_playable': instance.directPlayable,
  'ebook': instance.ebook,
  'readalong': instance.readalong,
  'other_recordings': instance.otherRecordings,
  'chapters_source': instance.chaptersSource,
  'files': instance.files,
  'chapters': instance.chapters,
};

_AudioSiloBooksResponseDto _$AudioSiloBooksResponseDtoFromJson(Map<String, dynamic> json) => _AudioSiloBooksResponseDto(
  books:
      (json['books'] as List<dynamic>?)?.map((e) => AudioSiloBookDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AudioSiloBookDto>[],
  nextCursor: jsonStringFromDynamic(json['next_cursor']),
);

Map<String, dynamic> _$AudioSiloBooksResponseDtoToJson(_AudioSiloBooksResponseDto instance) => <String, dynamic>{
  'books': instance.books,
  'next_cursor': instance.nextCursor,
};

_AudioSiloChaptersResponseDto _$AudioSiloChaptersResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloChaptersResponseDto(
      libraryId: jsonStringFromDynamic(json['library_id']),
      path: jsonStringFromDynamic(json['path']),
      duration: jsonDoubleFromDynamic(json['duration']),
      isFolder: json['is_folder'] == null ? false : jsonBoolRequiredFromDynamic(json['is_folder']),
      codec: jsonStringFromDynamic(json['codec']),
      directPlayable: jsonBoolFromDynamic(json['direct_playable']),
      files:
          (json['files'] as List<dynamic>?)
              ?.map((e) => AudioSiloBookFileDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloBookFileDto>[],
      chapters:
          (json['chapters'] as List<dynamic>?)
              ?.map((e) => AudioSiloChapterDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloChapterDto>[],
    );

Map<String, dynamic> _$AudioSiloChaptersResponseDtoToJson(_AudioSiloChaptersResponseDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'duration': instance.duration,
  'is_folder': instance.isFolder,
  'codec': instance.codec,
  'direct_playable': instance.directPlayable,
  'files': instance.files,
  'chapters': instance.chapters,
};

_AudioSiloListItemDto _$AudioSiloListItemDtoFromJson(Map<String, dynamic> json) => _AudioSiloListItemDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  book: json['book'] == null ? null : AudioSiloBookDto.fromJson(json['book'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloListItemDtoToJson(_AudioSiloListItemDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'book': instance.book,
};

_AudioSiloQueueDto _$AudioSiloQueueDtoFromJson(Map<String, dynamic> json) => _AudioSiloQueueDto(
  queue: (json['queue'] as List<dynamic>).map((e) => AudioSiloListItemDto.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$AudioSiloQueueDtoToJson(_AudioSiloQueueDto instance) => <String, dynamic>{
  'queue': instance.queue,
};
