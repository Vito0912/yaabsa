import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_progress_record.freezed.dart';
part 'media_progress_record.g.dart';

@freezed
abstract class TimedProgress with _$TimedProgress {
  const TimedProgress._();

  const factory TimedProgress({@Default(0) double positionSeconds, @Default(0) double durationSeconds}) =
      _TimedProgress;

  factory TimedProgress.fromJson(Map<String, dynamic> json) => _$TimedProgressFromJson(json);

  double get fraction {
    if (durationSeconds <= 0) {
      return 0;
    }

    return (positionSeconds / durationSeconds).clamp(0.0, 1.0);
  }
}

@freezed
abstract class DocumentProgress with _$DocumentProgress {
  const factory DocumentProgress({String? location, @Default(0) double fraction}) = _DocumentProgress;

  factory DocumentProgress.fromJson(Map<String, dynamic> json) => _$DocumentProgressFromJson(json);
}

@freezed
abstract class MediaProgressRecord with _$MediaProgressRecord {
  const MediaProgressRecord._();

  const factory MediaProgressRecord({
    String? id,
    required String itemId,
    String? episodeId,
    TimedProgress? timed,
    DocumentProgress? document,
    double? reportedFraction,
    @Default(false) bool isFinished,
    @Default(false) bool hideFromContinueListening,
    int? startedAtEpochMs,
    int? finishedAtEpochMs,
    int? updatedAtEpochMs,
  }) = _MediaProgressRecord;

  factory MediaProgressRecord.fromJson(Map<String, dynamic> json) => _$MediaProgressRecordFromJson(json);

  double get positionSeconds => timed?.positionSeconds ?? 0;
  double get durationSeconds => timed?.durationSeconds ?? 0;
  double get fraction => reportedFraction ?? (isFinished ? 1.0 : timed?.fraction ?? document?.fraction ?? 0);

  String get progressKey {
    if (episodeId == null || episodeId!.isEmpty) {
      return itemId;
    }

    return '$itemId::$episodeId';
  }
}

@freezed
abstract class ProgressUpdateRequest with _$ProgressUpdateRequest {
  const factory ProgressUpdateRequest({
    required String itemId,
    String? episodeId,
    String? sessionId,
    TimedProgress? timed,
    DocumentProgress? document,
    double? timeListenedDeltaSeconds,
    bool? isFinished,
    bool? hideFromContinueListening,
    int? updatedAtEpochMs,
  }) = _ProgressUpdateRequest;

  factory ProgressUpdateRequest.fromJson(Map<String, dynamic> json) => _$ProgressUpdateRequestFromJson(json);
}
