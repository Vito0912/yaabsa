import 'dart:convert';
import 'dart:typed_data';

import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_podcast_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:dio/dio.dart';

class AudioSiloOpmlImportRow {
  const AudioSiloOpmlImportRow({
    required this.outlineIndex,
    required this.status,
    this.feedUrl,
    this.isPrivate = false,
    this.path,
    this.requestId,
    this.duplicateOf,
    this.errorCode,
    this.errorMessage,
  });

  final int outlineIndex;
  final String status;
  final String? feedUrl;
  final bool isPrivate;
  final String? path;
  final String? requestId;
  final int? duplicateOf;
  final String? errorCode;
  final String? errorMessage;
}

class AudioSiloOpmlImportResult {
  const AudioSiloOpmlImportResult({required this.libraryId, required this.rows});

  final String libraryId;
  final List<AudioSiloOpmlImportRow> rows;
}

class AudioSiloOpmlExportResult {
  const AudioSiloOpmlExportResult({
    required this.bytes,
    required this.opmlXml,
    required this.exportedCount,
    required this.omittedPrivateCount,
    required this.omittedUnavailableCount,
  });

  final Uint8List bytes;
  final String opmlXml;
  final int exportedCount;
  final int omittedPrivateCount;
  final int omittedUnavailableCount;
}

class AudioSiloPodcastsService implements BackendPodcastsService, BackendPodcastDirectoryService {
  AudioSiloPodcastsService({
    required this._client,
    required this._coverResolver,
    required this._baseUrlProvider,
    this._serverCapabilitiesProvider,
  });

  final BackendDioClient _client;
  final AudioSiloCoverResolver _coverResolver;
  final String Function() _baseUrlProvider;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;

  @override
  ({String itemId, String? episodeId}) playbackTarget(PodcastEpisodeItem episode) {
    return (itemId: episode.id, episodeId: null);
  }

  @override
  Future<List<PodcastEpisodeItem>> fetchLatestEpisodes(
    String libraryId, {
    int limit = 25,
    int page = 0,
    Future<void>? cancelled,
  }) async {
    final safeLimit = ((page + 1) * limit).clamp(1, 200);
    final showsPage = await listShows(libraryId, page: 0, limit: 50);
    if (showsPage.items.isEmpty) {
      return const <PodcastEpisodeItem>[];
    }

    var stopped = false;
    cancelled?.then((_) {
      stopped = true;
    });
    final collected = <PodcastEpisodeItem>[];
    for (final show in showsPage.items) {
      if (stopped) {
        break;
      }
      try {
        final episodesPage = await listShowEpisodes(
          libraryId,
          show.id,
          page: 0,
          limit: safeLimit,
          cancelled: cancelled,
        );
        collected.addAll(episodesPage.items);
      } on BackendException {
        continue;
      }
    }

    collected.sort((left, right) => (right.publishedAtEpochMs ?? 0).compareTo(left.publishedAtEpochMs ?? 0));
    return List<PodcastEpisodeItem>.unmodifiable(collected.skip(page * limit).take(limit));
  }

  @override
  Future<PagedResult<PodcastShowSummary>> listShows(
    String libraryId, {
    int page = 0,
    int limit = 50,
    String? cursor,
  }) async {
    final response = await _client.requestObject<AudioSiloShowsDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/podcasts',
      method: 'GET',
      fromJson: AudioSiloShowsDto.fromJson,
      noCache: true,
    );

    final shows = _parseShows(response.shows, fallbackLibraryId: libraryId);
    return PagedResult.fromSlice(shows, page: page, limit: limit);
  }

  @override
  Future<PagedResult<PodcastEpisodeItem>> listShowEpisodes(
    String libraryId,
    String showId, {
    Future<void>? cancelled,
    int page = 0,
    int limit = 50,
    String? cursor,
  }) async {
    final decoded = AudioSiloIdCodec.tryDecode(showId);
    final showPath = decoded?.relPath ?? showId;
    final safeLimit = limit.clamp(1, 200);

    final response = await _client.requestObject<AudioSiloEpisodesDto>(
      '/api/v1/libraries/${Uri.encodeComponent(libraryId)}/podcasts/episodes',
      method: 'GET',
      queryParameters: <String, dynamic>{
        'show': showPath,
        'order': 'newest',
        'limit': safeLimit,
        if (cursor != null && cursor.isNotEmpty) 'cursor': cursor,
      },
      fromJson: AudioSiloEpisodesDto.fromJson,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      noCache: true,
    );

    final encodedShowId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: showPath);
    final episodes = <PodcastEpisodeItem>[];
    for (final row in response.episodes) {
      final episodePath = row.path;
      if (episodePath == null) {
        continue;
      }

      final episodeItemId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: episodePath);
      episodes.add(
        PodcastEpisodeItem(
          id: episodeItemId,
          itemId: encodedShowId,
          title: row.title ?? episodePath,
          description: row.description,
          durationSeconds: row.duration,
          publishedAtEpochMs: parseIsoEpochMs(row.published),
          season: row.season,
          episodeNumber: row.episode,
        ),
      );
    }

    final nextCursor = response.nextCursor;
    return PagedResult<PodcastEpisodeItem>(
      items: List<PodcastEpisodeItem>.unmodifiable(episodes),
      page: page,
      nextCursor: nextCursor,
      hasMore: nextCursor != null,
    );
  }

  @override
  Future<List<PodcastShowSummary>> listMyPodcasts() async {
    final response = await _client.requestObject<AudioSiloShowsDto>(
      '/api/v1/me/podcasts',
      method: 'GET',
      fromJson: AudioSiloShowsDto.fromJson,
      noCache: true,
    );

    return _parseShows(response.shows);
  }

  @override
  Future<PodcastFollowRequest> followPodcast({
    required String feedUrl,
    String? libraryId,
    bool isPrivate = false,
  }) async {
    final resolvedLibraryId = jsonNonEmptyString(libraryId);
    if (resolvedLibraryId == null) {
      throw const BackendValidationException('libraryId is required to follow a podcast');
    }

    final response = await _client.requestObject<AudioSiloFollowDto>(
      '/api/v1/podcasts/follow',
      method: 'POST',
      data: <String, dynamic>{
        'library_id': libraryIdForBody(resolvedLibraryId),
        'feed_url': feedUrl.trim(),
        'private': isPrivate,
      },
      fromJson: AudioSiloFollowDto.fromJson,
      noCache: true,
    );

    final state = response.state ?? 'subscribing';
    final request = response.request;
    if (request != null) {
      final error = request.error;
      return PodcastFollowRequest(
        id: request.id ?? '',
        libraryId: request.libraryId ?? resolvedLibraryId,
        state: request.state ?? state,
        feedUrl: request.feed ?? feedUrl,
        title: request.title,
        isPrivate: request.private ?? isPrivate,
        showPath: request.showPath,
        errorMessage: error?.message,
        createdAtEpochMs: parseIsoEpochMs(request.createdAt),
        updatedAtEpochMs: parseIsoEpochMs(request.updatedAt),
      );
    }

    final show = response.show;
    final showPath = show?.path;
    return PodcastFollowRequest(
      id: showPath ?? feedUrl,
      libraryId: show?.libraryId ?? resolvedLibraryId,
      state: state,
      feedUrl: show?.feedUrl ?? feedUrl,
      title: show?.title,
      isPrivate: show?.private ?? isPrivate,
      showPath: showPath,
    );
  }

  @override
  Future<void> unfollowPodcast(String showId) async {
    final ref = requireAudioSiloRef(showId);
    await _client.request<dynamic>(
      '/api/v1/podcasts/follow',
      method: 'DELETE',
      queryParameters: <String, dynamic>{'library_id': ref.libraryId, 'path': ref.relPath},
      noCache: true,
    );
  }

  @override
  Future<void> dismissFollowRequest(String requestId) async {
    if (_serverCapabilitiesProvider?.call()?.podcastRequestDismiss == false) {
      throw const BackendUnsupportedException('Podcast request dismissal is disabled by this server');
    }

    await _client.request<dynamic>(
      '/api/v1/podcasts/requests/${Uri.encodeComponent(requestId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<List<PodcastDiscoveryResult>> searchPodcasts(String query, {int limit = 20}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return const <PodcastDiscoveryResult>[];
    }

    final response = await _client.requestObject<AudioSiloSearchDto>(
      '/api/v1/podcasts/discovery/search',
      method: 'GET',
      queryParameters: <String, dynamic>{'q': trimmed, 'limit': limit.clamp(1, 50)},
      fromJson: AudioSiloSearchDto.fromJson,
      noCache: true,
    );

    final results = <PodcastDiscoveryResult>[];
    for (final row in response.results) {
      final title = row.title;
      final feedUrl = row.feedUrl;
      if (title == null || feedUrl == null) {
        continue;
      }

      final artworkUrl = resolveRelativeUri(baseUrl: _baseUrlProvider(), rawPath: row.artworkUrl);

      results.add(PodcastDiscoveryResult(title: title, author: row.author, feedUrl: feedUrl, artworkUrl: artworkUrl));
    }

    return List<PodcastDiscoveryResult>.unmodifiable(results);
  }

  @override
  Future<PodcastEpisodeFetchStatus> fetchEpisodeOnDemand({required String itemId, required String episodeId}) async {
    if (_serverCapabilitiesProvider?.call()?.podcastFetch == false) {
      throw const BackendUnsupportedException('On-demand podcast fetching is disabled by this server');
    }

    final ref = AudioSiloIdCodec.tryDecode(episodeId) ?? requireAudioSiloRef(itemId);
    final response = await _client.requestObject<AudioSiloFetchResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/podcasts/fetch',
      method: 'POST',
      data: <String, dynamic>{'path': ref.relPath},
      fromJson: AudioSiloFetchResponseDto.fromJson,
      noCache: true,
    );

    return _parseFetchStatus(response.fetch);
  }

  Future<AudioSiloOpmlImportResult> importOpml({
    required String libraryId,
    required String opmlXml,
    String contentType = 'application/xml',
  }) async {
    _requireOpmlSupport();
    final resolvedLibraryId = jsonNonEmptyString(libraryId);
    if (resolvedLibraryId == null) {
      throw const BackendValidationException('libraryId is required to import OPML');
    }

    if (opmlXml.trim().isEmpty) {
      throw const BackendValidationException('OPML XML content must not be empty');
    }

    const maxOpmlBytes = 1024 * 1024;
    if (utf8.encode(opmlXml).length > maxOpmlBytes) {
      throw const BackendValidationException('OPML XML exceeds the 1 MiB size limit');
    }

    final response = await _client.requestObject<AudioSiloOpmlImportResponseDto>(
      '/api/v1/podcasts/opml/import',
      method: 'POST',
      queryParameters: <String, dynamic>{'library_id': libraryIdForBody(resolvedLibraryId)},
      data: opmlXml,
      contentType: contentType,
      fromJson: AudioSiloOpmlImportResponseDto.fromJson,
      noCache: true,
    );

    final rows = <AudioSiloOpmlImportRow>[];
    for (final row in response.rows) {
      rows.add(
        AudioSiloOpmlImportRow(
          outlineIndex: row.outlineIndex ?? 0,
          status: row.status ?? 'error',
          feedUrl: row.feed,
          isPrivate: row.private ?? false,
          path: row.path,
          requestId: row.requestId,
          duplicateOf: row.duplicateOf,
          errorCode: row.error?.code,
          errorMessage: row.error?.message,
        ),
      );
    }

    return AudioSiloOpmlImportResult(
      libraryId: response.libraryId ?? resolvedLibraryId,
      rows: List<AudioSiloOpmlImportRow>.unmodifiable(rows),
    );
  }

  Future<AudioSiloOpmlExportResult> exportOpml() async {
    _requireOpmlSupport();

    try {
      final response = await _client.dio.request<List<int>>(
        '/api/v1/podcasts/opml/export',
        options: Options(
          method: 'GET',
          responseType: ResponseType.bytes,
          extra: <String, dynamic>{CacheBucket.noCacheExtraKey: true},
        ),
      );

      final rawBytes = response.data;
      if (rawBytes == null) {
        throw const BackendServerException('AudioSilo OPML export returned an empty response');
      }

      final bytes = Uint8List.fromList(rawBytes);
      return AudioSiloOpmlExportResult(
        bytes: bytes,
        opmlXml: utf8.decode(bytes, allowMalformed: true),
        exportedCount: jsonIntFromDynamic(response.headers.value('x-opml-exported')) ?? 0,
        omittedPrivateCount: jsonIntFromDynamic(response.headers.value('x-opml-omitted-private')) ?? 0,
        omittedUnavailableCount: jsonIntFromDynamic(response.headers.value('x-opml-omitted-unavailable')) ?? 0,
      );
    } on BackendException {
      rethrow;
    } catch (error, stackTrace) {
      throw mapDioErrorToBackendException(error, stackTrace);
    }
  }

  void _requireOpmlSupport() {
    if (_serverCapabilitiesProvider?.call()?.podcastOpml == false) {
      throw const BackendUnsupportedException('Podcast OPML import/export is disabled by this server');
    }
  }

  @override
  Future<PodcastEpisodeFetchStatus> getEpisodeFetchStatus({required String itemId, required String episodeId}) async {
    if (_serverCapabilitiesProvider?.call()?.podcastFetch == false) {
      throw const BackendUnsupportedException('On-demand podcast fetching is disabled by this server');
    }

    final ref = AudioSiloIdCodec.tryDecode(episodeId) ?? requireAudioSiloRef(itemId);
    final response = await _client.requestObject<AudioSiloFetchResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/podcasts/fetch',
      method: 'GET',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      fromJson: AudioSiloFetchResponseDto.fromJson,
      noCache: true,
    );

    return _parseFetchStatus(response.fetch);
  }

  List<PodcastShowSummary> _parseShows(List<AudioSiloShowDto> showDtos, {String? fallbackLibraryId}) {
    final shows = <PodcastShowSummary>[];

    for (final row in showDtos) {
      final libraryId = row.libraryId ?? fallbackLibraryId;
      final path = row.path;
      if (libraryId == null || path == null) {
        continue;
      }

      final showId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: path);
      final coverVersion = row.coverVersion;
      shows.add(
        PodcastShowSummary(
          id: showId,
          libraryId: libraryId,
          title: row.title ?? path,
          author: row.author,
          description: row.description,
          feedUrl: row.feedUrl,
          cover: _coverResolver(showId, coverToken: coverVersion),
          episodeCount: row.episodeCount ?? 0,
          isFollowed: row.following ?? false,
        ),
      );
    }

    return List<PodcastShowSummary>.unmodifiable(shows);
  }

  PodcastEpisodeFetchStatus _parseFetchStatus(AudioSiloFetchDto map) {
    final error = map.error;
    final received = map.bytesReceived;
    final total = map.bytesTotal;

    double? progress;
    if (received != null && total != null && total > 0) {
      progress = (received / total).clamp(0.0, 1.0);
    }

    return PodcastEpisodeFetchStatus(state: map.state ?? 'unknown', errorMessage: error?.message, progress: progress);
  }
}
