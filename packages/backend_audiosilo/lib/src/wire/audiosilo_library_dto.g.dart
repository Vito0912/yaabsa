// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_library_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloLibraryDto _$AudioSiloLibraryDtoFromJson(Map<String, dynamic> json) => _AudioSiloLibraryDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonStringFromDynamic(json['name']),
  kind: jsonStringFromDynamic(json['kind']),
  defaultView: jsonStringFromDynamic(json['default_view']),
  sortOrder: json['sort_order'] == null ? 0 : jsonIntRequiredFromDynamic(json['sort_order']),
);

Map<String, dynamic> _$AudioSiloLibraryDtoToJson(_AudioSiloLibraryDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'kind': instance.kind,
  'default_view': instance.defaultView,
  'sort_order': instance.sortOrder,
};

_AudioSiloLibrariesResponseDto _$AudioSiloLibrariesResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloLibrariesResponseDto(
      libraries:
          (json['libraries'] as List<dynamic>?)
              ?.map((e) => AudioSiloLibraryDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloLibraryDto>[],
    );

Map<String, dynamic> _$AudioSiloLibrariesResponseDtoToJson(_AudioSiloLibrariesResponseDto instance) =>
    <String, dynamic>{'libraries': instance.libraries};
