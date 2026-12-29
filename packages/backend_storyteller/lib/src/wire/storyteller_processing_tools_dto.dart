import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_processing_tools_dto.freezed.dart';
part 'storyteller_processing_tools_dto.g.dart';

@freezed
abstract class StorytellerJobDto with _$StorytellerJobDto {
  const factory StorytellerJobDto({
    required String uuid,
    required String type,
    String? bookTitle,
    required String status,
    String? stage,
    required double progress,
    String? error,
  }) = _StorytellerJobDto;

  factory StorytellerJobDto.fromJson(Map<String, dynamic> json) => _$StorytellerJobDtoFromJson(json);
}

@freezed
abstract class StorytellerQualityDto with _$StorytellerQualityDto {
  const factory StorytellerQualityDto({
    required String grade,
    double? score,
    double? confidence,
    double? sentenceCoverage,
    double? audioCoverage,
  }) = _StorytellerQualityDto;

  factory StorytellerQualityDto.fromJson(Map<String, dynamic> json) => _$StorytellerQualityDtoFromJson(json);
}

@freezed
abstract class StorytellerTotalsDto with _$StorytellerTotalsDto {
  const factory StorytellerTotalsDto({
    required int sentences,
    required int unmatchedSentences,
    required int unalignedTracks,
  }) = _StorytellerTotalsDto;

  factory StorytellerTotalsDto.fromJson(Map<String, dynamic> json) => _$StorytellerTotalsDtoFromJson(json);
}

@freezed
abstract class StorytellerReportDto with _$StorytellerReportDto {
  const factory StorytellerReportDto({
    required StorytellerQualityDto summary,
    StorytellerQualityDto? previous,
    required String createdAt,
    required StorytellerTotalsDto totals,
  }) = _StorytellerReportDto;

  factory StorytellerReportDto.fromJson(Map<String, dynamic> json) => _$StorytellerReportDtoFromJson(json);
}

@freezed
abstract class StorytellerScanProgressDto with _$StorytellerScanProgressDto {
  const factory StorytellerScanProgressDto({required int processed, required int total}) = _StorytellerScanProgressDto;
  factory StorytellerScanProgressDto.fromJson(Map<String, dynamic> json) => _$StorytellerScanProgressDtoFromJson(json);
}

@freezed
abstract class StorytellerScanDto with _$StorytellerScanDto {
  const factory StorytellerScanDto({required bool running, StorytellerScanProgressDto? progress}) = _StorytellerScanDto;
  factory StorytellerScanDto.fromJson(Map<String, dynamic> json) => _$StorytellerScanDtoFromJson(json);
}

@freezed
abstract class StorytellerLogLevelDto with _$StorytellerLogLevelDto {
  const factory StorytellerLogLevelDto({required String level}) = _StorytellerLogLevelDto;
  factory StorytellerLogLevelDto.fromJson(Map<String, dynamic> json) => _$StorytellerLogLevelDtoFromJson(json);
}
