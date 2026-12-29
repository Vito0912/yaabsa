import 'package:freezed_annotation/freezed_annotation.dart';

part 'listening_sync_models.freezed.dart';
part 'listening_sync_models.g.dart';

@freezed
abstract class ListeningSyncEvent with _$ListeningSyncEvent {
  const factory ListeningSyncEvent({
    required String id,
    required String kind,
    required String itemId,
    double? fromPositionSeconds,
    double? toPositionSeconds,
    double? durationSeconds,
    double? playbackSpeed,
    String? startedAtIso,
    String? endedAtIso,
    String? atIso,
    String? startReason,
    int? baseVersion,
  }) = _ListeningSyncEvent;

  factory ListeningSyncEvent.fromJson(Map<String, dynamic> json) => _$ListeningSyncEventFromJson(json);
}

@freezed
abstract class ListeningSyncResultItem with _$ListeningSyncResultItem {
  const factory ListeningSyncResultItem({
    required String id,
    required String status,
    @Default(false) bool acknowledged,
    int? version,
    String? error,
  }) = _ListeningSyncResultItem;

  factory ListeningSyncResultItem.fromJson(Map<String, dynamic> json) => _$ListeningSyncResultItemFromJson(json);
}

@freezed
abstract class ListeningSyncBatchResult with _$ListeningSyncBatchResult {
  const factory ListeningSyncBatchResult({
    String? serverTimeIso,
    @Default(<ListeningSyncResultItem>[]) List<ListeningSyncResultItem> results,
  }) = _ListeningSyncBatchResult;

  factory ListeningSyncBatchResult.fromJson(Map<String, dynamic> json) => _$ListeningSyncBatchResultFromJson(json);
}
