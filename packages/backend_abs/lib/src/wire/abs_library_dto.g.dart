// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_library_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsLibraryStatsDto _$AbsLibraryStatsDtoFromJson(Map<String, dynamic> json) =>
    _AbsLibraryStatsDto(totalItems: jsonIntFromDynamic(json['totalItems']));

Map<String, dynamic> _$AbsLibraryStatsDtoToJson(_AbsLibraryStatsDto instance) => <String, dynamic>{
  'totalItems': instance.totalItems,
};

_AbsLibraryDto _$AbsLibraryDtoFromJson(Map<String, dynamic> json) => _AbsLibraryDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonStringFromDynamic(json['name']),
  displayOrder: json['displayOrder'] == null ? 0 : jsonIntRequiredFromDynamic(json['displayOrder']),
  icon: jsonStringFromDynamic(json['icon']),
  mediaType: jsonStringFromDynamic(json['mediaType']),
  provider: jsonStringFromDynamic(json['provider']),
  settings: json['settings'] as Map<String, dynamic>?,
  folders: (json['folders'] as List<dynamic>?)?.map((e) => e as Map<String, dynamic>).toList(),
  createdAt: jsonIntFromDynamic(json['createdAt']),
  lastUpdate: jsonIntFromDynamic(json['lastUpdate']),
  stats: json['stats'] == null ? null : AbsLibraryStatsDto.fromJson(json['stats'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbsLibraryDtoToJson(_AbsLibraryDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'displayOrder': instance.displayOrder,
  'icon': instance.icon,
  'mediaType': instance.mediaType,
  'provider': instance.provider,
  'settings': instance.settings,
  'folders': instance.folders,
  'createdAt': instance.createdAt,
  'lastUpdate': instance.lastUpdate,
  'stats': instance.stats,
};

_AbsLibrariesResponseDto _$AbsLibrariesResponseDtoFromJson(Map<String, dynamic> json) => _AbsLibrariesResponseDto(
  libraries:
      (json['libraries'] as List<dynamic>?)?.map((e) => AbsLibraryDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsLibraryDto>[],
);

Map<String, dynamic> _$AbsLibrariesResponseDtoToJson(_AbsLibrariesResponseDto instance) => <String, dynamic>{
  'libraries': instance.libraries,
};
