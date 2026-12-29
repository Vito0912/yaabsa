// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_people_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloPortraitVariantsDto _$AudioSiloPortraitVariantsDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloPortraitVariantsDto(
      flat: jsonNonEmptyString(json['flat']),
      painted: jsonNonEmptyString(json['painted']),
      engraved: jsonNonEmptyString(json['engraved']),
    );

Map<String, dynamic> _$AudioSiloPortraitVariantsDtoToJson(_AudioSiloPortraitVariantsDto instance) => <String, dynamic>{
  'flat': instance.flat,
  'painted': instance.painted,
  'engraved': instance.engraved,
};

_AudioSiloPersonPortraitDto _$AudioSiloPersonPortraitDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloPersonPortraitDto(
      name: jsonNonEmptyString(json['name']),
      role: jsonNonEmptyString(json['role']),
      personId: jsonNonEmptyString(json['person_id']),
      portraits: json['portraits'] == null
          ? null
          : AudioSiloPortraitVariantsDto.fromJson(json['portraits'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AudioSiloPersonPortraitDtoToJson(_AudioSiloPersonPortraitDto instance) => <String, dynamic>{
  'name': instance.name,
  'role': instance.role,
  'person_id': instance.personId,
  'portraits': instance.portraits,
};

_AudioSiloPeoplePortraitsResponseDto _$AudioSiloPeoplePortraitsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloPeoplePortraitsResponseDto(
      people:
          (json['people'] as List<dynamic>?)
              ?.map((e) => AudioSiloPersonPortraitDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloPersonPortraitDto>[],
    );

Map<String, dynamic> _$AudioSiloPeoplePortraitsResponseDtoToJson(_AudioSiloPeoplePortraitsResponseDto instance) =>
    <String, dynamic>{'people': instance.people};

_AudioSiloPersonProfileDto _$AudioSiloPersonProfileDtoFromJson(Map<String, dynamic> json) => _AudioSiloPersonProfileDto(
  personId: jsonNonEmptyString(json['person_id']),
  name: jsonNonEmptyString(json['name']),
  role: jsonNonEmptyString(json['role']),
  description: jsonNonEmptyString(json['description']),
  portraits: json['portraits'] == null
      ? null
      : AudioSiloPortraitVariantsDto.fromJson(json['portraits'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloPersonProfileDtoToJson(_AudioSiloPersonProfileDto instance) => <String, dynamic>{
  'person_id': instance.personId,
  'name': instance.name,
  'role': instance.role,
  'description': instance.description,
  'portraits': instance.portraits,
};
