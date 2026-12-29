// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'household_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HouseholdSettings _$HouseholdSettingsFromJson(Map<String, dynamic> json) =>
    _HouseholdSettings(shareListening: json['shareListening'] as bool? ?? false);

Map<String, dynamic> _$HouseholdSettingsToJson(_HouseholdSettings instance) => <String, dynamic>{
  'shareListening': instance.shareListening,
};

_HouseholdListeningEntry _$HouseholdListeningEntryFromJson(Map<String, dynamic> json) => _HouseholdListeningEntry(
  userId: json['userId'] as String,
  username: json['username'] as String,
  itemId: json['itemId'] as String?,
  title: json['title'] as String,
  author: json['author'] as String?,
  state: json['state'] as String,
  positionSeconds: (json['positionSeconds'] as num?)?.toDouble() ?? 0,
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble(),
  chapterTitle: json['chapterTitle'] as String?,
  chapterIndex: (json['chapterIndex'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
  cover: json['cover'] == null ? null : CoverAsset.fromJson(json['cover'] as Map<String, dynamic>),
  outsideGrant: json['outsideGrant'] as bool? ?? false,
);

Map<String, dynamic> _$HouseholdListeningEntryToJson(_HouseholdListeningEntry instance) => <String, dynamic>{
  'userId': instance.userId,
  'username': instance.username,
  'itemId': instance.itemId,
  'title': instance.title,
  'author': instance.author,
  'state': instance.state,
  'positionSeconds': instance.positionSeconds,
  'durationSeconds': instance.durationSeconds,
  'chapterTitle': instance.chapterTitle,
  'chapterIndex': instance.chapterIndex,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
  'cover': instance.cover,
  'outsideGrant': instance.outsideGrant,
};

_HouseholdListeningOverview _$HouseholdListeningOverviewFromJson(Map<String, dynamic> json) =>
    _HouseholdListeningOverview(
      sharing: json['sharing'] as bool? ?? false,
      entries:
          (json['entries'] as List<dynamic>?)
              ?.map((e) => HouseholdListeningEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HouseholdListeningEntry>[],
    );

Map<String, dynamic> _$HouseholdListeningOverviewToJson(_HouseholdListeningOverview instance) => <String, dynamic>{
  'sharing': instance.sharing,
  'entries': instance.entries,
};

_HouseholdMember _$HouseholdMemberFromJson(Map<String, dynamic> json) => _HouseholdMember(
  id: json['id'] as String,
  name: json['name'] as String,
  kind: json['kind'] as String,
  access: json['access'] as String,
  disabled: json['disabled'] as bool? ?? false,
  sharedCollectionIds:
      (json['sharedCollectionIds'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  lastListenedAtEpochMs: (json['lastListenedAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$HouseholdMemberToJson(_HouseholdMember instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'kind': instance.kind,
  'access': instance.access,
  'disabled': instance.disabled,
  'sharedCollectionIds': instance.sharedCollectionIds,
  'lastListenedAtEpochMs': instance.lastListenedAtEpochMs,
};

_HouseholdMembersOverview _$HouseholdMembersOverviewFromJson(Map<String, dynamic> json) => _HouseholdMembersOverview(
  allowed: json['allowed'] as bool? ?? false,
  reason: json['reason'] as String?,
  maxMembers: (json['maxMembers'] as num?)?.toInt(),
  members:
      (json['members'] as List<dynamic>?)?.map((e) => HouseholdMember.fromJson(e as Map<String, dynamic>)).toList() ??
      const <HouseholdMember>[],
);

Map<String, dynamic> _$HouseholdMembersOverviewToJson(_HouseholdMembersOverview instance) => <String, dynamic>{
  'allowed': instance.allowed,
  'reason': instance.reason,
  'maxMembers': instance.maxMembers,
  'members': instance.members,
};
