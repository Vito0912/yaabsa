// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_metadata_search_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsSearchSeriesDto _$AbsSearchSeriesDtoFromJson(Map<String, dynamic> json) =>
    _AbsSearchSeriesDto(series: json['series'] as String, sequence: jsonNonEmptyString(json['sequence']));

Map<String, dynamic> _$AbsSearchSeriesDtoToJson(_AbsSearchSeriesDto instance) => <String, dynamic>{
  'series': instance.series,
  'sequence': instance.sequence,
};

_AbsMetadataSearchDto _$AbsMetadataSearchDtoFromJson(Map<String, dynamic> json) => _AbsMetadataSearchDto(
  title: jsonNonEmptyString(json['title']),
  subtitle: jsonNonEmptyString(json['subtitle']),
  author: jsonNonEmptyString(json['author']),
  artistName: jsonNonEmptyString(json['artistName']),
  narrator: jsonNonEmptyString(json['narrator']),
  publisher: jsonNonEmptyString(json['publisher']),
  description: jsonNonEmptyString(json['description']),
  publishedYear: jsonNonEmptyString(json['publishedYear']),
  cover: jsonNonEmptyString(json['cover']),
  language: jsonNonEmptyString(json['language']),
  isbn: jsonNonEmptyString(json['isbn']),
  asin: jsonNonEmptyString(json['asin']),
  duration: jsonDoubleFromDynamic(json['duration']),
  explicit: json['explicit'] as bool?,
  abridged: json['abridged'] as bool?,
  genres: (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  series:
      (json['series'] as List<dynamic>?)?.map((e) => AbsSearchSeriesDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsSearchSeriesDto>[],
);

Map<String, dynamic> _$AbsMetadataSearchDtoToJson(_AbsMetadataSearchDto instance) => <String, dynamic>{
  'title': instance.title,
  'subtitle': instance.subtitle,
  'author': instance.author,
  'artistName': instance.artistName,
  'narrator': instance.narrator,
  'publisher': instance.publisher,
  'description': instance.description,
  'publishedYear': instance.publishedYear,
  'cover': instance.cover,
  'language': instance.language,
  'isbn': instance.isbn,
  'asin': instance.asin,
  'duration': instance.duration,
  'explicit': instance.explicit,
  'abridged': instance.abridged,
  'genres': instance.genres,
  'tags': instance.tags,
  'series': instance.series,
};
