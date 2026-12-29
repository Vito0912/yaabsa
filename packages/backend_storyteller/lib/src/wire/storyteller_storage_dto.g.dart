// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_storage_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerStorageUsageDto _$StorytellerStorageUsageDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerStorageUsageDto(bytes: jsonIntFromDynamic(json['bytes']));

Map<String, dynamic> _$StorytellerStorageUsageDtoToJson(_StorytellerStorageUsageDto instance) => <String, dynamic>{
  'bytes': instance.bytes,
};

_StorytellerStorageDto _$StorytellerStorageDtoFromJson(Map<String, dynamic> json) => _StorytellerStorageDto(
  imageCache: StorytellerStorageUsageDto.fromJson(json['imageCache'] as Map<String, dynamic>),
  uploads: StorytellerStorageUsageDto.fromJson(json['uploads'] as Map<String, dynamic>),
  logs: StorytellerStorageUsageDto.fromJson(json['logs'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StorytellerStorageDtoToJson(_StorytellerStorageDto instance) => <String, dynamic>{
  'imageCache': instance.imageCache,
  'uploads': instance.uploads,
  'logs': instance.logs,
};

_StorytellerPathsDto _$StorytellerPathsDtoFromJson(Map<String, dynamic> json) => _StorytellerPathsDto(
  anchor: jsonNonEmptyString(json['anchor']),
  currentDataDir: jsonNonEmptyString(json['currentDataDir']),
);

Map<String, dynamic> _$StorytellerPathsDtoToJson(_StorytellerPathsDto instance) => <String, dynamic>{
  'anchor': instance.anchor,
  'currentDataDir': instance.currentDataDir,
};
