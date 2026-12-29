// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_book_files_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerTranscodedFileDto _$StorytellerTranscodedFileDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerTranscodedFileDto(
      filename: _parseRequiredFilename(json['name']),
      duration: (json['duration'] as num?)?.toDouble(),
      present: json['present'] as bool,
    );

Map<String, dynamic> _$StorytellerTranscodedFileDtoToJson(_StorytellerTranscodedFileDto instance) => <String, dynamic>{
  'name': instance.filename,
  'duration': instance.duration,
  'present': instance.present,
};

_StorytellerEpubUpgradeDto _$StorytellerEpubUpgradeDtoFromJson(Map<String, dynamic> json) => _StorytellerEpubUpgradeDto(
  ebook: $enumDecodeNullable(_$EpubUpgradeOutcomeEnumMap, json['ebook']),
  readaloud: $enumDecodeNullable(_$EpubUpgradeOutcomeEnumMap, json['readaloud']),
);

Map<String, dynamic> _$StorytellerEpubUpgradeDtoToJson(_StorytellerEpubUpgradeDto instance) => <String, dynamic>{
  'ebook': _$EpubUpgradeOutcomeEnumMap[instance.ebook],
  'readaloud': _$EpubUpgradeOutcomeEnumMap[instance.readaloud],
};

const _$EpubUpgradeOutcomeEnumMap = {
  EpubUpgradeOutcome.upgraded: 'upgraded',
  EpubUpgradeOutcome.alreadyUpgraded: 'already_epub3',
  EpubUpgradeOutcome.error: 'error',
};
