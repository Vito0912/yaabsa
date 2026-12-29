import 'package:backend_core/src/models/media_progress_record.dart';
import 'package:meta/meta.dart';

enum ServerJobStatus { queued, running, completed, failed, cancelled }

@immutable
sealed class BackendRealtimeEvent {
  const BackendRealtimeEvent();
}

final class ProgressUpdatedEvent extends BackendRealtimeEvent {
  const ProgressUpdatedEvent({required this.progress});

  final MediaProgressRecord progress;
}

final class ProgressRemovedEvent extends BackendRealtimeEvent {
  const ProgressRemovedEvent({required this.itemId, this.episodeId});

  final String itemId;
  final String? episodeId;
}

final class ItemAddedEvent extends BackendRealtimeEvent {
  const ItemAddedEvent({required this.itemId, this.libraryId});

  final String itemId;
  final String? libraryId;
}

final class ItemUpdatedEvent extends BackendRealtimeEvent {
  const ItemUpdatedEvent({required this.itemId, this.libraryId});

  final String itemId;
  final String? libraryId;
}

final class ItemRemovedEvent extends BackendRealtimeEvent {
  const ItemRemovedEvent({required this.itemId, this.libraryId});

  final String itemId;
  final String? libraryId;
}

final class ItemsBatchChangedEvent extends BackendRealtimeEvent {
  const ItemsBatchChangedEvent({required this.changeType, this.itemIds = const <String>[], this.libraryId});

  final String changeType;
  final List<String> itemIds;
  final String? libraryId;
}

final class LibraryChangedEvent extends BackendRealtimeEvent {
  const LibraryChangedEvent({this.libraryId, required this.changeType});

  final String? libraryId;
  final String changeType;
}

final class ListChangedEvent extends BackendRealtimeEvent {
  const ListChangedEvent({required this.listKind, required this.changeType, this.listId});

  final String listKind;
  final String changeType;
  final String? listId;
}

final class ServerJobUpdatedEvent extends BackendRealtimeEvent {
  const ServerJobUpdatedEvent({
    required this.jobId,
    required this.kind,
    required this.status,
    this.itemId,
    this.subItemId,
    this.libraryId,
    this.title,
    this.detail,
    this.progress,
    this.errorMessage,
  });

  final String jobId;
  final String kind;
  final ServerJobStatus status;
  final String? itemId;
  final String? subItemId;
  final String? libraryId;
  final String? title;
  final String? detail;
  final double? progress;
  final String? errorMessage;
}

final class ServerJobRemovedEvent extends BackendRealtimeEvent {
  const ServerJobRemovedEvent({required this.jobId});

  final String jobId;
}

final class ServerLogEvent extends BackendRealtimeEvent {
  const ServerLogEvent({required this.timestampEpochMs, required this.level, required this.message, this.source});

  final int timestampEpochMs;
  final int level;
  final String message;
  final String? source;
}

final class BatchOperationCompletedEvent extends BackendRealtimeEvent {
  const BatchOperationCompletedEvent({
    required this.operation,
    required this.success,
    this.updatedCount = 0,
    this.unmatchedCount = 0,
  });

  final String operation;
  final bool success;
  final int updatedCount;
  final int unmatchedCount;
}

final class RawRealtimeEvent extends BackendRealtimeEvent {
  const RawRealtimeEvent({required this.eventName, this.payload});

  final String eventName;
  final Object? payload;
}
