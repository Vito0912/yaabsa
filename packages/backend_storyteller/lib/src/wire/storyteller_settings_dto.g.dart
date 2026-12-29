// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_settings_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerSettingsDto _$StorytellerSettingsDtoFromJson(Map<String, dynamic> json) => _StorytellerSettingsDto(
  libraryName: jsonStringFromDynamic(json['libraryName']),
  webUrl: jsonStringFromDynamic(json['webUrl']),
  opdsEnabled: jsonBoolFromDynamic(json['opdsEnabled']),
  opdsPageSize: jsonIntFromDynamic(json['opdsPageSize']),
  epub2ImportStrategy: jsonStringFromDynamic(json['epub2ImportStrategy']),
  importMode: jsonStringFromDynamic(json['importMode']),
  scanCronExpression: jsonStringFromDynamic(json['scanCronExpression']),
  parallelTranscodes: jsonIntFromDynamic(json['parallelTranscodes']),
  disablePasswordLogin: jsonBoolFromDynamic(json['disablePasswordLogin']),
);

Map<String, dynamic> _$StorytellerSettingsDtoToJson(_StorytellerSettingsDto instance) => <String, dynamic>{
  'libraryName': instance.libraryName,
  'webUrl': instance.webUrl,
  'opdsEnabled': instance.opdsEnabled,
  'opdsPageSize': instance.opdsPageSize,
  'epub2ImportStrategy': instance.epub2ImportStrategy,
  'importMode': instance.importMode,
  'scanCronExpression': instance.scanCronExpression,
  'parallelTranscodes': instance.parallelTranscodes,
  'disablePasswordLogin': instance.disablePasswordLogin,
};

_StorytellerOrphansImagesDto _$StorytellerOrphansImagesDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerOrphansImagesDto(bytes: jsonIntFromDynamic(json['bytes']), count: jsonIntFromDynamic(json['count']));

Map<String, dynamic> _$StorytellerOrphansImagesDtoToJson(_StorytellerOrphansImagesDto instance) => <String, dynamic>{
  'bytes': instance.bytes,
  'count': instance.count,
};

_StorytellerOrphansDto _$StorytellerOrphansDtoFromJson(Map<String, dynamic> json) => _StorytellerOrphansDto(
  folders: json['folders'] == null ? const <String>[] : _parseFolders(json['folders']),
  images: json['images'] == null ? const StorytellerOrphansImagesDto() : _parseOrphansImages(json['images']),
);

Map<String, dynamic> _$StorytellerOrphansDtoToJson(_StorytellerOrphansDto instance) => <String, dynamic>{
  'folders': instance.folders,
  'images': instance.images,
};
