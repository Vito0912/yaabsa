import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:dio/dio.dart';
import 'package:yaabsa/services/external_work_companion/audiosilo_meta_models.dart';
import 'package:yaabsa/util/logger.dart';

const String defaultAudioSiloMetaBaseUrl = 'https://meta.audiosilo.app';
const int externalWorkMatchMinScore = 65;

enum ExternalWorkCompanionMode {
  off('off'),
  onDetailOpen('onDetailOpen'),
  onExpand('onExpand');

  const ExternalWorkCompanionMode(this.storageValue);

  final String storageValue;

  static ExternalWorkCompanionMode fromStorageValue(String? raw) {
    final normalized = raw?.trim();
    for (final mode in ExternalWorkCompanionMode.values) {
      if (mode.storageValue == normalized) {
        return mode;
      }
    }

    return ExternalWorkCompanionMode.off;
  }
}

class ExternalWorkMatchInfo {
  const ExternalWorkMatchInfo({required this.workId, required this.status});

  final String? workId;
  final String status;
}

class AudioSiloMetaService {
  AudioSiloMetaService({Dio? dio, String? baseUrl})
    : baseUrl = _resolveBaseUrl(baseUrl),
      _dio =
          dio ??
                Dio(
                  BaseOptions(
                    connectTimeout: const Duration(seconds: 10),
                    receiveTimeout: const Duration(seconds: 10),
                    headers: const <String, String>{'User-Agent': 'yaabsa', 'Accept': 'application/json'},
                  ),
                )
            ..interceptors.add(
              InterceptorsWrapper(
                onRequest: (options, handler) {
                  logger(
                    'Request: ${options.method} ${options.uri}',
                    tag: 'AudioSiloMetaService',
                    level: InfoLevel.debug,
                  );
                  handler.next(options);
                },
                onResponse: (response, handler) {
                  logger(
                    'Response ${response.statusCode}: ${response.requestOptions.uri}',
                    tag: 'AudioSiloMetaService',
                    level: InfoLevel.debug,
                  );
                  handler.next(response);
                },
                onError: (error, handler) {
                  logger(
                    'Error ${error.response?.statusCode ?? ''}: ${error.requestOptions.uri} (${error.message})',
                    tag: 'AudioSiloMetaService',
                    level: InfoLevel.warning,
                  );
                  handler.next(error);
                },
              ),
            );

  final String baseUrl;
  final Dio _dio;
  final Map<String, AudioSiloMetaWorkDetailDto> _workCache = <String, AudioSiloMetaWorkDetailDto>{};

  static String _resolveBaseUrl(String? raw) {
    final trimmed = raw?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return defaultAudioSiloMetaBaseUrl;
    }

    final normalized = normalizeServerUrl(trimmed);
    if (normalized == null || normalized.isEmpty) {
      return defaultAudioSiloMetaBaseUrl;
    }

    return normalized;
  }

  String _cacheKey(String workId) => '$baseUrl::$workId';

  Future<AudioSiloMetaWorkCandidateDto?> matchWork({
    required String title,
    List<String> authors = const <String>[],
    List<String> narrators = const <String>[],
    String? seriesName,
    String? seriesPosition,
    double? durationSeconds,
    String? language,
    String? asin,
    String? isbn,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      return null;
    }

    final queryParameters = <String, dynamic>{
      'title': trimmedTitle,
      'limit': 5,
      'expand': 'work',
      'expand_min': externalWorkMatchMinScore,
    };

    final cleanAuthors = authors.map((value) => value.trim()).where((value) => value.isNotEmpty).take(4).toList();
    if (cleanAuthors.isNotEmpty) {
      queryParameters['author'] = cleanAuthors;
    }

    final cleanNarrators = narrators.map((value) => value.trim()).where((value) => value.isNotEmpty).take(4).toList();
    if (cleanNarrators.isNotEmpty) {
      queryParameters['narrator'] = cleanNarrators;
    }

    final trimmedSeries = seriesName?.trim();
    if (trimmedSeries != null && trimmedSeries.isNotEmpty) {
      queryParameters['series'] = trimmedSeries;
    }

    final trimmedPosition = seriesPosition?.trim();
    if (trimmedPosition != null && trimmedPosition.isNotEmpty) {
      queryParameters['position'] = trimmedPosition;
    }

    if (durationSeconds != null && durationSeconds.isFinite && durationSeconds > 0 && durationSeconds <= 1000000) {
      queryParameters['runtime'] = durationSeconds.round();
    }

    final trimmedLanguage = language?.trim();
    if (trimmedLanguage != null && trimmedLanguage.isNotEmpty) {
      queryParameters['language'] = trimmedLanguage;
    }

    final trimmedAsin = asin?.trim();
    if (trimmedAsin != null && trimmedAsin.isNotEmpty && trimmedAsin.length <= 20) {
      queryParameters['asin'] = trimmedAsin;
    }

    final trimmedIsbn = isbn?.trim();
    if (trimmedIsbn != null && trimmedIsbn.isNotEmpty) {
      queryParameters['isbn'] = trimmedIsbn;
    }

    try {
      final url = joinUrlPath(baseUrl, '/api/v1/works/match');
      final response = await _dio.get<Map<String, dynamic>>(url, queryParameters: queryParameters);
      final data = response.data;
      if (data == null) {
        return null;
      }

      final parsed = AudioSiloMetaWorkListResponseDto.fromJson(data);
      if (parsed.results.isEmpty) {
        return null;
      }

      final best = parsed.results.first;
      final score = best.score;
      if (score == null || score < externalWorkMatchMinScore) {
        return null;
      }

      final inlinedWork = best.work;
      if (inlinedWork != null) {
        _workCache[_cacheKey(best.id)] = inlinedWork;
        _workCache[_cacheKey(inlinedWork.id)] = inlinedWork;
      }

      return best;
    } catch (error) {
      logger(
        'External work match failed for "$trimmedTitle": $error',
        tag: 'AudioSiloMetaService',
        level: InfoLevel.warning,
      );
      return null;
    }
  }

  Future<List<AudioSiloMetaWorkCandidateDto>> searchWorks(String query, {int limit = 15}) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      return const <AudioSiloMetaWorkCandidateDto>[];
    }

    try {
      final url = joinUrlPath(baseUrl, '/api/v1/works/search');
      final response = await _dio.get<Map<String, dynamic>>(
        url,
        queryParameters: <String, dynamic>{'q': trimmedQuery, 'limit': limit},
      );
      final data = response.data;
      if (data == null) {
        return const <AudioSiloMetaWorkCandidateDto>[];
      }

      return AudioSiloMetaWorkListResponseDto.fromJson(data).results;
    } catch (error) {
      logger(
        'External work search failed for "$trimmedQuery": $error',
        tag: 'AudioSiloMetaService',
        level: InfoLevel.warning,
      );
      rethrow;
    }
  }

  Future<AudioSiloMetaWorkDetailDto?> fetchWorkDetail(String workId) async {
    final trimmedId = workId.trim();
    if (trimmedId.isEmpty) {
      return null;
    }

    final cached = _workCache[_cacheKey(trimmedId)];
    if (cached != null) {
      return cached;
    }

    try {
      final url = joinUrlPath(baseUrl, '/api/v1/works/${Uri.encodeComponent(trimmedId)}');
      final response = await _dio.get<Map<String, dynamic>>(url);
      final data = response.data;
      if (data == null) {
        return null;
      }

      final detail = AudioSiloMetaWorkDetailDto.fromJson(data);
      _workCache[_cacheKey(trimmedId)] = detail;
      _workCache[_cacheKey(detail.id)] = detail;
      return detail;
    } catch (error) {
      logger(
        'External work fetch failed for "$trimmedId": $error',
        tag: 'AudioSiloMetaService',
        level: InfoLevel.warning,
      );
      return null;
    }
  }

  static WorkCompanionMetadata mapToWorkCompanionMetadata(
    AudioSiloMetaWorkDetailDto detail, {
    required String baseUrl,
    required bool hideSpoilers,
    int? currentChapter,
    bool isFinished = false,
  }) {
    final filterSpoilers = hideSpoilers && !isFinished;
    final maxChapter = currentChapter ?? 0;

    final characters = <WorkCharacter>[];
    for (final character in detail.characters) {
      final revealChapter = character.reveal?.chapter;
      if (filterSpoilers && revealChapter != null && revealChapter > maxChapter) {
        continue;
      }

      characters.add(
        WorkCharacter(
          id: character.id,
          name: character.name,
          aliases: character.aliases,
          role: character.role,
          revealChapter: revealChapter,
          description: character.description,
        ),
      );
    }

    final recaps = <WorkRecap>[];
    for (final recap in detail.recaps) {
      final throughChapter = recap.through?.chapter;
      if (filterSpoilers && throughChapter != null && throughChapter > maxChapter) {
        continue;
      }

      recaps.add(WorkRecap(text: recap.text, throughChapter: throughChapter, scope: recap.scope));
    }

    final rawSummary = detail.recapSummary;
    final recapSummary = filterSpoilers || rawSummary == null
        ? null
        : WorkRecapSummary(inShort: rawSummary.inShort, ending: rawSummary.ending);

    final communityDesc = detail.communityDescription;
    final resolvedBaseUrl = _resolveBaseUrl(baseUrl);

    return WorkCompanionMetadata(
      matched: true,
      workId: detail.id,
      title: detail.title,
      description: detail.description,
      communityDescription: communityDesc?.text,
      communityDescriptionLicense: communityDesc?.license ?? 'CC-BY-SA-4.0',
      characters: characters,
      recaps: recaps,
      recapSummary: recapSummary,
      sourceUrl: joinUrlPath(resolvedBaseUrl, '/works/${Uri.encodeComponent(detail.id)}'),
      attributionLicense: 'CC-BY-SA-4.0',
    );
  }

  static int? resolveCurrentChapterNumber({
    required List<MediaChapter> chapters,
    required double currentTimeSeconds,
    required bool isFinished,
  }) {
    if (isFinished || chapters.isEmpty) {
      return null;
    }

    if (currentTimeSeconds <= 0) {
      return 0;
    }

    for (var i = 0; i < chapters.length; i++) {
      final chapter = chapters[i];
      final endSeconds = chapter.endSeconds;
      if (currentTimeSeconds >= chapter.startSeconds &&
          (endSeconds <= chapter.startSeconds || currentTimeSeconds < endSeconds)) {
        return i + 1;
      }
    }

    return chapters.length;
  }
}
