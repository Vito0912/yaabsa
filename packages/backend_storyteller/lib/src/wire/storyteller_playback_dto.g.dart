// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_playback_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerAudioLinkDto _$StorytellerAudioLinkDtoFromJson(Map<String, dynamic> json) => _StorytellerAudioLinkDto(
  href: jsonNonEmptyString(json['href']),
  title: jsonNonEmptyString(json['title']),
  type: jsonNonEmptyString(json['type']),
  duration: jsonDoubleFromDynamic(json['duration']),
);

Map<String, dynamic> _$StorytellerAudioLinkDtoToJson(_StorytellerAudioLinkDto instance) => <String, dynamic>{
  'href': instance.href,
  'title': instance.title,
  'type': instance.type,
  'duration': instance.duration,
};

_StorytellerAudioManifestDto _$StorytellerAudioManifestDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerAudioManifestDto(
      readingOrder:
          (json['readingOrder'] as List<dynamic>?)
              ?.map((e) => StorytellerAudioLinkDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StorytellerAudioLinkDto>[],
    );

Map<String, dynamic> _$StorytellerAudioManifestDtoToJson(_StorytellerAudioManifestDto instance) => <String, dynamic>{
  'readingOrder': instance.readingOrder,
};
