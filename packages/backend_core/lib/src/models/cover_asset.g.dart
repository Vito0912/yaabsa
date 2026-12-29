// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cover_asset.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CoverAsset _$CoverAssetFromJson(Map<String, dynamic> json) => _CoverAsset(
  uri: json['uri'] as String,
  headers:
      (json['headers'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ?? const <String, String>{},
  resizeStrategy: $enumDecodeNullable(_$CoverResizeStrategyEnumMap, json['resizeStrategy']) ?? CoverResizeStrategy.none,
  cacheKey: json['cacheKey'] as String?,
);

Map<String, dynamic> _$CoverAssetToJson(_CoverAsset instance) => <String, dynamic>{
  'uri': instance.uri,
  'headers': instance.headers,
  'resizeStrategy': _$CoverResizeStrategyEnumMap[instance.resizeStrategy]!,
  'cacheKey': instance.cacheKey,
};

const _$CoverResizeStrategyEnumMap = {
  CoverResizeStrategy.none: 'none',
  CoverResizeStrategy.queryWidthHeight: 'queryWidthHeight',
};
