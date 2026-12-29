import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_progress_dto.freezed.dart';
part 'audiosilo_progress_dto.g.dart';

@freezed
abstract class AudioSiloProgressDto with _$AudioSiloProgressDto {
  const factory AudioSiloProgressDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,
    @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double position,
    @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double duration,
    @JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool finished,
    @JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic) double? playbackSpeed,
    @JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic) @Default(0) int version,
    @JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic) String? deviceId,
    @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) String? updatedAt,
    @JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic) String? startedAt,
    @JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic) String? finishedAt,
  }) = _AudioSiloProgressDto;

  factory AudioSiloProgressDto.fromJson(Map<String, dynamic> json) => _$AudioSiloProgressDtoFromJson(json);
}

@freezed
abstract class AudioSiloProgressSingleResponseDto with _$AudioSiloProgressSingleResponseDto {
  const factory AudioSiloProgressSingleResponseDto({@JsonKey(name: 'progress') AudioSiloProgressDto? progress}) =
      _AudioSiloProgressSingleResponseDto;

  factory AudioSiloProgressSingleResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloProgressSingleResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloProgressListResponseDto with _$AudioSiloProgressListResponseDto {
  const factory AudioSiloProgressListResponseDto({
    @JsonKey(name: 'progress') @Default(<AudioSiloProgressDto>[]) List<AudioSiloProgressDto> progress,
  }) = _AudioSiloProgressListResponseDto;

  factory AudioSiloProgressListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloProgressListResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloSyncResultDto with _$AudioSiloSyncResultDto {
  const factory AudioSiloSyncResultDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? status,
    @JsonKey(fromJson: jsonNonEmptyString) String? reason,
  }) = _AudioSiloSyncResultDto;

  factory AudioSiloSyncResultDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSyncResultDtoFromJson(json);
}

@freezed
abstract class AudioSiloSyncResponseDto with _$AudioSiloSyncResponseDto {
  const factory AudioSiloSyncResponseDto({
    @JsonKey(name: 'server_time', fromJson: jsonNonEmptyString) String? serverTime,
    @Default(<AudioSiloSyncResultDto>[]) List<AudioSiloSyncResultDto> results,
  }) = _AudioSiloSyncResponseDto;

  factory AudioSiloSyncResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSyncResponseDtoFromJson(json);
}
