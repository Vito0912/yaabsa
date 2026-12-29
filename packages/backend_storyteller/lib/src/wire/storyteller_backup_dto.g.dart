// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_backup_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerBackupDto _$StorytellerBackupDtoFromJson(Map<String, dynamic> json) => _StorytellerBackupDto(
  name: jsonNonEmptyString(json['name']),
  size: jsonIntFromDynamic(json['size']),
  createdAt: jsonNonEmptyString(json['createdAt']),
);

Map<String, dynamic> _$StorytellerBackupDtoToJson(_StorytellerBackupDto instance) => <String, dynamic>{
  'name': instance.name,
  'size': instance.size,
  'createdAt': instance.createdAt,
};

_StorytellerBackupsDto _$StorytellerBackupsDtoFromJson(Map<String, dynamic> json) => _StorytellerBackupsDto(
  backups:
      (json['backups'] as List<dynamic>?)
          ?.map((e) => StorytellerBackupDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StorytellerBackupDto>[],
);

Map<String, dynamic> _$StorytellerBackupsDtoToJson(_StorytellerBackupsDto instance) => <String, dynamic>{
  'backups': instance.backups,
};
