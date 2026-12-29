import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_meta_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloWorkCompanionService implements BackendWorkCompanionService {
  AudioSiloWorkCompanionService({
    required this._client,
    required this._coverResolver,
    this._serverCapabilitiesProvider,
    this._baseUrlProvider,
    this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final AudioSiloCoverResolver _coverResolver;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;
  final String Function()? _baseUrlProvider;
  final Map<String, String> Function()? _authHeadersProvider;

  @override
  Future<WorkCompanionMetadata?> fetchWorkMetadata(
    String itemId, {
    bool includePrevious = false,
    bool hideSpoilers = false,
  }) async {
    final ref = AudioSiloIdCodec.tryDecode(itemId);
    if (ref == null) {
      return null;
    }

    final supportsMetaBundle = _serverCapabilitiesProvider?.call()?.metaBundle != false;
    final queryParameters = <String, dynamic>{
      'path': ref.relPath,
      if (supportsMetaBundle && hideSpoilers) 'spoilers': 'hide',
      if (supportsMetaBundle && includePrevious) 'include': 'previous',
    };

    try {
      final response = await _client.requestObject<AudioSiloEnrichmentDto>(
        '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/meta',
        method: 'GET',
        queryParameters: queryParameters,
        fromJson: AudioSiloEnrichmentDto.fromJson,
        cacheBucket: CacheBucket.itemDetails,
      );

      return _parseEnvelope(response, libraryId: ref.libraryId, relPath: ref.relPath);
    } on BackendNotFoundException {
      return null;
    }
  }

  CoverAsset? resolveMetaCover({
    required String libraryId,
    required String relPath,
    required String? coverUrl,
    int size = 320,
  }) {
    if (_serverCapabilitiesProvider?.call()?.metaCovers != true) {
      return null;
    }

    final baseUrl = _baseUrlProvider?.call();
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return null;
    }

    final trimmedUrl = coverUrl?.trim();
    if (trimmedUrl == null || trimmedUrl.isEmpty) {
      return null;
    }

    final uri = Uri.parse(joinUrlPath(baseUrl, '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/meta/cover'))
        .replace(queryParameters: <String, String>{'path': relPath, 'url': trimmedUrl, 'size': '$size'});

    return CoverAsset(
      uri: uri.toString(),
      headers: _authHeadersProvider?.call() ?? const <String, String>{},
      resizeStrategy: CoverResizeStrategy.none,
      cacheKey: 'audiosilo:metacover:$libraryId:$relPath:${trimmedUrl.hashCode}:$size',
    );
  }

  @override
  Future<WorkCompanionMetadata?> fetchWorkById(String workId) async {
    final trimmed = workId.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    try {
      final response = await _client.requestObject<AudioSiloWorkResponseDto>(
        '/api/v1/meta/work',
        method: 'GET',
        queryParameters: <String, dynamic>{'id': trimmed},
        fromJson: AudioSiloWorkResponseDto.fromJson,
        cacheBucket: CacheBucket.itemDetails,
      );

      return _parseWorkNode(response.work, matched: true);
    } on BackendNotFoundException {
      return null;
    }
  }

  WorkCompanionMetadata _parseEnvelope(
    AudioSiloEnrichmentDto response, {
    required String libraryId,
    required String relPath,
  }) {
    final matched = response.matched ?? false;
    final workNode = response.work;
    if (!matched && workNode == null) {
      return const WorkCompanionMetadata(matched: false);
    }
    final previousWorks = <WorkCompanionMetadata>[];
    for (final dto in response.previous) {
      previousWorks.add(_parseWorkNode(dto, matched: true));
    }

    final alternateRecordings = _parseAlternateRecordings(response.series);
    final base = _parseWorkNode(
      workNode,
      matched: matched,
      fallbackSourceUrl: response.webUrl,
      libraryId: libraryId,
      relPath: relPath,
    );

    return base.copyWith(
      previousWorks: List<WorkCompanionMetadata>.unmodifiable(previousWorks),
      alternateRecordings: List<AlternateRecording>.unmodifiable(alternateRecordings),
    );
  }

  WorkCompanionMetadata _parseWorkNode(
    AudioSiloMetaWorkDto? work, {
    required bool matched,
    String? fallbackSourceUrl,
    String? libraryId,
    String? relPath,
  }) {
    if (work == null) {
      return WorkCompanionMetadata(matched: matched, sourceUrl: fallbackSourceUrl);
    }
    final characters = <WorkCharacter>[];
    for (final row in work.characters) {
      final name = row.name;
      if (name == null) {
        continue;
      }

      final revealChapter = row.reveal?.chapter;

      characters.add(
        WorkCharacter(
          id: row.id ?? name,
          name: name,
          aliases: row.aliases,
          role: row.role,
          revealChapter: revealChapter,
          description: row.description,
        ),
      );
    }

    final recaps = <WorkRecap>[];
    for (final row in work.recaps) {
      final text = row.text;
      if (text == null) {
        continue;
      }

      final throughChapter = row.through?.chapter;

      recaps.add(WorkRecap(text: text, throughChapter: throughChapter, scope: row.scope));
    }

    WorkRecapSummary? recapSummary;
    final summary = work.recapSummary;
    if (summary != null) {
      final inShort = summary.inShort;
      final ending = summary.ending;
      if (inShort != null || ending != null) {
        recapSummary = WorkRecapSummary(inShort: inShort, ending: ending);
      }
    }

    final communityDescription = work.communityDescription?.text;
    final communityDescriptionLicense = work.communityDescription?.license;
    final generated = work.generated;
    final generatedDescription = work.generatedDescription?.text;
    final attribution = work.attribution;
    final generatedRecaps = generated?.recaps ?? false;
    final cover = (libraryId != null && relPath != null)
        ? resolveMetaCover(libraryId: libraryId, relPath: relPath, coverUrl: work.coverUrl)
        : null;

    return WorkCompanionMetadata(
      matched: matched,
      workId: work.id,
      title: work.title,
      description: work.description,
      cover: cover,
      generatedDescription: generatedDescription,
      communityDescription: communityDescription,
      communityDescriptionLicense: communityDescriptionLicense,
      characters: List<WorkCharacter>.unmodifiable(characters),
      recaps: List<WorkRecap>.unmodifiable(recaps),
      recapSummary: recapSummary,
      sourceUrl: attribution?.sourceUrl ?? fallbackSourceUrl,
      attributionCredit: attribution?.credit,
      attributionLicense: attribution?.license,
      attributionLicenseUrl: attribution?.licenseUrl,
      generatedCharacters: generated?.characters ?? false,
      generatedRecaps: generatedRecaps,
      generatedRecapSummary: generated?.recapSummary ?? generatedRecaps,
    );
  }

  List<AlternateRecording> _parseAlternateRecordings(List<AudioSiloMetaSeriesDto> series) {
    final recordings = <AlternateRecording>[];
    final seenIds = <String>{};

    for (final seriesEntry in series) {
      for (final work in seriesEntry.works) {
        final title = work.title ?? '';
        for (final other in work.localOthers) {
          final libraryId = other.libraryId;
          final relPath = other.path;
          if (libraryId == null || relPath == null) {
            continue;
          }

          final itemId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath);
          if (!seenIds.add(itemId)) {
            continue;
          }

          recordings.add(AlternateRecording(itemId: itemId, title: title, cover: _coverResolver(itemId)));
        }
      }
    }

    return recordings;
  }
}
