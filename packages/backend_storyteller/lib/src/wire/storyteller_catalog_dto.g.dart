// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_catalog_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerCreatorDto _$StorytellerCreatorDtoFromJson(Map<String, dynamic> json) => _StorytellerCreatorDto(
  uuid: jsonStringFromDynamic(json['uuid']),
  name: jsonStringFromDynamic(json['name']),
  bookCount: jsonIntFromDynamic(json['bookCount']),
);

Map<String, dynamic> _$StorytellerCreatorDtoToJson(_StorytellerCreatorDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'name': instance.name,
  'bookCount': instance.bookCount,
};

_StorytellerCreatorDetailDto _$StorytellerCreatorDetailDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerCreatorDetailDto(
      uuid: jsonStringFromDynamic(json['uuid']),
      name: jsonStringFromDynamic(json['name']),
      books: json['books'] == null ? const <StorytellerBookDto>[] : _parseStorytellerBookList(json['books']),
    );

Map<String, dynamic> _$StorytellerCreatorDetailDtoToJson(_StorytellerCreatorDetailDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'name': instance.name,
};

_StorytellerSeriesBookRefDto _$StorytellerSeriesBookRefDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerSeriesBookRefDto(uuid: jsonStringFromDynamic(json['uuid']));

Map<String, dynamic> _$StorytellerSeriesBookRefDtoToJson(_StorytellerSeriesBookRefDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
};

_StorytellerSeriesListItemDto _$StorytellerSeriesListItemDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerSeriesListItemDto(
      uuid: jsonStringFromDynamic(json['uuid']),
      name: jsonStringFromDynamic(json['name']),
      description: jsonStringFromDynamic(json['description']),
      bookCount: jsonIntFromDynamic(json['bookCount']),
      books:
          (json['books'] as List<dynamic>?)
              ?.map((e) => StorytellerSeriesBookRefDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StorytellerSeriesBookRefDto>[],
    );

Map<String, dynamic> _$StorytellerSeriesListItemDtoToJson(_StorytellerSeriesListItemDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'name': instance.name,
  'description': instance.description,
  'bookCount': instance.bookCount,
  'books': instance.books,
};
