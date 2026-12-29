import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

@immutable
class SseMessage {
  const SseMessage({this.event, this.id, required this.data});

  final String? event;
  final String? id;
  final String data;
}

class SseClient {
  SseClient({
    required this._dio,
    required this._path,
    this._headersProvider,
    this.heartbeatTimeout = const Duration(seconds: 35),
    this.maxBackoff = const Duration(seconds: 30),
  });

  final Dio _dio;
  final String _path;
  final Map<String, String> Function()? _headersProvider;
  final Duration heartbeatTimeout;
  final Duration maxBackoff;

  final StreamController<SseMessage> _messagesController = StreamController<SseMessage>.broadcast();
  final StreamController<RealtimeConnectionStatus> _statusController =
      StreamController<RealtimeConnectionStatus>.broadcast();
  final math.Random _random = math.Random();

  RealtimeConnectionStatus _status = RealtimeConnectionStatus.disconnected;
  CancelToken? _cancelToken;
  Timer? _reconnectTimer;
  Timer? _heartbeatTimer;
  String? _lastEventId;
  int _reconnectAttempt = 0;
  bool _manuallyClosed = false;
  bool _disposed = false;

  Stream<SseMessage> get messages => _messagesController.stream;

  Stream<RealtimeConnectionStatus> get statusStream => _statusController.stream;

  RealtimeConnectionStatus get status => _status;

  bool get isConnected => _status == RealtimeConnectionStatus.connected;

  Future<void> connect() async {
    if (_disposed) {
      return;
    }

    _manuallyClosed = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;

    if (_cancelToken != null && !_cancelToken!.isCancelled) {
      return;
    }

    await _openStream();
  }

  Future<void> disconnect() async {
    _manuallyClosed = true;
    _reconnectAttempt = 0;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
    _cancelToken?.cancel('disconnected');
    _cancelToken = null;
    _setStatus(RealtimeConnectionStatus.disconnected);
  }

  Future<void> dispose() async {
    _disposed = true;
    await disconnect();
    await _messagesController.close();
    await _statusController.close();
  }

  Future<void> _openStream() async {
    if (_disposed || _manuallyClosed) {
      return;
    }

    final isRetry = _reconnectAttempt > 0;
    _setStatus(isRetry ? RealtimeConnectionStatus.reconnecting : RealtimeConnectionStatus.connecting);

    final cancelToken = CancelToken();
    _cancelToken = cancelToken;

    final headers = <String, String>{
      'Accept': 'text/event-stream',
      'Cache-Control': 'no-cache',
      if (_lastEventId != null && _lastEventId!.isNotEmpty) 'Last-Event-ID': _lastEventId!,
      ...?_headersProvider?.call(),
    };

    try {
      final response = await _dio.get<ResponseBody>(
        _path,
        options: Options(responseType: ResponseType.stream, headers: headers, receiveTimeout: Duration.zero),
        cancelToken: cancelToken,
      );

      if (!identical(_cancelToken, cancelToken)) {
        return;
      }
      final body = response.data;
      if (body == null) {
        throw const BackendNetworkException('SSE response body was empty');
      }

      _reconnectAttempt = 0;
      _setStatus(RealtimeConnectionStatus.connected);
      _resetHeartbeatTimer();

      final lineBuffer = StringBuffer();
      String? currentEvent;
      String? currentId;
      final dataLines = <String>[];

      void dispatchEvent() {
        if (dataLines.isEmpty) {
          currentEvent = null;
          return;
        }

        final message = SseMessage(event: currentEvent, id: currentId, data: dataLines.join('\n'));
        if (currentId != null && currentId!.isNotEmpty) {
          _lastEventId = currentId;
        }

        currentEvent = null;
        dataLines.clear();
        if (!_messagesController.isClosed) {
          _messagesController.add(message);
        }
      }

      void processLine(String line) {
        if (line.isEmpty) {
          dispatchEvent();
          return;
        }

        if (line.startsWith(':')) {
          return;
        }

        final colonIndex = line.indexOf(':');
        final String field;
        final String value;
        if (colonIndex == -1) {
          field = line;
          value = '';
        } else {
          field = line.substring(0, colonIndex);
          final rawValue = line.substring(colonIndex + 1);
          value = rawValue.startsWith(' ') ? rawValue.substring(1) : rawValue;
        }

        switch (field) {
          case 'event':
            currentEvent = value;
          case 'data':
            dataLines.add(value);
          case 'id':
            if (!value.contains('\u0000')) {
              currentId = value;
            }
          default:
            break;
        }
      }

      await for (final chunk in body.stream.cast<List<int>>().transform(utf8.decoder)) {
        if (_disposed || _manuallyClosed || cancelToken.isCancelled) {
          break;
        }

        _resetHeartbeatTimer();
        lineBuffer.write(chunk);
        final buffered = lineBuffer.toString();
        var start = 0;

        for (var i = 0; i < buffered.length; i++) {
          final code = buffered.codeUnitAt(i);
          if (code == 10 || code == 13) {
            processLine(buffered.substring(start, i));
            if (code == 13 && i + 1 < buffered.length && buffered.codeUnitAt(i + 1) == 10) {
              i++;
            }
            start = i + 1;
          }
        }

        lineBuffer
          ..clear()
          ..write(buffered.substring(start));
      }

      if (!identical(_cancelToken, cancelToken)) {
        return;
      }
      _heartbeatTimer?.cancel();
      _heartbeatTimer = null;

      _cancelToken = null;
      if (!_disposed && !_manuallyClosed && !cancelToken.isCancelled) {
        _scheduleReconnect();
      }
    } on DioException catch (error) {
      if (!identical(_cancelToken, cancelToken)) {
        return;
      }
      _heartbeatTimer?.cancel();
      _heartbeatTimer = null;
      _cancelToken = null;

      if (_disposed || _manuallyClosed || CancelToken.isCancel(error)) {
        return;
      }

      final statusCode = error.response?.statusCode;
      if (statusCode == 401 || statusCode == 403) {
        _setStatus(RealtimeConnectionStatus.authFailed);
        return;
      }

      _scheduleReconnect();
    } catch (_) {
      if (!identical(_cancelToken, cancelToken)) {
        return;
      }
      _heartbeatTimer?.cancel();
      _heartbeatTimer = null;
      _cancelToken = null;

      if (!_disposed && !_manuallyClosed) {
        _scheduleReconnect();
      }
    }
  }

  void _resetHeartbeatTimer() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer(heartbeatTimeout, () {
      if (_disposed || _manuallyClosed) {
        return;
      }

      _cancelToken?.cancel('heartbeat timeout');
      _cancelToken = null;
      _scheduleReconnect();
    });
  }

  void _scheduleReconnect() {
    if (_disposed || _manuallyClosed || _reconnectTimer != null) {
      return;
    }

    final exponentialSeconds = math.min(maxBackoff.inSeconds, 1 << math.min(_reconnectAttempt, 5));
    final jitterMs = _random.nextInt(500);
    _reconnectAttempt++;

    _setStatus(RealtimeConnectionStatus.reconnecting);
    _reconnectTimer = Timer(Duration(seconds: exponentialSeconds, milliseconds: jitterMs), () {
      _reconnectTimer = null;
      unawaited(_openStream());
    });
  }

  void _setStatus(RealtimeConnectionStatus nextStatus) {
    if (_status == nextStatus) {
      return;
    }

    _status = nextStatus;
    if (!_statusController.isClosed) {
      _statusController.add(nextStatus);
    }
  }
}
