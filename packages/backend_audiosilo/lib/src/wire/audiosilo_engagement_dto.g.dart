// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_engagement_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloReadingDto _$AudioSiloReadingDtoFromJson(Map<String, dynamic> json) => _AudioSiloReadingDto(
  readingProgress: json['reading_progress'] == null
      ? null
      : AudioSiloReadingProgressDto.fromJson(json['reading_progress'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloReadingDtoToJson(_AudioSiloReadingDto instance) => <String, dynamic>{
  'reading_progress': instance.readingProgress,
};

_AudioSiloReadingProgressDto _$AudioSiloReadingProgressDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloReadingProgressDto(
      cfi: jsonStringFromDynamic(json['cfi']),
      progression: jsonDoubleFromDynamic(json['progression']),
      version: jsonIntFromDynamic(json['version']),
      deviceId: jsonNonEmptyString(json['device_id']),
      deviceName: jsonNonEmptyString(json['device_name']),
      updatedAt: jsonNonEmptyString(json['updated_at']),
      source: jsonNonEmptyString(json['source']),
    );

Map<String, dynamic> _$AudioSiloReadingProgressDtoToJson(_AudioSiloReadingProgressDto instance) => <String, dynamic>{
  'cfi': instance.cfi,
  'progression': instance.progression,
  'version': instance.version,
  'device_id': instance.deviceId,
  'device_name': instance.deviceName,
  'updated_at': instance.updatedAt,
  'source': instance.source,
};

_AudioSiloRatingResponseDto _$AudioSiloRatingResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloRatingResponseDto(
      rating: json['rating'] == null ? null : AudioSiloRatingDto.fromJson(json['rating'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AudioSiloRatingResponseDtoToJson(_AudioSiloRatingResponseDto instance) => <String, dynamic>{
  'rating': instance.rating,
};

_AudioSiloRatingDto _$AudioSiloRatingDtoFromJson(Map<String, dynamic> json) => _AudioSiloRatingDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  rating: jsonIntFromDynamic(json['rating']),
  note: jsonNonEmptyString(json['note']),
  createdAt: jsonNonEmptyString(json['created_at']),
  updatedAt: jsonNonEmptyString(json['updated_at']),
  book: json['book'] == null ? null : AudioSiloBookDto.fromJson(json['book'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloRatingDtoToJson(_AudioSiloRatingDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'rating': instance.rating,
  'note': instance.note,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'book': instance.book,
};

_AudioSiloRatingsDto _$AudioSiloRatingsDtoFromJson(Map<String, dynamic> json) => _AudioSiloRatingsDto(
  ratings:
      (json['ratings'] as List<dynamic>?)
          ?.map((e) => AudioSiloRatingDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloRatingDto>[],
);

Map<String, dynamic> _$AudioSiloRatingsDtoToJson(_AudioSiloRatingsDto instance) => <String, dynamic>{
  'ratings': instance.ratings,
};

_AudioSiloFavouritesDto _$AudioSiloFavouritesDtoFromJson(Map<String, dynamic> json) => _AudioSiloFavouritesDto(
  favourites:
      (json['favourites'] as List<dynamic>?)
          ?.map((e) => AudioSiloFavouriteDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloFavouriteDto>[],
);

Map<String, dynamic> _$AudioSiloFavouritesDtoToJson(_AudioSiloFavouritesDto instance) => <String, dynamic>{
  'favourites': instance.favourites,
};

_AudioSiloFavouriteDto _$AudioSiloFavouriteDtoFromJson(Map<String, dynamic> json) => _AudioSiloFavouriteDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  isBook: jsonBoolFromDynamic(json['is_book']),
  title: jsonNonEmptyString(json['title']),
  author: jsonNonEmptyString(json['author']),
  series: jsonNonEmptyString(json['series']),
  seriesIndex: jsonStringFromDynamic(json['series_index']),
  duration: jsonDoubleFromDynamic(json['duration']),
  coverVersion: jsonNonEmptyString(json['cover_version']),
);

Map<String, dynamic> _$AudioSiloFavouriteDtoToJson(_AudioSiloFavouriteDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'is_book': instance.isBook,
  'title': instance.title,
  'author': instance.author,
  'series': instance.series,
  'series_index': instance.seriesIndex,
  'duration': instance.duration,
  'cover_version': instance.coverVersion,
};

_AudioSiloStaleAlignmentDto _$AudioSiloStaleAlignmentDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloStaleAlignmentDto(reason: jsonNonEmptyString(json['reason']));

Map<String, dynamic> _$AudioSiloStaleAlignmentDtoToJson(_AudioSiloStaleAlignmentDto instance) => <String, dynamic>{
  'reason': instance.reason,
};
