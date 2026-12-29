import 'dart:async';
import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:dio/dio.dart';

class StorytellerRealtimeService implements BackendRealtimeService {
  StorytellerRealtimeService({
    required Dio dio,
    required Map<String, String> Function() headersProvider,
    this._onBookMutated,
  }) : _client = SseClient(dio: dio, path: '/api/v2/events', headersProvider: headersProvider) {
    _messageSub = _client.messages.listen(_handleMessage);
    _statusSub = _client.statusStream.listen(_handleStatus);
  }

  final SseClient _client;
  final void Function()? _onBookMutated;

  final StreamController<BackendRealtimeEvent> _eventsController = StreamController<BackendRealtimeEvent>.broadcast();
  final StreamController<bool> _connectionStateController = StreamController<bool>.broadcast();
  StreamSubscription<SseMessage>? _messageSub;
  StreamSubscription<RealtimeConnectionStatus>? _statusSub;

  @override
  Stream<BackendRealtimeEvent> get events => _eventsController.stream;

  @override
  Stream<RealtimeConnectionStatus> get statusStream => _client.statusStream;

  @override
  RealtimeConnectionStatus get status => _client.status;

  @override
  Stream<bool> get connectionState => _connectionStateController.stream;

  @override
  bool get isConnected => _client.isConnected;

  @override
  Future<void> connect() => _client.connect();

  @override
  Future<void> disconnect() => _client.disconnect();

  @override
  void updateAuthToken(String? nextToken) {
    if (_client.isConnected || _client.status == RealtimeConnectionStatus.authFailed) {
      unawaited(_client.disconnect().then((_) => _client.connect()));
    }
  }

  @override
  void updateBaseUrl(String nextBaseUrl) {
    if (_client.isConnected) {
      unawaited(_client.disconnect().then((_) => _client.connect()));
    }
  }

  @override
  Future<void> dispose() async {
    await _messageSub?.cancel();
    await _statusSub?.cancel();
    await _client.dispose();
    await _eventsController.close();
    await _connectionStateController.close();
  }

  void _handleStatus(RealtimeConnectionStatus nextStatus) {
    if (!_connectionStateController.isClosed) {
      _connectionStateController.add(nextStatus == RealtimeConnectionStatus.connected);
    }
  }

  void _handleMessage(SseMessage message) {
    if (message.event == 'ping' || message.data.trim().isEmpty) {
      return;
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(message.data);
    } on FormatException {
      return;
    }

    if (decoded is! Map) {
      return;
    }

    final envelope = jsonMapFromDynamic(decoded);
    final channel = jsonNonEmptyString(envelope['channel']);
    final eventJson = jsonMapFromDynamic(envelope['event']);
    final type = jsonNonEmptyString(eventJson['type']);
    if (channel == null || type == null) {
      return;
    }

    if (channel == 'book') {
      final bookUuid = jsonNonEmptyString(eventJson['bookUuid']);
      if (bookUuid == null) {
        return;
      }

      _onBookMutated?.call();
      switch (type) {
        case 'bookCreated':
          _emitEvent(ItemAddedEvent(itemId: bookUuid));
        case 'bookDeleted':
          _emitEvent(ItemRemovedEvent(itemId: bookUuid));
        case 'bookUpdated':
        case 'bookCacheDeleted':
          _emitEvent(ItemUpdatedEvent(itemId: bookUuid));
      }
      return;
    }

    if (channel == 'job') {
      final jobUuid = jsonNonEmptyString(eventJson['jobUuid']);
      if (jobUuid == null) {
        return;
      }

      if (type == 'jobDeleted') {
        _emitEvent(ServerJobRemovedEvent(jobId: jobUuid));
        return;
      }

      final payload = jsonMapFromDynamic(eventJson['payload']);
      final status = _mapJobStatus(jsonNonEmptyString(payload['status']));
      final progress = jsonDoubleFromDynamic(payload['progress']);

      _emitEvent(
        ServerJobUpdatedEvent(
          jobId: jobUuid,
          kind: jsonNonEmptyString(payload['type']) ?? 'job',
          status: status,
          itemId: jsonNonEmptyString(payload['bookUuid']),
          title: jsonNonEmptyString(payload['title']) ?? jsonNonEmptyString(payload['type']),
          detail: jsonNonEmptyString(payload['stage']) ?? jsonNonEmptyString(payload['message']),
          progress: progress,
          errorMessage: jsonNonEmptyString(payload['error']),
        ),
      );
    }
  }

  ServerJobStatus _mapJobStatus(String? rawStatus) {
    final normalized = rawStatus?.trim().toLowerCase() ?? '';
    switch (normalized) {
      case 'queued':
      case 'pending':
        return ServerJobStatus.queued;
      case 'completed':
      case 'succeeded':
      case 'done':
        return ServerJobStatus.completed;
      case 'failed':
      case 'error':
        return ServerJobStatus.failed;
      case 'cancelled':
      case 'canceled':
        return ServerJobStatus.cancelled;
      default:
        return ServerJobStatus.running;
    }
  }

  void _emitEvent(BackendRealtimeEvent event) {
    if (!_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }
}
