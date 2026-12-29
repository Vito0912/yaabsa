// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_meta_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloEnrichmentDto _$AudioSiloEnrichmentDtoFromJson(Map<String, dynamic> json) => _AudioSiloEnrichmentDto(
  matched: jsonBoolFromDynamic(json['matched']),
  work: json['work'] == null ? null : AudioSiloMetaWorkDto.fromJson(json['work'] as Map<String, dynamic>),
  previous:
      (json['previous'] as List<dynamic>?)
          ?.map((e) => AudioSiloMetaWorkDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloMetaWorkDto>[],
  series:
      (json['series'] as List<dynamic>?)
          ?.map((e) => AudioSiloMetaSeriesDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloMetaSeriesDto>[],
  webUrl: jsonNonEmptyString(json['web_url']),
);

Map<String, dynamic> _$AudioSiloEnrichmentDtoToJson(_AudioSiloEnrichmentDto instance) => <String, dynamic>{
  'matched': instance.matched,
  'work': instance.work,
  'previous': instance.previous,
  'series': instance.series,
  'web_url': instance.webUrl,
};

_AudioSiloWorkResponseDto _$AudioSiloWorkResponseDtoFromJson(Map<String, dynamic> json) => _AudioSiloWorkResponseDto(
  work: json['work'] == null ? null : AudioSiloMetaWorkDto.fromJson(json['work'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloWorkResponseDtoToJson(_AudioSiloWorkResponseDto instance) => <String, dynamic>{
  'work': instance.work,
};

_AudioSiloMetaWorkDto _$AudioSiloMetaWorkDtoFromJson(Map<String, dynamic> json) => _AudioSiloMetaWorkDto(
  id: jsonNonEmptyString(json['id']),
  title: jsonNonEmptyString(json['title']),
  description: jsonNonEmptyString(json['description']),
  coverUrl: jsonNonEmptyString(json['cover_url']),
  characters:
      (json['characters'] as List<dynamic>?)
          ?.map((e) => AudioSiloCharacterDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloCharacterDto>[],
  recaps:
      (json['recaps'] as List<dynamic>?)?.map((e) => AudioSiloRecapDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AudioSiloRecapDto>[],
  recapSummary: json['recap_summary'] == null
      ? null
      : AudioSiloSummaryDto.fromJson(json['recap_summary'] as Map<String, dynamic>),
  communityDescription: json['community_description'] == null
      ? null
      : AudioSiloDescriptionDto.fromJson(json['community_description'] as Map<String, dynamic>),
  attribution: json['attribution'] == null
      ? null
      : AudioSiloAttributionDto.fromJson(json['attribution'] as Map<String, dynamic>),
  generated: json['generated'] == null
      ? null
      : AudioSiloGeneratedDto.fromJson(json['generated'] as Map<String, dynamic>),
  generatedDescription: json['generated_description'] == null
      ? null
      : AudioSiloDescriptionDto.fromJson(json['generated_description'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloMetaWorkDtoToJson(_AudioSiloMetaWorkDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'cover_url': instance.coverUrl,
  'characters': instance.characters,
  'recaps': instance.recaps,
  'recap_summary': instance.recapSummary,
  'community_description': instance.communityDescription,
  'attribution': instance.attribution,
  'generated': instance.generated,
  'generated_description': instance.generatedDescription,
};

_AudioSiloCharacterDto _$AudioSiloCharacterDtoFromJson(Map<String, dynamic> json) => _AudioSiloCharacterDto(
  id: jsonNonEmptyString(json['id']),
  name: jsonNonEmptyString(json['name']),
  aliases: json['aliases'] == null ? const <String>[] : jsonStringListFromDynamic(json['aliases']),
  role: jsonNonEmptyString(json['role']),
  reveal: json['reveal'] == null ? null : AudioSiloPositionDto.fromJson(json['reveal'] as Map<String, dynamic>),
  description: jsonNonEmptyString(json['description']),
);

Map<String, dynamic> _$AudioSiloCharacterDtoToJson(_AudioSiloCharacterDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'aliases': instance.aliases,
  'role': instance.role,
  'reveal': instance.reveal,
  'description': instance.description,
};

_AudioSiloPositionDto _$AudioSiloPositionDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloPositionDto(chapter: jsonIntFromDynamic(json['chapter']));

Map<String, dynamic> _$AudioSiloPositionDtoToJson(_AudioSiloPositionDto instance) => <String, dynamic>{
  'chapter': instance.chapter,
};

_AudioSiloRecapDto _$AudioSiloRecapDtoFromJson(Map<String, dynamic> json) => _AudioSiloRecapDto(
  through: json['through'] == null ? null : AudioSiloPositionDto.fromJson(json['through'] as Map<String, dynamic>),
  scope: jsonNonEmptyString(json['scope']),
  text: jsonNonEmptyString(json['text']),
);

Map<String, dynamic> _$AudioSiloRecapDtoToJson(_AudioSiloRecapDto instance) => <String, dynamic>{
  'through': instance.through,
  'scope': instance.scope,
  'text': instance.text,
};

_AudioSiloSummaryDto _$AudioSiloSummaryDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloSummaryDto(inShort: jsonNonEmptyString(json['in_short']), ending: jsonNonEmptyString(json['ending']));

Map<String, dynamic> _$AudioSiloSummaryDtoToJson(_AudioSiloSummaryDto instance) => <String, dynamic>{
  'in_short': instance.inShort,
  'ending': instance.ending,
};

_AudioSiloDescriptionDto _$AudioSiloDescriptionDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloDescriptionDto(text: jsonNonEmptyString(json['text']), license: jsonNonEmptyString(json['license']));

Map<String, dynamic> _$AudioSiloDescriptionDtoToJson(_AudioSiloDescriptionDto instance) => <String, dynamic>{
  'text': instance.text,
  'license': instance.license,
};

_AudioSiloAttributionDto _$AudioSiloAttributionDtoFromJson(Map<String, dynamic> json) => _AudioSiloAttributionDto(
  credit: jsonNonEmptyString(json['credit']),
  license: jsonNonEmptyString(json['license']),
  licenseUrl: jsonNonEmptyString(json['license_url']),
  sourceUrl: jsonNonEmptyString(json['source_url']),
);

Map<String, dynamic> _$AudioSiloAttributionDtoToJson(_AudioSiloAttributionDto instance) => <String, dynamic>{
  'credit': instance.credit,
  'license': instance.license,
  'license_url': instance.licenseUrl,
  'source_url': instance.sourceUrl,
};

_AudioSiloGeneratedDto _$AudioSiloGeneratedDtoFromJson(Map<String, dynamic> json) => _AudioSiloGeneratedDto(
  characters: jsonBoolFromDynamic(json['characters']),
  recaps: jsonBoolFromDynamic(json['recaps']),
  recapSummary: jsonBoolFromDynamic(json['recap_summary']),
  description: jsonBoolFromDynamic(json['description']),
);

Map<String, dynamic> _$AudioSiloGeneratedDtoToJson(_AudioSiloGeneratedDto instance) => <String, dynamic>{
  'characters': instance.characters,
  'recaps': instance.recaps,
  'recap_summary': instance.recapSummary,
  'description': instance.description,
};

_AudioSiloMetaSeriesDto _$AudioSiloMetaSeriesDtoFromJson(Map<String, dynamic> json) => _AudioSiloMetaSeriesDto(
  name: jsonNonEmptyString(json['name']),
  position: jsonNonEmptyString(json['position']),
  works:
      (json['works'] as List<dynamic>?)
          ?.map((e) => AudioSiloSeriesWorkDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloSeriesWorkDto>[],
);

Map<String, dynamic> _$AudioSiloMetaSeriesDtoToJson(_AudioSiloMetaSeriesDto instance) => <String, dynamic>{
  'name': instance.name,
  'position': instance.position,
  'works': instance.works,
};

_AudioSiloSeriesWorkDto _$AudioSiloSeriesWorkDtoFromJson(Map<String, dynamic> json) => _AudioSiloSeriesWorkDto(
  id: jsonNonEmptyString(json['id']),
  title: jsonNonEmptyString(json['title']),
  position: jsonNonEmptyString(json['position']),
  authors:
      (json['authors'] as List<dynamic>?)
          ?.map((e) => AudioSiloWorkAuthorDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloWorkAuthorDto>[],
  coverUrl: jsonNonEmptyString(json['cover_url']),
  webUrl: jsonNonEmptyString(json['web_url']),
  local: json['local'] == null ? null : AudioSiloLocalDto.fromJson(json['local'] as Map<String, dynamic>),
  localOthers:
      (json['local_others'] as List<dynamic>?)
          ?.map((e) => AudioSiloLocalDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloLocalDto>[],
);

Map<String, dynamic> _$AudioSiloSeriesWorkDtoToJson(_AudioSiloSeriesWorkDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'position': instance.position,
  'authors': instance.authors,
  'cover_url': instance.coverUrl,
  'web_url': instance.webUrl,
  'local': instance.local,
  'local_others': instance.localOthers,
};

_AudioSiloWorkAuthorDto _$AudioSiloWorkAuthorDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloWorkAuthorDto(name: jsonNonEmptyString(json['name']));

Map<String, dynamic> _$AudioSiloWorkAuthorDtoToJson(_AudioSiloWorkAuthorDto instance) => <String, dynamic>{
  'name': instance.name,
};

_AudioSiloLocalDto _$AudioSiloLocalDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloLocalDto(libraryId: jsonStringFromDynamic(json['library_id']), path: jsonNonEmptyString(json['path']));

Map<String, dynamic> _$AudioSiloLocalDtoToJson(_AudioSiloLocalDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
};
