// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_collection_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloCollectionDto _$AudioSiloCollectionDtoFromJson(Map<String, dynamic> json) => _AudioSiloCollectionDto(
  id: jsonIntRequiredFromDynamic(json['id']),
  name: jsonStringFromDynamic(json['name']),
  description: jsonStringFromDynamic(json['description']),
  owned: json['owned'] == null ? false : jsonBoolRequiredFromDynamic(json['owned']),
  itemCount: json['item_count'] == null ? 0 : jsonIntRequiredFromDynamic(json['item_count']),
  preview:
      (json['preview'] as List<dynamic>?)?.map((e) => AudioSiloBookDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AudioSiloBookDto>[],
  owner: json['owner'] == null ? null : AudioSiloShareUserDto.fromJson(json['owner'] as Map<String, dynamic>),
  sharedWith:
      (json['shared_with'] as List<dynamic>?)
          ?.map((e) => AudioSiloShareUserDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloShareUserDto>[],
  createdAt: jsonStringFromDynamic(json['created_at']),
  updatedAt: jsonStringFromDynamic(json['updated_at']),
);

Map<String, dynamic> _$AudioSiloCollectionDtoToJson(_AudioSiloCollectionDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'owned': instance.owned,
  'item_count': instance.itemCount,
  'preview': instance.preview,
  'owner': instance.owner,
  'shared_with': instance.sharedWith,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

_AudioSiloCollectionsResponseDto _$AudioSiloCollectionsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloCollectionsResponseDto(
      collections:
          (json['collections'] as List<dynamic>?)
              ?.map((e) => AudioSiloCollectionDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloCollectionDto>[],
    );

Map<String, dynamic> _$AudioSiloCollectionsResponseDtoToJson(_AudioSiloCollectionsResponseDto instance) =>
    <String, dynamic>{'collections': instance.collections};

_AudioSiloCollectionDetailDto _$AudioSiloCollectionDetailDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloCollectionDetailDto(
      collection: AudioSiloCollectionDto.fromJson(json['collection'] as Map<String, dynamic>),
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => AudioSiloCollectionEntryDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloCollectionEntryDto>[],
    );

Map<String, dynamic> _$AudioSiloCollectionDetailDtoToJson(_AudioSiloCollectionDetailDto instance) => <String, dynamic>{
  'collection': instance.collection,
  'items': instance.items,
};

_AudioSiloCollectionEntryDto _$AudioSiloCollectionEntryDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloCollectionEntryDto(
      libraryId: jsonStringFromDynamic(json['library_id']),
      path: json['path'] as String?,
      book: json['book'] == null ? null : AudioSiloBookDto.fromJson(json['book'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AudioSiloCollectionEntryDtoToJson(_AudioSiloCollectionEntryDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'book': instance.book,
};

_AudioSiloShareUserDto _$AudioSiloShareUserDtoFromJson(Map<String, dynamic> json) => _AudioSiloShareUserDto(
  id: jsonIntRequiredFromDynamic(json['id']),
  username: jsonStringFromDynamic(json['username']),
);

Map<String, dynamic> _$AudioSiloShareUserDtoToJson(_AudioSiloShareUserDto instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
};

_AudioSiloShareTargetsResponseDto _$AudioSiloShareTargetsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloShareTargetsResponseDto(
      users:
          (json['users'] as List<dynamic>?)
              ?.map((e) => AudioSiloShareUserDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloShareUserDto>[],
    );

Map<String, dynamic> _$AudioSiloShareTargetsResponseDtoToJson(_AudioSiloShareTargetsResponseDto instance) =>
    <String, dynamic>{'users': instance.users};
