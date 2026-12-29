import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class ServerReachabilityNotifier extends Notifier<bool> {
  late StreamController<void> _connectionFailures;
  int _responseRevision = 0;

  @override
  bool build() {
    final connectionFailures = StreamController<void>.broadcast();
    _connectionFailures = connectionFailures;
    ref.onDispose(connectionFailures.close);
    return true;
  }

  Stream<void> get connectionFailures => _connectionFailures.stream;
  int get responseRevision => _responseRevision;

  void reportConnectionFailure() {
    if (state) {
      _connectionFailures.add(null);
    }
  }

  void reportSuccessfulResponse() {
    _responseRevision++;
    if (!state) {
      setReachable();
    }
  }

  void setReachable() {
    state = true;
  }

  void setUnreachable() {
    state = false;
  }
}

final serverReachabilityProvider = NotifierProvider<ServerReachabilityNotifier, bool>(ServerReachabilityNotifier.new);
