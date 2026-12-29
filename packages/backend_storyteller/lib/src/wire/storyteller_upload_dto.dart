import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_upload_dto.freezed.dart';
part 'storyteller_upload_dto.g.dart';

@freezed
abstract class StorytellerUploadSettingsDto with _$StorytellerUploadSettingsDto {
  const factory StorytellerUploadSettingsDto({required int? maxUploadChunkSize}) = _StorytellerUploadSettingsDto;

  factory StorytellerUploadSettingsDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerUploadSettingsDtoFromJson(json);
}
