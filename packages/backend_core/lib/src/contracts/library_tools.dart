import 'package:backend_core/src/models/media_item.dart';
import 'package:backend_core/src/models/server_admin_models.dart';
import 'package:backend_core/src/models/user_engagement_models.dart';

typedef RatingAxis = ({String id, String label});

abstract interface class BackendDimensionRatings {
  Future<List<RatingAxis>> axes();
  Future<void> setAxes(List<RatingAxis> axes);
  Future<ItemRating> saveReview(String itemId, {double? overall, required Map<String, double> scores, String? review});
}

abstract interface class BackendRuleEditor {
  Map<RuleField, Set<RuleOperator>> get operators;
  Map<String, RuleField> get sortFields;
  Future<({int count, List<MediaItem> items})> preview(ShelfRuleNode rules);
  Future<void> saveRules(DynamicShelf shelf);
}

enum ImportMode { reference, copy, move, hardlink }

enum LegacyEbookAction { replace, skip, backup, alongside }

enum ProcessingAction { pause, resume, cancel }

enum ProcessingStatus { queued, running, paused, done, error, canceled }

typedef ProcessingJob = ({
  String id,
  String title,
  String? stage,
  ProcessingStatus status,
  double progress,
  String? error,
});
typedef ImportRule = ({String id, String path, bool ignore, ImportMode? mode});
typedef LibraryAccess = ({bool process, bool configure, bool update, bool create});
typedef AlignmentSummary = ({String grade, double? score, double? confidence, double? sentences, double? audio});
typedef AlignmentReport = ({
  AlignmentSummary current,
  AlignmentSummary? previous,
  String created,
  int unmatched,
  int total,
  int missingTracks,
});

enum BookField { title, subtitle, description, language, publicationDate, releaseDate, pageCount, tags }

abstract interface class BackendLibraryAccess {
  Future<LibraryAccess> access();
}

abstract interface class BackendBookFields {
  Future<Map<BookField, String>> bookFields(String id);
  Future<void> patchBook(String id, Map<BookField, String> changes);
}

abstract interface class BackendServerImports {
  Set<ImportMode> get importModes;
  Future<List<String>> importFiles({
    required List<String> paths,
    required ImportMode mode,
    LegacyEbookAction? conversion,
    String? collectionId,
  });
}

abstract interface class BackendImportRules {
  Future<List<ImportRule>> importRules();
  Future<void> saveImportRule(ImportRule rule);
  Future<void> deleteImportRule(String id);
}

abstract interface class BackendAlignmentReports {
  Future<AlignmentReport?> report(String itemId);
}

abstract interface class BackendProcessingJobs {
  Future<List<ProcessingJob>> jobs();
  Future<void> controlJob(String id, ProcessingAction action);
}

typedef ScanProgress = ({bool running, int? processed, int? total});

abstract interface class BackendScanControl {
  Future<ScanProgress> scanStatus();
  Future<void> setScanning(bool running);
}

enum ServerLogLevel { trace, debug, info, warn, error, fatal }

abstract interface class BackendLogControl {
  Future<ServerLogLevel> logLevel();
  Future<void> setLogLevel(ServerLogLevel level);
}

typedef ServerLogsPage = ({List<String> lines, String? date, List<String> availableDates, int? totalBytes});

abstract interface class BackendServerLogsReader {
  Future<ServerLogsPage> fetchLogs({String? date});
}

abstract interface class BackendServerLogsCleaner {
  Future<void> clearLogs();
}
