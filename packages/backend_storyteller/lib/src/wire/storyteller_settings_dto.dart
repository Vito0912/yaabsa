import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_settings_dto.freezed.dart';
part 'storyteller_settings_dto.g.dart';

List<String> _parseFolders(Object? rawFolders) {
  if (rawFolders is! List) {
    return const <String>[];
  }

  return List<String>.unmodifiable(rawFolders.map(jsonNonEmptyString).whereType<String>().toList(growable: false));
}

StorytellerOrphansImagesDto _parseOrphansImages(Object? value) =>
    StorytellerOrphansImagesDto.fromJson(jsonMapFromDynamic(value));

@freezed
abstract class StorytellerSettingsDto with _$StorytellerSettingsDto {
  const factory StorytellerSettingsDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? libraryName,
    @JsonKey(fromJson: jsonStringFromDynamic) String? webUrl,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? opdsEnabled,
    @JsonKey(fromJson: jsonIntFromDynamic) int? opdsPageSize,
    @JsonKey(fromJson: jsonStringFromDynamic) String? epub2ImportStrategy,
    @JsonKey(fromJson: jsonStringFromDynamic) String? importMode,
    @JsonKey(fromJson: jsonStringFromDynamic) String? scanCronExpression,
    @JsonKey(fromJson: jsonIntFromDynamic) int? parallelTranscodes,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? disablePasswordLogin,
  }) = _StorytellerSettingsDto;

  factory StorytellerSettingsDto.fromJson(Map<String, dynamic> json) => _$StorytellerSettingsDtoFromJson(json);
}

@freezed
abstract class StorytellerOrphansImagesDto with _$StorytellerOrphansImagesDto {
  const factory StorytellerOrphansImagesDto({
    @JsonKey(fromJson: jsonIntFromDynamic) int? bytes,
    @JsonKey(fromJson: jsonIntFromDynamic) int? count,
  }) = _StorytellerOrphansImagesDto;

  factory StorytellerOrphansImagesDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerOrphansImagesDtoFromJson(json);
}

@freezed
abstract class StorytellerOrphansDto with _$StorytellerOrphansDto {
  const factory StorytellerOrphansDto({
    @JsonKey(fromJson: _parseFolders) @Default(<String>[]) List<String> folders,
    @JsonKey(fromJson: _parseOrphansImages) @Default(StorytellerOrphansImagesDto()) StorytellerOrphansImagesDto images,
  }) = _StorytellerOrphansDto;

  factory StorytellerOrphansDto.fromJson(Map<String, dynamic> json) => _$StorytellerOrphansDtoFromJson(json);
}
