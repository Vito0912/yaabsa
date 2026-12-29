// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_companion_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkCharacter _$WorkCharacterFromJson(Map<String, dynamic> json) => _WorkCharacter(
  id: json['id'] as String,
  name: json['name'] as String,
  aliases: (json['aliases'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  role: json['role'] as String?,
  revealChapter: (json['revealChapter'] as num?)?.toInt(),
  description: json['description'] as String?,
);

Map<String, dynamic> _$WorkCharacterToJson(_WorkCharacter instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'aliases': instance.aliases,
  'role': instance.role,
  'revealChapter': instance.revealChapter,
  'description': instance.description,
};

_WorkRecap _$WorkRecapFromJson(Map<String, dynamic> json) => _WorkRecap(
  text: json['text'] as String,
  throughChapter: (json['throughChapter'] as num?)?.toInt(),
  scope: json['scope'] as String?,
);

Map<String, dynamic> _$WorkRecapToJson(_WorkRecap instance) => <String, dynamic>{
  'text': instance.text,
  'throughChapter': instance.throughChapter,
  'scope': instance.scope,
};

_WorkRecapSummary _$WorkRecapSummaryFromJson(Map<String, dynamic> json) =>
    _WorkRecapSummary(inShort: json['inShort'] as String?, ending: json['ending'] as String?);

Map<String, dynamic> _$WorkRecapSummaryToJson(_WorkRecapSummary instance) => <String, dynamic>{
  'inShort': instance.inShort,
  'ending': instance.ending,
};

_AlternateRecording _$AlternateRecordingFromJson(Map<String, dynamic> json) => _AlternateRecording(
  itemId: json['itemId'] as String,
  title: json['title'] as String,
  narrator: json['narrator'] as String?,
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble(),
  cover: json['cover'] == null ? null : CoverAsset.fromJson(json['cover'] as Map<String, dynamic>),
  isAbridged: json['isAbridged'] as bool?,
);

Map<String, dynamic> _$AlternateRecordingToJson(_AlternateRecording instance) => <String, dynamic>{
  'itemId': instance.itemId,
  'title': instance.title,
  'narrator': instance.narrator,
  'durationSeconds': instance.durationSeconds,
  'cover': instance.cover,
  'isAbridged': instance.isAbridged,
};

_WorkCompanionMetadata _$WorkCompanionMetadataFromJson(Map<String, dynamic> json) => _WorkCompanionMetadata(
  matched: json['matched'] as bool? ?? false,
  workId: json['workId'] as String?,
  title: json['title'] as String?,
  description: json['description'] as String?,
  cover: json['cover'] == null ? null : CoverAsset.fromJson(json['cover'] as Map<String, dynamic>),
  generatedDescription: json['generatedDescription'] as String?,
  communityDescription: json['communityDescription'] as String?,
  communityDescriptionLicense: json['communityDescriptionLicense'] as String?,
  characters:
      (json['characters'] as List<dynamic>?)?.map((e) => WorkCharacter.fromJson(e as Map<String, dynamic>)).toList() ??
      const <WorkCharacter>[],
  recaps:
      (json['recaps'] as List<dynamic>?)?.map((e) => WorkRecap.fromJson(e as Map<String, dynamic>)).toList() ??
      const <WorkRecap>[],
  recapSummary: json['recapSummary'] == null
      ? null
      : WorkRecapSummary.fromJson(json['recapSummary'] as Map<String, dynamic>),
  previousWorks:
      (json['previousWorks'] as List<dynamic>?)
          ?.map((e) => WorkCompanionMetadata.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WorkCompanionMetadata>[],
  alternateRecordings:
      (json['alternateRecordings'] as List<dynamic>?)
          ?.map((e) => AlternateRecording.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AlternateRecording>[],
  sourceUrl: json['sourceUrl'] as String?,
  attributionCredit: json['attributionCredit'] as String?,
  attributionLicense: json['attributionLicense'] as String?,
  attributionLicenseUrl: json['attributionLicenseUrl'] as String?,
  generatedCharacters: json['generatedCharacters'] as bool? ?? false,
  generatedRecaps: json['generatedRecaps'] as bool? ?? false,
  generatedRecapSummary: json['generatedRecapSummary'] as bool? ?? false,
);

Map<String, dynamic> _$WorkCompanionMetadataToJson(_WorkCompanionMetadata instance) => <String, dynamic>{
  'matched': instance.matched,
  'workId': instance.workId,
  'title': instance.title,
  'description': instance.description,
  'cover': instance.cover,
  'generatedDescription': instance.generatedDescription,
  'communityDescription': instance.communityDescription,
  'communityDescriptionLicense': instance.communityDescriptionLicense,
  'characters': instance.characters,
  'recaps': instance.recaps,
  'recapSummary': instance.recapSummary,
  'previousWorks': instance.previousWorks,
  'alternateRecordings': instance.alternateRecordings,
  'sourceUrl': instance.sourceUrl,
  'attributionCredit': instance.attributionCredit,
  'attributionLicense': instance.attributionLicense,
  'attributionLicenseUrl': instance.attributionLicenseUrl,
  'generatedCharacters': instance.generatedCharacters,
  'generatedRecaps': instance.generatedRecaps,
  'generatedRecapSummary': instance.generatedRecapSummary,
};
