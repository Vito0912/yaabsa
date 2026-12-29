import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_playback_dto.freezed.dart';
part 'storyteller_playback_dto.g.dart';

@freezed
abstract class StorytellerAudioLinkDto with _$StorytellerAudioLinkDto {
  const factory StorytellerAudioLinkDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? href,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? type,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,
  }) = _StorytellerAudioLinkDto;

  factory StorytellerAudioLinkDto.fromJson(Map<String, dynamic> json) => _$StorytellerAudioLinkDtoFromJson(json);
}

@freezed
abstract class StorytellerAudioManifestDto with _$StorytellerAudioManifestDto {
  const factory StorytellerAudioManifestDto({
    @Default(<StorytellerAudioLinkDto>[]) List<StorytellerAudioLinkDto> readingOrder,
  }) = _StorytellerAudioManifestDto;

  factory StorytellerAudioManifestDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerAudioManifestDtoFromJson(json);
}
