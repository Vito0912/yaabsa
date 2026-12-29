import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:uuid/uuid.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/player_utils.dart';

const String _listeningOutboxSettingKey = 'listening_sync_outbox';
const int _maxBatchSize = 500;

class ListeningSyncOutbox {
  ListeningSyncOutbox(this._db);

  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  Future<List<ListeningSyncEvent>> _loadEvents(String userId) async {
    final raw = (await _db.getUserSetting(userId, _listeningOutboxSettingKey))?.value;
    if (raw == null || raw.trim().isEmpty) {
      return const <ListeningSyncEvent>[];
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        return const <ListeningSyncEvent>[];
      }

      final events = <ListeningSyncEvent>[];
      for (final entry in decoded) {
        if (entry is Map) {
          events.add(ListeningSyncEvent.fromJson(Map<String, dynamic>.from(entry)));
        }
      }
      return events;
    } catch (error) {
      logger('Failed to decode listening sync outbox: $error', tag: 'ListeningSyncOutbox', level: InfoLevel.warning);
      return const <ListeningSyncEvent>[];
    }
  }

  Future<void> _saveEvents(String userId, List<ListeningSyncEvent> events) async {
    final serialized = events.map((event) => event.toJson()).toList(growable: false);
    final encoded = jsonEncode(serialized);
    await _db.setUserSetting(userId, _listeningOutboxSettingKey, encoded);
  }

  Future<void> enqueueListenEvent({
    required String userId,
    required String itemId,
    required double fromPositionSeconds,
    required double toPositionSeconds,
    required double durationSeconds,
    required DateTime startedAt,
    required DateTime endedAt,
    double? playbackSpeed,
    String startReason = 'resume',
  }) async {
    if (itemId.trim().isEmpty) {
      return;
    }

    final safeEnd = endedAt.isBefore(startedAt) ? startedAt : endedAt;
    final event = ListeningSyncEvent(
      id: _uuid.v4(),
      kind: 'listen',
      itemId: itemId,
      fromPositionSeconds: fromPositionSeconds < 0 ? 0 : fromPositionSeconds,
      toPositionSeconds: toPositionSeconds < 0 ? 0 : toPositionSeconds,
      durationSeconds: durationSeconds > 0 ? durationSeconds : null,
      playbackSpeed: playbackSpeed,
      startedAtIso: startedAt.toUtc().toIso8601String(),
      endedAtIso: safeEnd.toUtc().toIso8601String(),
      startReason: startReason,
    );

    await _db.transaction(() async {
      final existing = await _loadEvents(userId);
      await _saveEvents(userId, [...existing, event]);
    });
  }

  Future<bool> flush({required String userId, required BackendListeningSyncService listeningSync}) async {
    try {
      final pending = await _loadEvents(userId);
      if (pending.isEmpty) {
        return true;
      }

      final deviceInfo = await PlayerUtils.getDeviceInfo();
      final rawDeviceId = deviceInfo.deviceId?.trim();
      final deviceId = (rawDeviceId != null && rawDeviceId.isNotEmpty) ? rawDeviceId : 'yaabsa';
      final acknowledgedIds = <String>{};
      for (var start = 0; start < pending.length; start += _maxBatchSize) {
        final batch = pending.skip(start).take(_maxBatchSize).toList(growable: false);
        final response = await listeningSync.syncEvents(deviceId: deviceId, events: batch);
        final sentIds = batch.map((event) => event.id).toSet();
        final accepted = {
          for (final result in response.results)
            if (result.acknowledged && sentIds.contains(result.id)) result.id,
        };
        if (accepted.isEmpty) {
          continue;
        }

        await _db.transaction(() async {
          final current = await _loadEvents(userId);
          final remaining = current.where((event) => !accepted.contains(event.id)).toList(growable: false);
          await _saveEvents(userId, remaining);
        });
        acknowledgedIds.addAll(accepted);
      }
      return pending.every((event) => acknowledgedIds.contains(event.id));
    } catch (error) {
      logger('Failed to flush listening sync outbox: $error', tag: 'ListeningSyncOutbox', level: InfoLevel.warning);
      return false;
    }
  }
}
