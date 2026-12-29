import 'package:backend_core/backend_core.dart';
import 'package:backend_storyteller/src/mappers/storyteller_progress_mapper.dart';
import 'package:backend_storyteller/src/storyteller_ebook_service.dart';
import 'package:backend_storyteller/src/storyteller_library_service.dart';
import 'package:backend_storyteller/src/storyteller_playback_service.dart';

class StorytellerProgressSyncService implements BackendProgressSyncService {
  StorytellerProgressSyncService({
    required this._playback,
    required this._statuses,
    required this._libraries,
    required this._ebooks,
  });

  final StorytellerPlaybackService _playback;
  final BackendItemStatusService _statuses;
  final StorytellerLibraryService _libraries;
  final StorytellerEbookService _ebooks;

  @override
  Future<List<MediaProgressRecord>> fetchAllProgress() async {
    final books = await _libraries.fetchAllBookDtos(forceRefresh: true);
    final records = <MediaProgressRecord>[];

    for (final book in books) {
      final position = book.position;
      if (position == null) {
        continue;
      }

      records.add(mapStorytellerPositionToMediaProgress(itemId: book.uuid, dto: position, statusName: book.statusName));
    }

    return records;
  }

  @override
  Future<MediaProgressRecord?> fetchItemProgress({required String itemId, String? episodeId}) async {
    final book = await _libraries.fetchBookDto(itemId);
    final readingProgress = await _ebooks.fetchReadingProgress(
      itemId,
      mediaFormat: book.hasAudiobook ? 'audiobook' : null,
    );
    if (readingProgress == null) {
      return null;
    }

    TimedProgress? timed;
    if (book.hasAudiobook) {
      final tracks = await _playback.audioTracks(itemId);
      final duration = tracks.last.startOffsetSeconds + tracks.last.durationSeconds;
      timed = TimedProgress(positionSeconds: duration * readingProgress.progress, durationSeconds: duration);
    }

    return MediaProgressRecord(
      itemId: itemId,
      timed: timed,
      document: DocumentProgress(location: readingProgress.location, fraction: readingProgress.progress),
      isFinished: readingProgress.progress >= 0.999,
      updatedAtEpochMs: readingProgress.updatedAtEpochMs,
    );
  }

  @override
  Future<void> pushProgress(ProgressUpdateRequest update) async {
    final document = update.document;
    final timed = update.timed;
    final fraction = document?.fraction ?? timed?.fraction ?? (update.isFinished == true ? 1.0 : 0.0);
    final location = document?.location?.trim() ?? '';

    if (timed != null) {
      final tracks = await _playback.audioTracks(update.itemId);
      final duration = tracks.last.startOffsetSeconds + tracks.last.durationSeconds;
      final position = timed.positionSeconds.clamp(0.0, duration);
      final track = tracks.lastWhere((entry) => entry.startOffsetSeconds <= position);
      final offset = position - track.startOffsetSeconds;
      await _ebooks.saveReadingProgress(
        itemId: update.itemId,
        location: '${track.fileId}#t=${offset.toStringAsFixed(3)}',
        progress: position / duration,
        mediaFormat: 'audiobook',
        updatedAtEpochMs: update.updatedAtEpochMs,
      );
      return;
    }

    if (location.isNotEmpty) {
      await _ebooks.saveReadingProgress(itemId: update.itemId, location: location, progress: fraction);
    }
    if (update.isFinished != null) {
      await setFinished(itemId: update.itemId, episodeId: update.episodeId, isFinished: update.isFinished!);
    }
  }

  @override
  Future<void> setFinished({required String itemId, String? episodeId, required bool isFinished}) async {
    final statuses = await _statuses.listStatuses();
    final name = isFinished ? 'Read' : 'To read';
    final status = statuses.where((entry) => entry.name == name).firstOrNull;
    if (status == null) {
      throw BackendUnsupportedException('Missing Storyteller status $name');
    }
    await _statuses.setItemStatus(itemId: itemId, statusId: status.id);
  }
}
