// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_layout_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerHomeSectionDto _$StorytellerHomeSectionDtoFromJson(Map<String, dynamic> json) => _StorytellerHomeSectionDto(
  uuid: jsonNonEmptyString(json['uuid']),
  shelfUuid: jsonNonEmptyString(json['shelfUuid']),
  kind: _jsonNonEmptyStringOrEmpty(json['kind']),
  enabled: jsonBoolRequiredFromDynamic(json['enabled']),
  position: jsonIntRequiredFromDynamic(json['position']),
  name: jsonNonEmptyString(json['name']),
  description: jsonNonEmptyString(json['description']),
  createdAt: jsonNonEmptyString(json['createdAt']),
  updatedAt: jsonNonEmptyString(json['updatedAt']),
);

Map<String, dynamic> _$StorytellerHomeSectionDtoToJson(_StorytellerHomeSectionDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'shelfUuid': instance.shelfUuid,
  'kind': instance.kind,
  'enabled': instance.enabled,
  'position': instance.position,
  'name': instance.name,
  'description': instance.description,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

_StorytellerSidebarItemDto _$StorytellerSidebarItemDtoFromJson(Map<String, dynamic> json) => _StorytellerSidebarItemDto(
  uuid: jsonNonEmptyString(json['uuid']),
  kind: _jsonNonEmptyStringOrEmpty(json['kind']),
  builtinKey: jsonNonEmptyString(json['builtinKey']),
  collectionUuid: jsonNonEmptyString(json['collectionUuid']),
  shelfUuid: jsonNonEmptyString(json['shelfUuid']),
  position: jsonIntRequiredFromDynamic(json['position']),
  hidden: jsonBoolRequiredFromDynamic(json['hidden']),
  name: jsonNonEmptyString(json['name']),
  icon: jsonNonEmptyString(json['icon']),
  color: jsonNonEmptyString(json['color']),
);

Map<String, dynamic> _$StorytellerSidebarItemDtoToJson(_StorytellerSidebarItemDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'kind': instance.kind,
  'builtinKey': instance.builtinKey,
  'collectionUuid': instance.collectionUuid,
  'shelfUuid': instance.shelfUuid,
  'position': instance.position,
  'hidden': instance.hidden,
  'name': instance.name,
  'icon': instance.icon,
  'color': instance.color,
};

_StorytellerSidebarSectionDto _$StorytellerSidebarSectionDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerSidebarSectionDto(
      uuid: jsonNonEmptyString(json['uuid']),
      name: _jsonNonEmptyStringOrEmpty(json['name']),
      kind: _jsonNonEmptyStringOrEmpty(json['kind']),
      position: jsonIntRequiredFromDynamic(json['position']),
      hidden: jsonBoolRequiredFromDynamic(json['hidden']),
      items: json['items'] == null ? const <StorytellerSidebarItemDto>[] : _parseSidebarItems(json['items']),
    );

Map<String, dynamic> _$StorytellerSidebarSectionDtoToJson(_StorytellerSidebarSectionDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'name': instance.name,
  'kind': instance.kind,
  'position': instance.position,
  'hidden': instance.hidden,
  'items': instance.items,
};
