class AbsCatalogCache<K, V> {
  AbsCatalogCache({this.capacity = 256, this.lifetime = const Duration(minutes: 5)});

  final int capacity;
  final Duration lifetime;
  final _entries = <K, ({DateTime expires, V value})>{};
  final _requests = <K, Future<V>>{};

  void put(K key, V value) {
    _entries.remove(key);
    _entries[key] = (expires: DateTime.now().add(lifetime), value: value);
    if (_entries.length > capacity) {
      _entries.remove(_entries.keys.first);
    }
  }

  Future<V> load(K key, Future<V> Function() fetch, {required bool forceRefresh}) async {
    final entry = _entries[key];
    if (!forceRefresh && entry != null && entry.expires.isAfter(DateTime.now())) {
      return entry.value;
    }

    final current = _requests[key];
    if (current != null) {
      return current;
    }

    final request = Future<V>.sync(fetch);
    _requests[key] = request;
    try {
      final value = await request;
      if (identical(_requests[key], request)) {
        put(key, value);
      }
      return value;
    } finally {
      if (identical(_requests[key], request)) {
        _requests.remove(key);
      }
    }
  }

  void invalidate(K key) {
    _entries.remove(key);
    _requests.remove(key);
  }

  void clear() {
    _entries.clear();
    _requests.clear();
  }
}
