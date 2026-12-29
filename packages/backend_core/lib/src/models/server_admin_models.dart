import 'package:freezed_annotation/freezed_annotation.dart';

part 'server_admin_models.freezed.dart';
part 'server_admin_models.g.dart';

@freezed
abstract class ServerBackup with _$ServerBackup {
  const factory ServerBackup({
    required String id,
    String? filename,
    String? path,
    int? sizeBytes,
    int? createdAtEpochMs,
    String? serverVersion,
    @Default(false) bool canRestore,
  }) = _ServerBackup;

  factory ServerBackup.fromJson(Map<String, dynamic> json) => _$ServerBackupFromJson(json);
}

@freezed
abstract class ServerInvite with _$ServerInvite {
  const factory ServerInvite({required String key, required String email, String? status, int? createdAtEpochMs}) =
      _ServerInvite;

  factory ServerInvite.fromJson(Map<String, dynamic> json) => _$ServerInviteFromJson(json);
}

@freezed
abstract class ServerStorageUsage with _$ServerStorageUsage {
  const factory ServerStorageUsage({
    @Default(0) int imageCacheBytes,
    @Default(0) int staleUploadsBytes,
    @Default(0) int logsBytes,
  }) = _ServerStorageUsage;

  factory ServerStorageUsage.fromJson(Map<String, dynamic> json) => _$ServerStorageUsageFromJson(json);
}

@freezed
abstract class ServerPathInfo with _$ServerPathInfo {
  const factory ServerPathInfo({String? anchor, String? currentDataDir}) = _ServerPathInfo;

  factory ServerPathInfo.fromJson(Map<String, dynamic> json) => _$ServerPathInfoFromJson(json);
}

@freezed
abstract class PathRewriteResult with _$PathRewriteResult {
  const factory PathRewriteResult({
    @Default(true) bool dryRun,
    @Default(<String, Object?>{}) Map<String, Object?> details,
  }) = _PathRewriteResult;

  factory PathRewriteResult.fromJson(Map<String, dynamic> json) => _$PathRewriteResultFromJson(json);
}

@freezed
abstract class ItemStatus with _$ItemStatus {
  const factory ItemStatus({required String id, required String name, String? label, @Default(false) bool isBuiltIn}) =
      _ItemStatus;

  factory ItemStatus.fromJson(Map<String, dynamic> json) => _$ItemStatusFromJson(json);
}

@freezed
abstract class LibraryStatsSummary with _$LibraryStatsSummary {
  const factory LibraryStatsSummary({
    int? totalItems,
    int? totalAuthors,
    int? totalGenres,
    int? totalTags,
    double? totalDurationSeconds,
    int? totalSizeBytes,
    int? numAudioTracks,
    int? numAudioFiles,
    int? inProgressCount,
    int? finishedThisYearCount,
  }) = _LibraryStatsSummary;

  factory LibraryStatsSummary.fromJson(Map<String, dynamic> json) => _$LibraryStatsSummaryFromJson(json);
}

enum MediaProcessingRestartMode { resume, full, transcription, sync }

@freezed
abstract class BatchTranscodeResult with _$BatchTranscodeResult {
  const factory BatchTranscodeResult({@Default(0) int enqueuedCount, @Default(0) int skippedCount}) =
      _BatchTranscodeResult;

  factory BatchTranscodeResult.fromJson(Map<String, dynamic> json) => _$BatchTranscodeResultFromJson(json);
}

enum ShelfRuleCombinator { and, or, not }

enum RuleField {
  title,
  subtitle,
  description,
  language,
  review,
  pageCount,
  duration,
  publicationDate,
  releaseDate,
  added,
  modified,
  fileSize,
  format,
  tags,
  collections,
  series,
  seriesPosition,
  author,
  narrator,
  translator,
  identifiers,
  status,
  rating,
  progress,
  lastRead,
  alignmentGrade,
  confidence,
  sentenceCoverage,
  audioCoverage,
  alignedAt,
}

enum RuleOperator {
  equals,
  differs,
  contains,
  excludesText,
  startsWith,
  endsWith,
  greater,
  atLeast,
  less,
  atMost,
  between,
  before,
  after,
  includes,
  includesAll,
  excludes,
  empty,
  present,
  anyOf,
  noneOf,
}

@Freezed(unionKey: 'nodeType')
sealed class ShelfRuleNode with _$ShelfRuleNode {
  const factory ShelfRuleNode.group({
    required ShelfRuleCombinator combinator,
    @Default(<ShelfRuleNode>[]) List<ShelfRuleNode> children,
  }) = ShelfRuleGroup;

  const factory ShelfRuleNode.condition({
    required RuleField field,
    required RuleOperator operator,
    Object? value,
    String? qualifier,
    String? format,
  }) = ShelfRuleCondition;

  factory ShelfRuleNode.fromJson(Map<String, dynamic> json) => _$ShelfRuleNodeFromJson(json);
}

@freezed
abstract class DynamicShelf with _$DynamicShelf {
  const factory DynamicShelf({
    required String id,
    required String name,
    String? description,
    ShelfRuleNode? filter,
    @Default(true) bool editableRules,
    String? orderBy,
    @Default(true) bool descending,
    int? limitCount,
    String? icon,
    String? color,
    @Default(<String>[]) List<String> itemIds,
  }) = _DynamicShelf;

  factory DynamicShelf.fromJson(Map<String, dynamic> json) => _$DynamicShelfFromJson(json);
}

@freezed
abstract class MergeItemsRequest with _$MergeItemsRequest {
  const factory MergeItemsRequest({
    required List<String> sourceItemIds,
    required String title,
    String? subtitle,
    String? language,
    String? description,
    String? publicationDate,
  }) = _MergeItemsRequest;

  factory MergeItemsRequest.fromJson(Map<String, dynamic> json) => _$MergeItemsRequestFromJson(json);
}
