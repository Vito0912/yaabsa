// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_admin_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServerBackup _$ServerBackupFromJson(Map<String, dynamic> json) => _ServerBackup(
  id: json['id'] as String,
  filename: json['filename'] as String?,
  path: json['path'] as String?,
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  serverVersion: json['serverVersion'] as String?,
  canRestore: json['canRestore'] as bool? ?? false,
);

Map<String, dynamic> _$ServerBackupToJson(_ServerBackup instance) => <String, dynamic>{
  'id': instance.id,
  'filename': instance.filename,
  'path': instance.path,
  'sizeBytes': instance.sizeBytes,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'serverVersion': instance.serverVersion,
  'canRestore': instance.canRestore,
};

_ServerInvite _$ServerInviteFromJson(Map<String, dynamic> json) => _ServerInvite(
  key: json['key'] as String,
  email: json['email'] as String,
  status: json['status'] as String?,
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$ServerInviteToJson(_ServerInvite instance) => <String, dynamic>{
  'key': instance.key,
  'email': instance.email,
  'status': instance.status,
  'createdAtEpochMs': instance.createdAtEpochMs,
};

_ServerStorageUsage _$ServerStorageUsageFromJson(Map<String, dynamic> json) => _ServerStorageUsage(
  imageCacheBytes: (json['imageCacheBytes'] as num?)?.toInt() ?? 0,
  staleUploadsBytes: (json['staleUploadsBytes'] as num?)?.toInt() ?? 0,
  logsBytes: (json['logsBytes'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ServerStorageUsageToJson(_ServerStorageUsage instance) => <String, dynamic>{
  'imageCacheBytes': instance.imageCacheBytes,
  'staleUploadsBytes': instance.staleUploadsBytes,
  'logsBytes': instance.logsBytes,
};

_ServerPathInfo _$ServerPathInfoFromJson(Map<String, dynamic> json) =>
    _ServerPathInfo(anchor: json['anchor'] as String?, currentDataDir: json['currentDataDir'] as String?);

Map<String, dynamic> _$ServerPathInfoToJson(_ServerPathInfo instance) => <String, dynamic>{
  'anchor': instance.anchor,
  'currentDataDir': instance.currentDataDir,
};

_PathRewriteResult _$PathRewriteResultFromJson(Map<String, dynamic> json) => _PathRewriteResult(
  dryRun: json['dryRun'] as bool? ?? true,
  details: json['details'] as Map<String, dynamic>? ?? const <String, Object?>{},
);

Map<String, dynamic> _$PathRewriteResultToJson(_PathRewriteResult instance) => <String, dynamic>{
  'dryRun': instance.dryRun,
  'details': instance.details,
};

_ItemStatus _$ItemStatusFromJson(Map<String, dynamic> json) => _ItemStatus(
  id: json['id'] as String,
  name: json['name'] as String,
  label: json['label'] as String?,
  isBuiltIn: json['isBuiltIn'] as bool? ?? false,
);

Map<String, dynamic> _$ItemStatusToJson(_ItemStatus instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'label': instance.label,
  'isBuiltIn': instance.isBuiltIn,
};

_LibraryStatsSummary _$LibraryStatsSummaryFromJson(Map<String, dynamic> json) => _LibraryStatsSummary(
  totalItems: (json['totalItems'] as num?)?.toInt(),
  totalAuthors: (json['totalAuthors'] as num?)?.toInt(),
  totalGenres: (json['totalGenres'] as num?)?.toInt(),
  totalTags: (json['totalTags'] as num?)?.toInt(),
  totalDurationSeconds: (json['totalDurationSeconds'] as num?)?.toDouble(),
  totalSizeBytes: (json['totalSizeBytes'] as num?)?.toInt(),
  numAudioTracks: (json['numAudioTracks'] as num?)?.toInt(),
  numAudioFiles: (json['numAudioFiles'] as num?)?.toInt(),
  inProgressCount: (json['inProgressCount'] as num?)?.toInt(),
  finishedThisYearCount: (json['finishedThisYearCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$LibraryStatsSummaryToJson(_LibraryStatsSummary instance) => <String, dynamic>{
  'totalItems': instance.totalItems,
  'totalAuthors': instance.totalAuthors,
  'totalGenres': instance.totalGenres,
  'totalTags': instance.totalTags,
  'totalDurationSeconds': instance.totalDurationSeconds,
  'totalSizeBytes': instance.totalSizeBytes,
  'numAudioTracks': instance.numAudioTracks,
  'numAudioFiles': instance.numAudioFiles,
  'inProgressCount': instance.inProgressCount,
  'finishedThisYearCount': instance.finishedThisYearCount,
};

_BatchTranscodeResult _$BatchTranscodeResultFromJson(Map<String, dynamic> json) => _BatchTranscodeResult(
  enqueuedCount: (json['enqueuedCount'] as num?)?.toInt() ?? 0,
  skippedCount: (json['skippedCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$BatchTranscodeResultToJson(_BatchTranscodeResult instance) => <String, dynamic>{
  'enqueuedCount': instance.enqueuedCount,
  'skippedCount': instance.skippedCount,
};

ShelfRuleGroup _$ShelfRuleGroupFromJson(Map<String, dynamic> json) => ShelfRuleGroup(
  combinator: $enumDecode(_$ShelfRuleCombinatorEnumMap, json['combinator']),
  children:
      (json['children'] as List<dynamic>?)?.map((e) => ShelfRuleNode.fromJson(e as Map<String, dynamic>)).toList() ??
      const <ShelfRuleNode>[],
  $type: json['nodeType'] as String?,
);

Map<String, dynamic> _$ShelfRuleGroupToJson(ShelfRuleGroup instance) => <String, dynamic>{
  'combinator': _$ShelfRuleCombinatorEnumMap[instance.combinator]!,
  'children': instance.children,
  'nodeType': instance.$type,
};

const _$ShelfRuleCombinatorEnumMap = {
  ShelfRuleCombinator.and: 'and',
  ShelfRuleCombinator.or: 'or',
  ShelfRuleCombinator.not: 'not',
};

ShelfRuleCondition _$ShelfRuleConditionFromJson(Map<String, dynamic> json) => ShelfRuleCondition(
  field: $enumDecode(_$RuleFieldEnumMap, json['field']),
  operator: $enumDecode(_$RuleOperatorEnumMap, json['operator']),
  value: json['value'],
  qualifier: json['qualifier'] as String?,
  format: json['format'] as String?,
  $type: json['nodeType'] as String?,
);

Map<String, dynamic> _$ShelfRuleConditionToJson(ShelfRuleCondition instance) => <String, dynamic>{
  'field': _$RuleFieldEnumMap[instance.field]!,
  'operator': _$RuleOperatorEnumMap[instance.operator]!,
  'value': instance.value,
  'qualifier': instance.qualifier,
  'format': instance.format,
  'nodeType': instance.$type,
};

const _$RuleFieldEnumMap = {
  RuleField.title: 'title',
  RuleField.subtitle: 'subtitle',
  RuleField.description: 'description',
  RuleField.language: 'language',
  RuleField.review: 'review',
  RuleField.pageCount: 'pageCount',
  RuleField.duration: 'duration',
  RuleField.publicationDate: 'publicationDate',
  RuleField.releaseDate: 'releaseDate',
  RuleField.added: 'added',
  RuleField.modified: 'modified',
  RuleField.fileSize: 'fileSize',
  RuleField.format: 'format',
  RuleField.tags: 'tags',
  RuleField.collections: 'collections',
  RuleField.series: 'series',
  RuleField.seriesPosition: 'seriesPosition',
  RuleField.author: 'author',
  RuleField.narrator: 'narrator',
  RuleField.translator: 'translator',
  RuleField.identifiers: 'identifiers',
  RuleField.status: 'status',
  RuleField.rating: 'rating',
  RuleField.progress: 'progress',
  RuleField.lastRead: 'lastRead',
  RuleField.alignmentGrade: 'alignmentGrade',
  RuleField.confidence: 'confidence',
  RuleField.sentenceCoverage: 'sentenceCoverage',
  RuleField.audioCoverage: 'audioCoverage',
  RuleField.alignedAt: 'alignedAt',
};

const _$RuleOperatorEnumMap = {
  RuleOperator.equals: 'equals',
  RuleOperator.differs: 'differs',
  RuleOperator.contains: 'contains',
  RuleOperator.excludesText: 'excludesText',
  RuleOperator.startsWith: 'startsWith',
  RuleOperator.endsWith: 'endsWith',
  RuleOperator.greater: 'greater',
  RuleOperator.atLeast: 'atLeast',
  RuleOperator.less: 'less',
  RuleOperator.atMost: 'atMost',
  RuleOperator.between: 'between',
  RuleOperator.before: 'before',
  RuleOperator.after: 'after',
  RuleOperator.includes: 'includes',
  RuleOperator.includesAll: 'includesAll',
  RuleOperator.excludes: 'excludes',
  RuleOperator.empty: 'empty',
  RuleOperator.present: 'present',
  RuleOperator.anyOf: 'anyOf',
  RuleOperator.noneOf: 'noneOf',
};

_DynamicShelf _$DynamicShelfFromJson(Map<String, dynamic> json) => _DynamicShelf(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  filter: json['filter'] == null ? null : ShelfRuleNode.fromJson(json['filter'] as Map<String, dynamic>),
  editableRules: json['editableRules'] as bool? ?? true,
  orderBy: json['orderBy'] as String?,
  descending: json['descending'] as bool? ?? true,
  limitCount: (json['limitCount'] as num?)?.toInt(),
  icon: json['icon'] as String?,
  color: json['color'] as String?,
  itemIds: (json['itemIds'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
);

Map<String, dynamic> _$DynamicShelfToJson(_DynamicShelf instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'filter': instance.filter,
  'editableRules': instance.editableRules,
  'orderBy': instance.orderBy,
  'descending': instance.descending,
  'limitCount': instance.limitCount,
  'icon': instance.icon,
  'color': instance.color,
  'itemIds': instance.itemIds,
};

_MergeItemsRequest _$MergeItemsRequestFromJson(Map<String, dynamic> json) => _MergeItemsRequest(
  sourceItemIds: (json['sourceItemIds'] as List<dynamic>).map((e) => e as String).toList(),
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  language: json['language'] as String?,
  description: json['description'] as String?,
  publicationDate: json['publicationDate'] as String?,
);

Map<String, dynamic> _$MergeItemsRequestToJson(_MergeItemsRequest instance) => <String, dynamic>{
  'sourceItemIds': instance.sourceItemIds,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'language': instance.language,
  'description': instance.description,
  'publicationDate': instance.publicationDate,
};
