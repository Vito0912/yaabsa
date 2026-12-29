// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_household_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloHouseSettingsDto _$AudioSiloHouseSettingsDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloHouseSettingsDto(shareListening: jsonBoolFromDynamic(json['share_listening']));

Map<String, dynamic> _$AudioSiloHouseSettingsDtoToJson(_AudioSiloHouseSettingsDto instance) => <String, dynamic>{
  'share_listening': instance.shareListening,
};

_AudioSiloListeningDto _$AudioSiloListeningDtoFromJson(Map<String, dynamic> json) => _AudioSiloListeningDto(
  sharing: jsonBoolFromDynamic(json['sharing']),
  listening:
      (json['listening'] as List<dynamic>?)
          ?.map((e) => AudioSiloListenerDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloListenerDto>[],
);

Map<String, dynamic> _$AudioSiloListeningDtoToJson(_AudioSiloListeningDto instance) => <String, dynamic>{
  'sharing': instance.sharing,
  'listening': instance.listening,
};

_AudioSiloListenerDto _$AudioSiloListenerDtoFromJson(Map<String, dynamic> json) => _AudioSiloListenerDto(
  outsideGrant: jsonBoolFromDynamic(json['outside_grant']),
  userId: jsonStringFromDynamic(json['user_id']),
  username: jsonNonEmptyString(json['username']),
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  title: jsonNonEmptyString(json['title']),
  author: jsonNonEmptyString(json['author']),
  state: jsonNonEmptyString(json['state']),
  position: jsonDoubleFromDynamic(json['position']),
  duration: jsonDoubleFromDynamic(json['duration']),
  chapter: jsonNonEmptyString(json['chapter']),
  chapterIndex: jsonIntFromDynamic(json['chapter_index']),
  updatedAt: jsonNonEmptyString(json['updated_at']),
  coverVersion: jsonNonEmptyString(json['cover_version']),
);

Map<String, dynamic> _$AudioSiloListenerDtoToJson(_AudioSiloListenerDto instance) => <String, dynamic>{
  'outside_grant': instance.outsideGrant,
  'user_id': instance.userId,
  'username': instance.username,
  'library_id': instance.libraryId,
  'path': instance.path,
  'title': instance.title,
  'author': instance.author,
  'state': instance.state,
  'position': instance.position,
  'duration': instance.duration,
  'chapter': instance.chapter,
  'chapter_index': instance.chapterIndex,
  'updated_at': instance.updatedAt,
  'cover_version': instance.coverVersion,
};

_AudioSiloMembersDto _$AudioSiloMembersDtoFromJson(Map<String, dynamic> json) => _AudioSiloMembersDto(
  allowed: jsonBoolFromDynamic(json['allowed']),
  reason: jsonNonEmptyString(json['reason']),
  max: jsonIntFromDynamic(json['max']),
  members:
      (json['members'] as List<dynamic>?)
          ?.map((e) => AudioSiloMemberDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloMemberDto>[],
);

Map<String, dynamic> _$AudioSiloMembersDtoToJson(_AudioSiloMembersDto instance) => <String, dynamic>{
  'allowed': instance.allowed,
  'reason': instance.reason,
  'max': instance.max,
  'members': instance.members,
};

_AudioSiloCreatedMemberDto _$AudioSiloCreatedMemberDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloCreatedMemberDto(member: AudioSiloMemberDto.fromJson(json['member'] as Map<String, dynamic>));

Map<String, dynamic> _$AudioSiloCreatedMemberDtoToJson(_AudioSiloCreatedMemberDto instance) => <String, dynamic>{
  'member': instance.member,
};

_AudioSiloMemberDto _$AudioSiloMemberDtoFromJson(Map<String, dynamic> json) => _AudioSiloMemberDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonNonEmptyString(json['name']),
  username: jsonNonEmptyString(json['username']),
  kind: jsonNonEmptyString(json['kind']),
  access: jsonNonEmptyString(json['access']),
  devices: jsonIntFromDynamic(json['devices']),
  collections:
      (json['collections'] as List<dynamic>?)
          ?.map((e) => AudioSiloMemberCollectionDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloMemberCollectionDto>[],
  lastListenedAt: jsonNonEmptyString(json['last_listened_at']),
);

Map<String, dynamic> _$AudioSiloMemberDtoToJson(_AudioSiloMemberDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'username': instance.username,
  'kind': instance.kind,
  'access': instance.access,
  'devices': instance.devices,
  'collections': instance.collections,
  'last_listened_at': instance.lastListenedAt,
};

_AudioSiloMemberCollectionDto _$AudioSiloMemberCollectionDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMemberCollectionDto(
      id: jsonStringFromDynamic(json['id']),
      name: jsonNonEmptyString(json['name']),
      items: jsonIntFromDynamic(json['items']),
    );

Map<String, dynamic> _$AudioSiloMemberCollectionDtoToJson(_AudioSiloMemberCollectionDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'items': instance.items,
};

_AudioSiloMemberSessionDto _$AudioSiloMemberSessionDtoFromJson(Map<String, dynamic> json) => _AudioSiloMemberSessionDto(
  token: jsonStringFromDynamic(json['token']),
  user: json['user'] == null ? null : AudioSiloUserDto.fromJson(json['user'] as Map<String, dynamic>),
  serverId: jsonStringFromDynamic(json['server_id']),
  addresses: json['addresses'] == null
      ? null
      : AudioSiloAddressesDto.fromJson(json['addresses'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloMemberSessionDtoToJson(_AudioSiloMemberSessionDto instance) => <String, dynamic>{
  'token': instance.token,
  'user': instance.user,
  'server_id': instance.serverId,
  'addresses': instance.addresses,
};
