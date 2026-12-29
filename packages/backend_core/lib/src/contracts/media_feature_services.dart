import 'package:backend_core/src/models/account_security_models.dart';
import 'package:backend_core/src/models/ebook_models.dart';
import 'package:backend_core/src/models/listening_sync_models.dart';
import 'package:backend_core/src/models/work_companion_models.dart';

abstract interface class BackendEbookService {
  Future<EbookAsset> resolveEbookAsset(String itemId);

  Future<DocumentReadingProgress?> fetchReadingProgress(String itemId);

  Future<DocumentReadingProgress> saveReadingProgress({
    required String itemId,
    required String location,
    required double progress,
    DocumentLocator? locator,
    String? deviceId,
    int? baseVersion,
    Future<void>? cancelSignal,
  });
}

abstract interface class BackendReadAlongService {
  Future<ReadAlongAlignment?> fetchReadAlong(String itemId, {String? ifNoneMatch});
}

abstract interface class BackendListeningSyncService {
  Future<ListeningSyncBatchResult> syncEvents({
    required String deviceId,
    required List<ListeningSyncEvent> events,
    String? sentAtIso,
    double? clockOffsetSeconds,
  });
}

abstract interface class BackendWorkCompanionService {
  Future<WorkCompanionMetadata?> fetchWorkMetadata(
    String itemId, {
    bool includePrevious = false,
    bool hideSpoilers = false,
  });

  Future<WorkCompanionMetadata?> fetchWorkById(String workId);
}

abstract interface class BackendCastTokenService {
  Future<CastToken> mintCastToken(String itemId);
}

abstract interface class BackendEreaderDeliveryService {
  Future<EreaderDeliveryStatus> fetchStatus();

  Future<List<EreaderDevice>> listDevices();

  Future<EreaderDeliveryResult> sendToDevice({required List<String> itemIds, String? deviceIdentifier});
}
