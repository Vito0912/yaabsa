import 'package:backend_abs/api/library_items/device_info.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:backend_core/backend_core.dart' show ListeningSessionRecord;
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/screens/main/stats/stats_formatters.dart';
import 'package:yaabsa/util/l10n.dart';

PlaybackSession playbackSessionFromRecord(ListeningSessionRecord record, {required String userId}) {
  final deviceName = record.deviceName?.trim();
  return PlaybackSession(
    id: record.id,
    userId: userId,
    libraryItemId: record.itemId,
    episodeId: record.episodeId,
    displayTitle: record.title.isNotEmpty ? record.title : null,
    displayAuthor: record.author,
    duration: record.durationSeconds > 0 ? record.durationSeconds : null,
    timeListening: record.timeListeningSeconds,
    startTime: record.startPositionSeconds,
    currentTime: record.endPositionSeconds,
    startedAt: record.startedAtEpochMs,
    updatedAt: record.updatedAtEpochMs ?? record.endedAtEpochMs ?? record.startedAtEpochMs,
    deviceInfo: deviceName != null && deviceName.isNotEmpty ? DeviceInfo(clientName: deviceName) : null,
  );
}

void storeNextSessionCursor(List<String?> cursors, {required int currentPage, required String? nextCursor}) {
  if (nextCursor == null || nextCursor.isEmpty) {
    return;
  }

  final nextIndex = currentPage + 1;
  if (cursors.length <= nextIndex) {
    cursors.add(nextCursor);
  } else {
    cursors[nextIndex] = nextCursor;
  }
}

Future<bool> confirmBulkDeleteSessions(BuildContext context, int count) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(dialogContext.l10n.sessionDeleteTitle),
        content: Text(dialogContext.l10n.sessionDeletePrompt(count)),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.l10n.actionDelete),
          ),
        ],
      );
    },
  );
  return confirmed == true;
}

String listeningSessionTitle(PlaybackSession session) {
  final displayTitle = session.displayTitle?.trim();
  if (displayTitle != null && displayTitle.isNotEmpty) {
    return displayTitle;
  }

  return session.mediaMetadata?.bookMetadata?.title ??
      session.mediaMetadata?.podcastMetadata?.title ??
      session.libraryItem?.title ??
      'Unknown Item';
}

String listeningSessionAuthor(PlaybackSession session) {
  final displayAuthor = session.displayAuthor?.trim();
  if (displayAuthor != null && displayAuthor.isNotEmpty) {
    return displayAuthor;
  }

  final podcastAuthor = session.mediaMetadata?.podcastMetadata?.author?.trim();
  if (podcastAuthor != null && podcastAuthor.isNotEmpty) {
    return podcastAuthor;
  }

  final authors = session.mediaMetadata?.bookMetadata?.authors;
  if (authors != null && authors.isNotEmpty) {
    return authors.map((entry) => entry.name).join(', ');
  }

  return '';
}

DateTime? listeningSessionDateTime(PlaybackSession session) {
  if (session.updatedAt != null && session.updatedAt! > 0) {
    return DateTime.fromMillisecondsSinceEpoch(session.updatedAt!);
  }

  if (session.startedAt != null && session.startedAt! > 0) {
    return DateTime.fromMillisecondsSinceEpoch(session.startedAt!);
  }

  final date = session.date;
  if (date == null || date.isEmpty) {
    return null;
  }

  return DateTime.tryParse(date);
}

int listeningSessionTimestampMs(PlaybackSession session) {
  return listeningSessionDateTime(session)?.millisecondsSinceEpoch ?? 0;
}

String listeningSessionListeningTimeLabel(PlaybackSession session) {
  return formatListeningSeconds(session.timeListening);
}

String listeningSessionProgressLabel(PlaybackSession session) {
  final current = session.currentTime;
  final duration = session.duration;

  if (current == null || current <= 0 || duration == null || duration <= 0) {
    return '';
  }

  final progress = ((current / duration) * 100).clamp(0, 100).round();
  return '$progress%';
}

String listeningSessionDeviceLabel(PlaybackSession session) {
  final deviceInfo = session.deviceInfo;
  if (deviceInfo == null) {
    return '';
  }

  final clientName = deviceInfo.clientName?.trim();
  if (clientName != null && clientName.isNotEmpty) {
    return clientName;
  }

  final model = deviceInfo.model?.trim();
  if (model != null && model.isNotEmpty) {
    return model;
  }

  final manufacturer = deviceInfo.manufacturer?.trim();
  if (manufacturer != null && manufacturer.isNotEmpty) {
    return manufacturer;
  }

  return '';
}
