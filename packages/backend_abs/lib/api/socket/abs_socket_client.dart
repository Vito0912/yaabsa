import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/list/collection.dart';
import 'package:backend_abs/api/list/playlist.dart';
import 'package:backend_abs/api/socket/events/user_item_progress_updated_event.dart';
import 'package:backend_abs/api/tasks/abs_task.dart';
import 'package:backend_http/backend_http.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

typedef UserItemProgressUpdatedHandler = void Function(UserItemProgressUpdatedEvent event);
typedef ItemEventHandler = void Function(LibraryItem item);
typedef ItemRemovedHandler = void Function({required String itemId, String? libraryId, LibraryItem? item});
typedef ItemsEventHandler = void Function(List<LibraryItem> items);
typedef BatchQuickMatchCompleteHandler = void Function({
  required bool success,
  required int updates,
  required int unmatched,
});
typedef TaskEventHandler = void Function(AbsTask task);
typedef CollectionEventHandler = void Function(Collection collection);
typedef PlaylistEventHandler = void Function(Playlist playlist);
typedef MetadataEmbedQueueUpdateHandler = void Function({required String libraryItemId, required bool queued});
typedef TrackStateHandler = void Function({required String libraryItemId, required String ino});
typedef TrackProgressHandler = void Function({
  required String libraryItemId,
  required String ino,
  required double progress,
});
typedef TaskProgressHandler = void Function({required String libraryItemId, required double progress});
typedef ServerLogHandler = void Function(Map<String, dynamic> logEntry);

class LibraryItemRemovalEvent {
  const LibraryItemRemovalEvent({required this.itemId, this.libraryId, this.item});

  final String itemId;
  final String? libraryId;
  final LibraryItem? item;
}

class ABSSocketClient {
  ABSSocketClient({
    required this._onUserItemProgressUpdated,
    required this._onItemAdded,
    required this._onItemUpdated,
    required this._onItemRemoved,
    required this._onItemsAdded,
    required this._onItemsUpdated,
    required this._onBatchQuickMatchComplete,
    required this._onTaskStarted,
    required this._onTaskFinished,
    required this._onTaskUpdated,
    required this._onMetadataEmbedQueueUpdate,
    required this._onTrackStarted,
    required this._onTrackProgress,
    required this._onTrackFinished,
    required this._onTaskProgress,
    this._onCollectionAdded,
    this._onCollectionUpdated,
    this._onCollectionRemoved,
    this._onPlaylistAdded,
    this._onPlaylistUpdated,
    this._onPlaylistRemoved,
    this._listenForCoreEvents = true,
    this.onLog,
  }) {
    _registerCoreHandlers();
  }

  final bool _listenForCoreEvents;
  final void Function(String message, {String? level})? onLog;
  final _coreHandlers = <String, void Function(dynamic)>{};

  void _log(String message, {String? level}) {
    onLog?.call(message, level: level);
  }

  void acceptCoreEvent(String eventName, Object? payload) {
    _coreHandlers[eventName]?.call(payload);
  }

  void _registerCoreHandlers() {
    final taskHandlers = {
      'task_started': _onTaskStarted,
      'task_finished': _onTaskFinished,
      'task_updated': _onTaskUpdated,
    };
    for (final entry in taskHandlers.entries) {
      _coreHandlers[entry.key] = (dynamic payload) {
        final task = _taskFromPayload(payload, eventName: entry.key);
        if (task != null) {
          entry.value(task);
        }
      };
    }

    _coreHandlers["user_item_progress_updated"] = (dynamic payload) {
      final payloadJson = _payloadToJson(payload);
      if (payloadJson == null) {
        _log('Received malformed user_item_progress_updated payload: ${_stringifyPayload(payload)}', level: 'warning');
        return;
      }

      try {
        final event = UserItemProgressUpdatedEvent.fromJson(payloadJson);
        _onUserItemProgressUpdated(event);
        _log('Processed user_item_progress_updated event for id ${event.id}', level: 'debug');
      } catch (e, s) {
        _log('Failed to parse user_item_progress_updated payload: $e\n$s', level: 'error');
      }
    };

    _coreHandlers["item_added"] = (dynamic payload) {
      final addedItem = _libraryItemFromPayload(payload, eventName: 'item_added');
      if (addedItem == null) {
        return;
      }

      _onItemAdded(addedItem);
      _log('Processed item_added event for id ${addedItem.id}', level: 'debug');
    };

    _coreHandlers["item_updated"] = (dynamic payload) {
      final updatedItem = _libraryItemFromPayload(payload, eventName: 'item_updated');
      if (updatedItem == null) {
        return;
      }

      _onItemUpdated(updatedItem);
      _log('Processed item_updated event for id ${updatedItem.id}', level: 'debug');
    };

    _coreHandlers["item_removed"] = (dynamic payload) {
      final removedItem = _libraryItemRemovalFromPayload(payload, eventName: 'item_removed');
      if (removedItem == null) {
        return;
      }

      _onItemRemoved(itemId: removedItem.itemId, libraryId: removedItem.libraryId, item: removedItem.item);
      _log('Processed item_removed event for id ${removedItem.itemId}', level: 'debug');
    };

    _coreHandlers["items_added"] = (dynamic payload) {
      final addedItems = _libraryItemsFromPayload(payload, eventName: 'items_added');
      if (addedItems.isEmpty) {
        return;
      }

      _onItemsAdded(addedItems);
      _log('Processed items_added event for ${addedItems.length} items', level: 'debug');
    };

    _coreHandlers["items_updated"] = (dynamic payload) {
      final updatedItems = _libraryItemsFromPayload(payload, eventName: 'items_updated');
      if (updatedItems.isEmpty) {
        return;
      }

      _onItemsUpdated(updatedItems);
      _log('Processed items_updated event for ${updatedItems.length} items', level: 'debug');
    };

    _coreHandlers["collection_added"] = (dynamic payload) {
      final collection = _collectionFromPayload(payload, eventName: 'collection_added');
      if (collection != null) {
        _onCollectionAdded?.call(collection);
        _log('Processed collection_added event for id ${collection.id}', level: 'debug');
      }
    };

    _coreHandlers["collection_updated"] = (dynamic payload) {
      final collection = _collectionFromPayload(payload, eventName: 'collection_updated');
      if (collection != null) {
        _onCollectionUpdated?.call(collection);
        _log('Processed collection_updated event for id ${collection.id}', level: 'debug');
      }
    };

    _coreHandlers["collection_removed"] = (dynamic payload) {
      final collection = _collectionFromPayload(payload, eventName: 'collection_removed');
      if (collection != null) {
        _onCollectionRemoved?.call(collection);
        _log('Processed collection_removed event for id ${collection.id}', level: 'debug');
      }
    };

    _coreHandlers["playlist_added"] = (dynamic payload) {
      final playlist = _playlistFromPayload(payload, eventName: 'playlist_added');
      if (playlist != null) {
        _onPlaylistAdded?.call(playlist);
        _log('Processed playlist_added event for id ${playlist.id}', level: 'debug');
      }
    };

    _coreHandlers["playlist_updated"] = (dynamic payload) {
      final playlist = _playlistFromPayload(payload, eventName: 'playlist_updated');
      if (playlist != null) {
        _onPlaylistUpdated?.call(playlist);
        _log('Processed playlist_updated event for id ${playlist.id}', level: 'debug');
      }
    };

    _coreHandlers["playlist_removed"] = (dynamic payload) {
      final playlist = _playlistFromPayload(payload, eventName: 'playlist_removed');
      if (playlist != null) {
        _onPlaylistRemoved?.call(playlist);
        _log('Processed playlist_removed event for id ${playlist.id}', level: 'debug');
      }
    };
  }

  final UserItemProgressUpdatedHandler _onUserItemProgressUpdated;
  final ItemEventHandler _onItemAdded;
  final ItemEventHandler _onItemUpdated;
  final ItemRemovedHandler _onItemRemoved;
  final ItemsEventHandler _onItemsAdded;
  final ItemsEventHandler _onItemsUpdated;
  final BatchQuickMatchCompleteHandler _onBatchQuickMatchComplete;
  final TaskEventHandler _onTaskStarted;
  final TaskEventHandler _onTaskFinished;
  final TaskEventHandler _onTaskUpdated;
  final MetadataEmbedQueueUpdateHandler _onMetadataEmbedQueueUpdate;
  final TrackStateHandler _onTrackStarted;
  final TrackProgressHandler _onTrackProgress;
  final TrackStateHandler _onTrackFinished;
  final TaskProgressHandler _onTaskProgress;
  final CollectionEventHandler? _onCollectionAdded;
  final CollectionEventHandler? _onCollectionUpdated;
  final CollectionEventHandler? _onCollectionRemoved;
  final PlaylistEventHandler? _onPlaylistAdded;
  final PlaylistEventHandler? _onPlaylistUpdated;
  final PlaylistEventHandler? _onPlaylistRemoved;
  final Map<String, ServerLogHandler> _serverLogHandlers = <String, ServerLogHandler>{};

  int _nextServerLogHandlerId = 0;
  int _serverLogListenerLevel = 2;

  io.Socket? _socket;
  String? _serverUrl;
  String? _apiToken;
  String? _headersSignature;

  bool get isConnected => _socket?.connected ?? false;

  String addServerLogListener(ServerLogHandler handler) {
    final listenerId = 'log_listener_${_nextServerLogHandlerId++}';
    _serverLogHandlers[listenerId] = handler;
    _applyServerLogListenerState();
    return listenerId;
  }

  void removeServerLogListener(String listenerId) {
    _serverLogHandlers.remove(listenerId);
    _applyServerLogListenerState();
  }

  void setServerLogListenerLevel(int level) {
    _serverLogListenerLevel = level;
    _applyServerLogListenerState();
  }

  void connect({required String serverUrl, required String apiToken, Map<String, String>? headers}) {
    final normalizedServerUrl = _normalizeServerUrl(serverUrl);
    final normalizedHeaders = buildAuthHeaders(customHeaders: headers);
    final nextHeadersSignature = _headersSignatureFor(normalizedHeaders);
    _apiToken = apiToken;

    final shouldRecreateSocket =
        _socket == null || _serverUrl != normalizedServerUrl || _headersSignature != nextHeadersSignature;
    if (shouldRecreateSocket) {
      _disposeSocket();
      _serverUrl = normalizedServerUrl;
      _headersSignature = nextHeadersSignature;

      final options = io.OptionBuilder()
          .setTransports(["websocket"])
          .disableAutoConnect()
          .disableReconnection()
          .enableForceNew();
      if (normalizedHeaders.isNotEmpty) {
        options.setExtraHeaders(normalizedHeaders);
      }

      _socket = io.io(normalizedServerUrl, options.build());
      _registerSocketListeners(_socket!);
    }

    final socket = _socket;
    if (socket == null) {
      return;
    }

    if (socket.connected) {
      _authenticateSocket();
      return;
    }

    socket.connect();
  }

  void disconnect() {
    _apiToken = null;
    _disposeSocket();
    _serverUrl = null;
    _headersSignature = null;
  }

  void dispose() {
    _apiToken = null;
    _disposeSocket();
    _serverUrl = null;
    _headersSignature = null;
  }

  void _registerSocketListeners(io.Socket socket) {
    socket.on("connect", (_) {
      _log('Socket connected with id ${socket.id}', level: 'debug');
      _authenticateSocket();
    });

    socket.on("disconnect", (dynamic reason) {
      final message = reason == null ? 'Socket disconnected' : 'Socket disconnected: $reason';
      _log(message, level: 'debug');
    });

    socket.on("connect_error", (dynamic error) {
      _log('Socket connection error: $error', level: 'warning');
    });

    socket.on("init", (dynamic payload) {
      _log('Socket authenticated successfully', level: 'debug');
      _applyServerLogListenerState();
    });

    socket.on("invalid_token", (dynamic payload) {
      _log('Socket auth failed (invalid token): ${_stringifyPayload(payload)}', level: 'warning');
    });

    if (_listenForCoreEvents) {
      for (final entry in _coreHandlers.entries) {
        socket.on(entry.key, entry.value);
      }
    }

    socket.on("batch_quickmatch_complete", (dynamic payload) {
      final payloadJson = _payloadToJson(payload);
      if (payloadJson == null) {
        _log('Received malformed batch_quickmatch_complete payload: ${_stringifyPayload(payload)}', level: 'warning');
        return;
      }

      try {
        final success = jsonBoolRequiredFromDynamic(payloadJson['success']);
        final updates = jsonIntRequiredFromDynamic(payloadJson['updates']);
        final unmatched = jsonIntRequiredFromDynamic(payloadJson['unmatched']);
        _onBatchQuickMatchComplete(success: success, updates: updates, unmatched: unmatched);
        _log(
          'Processed batch_quickmatch_complete event (success=$success, updates=$updates, unmatched=$unmatched)',
          level: 'debug',
        );
      } catch (e, s) {
        _log('Failed to parse batch_quickmatch_complete payload: $e\n$s', level: 'error');
      }
    });

    socket.on("metadata_embed_queue_update", (dynamic payload) {
      final payloadJson = _payloadToJson(payload);
      if (payloadJson == null) {
        _log('Received malformed metadata_embed_queue_update payload: ${_stringifyPayload(payload)}', level: 'warning');
        return;
      }

      final libraryItemId = jsonStringFromDynamic(payloadJson['libraryItemId']);
      if (libraryItemId == null || libraryItemId.isEmpty) {
        _log(
          'metadata_embed_queue_update payload missing libraryItemId: ${_stringifyPayload(payload)}',
          level: 'warning',
        );
        return;
      }

      final queued = jsonBoolRequiredFromDynamic(payloadJson['queued']);
      _onMetadataEmbedQueueUpdate(libraryItemId: libraryItemId, queued: queued);
    });

    socket.on("track_started", (dynamic payload) {
      final payloadJson = _payloadToJson(payload);
      if (payloadJson == null) {
        return;
      }

      final libraryItemId = jsonStringFromDynamic(payloadJson['libraryItemId']);
      final ino = jsonStringFromDynamic(payloadJson['ino']);
      if (libraryItemId == null || libraryItemId.isEmpty || ino == null || ino.isEmpty) {
        return;
      }

      _onTrackStarted(libraryItemId: libraryItemId, ino: ino);
    });

    socket.on("track_progress", (dynamic payload) {
      final payloadJson = _payloadToJson(payload);
      if (payloadJson == null) {
        return;
      }

      final libraryItemId = jsonStringFromDynamic(payloadJson['libraryItemId']);
      final ino = jsonStringFromDynamic(payloadJson['ino']);
      final progress = jsonDoubleRequiredFromDynamic(payloadJson['progress']);

      if (libraryItemId == null || libraryItemId.isEmpty || ino == null || ino.isEmpty) {
        return;
      }

      _onTrackProgress(libraryItemId: libraryItemId, ino: ino, progress: progress);
    });

    socket.on("track_finished", (dynamic payload) {
      final payloadJson = _payloadToJson(payload);
      if (payloadJson == null) {
        return;
      }

      final libraryItemId = jsonStringFromDynamic(payloadJson['libraryItemId']);
      final ino = jsonStringFromDynamic(payloadJson['ino']);
      if (libraryItemId == null || libraryItemId.isEmpty || ino == null || ino.isEmpty) {
        return;
      }

      _onTrackFinished(libraryItemId: libraryItemId, ino: ino);
    });

    socket.on("task_progress", (dynamic payload) {
      final payloadJson = _payloadToJson(payload);
      if (payloadJson == null) {
        return;
      }

      final libraryItemId = jsonStringFromDynamic(payloadJson['libraryItemId']);
      if (libraryItemId == null || libraryItemId.isEmpty) {
        return;
      }

      final progress = jsonDoubleRequiredFromDynamic(payloadJson['progress']);
      _onTaskProgress(libraryItemId: libraryItemId, progress: progress);
    });

    socket.on("log", (dynamic payload) {
      final payloadJson = _payloadToJson(payload);
      if (payloadJson == null) {
        _log('Received malformed log payload: ${_stringifyPayload(payload)}', level: 'warning');
        return;
      }

      final handlers = _serverLogHandlers.values.toList(growable: false);
      for (final handler in handlers) {
        try {
          handler(payloadJson);
        } catch (e, s) {
          _log('Server log handler failed: $e\n$s', level: 'warning');
        }
      }
    });
  }

  void _authenticateSocket() {
    final socket = _socket;
    final apiToken = _apiToken;
    if (socket == null || apiToken == null || apiToken.isEmpty) {
      return;
    }

    socket.emit("auth", apiToken);
  }

  Map<String, dynamic>? _payloadToJson(dynamic payload) {
    if (payload is Map<String, dynamic>) {
      return payload;
    }

    if (payload is Map) {
      return payload.map((key, value) => MapEntry(key.toString(), value));
    }

    if (payload is List && payload.isNotEmpty) {
      return _payloadToJson(payload.first);
    }

    return null;
  }

  List<Map<String, dynamic>> _payloadToJsonList(dynamic payload) {
    if (payload is List) {
      final entries = <Map<String, dynamic>>[];
      for (final entry in payload) {
        final parsedEntry = _payloadToJson(entry);
        if (parsedEntry != null) {
          entries.add(parsedEntry);
        }
      }
      return entries;
    }

    final singleEntry = _payloadToJson(payload);
    if (singleEntry != null) {
      return <Map<String, dynamic>>[singleEntry];
    }

    return const <Map<String, dynamic>>[];
  }

  LibraryItem? _libraryItemFromPayload(dynamic payload, {required String eventName}) {
    final payloadJson = _payloadToJson(payload);
    if (payloadJson == null) {
      _log('Received malformed $eventName payload: ${_stringifyPayload(payload)}', level: 'warning');
      return null;
    }

    try {
      return LibraryItem.fromJson(payloadJson);
    } catch (e, s) {
      _log('Failed to parse $eventName payload: $e\n$s', level: 'error');
      return null;
    }
  }

  List<LibraryItem> _libraryItemsFromPayload(dynamic payload, {required String eventName}) {
    final payloadJsonList = _payloadToJsonList(payload);
    if (payloadJsonList.isEmpty) {
      _log('Received malformed $eventName payload: ${_stringifyPayload(payload)}', level: 'warning');
      return const <LibraryItem>[];
    }

    final items = <LibraryItem>[];
    for (final itemJson in payloadJsonList) {
      try {
        items.add(LibraryItem.fromJson(itemJson));
      } catch (e, s) {
        _log('Failed to parse $eventName entry payload: $e\n$s', level: 'error');
      }
    }

    if (items.isEmpty) {
      _log('$eventName payload did not contain parsable items: ${_stringifyPayload(payload)}', level: 'warning');
    }

    return items;
  }

  LibraryItemRemovalEvent? _libraryItemRemovalFromPayload(dynamic payload, {required String eventName}) {
    final payloadJson = _payloadToJson(payload);
    if (payloadJson == null) {
      _log('Received malformed $eventName payload: ${_stringifyPayload(payload)}', level: 'warning');
      return null;
    }

    final nestedLibraryItemJson = _payloadToJson(payloadJson['libraryItem']);
    final itemId =
        jsonStringFromDynamic(payloadJson['id']) ??
        jsonStringFromDynamic(payloadJson['libraryItemId']) ??
        jsonStringFromDynamic(nestedLibraryItemJson?['id']);

    if (itemId == null || itemId.isEmpty) {
      _log('$eventName payload missing item id: ${_stringifyPayload(payload)}', level: 'warning');
      return null;
    }

    final libraryId =
        jsonStringFromDynamic(payloadJson['libraryId']) ?? jsonStringFromDynamic(nestedLibraryItemJson?['libraryId']);

    LibraryItem? item;
    try {
      item = LibraryItem.fromJson(payloadJson);
    } catch (_) {
      if (nestedLibraryItemJson != null) {
        try {
          item = LibraryItem.fromJson(nestedLibraryItemJson);
        } catch (_) {}
      }
    }

    return LibraryItemRemovalEvent(itemId: itemId, libraryId: libraryId ?? item?.libraryId, item: item);
  }

  AbsTask? _taskFromPayload(dynamic payload, {required String eventName}) {
    final payloadJson = _payloadToJson(payload);
    if (payloadJson == null) {
      _log('Received malformed $eventName payload: ${_stringifyPayload(payload)}', level: 'warning');
      return null;
    }

    try {
      return AbsTask.fromJson(payloadJson);
    } catch (e, s) {
      _log('Failed to parse $eventName payload: $e\n$s', level: 'error');
      return null;
    }
  }

  Collection? _collectionFromPayload(dynamic payload, {required String eventName}) {
    final payloadJson = _payloadToJson(payload);
    if (payloadJson == null) {
      _log('Received malformed $eventName payload: ${_stringifyPayload(payload)}', level: 'warning');
      return null;
    }

    try {
      return Collection.fromJson(payloadJson);
    } catch (e, s) {
      _log('Failed to parse $eventName payload: $e\n$s', level: 'error');
      return null;
    }
  }

  Playlist? _playlistFromPayload(dynamic payload, {required String eventName}) {
    final payloadJson = _payloadToJson(payload);
    if (payloadJson == null) {
      _log('Received malformed $eventName payload: ${_stringifyPayload(payload)}', level: 'warning');
      return null;
    }

    try {
      return Playlist.fromJson(payloadJson);
    } catch (e, s) {
      _log('Failed to parse $eventName payload: $e\n$s', level: 'error');
      return null;
    }
  }

  String _normalizeServerUrl(String serverUrl) {
    if (serverUrl.endsWith('/')) {
      return serverUrl.substring(0, serverUrl.length - 1);
    }
    return serverUrl;
  }

  String _headersSignatureFor(Map<String, String> headers) {
    if (headers.isEmpty) {
      return '';
    }

    final keys = headers.keys.toList()..sort();
    final serialized = keys.map((key) => '$key=${headers[key]}').join('&');
    return serialized;
  }

  String _stringifyPayload(dynamic payload) {
    try {
      return payload.toString();
    } catch (_) {
      return '<unprintable>';
    }
  }

  void _applyServerLogListenerState() {
    final socket = _socket;
    if (socket == null || !socket.connected) {
      return;
    }

    if (_serverLogHandlers.isEmpty) {
      socket.emit('remove_log_listener');
      return;
    }

    socket.emit('set_log_listener', _serverLogListenerLevel);
  }

  void _disposeSocket() {
    final socket = _socket;
    if (socket == null) {
      return;
    }

    socket.dispose();
    socket.disconnect();
    _socket = null;
  }
}
