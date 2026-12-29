import 'package:backend_audiosilo/src/audiosilo_catalog_entities_service.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_people_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloAuthorDetailService implements BackendAuthorDetailService {
  AudioSiloAuthorDetailService({
    required this._catalogEntities,
    this._client,
    this._baseUrlProvider,
    this._authHeadersProvider,
    this._serverCapabilitiesProvider,
  });

  final BackendCatalogEntitiesService _catalogEntities;
  final BackendDioClient? _client;
  final String Function()? _baseUrlProvider;
  final Map<String, String> Function()? _authHeadersProvider;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;

  @override
  Future<CatalogEntityDetail> getAuthorDetail(String libraryId, String authorId, {bool forceRefresh = false}) async {
    final caps = _serverCapabilitiesProvider?.call();
    final shouldFetchProfile = _client != null && (caps?.personDescriptions == true || caps?.personPortraits == true);

    final itemsFuture = _catalogEntities.getAuthorItems(libraryId, authorId, forceRefresh: forceRefresh);
    final profileFuture = shouldFetchProfile
        ? _fetchAuthorProfile(authorId, forceRefresh: forceRefresh)
        : Future<AudioSiloPersonProfileDto?>.value(null);

    final items = await itemsFuture;
    final profile = await profileFuture;

    final seriesBuckets = <String, List<MediaItem>>{};
    final seriesNames = <String, String>{};
    final standaloneItems = <MediaItem>[];
    var totalDurationSeconds = 0.0;

    for (final item in items) {
      totalDurationSeconds += item.durationSeconds ?? 0;

      if (item.series.isEmpty) {
        standaloneItems.add(item);
        continue;
      }

      for (final seriesRef in item.series) {
        final normalizedName = seriesRef.name.trim();
        if (normalizedName.isEmpty) {
          continue;
        }

        final key = normalizedName.toLowerCase();
        seriesNames.putIfAbsent(key, () => normalizedName);
        seriesBuckets.putIfAbsent(key, () => <MediaItem>[]).add(item);
      }
    }

    final seriesGroups = <CatalogSeriesGroup>[];
    final sortedKeys = seriesBuckets.keys.toList()
      ..sort((left, right) => seriesNames[left]!.toLowerCase().compareTo(seriesNames[right]!.toLowerCase()));

    for (final key in sortedKeys) {
      final groupItems = seriesBuckets[key]!..sort(_compareSeriesItems);
      final name = seriesNames[key]!;
      seriesGroups.add(CatalogSeriesGroup(id: name, name: name, items: List<MediaItem>.unmodifiable(groupItems)));
    }

    standaloneItems.sort((left, right) => left.title.toLowerCase().compareTo(right.title.toLowerCase()));

    final previewCovers = <CoverAsset>[];
    final previewItemIds = <String>[];
    for (final item in items) {
      if (previewItemIds.length >= 4) {
        break;
      }

      previewItemIds.add(item.id);
      if (item.cover != null) {
        previewCovers.add(item.cover!);
      }
    }

    final description = caps?.personDescriptions == true ? profile?.description : null;
    final image = caps?.personPortraits == true && _baseUrlProvider != null && _authHeadersProvider != null
        ? buildAudioSiloPortraitCoverAsset(
            personId: profile?.personId,
            portraits: profile?.portraits,
            baseUrl: _baseUrlProvider(),
            headers: _authHeadersProvider(),
          )
        : null;

    final summary = CatalogEntitySummary(
      id: authorId,
      name: authorId,
      kind: CatalogEntityKind.author,
      description: description,
      itemCount: items.length,
      totalDurationSeconds: totalDurationSeconds,
      image: image,
      previewCovers: List<CoverAsset>.unmodifiable(previewCovers),
      previewItemIds: List<String>.unmodifiable(previewItemIds),
    );

    return CatalogEntityDetail(
      summary: summary,
      items: List<MediaItem>.unmodifiable(standaloneItems),
      seriesGroups: List<CatalogSeriesGroup>.unmodifiable(seriesGroups),
    );
  }

  Future<AudioSiloPersonProfileDto?> _fetchAuthorProfile(String authorId, {required bool forceRefresh}) async {
    final client = _client;
    if (client == null) {
      return null;
    }

    try {
      return await client.requestObject<AudioSiloPersonProfileDto>(
        '/api/v1/people/profile',
        method: 'GET',
        queryParameters: <String, dynamic>{'name': authorId, 'role': 'author'},
        fromJson: AudioSiloPersonProfileDto.fromJson,
        cacheBucket: CacheBucket.libraryItems,
        noCache: forceRefresh,
      );
    } catch (_) {
      return null;
    }
  }

  int _compareSeriesItems(MediaItem left, MediaItem right) {
    final leftSeq = _parseSequenceValue(left.primarySeries?.sequence);
    final rightSeq = _parseSequenceValue(right.primarySeries?.sequence);

    if (leftSeq != null && rightSeq != null) {
      final comparison = leftSeq.compareTo(rightSeq);
      if (comparison != 0) {
        return comparison;
      }
    } else if (leftSeq != null) {
      return -1;
    } else if (rightSeq != null) {
      return 1;
    }

    return left.title.toLowerCase().compareTo(right.title.toLowerCase());
  }

  double? _parseSequenceValue(String? sequence) {
    final trimmed = sequence?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }

    final dashIndex = trimmed.indexOf('-');
    final candidate = dashIndex > 0 ? trimmed.substring(0, dashIndex).trim() : trimmed;
    return double.tryParse(candidate);
  }
}
