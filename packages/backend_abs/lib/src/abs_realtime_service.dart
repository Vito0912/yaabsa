import 'dart:async';

import 'package:backend_abs/src/mappers/abs_progress_mapper.dart';
import 'package:backend_abs/src/wire/abs_progress_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class AbsRealtimeService implements BackendRealtimeService, BackendRealtimeLogSubscription {
  AbsRealtimeService({required String baseUrl, this._authToken, this._headersProvider, this._onListChange})
    : _baseUrl = normalizeServerUrl(baseUrl) ?? baseUrl;

  final StreamController<BackendRealtimeEvent> _eventsController = StreamController<BackendRealtimeEvent>.broadcast();
  final StreamController<RealtimeConnectionStatus> _statusController =
      StreamController<RealtimeConnectionStatus>.broadcast();
  final StreamController<bool> _connectionStateController = StreamController<bool>.broadcast();
  final Map<String, String> Function()? _headersProvider;
  final void Function(String kind, String? id)? _onListChange;

  io.Socket? _socket;
  String _baseUrl;
  String? _authToken;
  String? _headersSignature;
  RealtimeConnectionStatus _status = RealtimeConnectionStatus.disconnected;
  int? _logListenerLevel;

  @override
  Stream<BackendRealtimeEvent> get events => _eventsController.stream;

  @override
  Stream<RealtimeConnectionStatus> get statusStream => _statusController.stream;

  @override
  RealtimeConnectionStatus get status => _status;

  @override
  Stream<bool> get connectionState => _connectionStateController.stream;

  @override
  bool get isConnected => _status == RealtimeConnectionStatus.connected;

  @override
  Future<void> connect() async {
    final normalizedHeaders = _normalizedHeaders();
    final nextHeadersSignature = _headersSignatureFor(normalizedHeaders);
    final shouldRecreate = _socket == null || _headersSignature != nextHeadersSignature;

    if (shouldRecreate) {
      _disposeSocket();
      _headersSignature = nextHeadersSignature;

      final options = io.OptionBuilder().setTransports(<String>['websocket']).disableAutoConnect().enableForceNew();
      if (normalizedHeaders.isNotEmpty) {
        options.setExtraHeaders(normalizedHeaders);
      }

      _socket = io.io(_baseUrl, options.build());
      _registerListeners(_socket!);
    }

    final socket = _socket;
    if (socket == null) {
      return;
    }

    if (socket.connected) {
      _authenticate();
      return;
    }

    _setStatus(RealtimeConnectionStatus.connecting);
    socket.connect();
  }

  @override
  Future<void> disconnect() async {
    _disposeSocket();
    _setStatus(RealtimeConnectionStatus.disconnected);
  }

  @override
  Future<void> setLogLevel(int? level) async {
    _logListenerLevel = level;
    _syncLogListener();
  }

  @override
  void updateAuthToken(String? nextToken) {
    _authToken = nextToken;
    if (_socket?.connected == true) {
      _authenticate();
    }
  }

  @override
  void updateBaseUrl(String nextBaseUrl) {
    final normalized = normalizeServerUrl(nextBaseUrl) ?? nextBaseUrl;
    if (normalized == _baseUrl) {
      return;
    }

    final reconnect = _socket != null;
    _baseUrl = normalized;
    _disposeSocket();
    _setStatus(RealtimeConnectionStatus.disconnected);
    if (reconnect) {
      unawaited(connect());
    }
  }

  @override
  Future<void> dispose() async {
    _disposeSocket();
    await _eventsController.close();
    await _statusController.close();
    await _connectionStateController.close();
  }

  void _authenticate() {
    final token = _authToken?.trim();
    if (token == null || token.isEmpty) {
      return;
    }

    _socket?.emit('auth', token);
  }

  void _syncLogListener() {
    final socket = _socket;
    if (socket == null || !socket.connected) {
      return;
    }

    final level = _logListenerLevel;
    if (level == null) {
      socket.emit('remove_log_listener');
      return;
    }

    socket.emit('set_log_listener', level);
  }

  void _registerListeners(io.Socket socket) {
    socket.on('connect', (_) {
      _authenticate();
    });

    socket.on('init', (_) {
      _setStatus(RealtimeConnectionStatus.connected);
      _syncLogListener();
    });

    socket.on('disconnect', (_) {
      _setStatus(RealtimeConnectionStatus.disconnected);
    });

    socket.on('invalid_token', (_) {
      _setStatus(RealtimeConnectionStatus.authFailed);
    });

    socket.on('user_item_progress_updated', (dynamic payload) {
      final json = _payloadToJson(payload);
      if (json == null) {
        return;
      }

      final dataJson = jsonMapFromDynamic(json['data']);
      if (jsonNonEmptyString(dataJson['libraryItemId']) == null) {
        return;
      }
      final progress = mapAbsMediaProgressDto(AbsMediaProgressDto.fromJson(dataJson));
      _emitEvent(ProgressUpdatedEvent(progress: progress));
    });

    socket.on('item_added', (dynamic payload) {
      final json = _payloadToJson(payload);
      final id = jsonNonEmptyString(json?['id']);
      if (id != null) {
        _emitEvent(ItemAddedEvent(itemId: id, libraryId: jsonNonEmptyString(json?['libraryId'])));
      }
      _emitEvent(RawRealtimeEvent(eventName: 'item_added', payload: payload));
    });

    socket.on('item_updated', (dynamic payload) {
      final json = _payloadToJson(payload);
      final id = jsonNonEmptyString(json?['id']);
      if (id != null) {
        _emitEvent(ItemUpdatedEvent(itemId: id, libraryId: jsonNonEmptyString(json?['libraryId'])));
      }
      _emitEvent(RawRealtimeEvent(eventName: 'item_updated', payload: payload));
    });

    socket.on('item_removed', (dynamic payload) {
      final json = _payloadToJson(payload);
      final id = jsonNonEmptyString(json?['id']);
      if (id != null) {
        _emitEvent(ItemRemovedEvent(itemId: id, libraryId: jsonNonEmptyString(json?['libraryId'])));
      }
    });

    for (final eventName in const ['library_added', 'library_updated', 'library_removed']) {
      socket.on(eventName, (dynamic payload) {
        final libraryId = jsonNonEmptyString(_payloadToJson(payload)?['id']);
        _emitEvent(LibraryChangedEvent(libraryId: libraryId, changeType: eventName.substring('library_'.length)));
      });
    }

    for (final eventName in const ['items_added', 'items_updated']) {
      socket.on(eventName, (dynamic payload) {
        final itemIds = <String>[];
        if (payload is List) {
          for (final entry in payload) {
            if (entry is Map) {
              final id = jsonNonEmptyString(jsonMapFromDynamic(entry)['id']);
              if (id != null) {
                itemIds.add(id);
              }
            }
          }
        }
        _emitEvent(ItemsBatchChangedEvent(changeType: eventName, itemIds: itemIds));
        _emitEvent(RawRealtimeEvent(eventName: eventName, payload: payload));
      });
    }

    for (final eventName in const [
      'collection_added',
      'collection_updated',
      'collection_removed',
      'playlist_added',
      'playlist_updated',
      'playlist_removed',
    ]) {
      socket.on(eventName, (dynamic payload) {
        final parts = eventName.split('_');
        final listKind = parts.first;
        final changeType = parts.length > 1 ? parts[1] : 'updated';
        final id = jsonNonEmptyString(_payloadToJson(payload)?['id']);
        _onListChange?.call(listKind, id);
        _emitEvent(ListChangedEvent(listKind: listKind, changeType: changeType, listId: id));
        _emitEvent(RawRealtimeEvent(eventName: eventName, payload: payload));
      });
    }

    socket.on('batch_quickmatch_complete', (dynamic payload) {
      final json = _payloadToJson(payload);
      _emitEvent(
        BatchOperationCompletedEvent(
          operation: 'batch_quickmatch',
          success: jsonBoolFromDynamic(json?['success']) ?? false,
          updatedCount: jsonIntFromDynamic(json?['updates']) ?? 0,
          unmatchedCount: jsonIntFromDynamic(json?['unmatched']) ?? 0,
        ),
      );
    });

    for (final eventName in const ['task_started', 'task_updated', 'task_finished']) {
      socket.on(eventName, (dynamic payload) {
        final json = _payloadToJson(payload);
        final id = jsonNonEmptyString(json?['id']);
        if (id == null) {
          return;
        }

        _emitEvent(RawRealtimeEvent(eventName: eventName, payload: payload));
        final data = jsonMapFromDynamic(json?['data']);
        final isFinished = eventName == 'task_finished';
        final isFailed = isFinished && jsonBoolFromDynamic(json?['isFailed']) == true;
        final status = isFailed
            ? ServerJobStatus.failed
            : (isFinished ? ServerJobStatus.completed : ServerJobStatus.running);

        _emitEvent(
          ServerJobUpdatedEvent(
            jobId: id,
            itemId: jsonNonEmptyString(data['libraryItemId']),
            libraryId: jsonNonEmptyString(data['libraryId']),
            kind: jsonNonEmptyString(json?['action']) ?? 'task',
            status: status,
            title: jsonNonEmptyString(json?['title']),
            detail: jsonNonEmptyString(json?['description']),
            errorMessage: jsonNonEmptyString(json?['error']),
          ),
        );
      });
    }

    socket.on('metadata_embed_queue_update', (dynamic payload) {
      final json = _payloadToJson(payload);
      final libraryItemId = jsonNonEmptyString(json?['libraryItemId']);
      if (libraryItemId == null) {
        return;
      }

      final queued = jsonBoolRequiredFromDynamic(json?['queued']);
      _emitEvent(
        ServerJobUpdatedEvent(
          jobId: 'embed:$libraryItemId',
          kind: 'metadata_embed',
          status: queued ? ServerJobStatus.queued : ServerJobStatus.completed,
          itemId: libraryItemId,
        ),
      );
    });

    socket.on('task_progress', (dynamic payload) {
      final json = _payloadToJson(payload);
      final libraryItemId = jsonNonEmptyString(json?['libraryItemId']);
      if (libraryItemId == null) {
        return;
      }

      final progress = jsonDoubleFromDynamic(json?['progress']);
      _emitEvent(
        ServerJobUpdatedEvent(
          jobId: 'task:$libraryItemId',
          kind: 'task',
          status: ServerJobStatus.running,
          itemId: libraryItemId,
          progress: progress,
        ),
      );
    });

    for (final eventName in const ['track_started', 'track_progress', 'track_finished']) {
      socket.on(eventName, (dynamic payload) {
        final json = _payloadToJson(payload);
        final libraryItemId = jsonNonEmptyString(json?['libraryItemId']);
        final ino = jsonNonEmptyString(json?['ino']);
        if (libraryItemId == null || ino == null) {
          return;
        }

        final status = eventName == 'track_finished' ? ServerJobStatus.completed : ServerJobStatus.running;
        final progress = eventName == 'track_finished'
            ? 1.0
            : (eventName == 'track_progress' ? jsonDoubleFromDynamic(json?['progress']) : 0.0);

        _emitEvent(
          ServerJobUpdatedEvent(
            jobId: 'track:$libraryItemId:$ino',
            kind: 'track_encode',
            status: status,
            itemId: libraryItemId,
            subItemId: ino,
            progress: progress,
          ),
        );
      });
    }

    socket.on('log', (dynamic payload) {
      final json = _payloadToJson(payload);
      if (json == null) {
        return;
      }

      _emitEvent(
        ServerLogEvent(
          timestampEpochMs: parseIsoEpochMs(json['timestamp']) ?? DateTime.now().millisecondsSinceEpoch,
          level: jsonIntFromDynamic(json['level']) ?? 0,
          message: jsonStringFromDynamic(json['message']) ?? '',
          source: jsonNonEmptyString(json['source']),
        ),
      );
    });
  }

  void _emitEvent(BackendRealtimeEvent event) {
    if (!_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  void _setStatus(RealtimeConnectionStatus nextStatus) {
    if (_status == nextStatus) {
      return;
    }

    _status = nextStatus;
    if (!_statusController.isClosed) {
      _statusController.add(nextStatus);
    }
    if (!_connectionStateController.isClosed) {
      _connectionStateController.add(nextStatus == RealtimeConnectionStatus.connected);
    }
  }

  void _disposeSocket() {
    final socket = _socket;
    _socket = null;
    if (socket == null) {
      return;
    }

    socket.clearListeners();
    socket.disconnect();
    socket.dispose();
  }

  Map<String, dynamic>? _payloadToJson(dynamic payload) {
    if (payload is! Map) {
      return null;
    }

    return jsonMapFromDynamic(payload);
  }

  Map<String, String> _normalizedHeaders() {
    final provided = _headersProvider?.call();
    if (provided == null || provided.isEmpty) {
      return const <String, String>{};
    }

    return buildAuthHeaders(customHeaders: provided);
  }

  String _headersSignatureFor(Map<String, String> headers) {
    if (headers.isEmpty) {
      return '';
    }

    final keys = headers.keys.toList()..sort();
    return keys.map((key) => '$key:${headers[key]}').join('|');
  }
}
