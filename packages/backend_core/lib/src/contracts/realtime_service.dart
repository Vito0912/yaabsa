import 'package:backend_core/src/models/realtime_event.dart';

enum RealtimeConnectionStatus { disconnected, connecting, connected, reconnecting, authFailed }

abstract interface class BackendRealtimeService {
  Stream<BackendRealtimeEvent> get events;

  Stream<RealtimeConnectionStatus> get statusStream;

  RealtimeConnectionStatus get status;

  Stream<bool> get connectionState;

  bool get isConnected;

  Future<void> connect();

  Future<void> disconnect();

  void updateAuthToken(String? nextToken);

  void updateBaseUrl(String nextBaseUrl);

  Future<void> dispose();
}

abstract interface class BackendRealtimeLogSubscription {
  Future<void> setLogLevel(int? level);
}
