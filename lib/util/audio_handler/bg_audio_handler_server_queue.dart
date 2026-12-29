part of 'bg_audio_handler.dart';

const _serverQueueChangesKey = 'serverQueueChanges';

class _ServerQueueChange {
  const _ServerQueueChange({required this.removed, required this.added, required this.order});

  factory _ServerQueueChange.between(List<String> before, List<String> after) {
    final beforeIds = before.toSet();
    final afterIds = after.toSet();
    final removed = before.where((id) => !afterIds.contains(id)).toList();
    final added = after.where((id) => !beforeIds.contains(id)).toList();
    final retained = before.where(afterIds.contains).toList();
    final order = listEquals([...retained, ...added], after) ? const <String>[] : after;
    return _ServerQueueChange(removed: removed, added: added, order: order);
  }

  factory _ServerQueueChange.fromJson(Map<String, dynamic> json) {
    return _ServerQueueChange(
      removed: List<String>.from(json['removed'] as List),
      added: List<String>.from(json['added'] as List),
      order: List<String>.from(json['order'] as List),
    );
  }

  final List<String> removed;
  final List<String> added;
  final List<String> order;

  void applyTo(List<String> items) {
    items.removeWhere(removed.toSet().contains);
    final present = items.toSet();
    items.addAll(added.where(present.add));

    if (order.isEmpty) {
      return;
    }

    final reordered = order.where(present.contains).iterator;
    final orderedIds = order.toSet();
    for (var index = 0; index < items.length; index++) {
      if (orderedIds.contains(items[index]) && reordered.moveNext()) {
        items[index] = reordered.current;
      }
    }
  }

  Map<String, dynamic> toJson() => {'removed': removed, 'added': added, 'order': order};
}

extension _BGAudioHandlerServerQueue on BGAudioHandler {
  BackendPlayQueueService? get _serverQueueService {
    final account = _ref.read(activeAccountProvider).value;
    if (_queueOwnerId == null || _queueOwnerId != _observedActiveUserId || account?.localAccountId != _queueOwnerId) {
      return null;
    }

    final backend = _ref.read(activeBackendProvider);
    if (backend == null || !backend.capabilities.playback.supportsServerPlayQueue) {
      return null;
    }

    return backend.playQueue;
  }

  bool get _hasServerQueue {
    if (_queueOwnerId == null || _queueOwnerId != _observedActiveUserId) {
      return false;
    }

    final account = _ref.read(activeAccountProvider).value;
    if (account == null) {
      return _serverQueueChanges != null;
    }
    if (account.localAccountId != _queueOwnerId) {
      return false;
    }

    final backend = _ref.read(activeBackendProvider);
    if (backend != null) {
      return backend.capabilities.playback.supportsServerPlayQueue && backend.playQueue != null;
    }

    final descriptor = _ref.read(backendRegistryProvider).descriptorFor(account.backendType);
    final capabilities = account.capabilitiesSnapshot ?? descriptor?.defaultCapabilities;
    return capabilities?.playback.supportsServerPlayQueue ?? (_serverQueueChanges != null);
  }

  bool _isServerQueueEntry(PlayerQueueEntry entry) => !entry.autoQueued && entry.item.episodeId == null;

  List<String> _serverQueueItemIds() {
    return queueList.where(_isServerQueueEntry).map((entry) => entry.item.itemId).toList();
  }

  void _initializeServerQueueChanges(List<String> localIds) {
    _serverQueueChanges ??= [if (localIds.isNotEmpty) _ServerQueueChange.between(const [], localIds)];
  }

  void _recordServerQueueChange(List<String> before) {
    if (_skipQueueIntentPersistence || _queueOwnerId != _observedActiveUserId || !_hasServerQueue) {
      return;
    }

    final after = _serverQueueItemIds();
    if (listEquals(before, after)) {
      return;
    }

    _initializeServerQueueChanges(before);
    _serverQueueChanges!.add(_ServerQueueChange.between(before, after));
    _scheduleServerQueueSync(delay: const Duration(milliseconds: 250));
  }

  void _completeDirectQueuePlayback(PlayerQueueEntry entry) {
    if (_directQueuePlaybackEntryId != entry.id) {
      return;
    }

    _directQueuePlaybackEntryId = null;
    final queuedEntry = queueList.where((queued) => queued.item == entry.item && !queued.autoQueued).firstOrNull;
    if (queuedEntry != null) {
      removeQueueEntry(queuedEntry.id);
    }
  }

  void _scheduleServerQueueSync({Duration delay = Duration.zero}) {
    if (_isDisposing || _serverQueueService == null || !_ref.read(serverReachabilityProvider)) {
      return;
    }

    _serverQueueSyncTimer?.cancel();
    _serverQueueSyncTimer = Timer(delay, () {
      unawaited(_syncServerQueue());
    });
  }

  Future<void> _syncServerQueue() async {
    final service = _serverQueueService;
    if (_isDisposing || service == null || _serverQueueSyncRunning || !_ref.read(serverReachabilityProvider)) {
      return;
    }

    if (_queueTransitionLoading || _forceQueueSwitchOnNextPlay) {
      _scheduleServerQueueSync(delay: const Duration(seconds: 1));
      return;
    }

    final userId = _queueOwnerId;
    _serverQueueSyncRunning = true;
    var nextDelay = const Duration(seconds: 30);

    try {
      final needsInitialSync = _serverQueueChanges == null;
      _initializeServerQueueChanges(_serverQueueItemIds());
      final changes = _serverQueueChanges!;
      if (changes.isNotEmpty) {
        await _persistQueueIntent();
        if (!_isCurrentServerQueueSync(userId, service)) {
          return;
        }
      }

      final remoteEntries = await service.getQueue();
      if (!_isCurrentServerQueueSync(userId, service)) {
        return;
      }

      if (_queueTransitionLoading || _forceQueueSwitchOnNextPlay) {
        nextDelay = const Duration(seconds: 1);
        return;
      }

      final sortedRemoteEntries = _sortServerQueueEntries(remoteEntries);
      final remoteIds = sortedRemoteEntries.map((entry) => entry.itemId).toSet().toList();
      final updatedIds = List<String>.of(remoteIds);
      final pendingCount = changes.length;
      for (final change in changes) {
        change.applyTo(updatedIds);
      }

      var updatedEntries = sortedRemoteEntries;
      if (!listEquals(remoteIds, updatedIds)) {
        final response = await service.replaceQueue(updatedIds);
        if (!_isCurrentServerQueueSync(userId, service)) {
          return;
        }

        updatedEntries = _sortServerQueueEntries(response);
      }

      changes.removeRange(0, pendingCount);
      var queueChanged = false;
      if (changes.isEmpty && !_queueTransitionLoading && !_forceQueueSwitchOnNextPlay) {
        queueChanged = _applyServerQueue(updatedEntries);
      } else {
        nextDelay = const Duration(seconds: 1);
      }

      if (needsInitialSync || pendingCount > 0 || queueChanged) {
        _persistQueueIntentSoon();
      }
    } catch (error, stack) {
      logger('Failed to sync playback queue: $error\n$stack', tag: 'AudioHandler', level: InfoLevel.warning);
    } finally {
      _serverQueueSyncRunning = false;
      if (!_isCurrentServerQueueSync(userId, service)) {
        nextDelay = Duration.zero;
      }
      _scheduleServerQueueSync(delay: nextDelay);
    }
  }

  bool _isCurrentServerQueueSync(String? userId, BackendPlayQueueService service) {
    return !_isDisposing && _queueOwnerId == userId && identical(_serverQueueService, service);
  }

  List<PlayQueueEntry> _sortServerQueueEntries(List<PlayQueueEntry> entries) {
    return List<PlayQueueEntry>.of(entries)..sort((left, right) => left.position.compareTo(right.position));
  }

  bool _applyServerQueue(List<PlayQueueEntry> entries) {
    final existingEntries = <String, PlayerQueueEntry>{
      for (final entry in queueList)
        if (_isServerQueueEntry(entry)) entry.item.itemId: entry,
    };
    final seen = <String>{};
    final incoming = <PlayerQueueEntry>[];
    for (final entry in entries) {
      if (!seen.add(entry.itemId)) {
        continue;
      }

      final existing = existingEntries[entry.itemId];
      final item = entry.item;
      if (existing != null && (item == null || existing.displayInfo.title == item.title)) {
        incoming.add(existing);
        continue;
      }

      incoming.add(
        PlayerQueueEntry(
          id: existing?.id ?? 'q_${_queueEntryCounter++}',
          item: QueueItem(itemId: entry.itemId),
          displayInfo: QueueDisplayInfo(title: item?.title, subtitle: item?.subtitle, author: item?.creatorDisplay),
        ),
      );
    }

    final nextQueue = <PlayerQueueEntry>[];
    final incomingIterator = incoming.iterator;
    for (final entry in queueList) {
      if (_isServerQueueEntry(entry)) {
        if (incomingIterator.moveNext()) {
          nextQueue.add(incomingIterator.current);
        }
      } else if (entry.item.episodeId != null || !seen.contains(entry.item.itemId)) {
        nextQueue.add(entry);
      }
    }

    final firstGenerated = nextQueue.indexWhere((entry) => entry.autoQueued);
    final remaining = <PlayerQueueEntry>[];
    while (incomingIterator.moveNext()) {
      remaining.add(incomingIterator.current);
    }
    final lastServerEntry = nextQueue.lastIndexWhere(_isServerQueueEntry);
    var insertionIndex = firstGenerated < 0 ? nextQueue.length : firstGenerated;
    if (lastServerEntry >= 0) {
      insertionIndex = lastServerEntry + 1;
    }
    nextQueue.insertAll(insertionIndex, remaining);

    if (listEquals(queueList, nextQueue)) {
      return false;
    }

    queueList = nextQueue;
    if (_originalQueueList.isNotEmpty) {
      _originalQueueList = List<PlayerQueueEntry>.of(nextQueue);
    }

    if (incoming.isNotEmpty) {
      _manualQueueSessionPending = true;
    } else {
      _clearManualQueueSessionPendingIfNeeded();
    }
    _emitQueueState();
    return true;
  }
}
