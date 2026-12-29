// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_meta_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloMetaPersonRefDto _$AudioSiloMetaPersonRefDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMetaPersonRefDto(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$AudioSiloMetaPersonRefDtoToJson(_AudioSiloMetaPersonRefDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_AudioSiloMetaSeriesRefDto _$AudioSiloMetaSeriesRefDtoFromJson(Map<String, dynamic> json) => _AudioSiloMetaSeriesRefDto(
  id: json['id'] as String,
  name: json['name'] as String,
  position: json['position'] as String,
  orderingOf: json['ordering_of'] as String?,
);

Map<String, dynamic> _$AudioSiloMetaSeriesRefDtoToJson(_AudioSiloMetaSeriesRefDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'position': instance.position,
  'ordering_of': instance.orderingOf,
};

_AudioSiloMetaPositionDto _$AudioSiloMetaPositionDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMetaPositionDto(chapter: (json['chapter'] as num).toInt());

Map<String, dynamic> _$AudioSiloMetaPositionDtoToJson(_AudioSiloMetaPositionDto instance) => <String, dynamic>{
  'chapter': instance.chapter,
};

_AudioSiloMetaCharacterDto _$AudioSiloMetaCharacterDtoFromJson(Map<String, dynamic> json) => _AudioSiloMetaCharacterDto(
  id: json['id'] as String,
  name: json['name'] as String,
  aliases: (json['aliases'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  role: json['role'] as String?,
  reveal: json['reveal'] == null ? null : AudioSiloMetaPositionDto.fromJson(json['reveal'] as Map<String, dynamic>),
  description: json['description'] as String?,
);

Map<String, dynamic> _$AudioSiloMetaCharacterDtoToJson(_AudioSiloMetaCharacterDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'aliases': instance.aliases,
  'role': instance.role,
  'reveal': instance.reveal,
  'description': instance.description,
};

_AudioSiloMetaRecapDto _$AudioSiloMetaRecapDtoFromJson(Map<String, dynamic> json) => _AudioSiloMetaRecapDto(
  through: json['through'] == null ? null : AudioSiloMetaPositionDto.fromJson(json['through'] as Map<String, dynamic>),
  scope: json['scope'] as String?,
  text: json['text'] as String,
);

Map<String, dynamic> _$AudioSiloMetaRecapDtoToJson(_AudioSiloMetaRecapDto instance) => <String, dynamic>{
  'through': instance.through,
  'scope': instance.scope,
  'text': instance.text,
};

_AudioSiloMetaRecapSummaryDto _$AudioSiloMetaRecapSummaryDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMetaRecapSummaryDto(inShort: json['in_short'] as String?, ending: json['ending'] as String?);

Map<String, dynamic> _$AudioSiloMetaRecapSummaryDtoToJson(_AudioSiloMetaRecapSummaryDto instance) => <String, dynamic>{
  'in_short': instance.inShort,
  'ending': instance.ending,
};

_AudioSiloMetaCommunityDescriptionDto _$AudioSiloMetaCommunityDescriptionDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMetaCommunityDescriptionDto(text: json['text'] as String, license: json['license'] as String?);

Map<String, dynamic> _$AudioSiloMetaCommunityDescriptionDtoToJson(_AudioSiloMetaCommunityDescriptionDto instance) =>
    <String, dynamic>{'text': instance.text, 'license': instance.license};

_AudioSiloMetaWorkDetailDto _$AudioSiloMetaWorkDetailDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMetaWorkDetailDto(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String?,
      authors:
          (json['authors'] as List<dynamic>?)
              ?.map((e) => AudioSiloMetaPersonRefDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloMetaPersonRefDto>[],
      language: json['language'] as String?,
      firstPublished: json['first_published'] as String?,
      description: json['description'] as String?,
      series:
          (json['series'] as List<dynamic>?)
              ?.map((e) => AudioSiloMetaSeriesRefDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloMetaSeriesRefDto>[],
      characters:
          (json['characters'] as List<dynamic>?)
              ?.map((e) => AudioSiloMetaCharacterDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloMetaCharacterDto>[],
      recaps:
          (json['recaps'] as List<dynamic>?)
              ?.map((e) => AudioSiloMetaRecapDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloMetaRecapDto>[],
      recapSummary: json['recap_summary'] == null
          ? null
          : AudioSiloMetaRecapSummaryDto.fromJson(json['recap_summary'] as Map<String, dynamic>),
      communityDescription: json['community_description'] == null
          ? null
          : AudioSiloMetaCommunityDescriptionDto.fromJson(json['community_description'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AudioSiloMetaWorkDetailDtoToJson(_AudioSiloMetaWorkDetailDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'authors': instance.authors,
  'language': instance.language,
  'first_published': instance.firstPublished,
  'description': instance.description,
  'series': instance.series,
  'characters': instance.characters,
  'recaps': instance.recaps,
  'recap_summary': instance.recapSummary,
  'community_description': instance.communityDescription,
};

_AudioSiloMetaWorkCandidateDto _$AudioSiloMetaWorkCandidateDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMetaWorkCandidateDto(
      id: json['id'] as String,
      title: json['title'] as String,
      authors:
          (json['authors'] as List<dynamic>?)
              ?.map((e) => AudioSiloMetaPersonRefDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloMetaPersonRefDto>[],
      language: json['language'] as String?,
      series: json['series'] == null
          ? null
          : AudioSiloMetaSeriesRefDto.fromJson(json['series'] as Map<String, dynamic>),
      releaseDate: json['release_date'] as String?,
      coverUrl: json['cover_url'] as String?,
      narrators:
          (json['narrators'] as List<dynamic>?)
              ?.map((e) => AudioSiloMetaPersonRefDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloMetaPersonRefDto>[],
      score: (json['score'] as num?)?.toInt(),
      work: json['work'] == null ? null : AudioSiloMetaWorkDetailDto.fromJson(json['work'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AudioSiloMetaWorkCandidateDtoToJson(_AudioSiloMetaWorkCandidateDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'authors': instance.authors,
      'language': instance.language,
      'series': instance.series,
      'release_date': instance.releaseDate,
      'cover_url': instance.coverUrl,
      'narrators': instance.narrators,
      'score': instance.score,
      'work': instance.work,
    };

_AudioSiloMetaWorkListResponseDto _$AudioSiloMetaWorkListResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMetaWorkListResponseDto(
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => AudioSiloMetaWorkCandidateDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloMetaWorkCandidateDto>[],
    );

Map<String, dynamic> _$AudioSiloMetaWorkListResponseDtoToJson(_AudioSiloMetaWorkListResponseDto instance) =>
    <String, dynamic>{'results': instance.results};
