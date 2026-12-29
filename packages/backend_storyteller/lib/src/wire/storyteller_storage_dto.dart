import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_storage_dto.freezed.dart';
part 'storyteller_storage_dto.g.dart';

@freezed
abstract class StorytellerStorageUsageDto with _$StorytellerStorageUsageDto {
  const factory StorytellerStorageUsageDto({@JsonKey(fromJson: jsonIntFromDynamic) int? bytes}) =
      _StorytellerStorageUsageDto;

  factory StorytellerStorageUsageDto.fromJson(Map<String, dynamic> json) => _$StorytellerStorageUsageDtoFromJson(json);
}

@freezed
abstract class StorytellerStorageDto with _$StorytellerStorageDto {
  const factory StorytellerStorageDto({
    required StorytellerStorageUsageDto imageCache,
    required StorytellerStorageUsageDto uploads,
    required StorytellerStorageUsageDto logs,
  }) = _StorytellerStorageDto;

  factory StorytellerStorageDto.fromJson(Map<String, dynamic> json) => _$StorytellerStorageDtoFromJson(json);
}

@freezed
abstract class StorytellerPathsDto with _$StorytellerPathsDto {
  const factory StorytellerPathsDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? anchor,
    @JsonKey(fromJson: jsonNonEmptyString) String? currentDataDir,
  }) = _StorytellerPathsDto;

  factory StorytellerPathsDto.fromJson(Map<String, dynamic> json) => _$StorytellerPathsDtoFromJson(json);
}
