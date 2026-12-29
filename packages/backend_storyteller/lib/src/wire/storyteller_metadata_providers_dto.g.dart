// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_metadata_providers_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerMetadataProvidersConfigDto _$StorytellerMetadataProvidersConfigDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerMetadataProvidersConfigDto(
      available: json['available'] == null ? false : jsonBoolRequiredFromDynamic(json['available']),
      thresholds: json['thresholds'] == null ? const <String, String>{} : _parseThresholds(json['thresholds']),
    );

Map<String, dynamic> _$StorytellerMetadataProvidersConfigDtoToJson(_StorytellerMetadataProvidersConfigDto instance) =>
    <String, dynamic>{'available': instance.available, 'thresholds': instance.thresholds};

_StorytellerMetadataMatchDto _$StorytellerMetadataMatchDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerMetadataMatchDto(
      provider: json['provider'] as String,
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String?,
      releaseDate: json['releaseDate'] as String?,
      authors: (json['authors'] as List<dynamic>).map((e) => e as String).toList(),
      narrators: (json['narrators'] as List<dynamic>).map((e) => e as String).toList(),
      seriesName: json['seriesName'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$StorytellerMetadataMatchDtoToJson(_StorytellerMetadataMatchDto instance) => <String, dynamic>{
  'provider': instance.provider,
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'releaseDate': instance.releaseDate,
  'authors': instance.authors,
  'narrators': instance.narrators,
  'seriesName': instance.seriesName,
  'imageUrl': instance.imageUrl,
};

_StorytellerMetadataSeriesDto _$StorytellerMetadataSeriesDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerMetadataSeriesDto(name: json['name'] as String);

Map<String, dynamic> _$StorytellerMetadataSeriesDtoToJson(_StorytellerMetadataSeriesDto instance) => <String, dynamic>{
  'name': instance.name,
};

_StorytellerMetadataCandidateDto _$StorytellerMetadataCandidateDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerMetadataCandidateDto(
      title: json['title'] as String,
      subtitle: json['subtitle'] as String?,
      description: json['description'] as String?,
      language: json['language'] as String?,
      releaseDate: json['releaseDate'] as String?,
      authors: (json['authors'] as List<dynamic>).map((e) => e as String).toList(),
      narrators: (json['narrators'] as List<dynamic>).map((e) => e as String).toList(),
      series: (json['series'] as List<dynamic>)
          .map((e) => StorytellerMetadataSeriesDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$StorytellerMetadataCandidateDtoToJson(_StorytellerMetadataCandidateDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subtitle': instance.subtitle,
      'description': instance.description,
      'language': instance.language,
      'releaseDate': instance.releaseDate,
      'authors': instance.authors,
      'narrators': instance.narrators,
      'series': instance.series,
      'imageUrl': instance.imageUrl,
    };
