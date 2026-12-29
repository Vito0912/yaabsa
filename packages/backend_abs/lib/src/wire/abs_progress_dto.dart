import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'abs_progress_dto.freezed.dart';
part 'abs_progress_dto.g.dart';

@freezed
abstract class AbsMediaProgressDto with _$AbsMediaProgressDto {
  const factory AbsMediaProgressDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,
    @JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic) String? itemId,
    @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId,
    @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double currentTime,
    @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double duration,
    @JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic) double? progress,
    @JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool isFinished,
    @JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic)
    @Default(false)
    bool hideFromContinueListening,
    @JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic) String? ebookLocation,
    @JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic) double? ebookProgress,
    @JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic) int? startedAt,
    @JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic) int? finishedAt,
    @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate,
    @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,
  }) = _AbsMediaProgressDto;

  factory AbsMediaProgressDto.fromJson(Map<String, dynamic> json) => _$AbsMediaProgressDtoFromJson(json);
}

@freezed
abstract class AbsMediaProgressResponseDto with _$AbsMediaProgressResponseDto {
  const factory AbsMediaProgressResponseDto({
    @JsonKey(name: 'mediaProgress') @Default(<AbsMediaProgressDto>[]) List<AbsMediaProgressDto> mediaProgress,
  }) = _AbsMediaProgressResponseDto;

  factory AbsMediaProgressResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AbsMediaProgressResponseDtoFromJson(json);
}
