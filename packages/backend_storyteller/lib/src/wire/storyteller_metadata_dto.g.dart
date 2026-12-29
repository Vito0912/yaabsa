// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_metadata_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerBookTagDto _$StorytellerBookTagDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerBookTagDto(name: json['name'] as String);

Map<String, dynamic> _$StorytellerBookTagDtoToJson(_StorytellerBookTagDto instance) => <String, dynamic>{
  'name': instance.name,
};

_StorytellerMetadataDto _$StorytellerMetadataDtoFromJson(Map<String, dynamic> json) => _StorytellerMetadataDto(
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  language: json['language'] as String?,
  description: json['description'] as String?,
  publicationDate: json['publicationDate'] as String?,
  releaseDate: json['releaseDate'] as String?,
  pageCount: (json['pageCount'] as num?)?.toInt(),
  tags: (json['tags'] as List<dynamic>).map((e) => StorytellerBookTagDto.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$StorytellerMetadataDtoToJson(_StorytellerMetadataDto instance) => <String, dynamic>{
  'title': instance.title,
  'subtitle': instance.subtitle,
  'language': instance.language,
  'description': instance.description,
  'publicationDate': instance.publicationDate,
  'releaseDate': instance.releaseDate,
  'pageCount': instance.pageCount,
  'tags': instance.tags,
};
