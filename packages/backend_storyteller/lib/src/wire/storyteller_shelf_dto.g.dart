// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_shelf_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerShelfRuleDto _$StorytellerShelfRuleDtoFromJson(Map<String, dynamic> json) => _StorytellerShelfRuleDto(
  type: jsonNonEmptyString(json['type']),
  children:
      (json['children'] as List<dynamic>?)
          ?.map((e) => StorytellerShelfRuleDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StorytellerShelfRuleDto>[],
  field: jsonNonEmptyString(json['field']),
  operator: jsonNonEmptyString(json['operator']),
  value: json['value'],
  child: json['child'] == null ? null : StorytellerShelfRuleDto.fromJson(json['child'] as Map<String, dynamic>),
  qualifier: json['qualifier'] as String?,
  format: json['format'] as String?,
);

Map<String, dynamic> _$StorytellerShelfRuleDtoToJson(_StorytellerShelfRuleDto instance) => <String, dynamic>{
  'type': instance.type,
  'children': instance.children,
  'field': instance.field,
  'operator': instance.operator,
  'value': instance.value,
  'child': instance.child,
  'qualifier': instance.qualifier,
  'format': instance.format,
};

_StorytellerShelfDto _$StorytellerShelfDtoFromJson(Map<String, dynamic> json) => _StorytellerShelfDto(
  uuid: jsonNonEmptyString(json['uuid']),
  name: jsonNonEmptyString(json['name']),
  description: jsonNonEmptyString(json['description']),
  filter: json['filter'] == null ? null : StorytellerShelfRuleDto.fromJson(json['filter'] as Map<String, dynamic>),
  books:
      (json['books'] as List<dynamic>?)
          ?.map((e) => StorytellerShelfBookDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StorytellerShelfBookDto>[],
  orderBy: jsonNonEmptyString(json['orderBy']),
  orderDirection: jsonNonEmptyString(json['orderDirection']),
  limitCount: jsonIntFromDynamic(json['limitCount']),
  icon: jsonNonEmptyString(json['icon']),
  color: jsonNonEmptyString(json['color']),
);

Map<String, dynamic> _$StorytellerShelfDtoToJson(_StorytellerShelfDto instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'name': instance.name,
  'description': instance.description,
  'filter': instance.filter,
  'books': instance.books,
  'orderBy': instance.orderBy,
  'orderDirection': instance.orderDirection,
  'limitCount': instance.limitCount,
  'icon': instance.icon,
  'color': instance.color,
};

_StorytellerFacetDto _$StorytellerFacetDtoFromJson(Map<String, dynamic> json) => _StorytellerFacetDto(
  key: json['key'] as String,
  name: json['name'] as String,
  bookCount: (json['bookCount'] as num).toInt(),
);

Map<String, dynamic> _$StorytellerFacetDtoToJson(_StorytellerFacetDto instance) => <String, dynamic>{
  'key': instance.key,
  'name': instance.name,
  'bookCount': instance.bookCount,
};

_StorytellerShelfBookDto _$StorytellerShelfBookDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerShelfBookDto(bookUuid: json['bookUuid'] as String);

Map<String, dynamic> _$StorytellerShelfBookDtoToJson(_StorytellerShelfBookDto instance) => <String, dynamic>{
  'bookUuid': instance.bookUuid,
};

_StorytellerHomeSectionDto _$StorytellerHomeSectionDtoFromJson(Map<String, dynamic> json) => _StorytellerHomeSectionDto(
  kind: json['kind'] as String,
  enabled: json['enabled'] as bool,
  shelfUuid: json['shelfUuid'] as String?,
  name: json['name'] as String?,
);

Map<String, dynamic> _$StorytellerHomeSectionDtoToJson(_StorytellerHomeSectionDto instance) => <String, dynamic>{
  'kind': instance.kind,
  'enabled': instance.enabled,
  'shelfUuid': instance.shelfUuid,
  'name': instance.name,
};

_StorytellerCountDto _$StorytellerCountDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerCountDto(count: (json['count'] as num).toInt());

Map<String, dynamic> _$StorytellerCountDtoToJson(_StorytellerCountDto instance) => <String, dynamic>{
  'count': instance.count,
};
