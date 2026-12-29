// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_catalog_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloPersonDto _$AudioSiloPersonDtoFromJson(Map<String, dynamic> json) => _AudioSiloPersonDto(
  name: jsonStringFromDynamic(json['name']),
  books: json['books'] == null ? 0 : jsonIntRequiredFromDynamic(json['books']),
  duration: json['duration'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['duration']),
);

Map<String, dynamic> _$AudioSiloPersonDtoToJson(_AudioSiloPersonDto instance) => <String, dynamic>{
  'name': instance.name,
  'books': instance.books,
  'duration': instance.duration,
};

_AudioSiloAuthorsResponseDto _$AudioSiloAuthorsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloAuthorsResponseDto(
      authors:
          (json['authors'] as List<dynamic>?)
              ?.map((e) => AudioSiloPersonDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloPersonDto>[],
      unknown: json['unknown'] == null ? 0 : jsonIntRequiredFromDynamic(json['unknown']),
      totalBooks: jsonIntFromDynamic(json['total_books']),
    );

Map<String, dynamic> _$AudioSiloAuthorsResponseDtoToJson(_AudioSiloAuthorsResponseDto instance) => <String, dynamic>{
  'authors': instance.authors,
  'unknown': instance.unknown,
  'total_books': instance.totalBooks,
};

_AudioSiloNarratorsResponseDto _$AudioSiloNarratorsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloNarratorsResponseDto(
      narrators:
          (json['narrators'] as List<dynamic>?)
              ?.map((e) => AudioSiloPersonDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloPersonDto>[],
      unknown: json['unknown'] == null ? 0 : jsonIntRequiredFromDynamic(json['unknown']),
      totalBooks: jsonIntFromDynamic(json['total_books']),
    );

Map<String, dynamic> _$AudioSiloNarratorsResponseDtoToJson(_AudioSiloNarratorsResponseDto instance) =>
    <String, dynamic>{'narrators': instance.narrators, 'unknown': instance.unknown, 'total_books': instance.totalBooks};

_AudioSiloSeriesEntryDto _$AudioSiloSeriesEntryDtoFromJson(Map<String, dynamic> json) => _AudioSiloSeriesEntryDto(
  name: jsonStringFromDynamic(json['name']),
  author: jsonStringFromDynamic(json['author']),
  books: json['books'] == null ? 0 : jsonIntRequiredFromDynamic(json['books']),
  duration: json['duration'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['duration']),
  positions: (json['positions'] as List<dynamic>?)?.map((e) => (e as num).toDouble()).toList() ?? const <double>[],
  extraBooks: json['extra_books'] == null ? 0 : jsonIntRequiredFromDynamic(json['extra_books']),
);

Map<String, dynamic> _$AudioSiloSeriesEntryDtoToJson(_AudioSiloSeriesEntryDto instance) => <String, dynamic>{
  'name': instance.name,
  'author': instance.author,
  'books': instance.books,
  'duration': instance.duration,
  'positions': instance.positions,
  'extra_books': instance.extraBooks,
};

_AudioSiloSeriesResponseDto _$AudioSiloSeriesResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloSeriesResponseDto(
      series:
          (json['series'] as List<dynamic>?)
              ?.map((e) => AudioSiloSeriesEntryDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloSeriesEntryDto>[],
    );

Map<String, dynamic> _$AudioSiloSeriesResponseDtoToJson(_AudioSiloSeriesResponseDto instance) => <String, dynamic>{
  'series': instance.series,
};

_AudioSiloSeriesBooksPageDto _$AudioSiloSeriesBooksPageDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloSeriesBooksPageDto(
      name: jsonStringFromDynamic(json['name']),
      books:
          (json['books'] as List<dynamic>?)
              ?.map((e) => AudioSiloBookDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloBookDto>[],
    );

Map<String, dynamic> _$AudioSiloSeriesBooksPageDtoToJson(_AudioSiloSeriesBooksPageDto instance) => <String, dynamic>{
  'name': instance.name,
  'books': instance.books,
};

_AudioSiloSeriesBooksResponseDto _$AudioSiloSeriesBooksResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloSeriesBooksResponseDto(
      series:
          (json['series'] as List<dynamic>?)
              ?.map((e) => AudioSiloSeriesBooksPageDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloSeriesBooksPageDto>[],
    );

Map<String, dynamic> _$AudioSiloSeriesBooksResponseDtoToJson(_AudioSiloSeriesBooksResponseDto instance) =>
    <String, dynamic>{'series': instance.series};
