// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_detail_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CatalogSeriesGroup _$CatalogSeriesGroupFromJson(Map<String, dynamic> json) => _CatalogSeriesGroup(
  id: json['id'] as String,
  name: json['name'] as String,
  items:
      (json['items'] as List<dynamic>?)?.map((e) => MediaItem.fromJson(e as Map<String, dynamic>)).toList() ??
      const <MediaItem>[],
);

Map<String, dynamic> _$CatalogSeriesGroupToJson(_CatalogSeriesGroup instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'items': instance.items,
};

_CatalogEntityDetail _$CatalogEntityDetailFromJson(Map<String, dynamic> json) => _CatalogEntityDetail(
  summary: CatalogEntitySummary.fromJson(json['summary'] as Map<String, dynamic>),
  items:
      (json['items'] as List<dynamic>?)?.map((e) => MediaItem.fromJson(e as Map<String, dynamic>)).toList() ??
      const <MediaItem>[],
  seriesGroups:
      (json['seriesGroups'] as List<dynamic>?)
          ?.map((e) => CatalogSeriesGroup.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogSeriesGroup>[],
);

Map<String, dynamic> _$CatalogEntityDetailToJson(_CatalogEntityDetail instance) => <String, dynamic>{
  'summary': instance.summary,
  'items': instance.items,
  'seriesGroups': instance.seriesGroups,
};
