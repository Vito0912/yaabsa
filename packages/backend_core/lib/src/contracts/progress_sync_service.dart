import 'package:backend_core/src/models/media_progress_record.dart';

abstract interface class BackendProgressSyncService {
  Future<List<MediaProgressRecord>> fetchAllProgress();

  Future<MediaProgressRecord?> fetchItemProgress({required String itemId, String? episodeId});

  Future<void> pushProgress(ProgressUpdateRequest update);

  Future<void> setFinished({required String itemId, String? episodeId, required bool isFinished});
}
