// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_upcoming_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloNextDto _$AudioSiloNextDtoFromJson(Map<String, dynamic> json) => _AudioSiloNextDto(
  source: jsonNonEmptyString(json['source']),
  next: json['next'] == null ? null : AudioSiloLocalDto.fromJson(json['next'] as Map<String, dynamic>),
  book: json['book'] == null ? null : AudioSiloBookDto.fromJson(json['book'] as Map<String, dynamic>),
  work: json['work'] == null ? null : AudioSiloSeriesWorkDto.fromJson(json['work'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloNextDtoToJson(_AudioSiloNextDto instance) => <String, dynamic>{
  'source': instance.source,
  'next': instance.next,
  'book': instance.book,
  'work': instance.work,
};

_AudioSiloUpcomingDto _$AudioSiloUpcomingDtoFromJson(Map<String, dynamic> json) => _AudioSiloUpcomingDto(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => AudioSiloUpcomingItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloUpcomingItemDto>[],
);

Map<String, dynamic> _$AudioSiloUpcomingDtoToJson(_AudioSiloUpcomingDto instance) => <String, dynamic>{
  'items': instance.items,
};

_AudioSiloUpcomingItemDto _$AudioSiloUpcomingItemDtoFromJson(Map<String, dynamic> json) => _AudioSiloUpcomingItemDto(
  kind: jsonNonEmptyString(json['kind']),
  releaseDate: jsonNonEmptyString(json['release_date']),
  work: AudioSiloSeriesWorkDto.fromJson(json['work'] as Map<String, dynamic>),
  series: json['series'] == null ? null : AudioSiloMetaSeriesDto.fromJson(json['series'] as Map<String, dynamic>),
  local: json['local'] == null ? null : AudioSiloUpcomingLocalDto.fromJson(json['local'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloUpcomingItemDtoToJson(_AudioSiloUpcomingItemDto instance) => <String, dynamic>{
  'kind': instance.kind,
  'release_date': instance.releaseDate,
  'work': instance.work,
  'series': instance.series,
  'local': instance.local,
};

_AudioSiloUpcomingLocalDto _$AudioSiloUpcomingLocalDtoFromJson(Map<String, dynamic> json) => _AudioSiloUpcomingLocalDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  series: jsonNonEmptyString(json['series']),
);

Map<String, dynamic> _$AudioSiloUpcomingLocalDtoToJson(_AudioSiloUpcomingLocalDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'series': instance.series,
};

_AudioSiloCalendarDto _$AudioSiloCalendarDtoFromJson(Map<String, dynamic> json) => _AudioSiloCalendarDto(
  active: jsonBoolFromDynamic(json['active']),
  createdAt: jsonNonEmptyString(json['created_at']),
);

Map<String, dynamic> _$AudioSiloCalendarDtoToJson(_AudioSiloCalendarDto instance) => <String, dynamic>{
  'active': instance.active,
  'created_at': instance.createdAt,
};

_AudioSiloCalendarTokenDto _$AudioSiloCalendarTokenDtoFromJson(Map<String, dynamic> json) => _AudioSiloCalendarTokenDto(
  path: jsonNonEmptyString(json['path']),
  createdAt: jsonNonEmptyString(json['created_at']),
);

Map<String, dynamic> _$AudioSiloCalendarTokenDtoToJson(_AudioSiloCalendarTokenDto instance) => <String, dynamic>{
  'path': instance.path,
  'created_at': instance.createdAt,
};
