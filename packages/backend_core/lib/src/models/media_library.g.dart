// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_library.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaLibrary _$MediaLibraryFromJson(Map<String, dynamic> json) => _MediaLibrary(
  id: json['id'] as String,
  backendType: json['backendType'] as String,
  name: json['name'] as String,
  displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
  iconHint: json['iconHint'] as String?,
  primaryKind: $enumDecode(_$MediaKindEnumMap, json['primaryKind']),
  supportedKinds:
      (json['supportedKinds'] as List<dynamic>?)?.map((e) => $enumDecode(_$MediaKindEnumMap, e)).toSet() ??
      const <MediaKind>{},
  itemCount: (json['itemCount'] as num?)?.toInt(),
  extras: json['extras'] as Map<String, dynamic>? ?? const <String, Object?>{},
);

Map<String, dynamic> _$MediaLibraryToJson(_MediaLibrary instance) => <String, dynamic>{
  'id': instance.id,
  'backendType': instance.backendType,
  'name': instance.name,
  'displayOrder': instance.displayOrder,
  'iconHint': instance.iconHint,
  'primaryKind': _$MediaKindEnumMap[instance.primaryKind]!,
  'supportedKinds': instance.supportedKinds.map((e) => _$MediaKindEnumMap[e]!).toList(),
  'itemCount': instance.itemCount,
  'extras': instance.extras,
};

const _$MediaKindEnumMap = {
  MediaKind.audiobook: 'audiobook',
  MediaKind.ebook: 'ebook',
  MediaKind.podcast: 'podcast',
  MediaKind.music: 'music',
  MediaKind.video: 'video',
  MediaKind.unknown: 'unknown',
};
