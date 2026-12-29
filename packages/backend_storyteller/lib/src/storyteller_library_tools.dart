import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_account_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_import_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_logs_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_metadata_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_processing_tools_dto.dart';
import 'package:dio/dio.dart';

mixin StorytellerLibraryTools
    implements
        BackendLibraryAccess,
        BackendBookFields,
        BackendServerImports,
        BackendImportRules,
        BackendProcessingJobs,
        BackendScanControl,
        BackendLogControl,
        BackendServerLogsReader,
        BackendServerLogsCleaner,
        BackendAlignmentReports {
  BackendDioClient get client;
  void clearCache();

  @override
  Future<LibraryAccess> access() async {
    final profile = await client.requestObject<StorytellerProfileDto>(
      '/api/v2/user',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerProfileDto.fromJson,
    );
    final permissions = profile.permissions;
    return (
      process: permissions?.bookProcess == true,
      configure: permissions?.settingsUpdate == true,
      create: permissions?.bookCreate == true,
      update: permissions?.bookUpdate == true,
    );
  }

  String _book(String id) => '/api/v2/books/${Uri.encodeComponent(id)}';

  @override
  Future<Map<BookField, String>> bookFields(String id) async {
    final book = await client.requestObject<StorytellerMetadataDto>(
      _book(id),
      method: 'GET',
      noCache: true,
      fromJson: StorytellerMetadataDto.fromJson,
    );
    return Map.unmodifiable({
      BookField.title: book.title,
      BookField.subtitle: book.subtitle ?? '',
      BookField.language: book.language ?? '',
      BookField.description: book.description ?? '',
      BookField.publicationDate: book.publicationDate ?? '',
      BookField.releaseDate: book.releaseDate ?? '',
      BookField.pageCount: book.pageCount?.toString() ?? '',
      BookField.tags: book.tags.map((entry) => entry.name).join('\n'),
    });
  }

  @override
  Future<void> patchBook(String id, Map<BookField, String> changes) async {
    if (changes.isEmpty) {
      return;
    }
    final data = FormData();
    for (final entry in changes.entries) {
      final name = entry.key.name;
      final text = entry.value.trim();
      data.fields.add(MapEntry('fields', name));
      if (entry.key == BookField.tags) {
        final tags = text.split('\n').map((tag) => tag.trim()).where((tag) => tag.isNotEmpty).toSet();
        for (final tag in tags) {
          data.fields.add(MapEntry(name, jsonEncode(tag)));
        }
        continue;
      }

      Object? value = text.isEmpty ? null : text;
      if (entry.key == BookField.pageCount && text.isNotEmpty) {
        value = int.parse(text);
      }
      data.fields.add(MapEntry(name, jsonEncode(value)));
    }
    await client.requestObject<StorytellerMetadataDto>(
      _book(id),
      method: 'PUT',
      data: data,
      noCache: true,
      fromJson: StorytellerMetadataDto.fromJson,
    );
    clearCache();
  }

  @override
  Set<ImportMode> get importModes => const {...ImportMode.values};

  @override
  Future<List<String>> importFiles({
    required List<String> paths,
    required ImportMode mode,
    LegacyEbookAction? conversion,
    String? collectionId,
  }) async {
    if (paths.isEmpty ||
        paths.any((path) => !path.startsWith('/') || path.split('/').contains('..') || path.contains('\x00'))) {
      throw const BackendValidationException('Invalid server paths');
    }
    final strategy = switch (conversion) {
      LegacyEbookAction.backup => 'backup-and-convert',
      LegacyEbookAction.alongside => 'convert-alongside',
      LegacyEbookAction.replace => 'replace',
      LegacyEbookAction.skip => 'skip',
      null => 'auto',
    };
    final result = await client.requestObject<StorytellerImportResultDto>(
      '/api/v2/books',
      method: 'POST',
      data: {'paths': paths, 'importMode': mode.name, 'epub2Strategy': strategy, 'collection': ?collectionId},
      noCache: true,
      receiveTimeout: const Duration(minutes: 10),
      fromJson: StorytellerImportResultDto.fromJson,
    );
    if (result.epub2Detected == true && result.paths?.isNotEmpty == true) {
      return result.paths!;
    }
    if (result.uuid == null) {
      throw const BackendServerException('Missing imported book');
    }
    clearCache();
    return const [];
  }

  @override
  Future<List<ImportRule>> importRules() async {
    final rules = await client.requestObjectList<StorytellerImportRuleDto>(
      '/api/v2/import-rules',
      method: 'GET',
      queryParameters: {'source': 'user'},
      noCache: true,
      fromJson: StorytellerImportRuleDto.fromJson,
    );
    return List.unmodifiable([
      for (final rule in rules)
        (
          id: rule.uuid,
          path: rule.path,
          ignore: rule.kind == 'ignore',
          mode: ImportMode.values.where((value) => value.name == rule.importMode).firstOrNull,
        ),
    ]);
  }

  @override
  Future<void> saveImportRule(ImportRule rule) async {
    final create = rule.id.isEmpty;
    final path = create ? '/api/v2/import-rules' : '/api/v2/import-rules/${Uri.encodeComponent(rule.id)}';
    final data = {
      if (create) 'kind': rule.ignore ? 'ignore' : 'watch',
      'path': rule.path,
      'importMode': ?rule.mode?.name,
    };
    await client.requestObject<StorytellerImportRuleDto>(
      path,
      method: create ? 'POST' : 'PUT',
      data: data,
      noCache: true,
      fromJson: StorytellerImportRuleDto.fromJson,
    );
  }

  @override
  Future<void> deleteImportRule(String id) async {
    await client.request<void>('/api/v2/import-rules/${Uri.encodeComponent(id)}', method: 'DELETE', noCache: true);
  }

  AlignmentSummary _quality(StorytellerQualityDto quality) {
    return (
      grade: quality.grade,
      score: quality.score,
      confidence: quality.confidence,
      sentences: quality.sentenceCoverage,
      audio: quality.audioCoverage,
    );
  }

  @override
  Future<AlignmentReport?> report(String itemId) async {
    try {
      final report = await client.requestObject<StorytellerReportDto>(
        '${_book(itemId)}/alignment-report',
        method: 'GET',
        noCache: true,
        fromJson: StorytellerReportDto.fromJson,
      );
      final previous = report.previous;
      return (
        current: _quality(report.summary),
        previous: previous == null ? null : _quality(previous),
        created: report.createdAt,
        total: report.totals.sentences,
        unmatched: report.totals.unmatchedSentences,
        missingTracks: report.totals.unalignedTracks,
      );
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<List<ProcessingJob>> jobs() async {
    final jobs = await client.requestObjectList<StorytellerJobDto>(
      '/api/v2/jobs',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerJobDto.fromJson,
    );
    return List.unmodifiable([
      for (final job in jobs)
        (
          id: job.uuid,
          title: job.bookTitle ?? job.type,
          status: ProcessingStatus.values.byName(job.status.toLowerCase()),
          stage: job.stage,
          progress: job.progress,
          error: job.error,
        ),
    ]);
  }

  @override
  Future<void> controlJob(String id, ProcessingAction action) async {
    final cancel = action == ProcessingAction.cancel;
    await client.request<void>(
      '/api/v2/jobs/${Uri.encodeComponent(id)}',
      method: cancel ? 'DELETE' : 'PATCH',
      data: cancel ? null : {'action': action.name},
      noCache: true,
    );
  }

  @override
  Future<ScanProgress> scanStatus() async {
    final status = await client.requestObject<StorytellerScanDto>(
      '/api/v2/books/scan',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerScanDto.fromJson,
    );
    return (running: status.running, processed: status.progress?.processed, total: status.progress?.total);
  }

  @override
  Future<void> setScanning(bool running) async {
    await client.request<void>('/api/v2/books/scan', method: running ? 'POST' : 'DELETE', noCache: true);
    clearCache();
  }

  @override
  Future<ServerLogLevel> logLevel() async {
    final settings = await client.requestObject<StorytellerLogLevelDto>(
      '/api/v2/logs/level',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerLogLevelDto.fromJson,
    );
    return ServerLogLevel.values.byName(settings.level);
  }

  @override
  Future<void> setLogLevel(ServerLogLevel level) async {
    await client.requestObject<StorytellerLogLevelDto>(
      '/api/v2/logs/level',
      method: 'PUT',
      data: {'level': level.name},
      noCache: true,
      fromJson: StorytellerLogLevelDto.fromJson,
    );
  }

  @override
  Future<ServerLogsPage> fetchLogs({String? date}) async {
    final dto = await client.requestObject<StorytellerLogsResponseDto>(
      '/api/v2/logs',
      method: 'GET',
      queryParameters: date == null ? null : <String, dynamic>{'date': date},
      fromJson: StorytellerLogsResponseDto.fromJson,
      noCache: true,
    );

    return (lines: dto.lines, date: dto.date, availableDates: dto.availableDates, totalBytes: dto.totalBytes);
  }

  @override
  Future<void> clearLogs() async {
    await client.request<void>('/api/v2/logs', method: 'DELETE', noCache: true);
  }
}
