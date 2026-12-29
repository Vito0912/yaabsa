import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/src/abs_library_service.dart';
import 'package:backend_abs/src/wire/abs_optional_dtos.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsPodcastsService implements BackendPodcastsService, BackendPodcastDirectoryService {
  AbsPodcastsService({required this._client, required this._libraries});

  final BackendDioClient _client;
  final AbsLibraryService _libraries;

  @override
  ({String itemId, String? episodeId}) playbackTarget(PodcastEpisodeItem episode) {
    return (itemId: episode.itemId, episodeId: episode.id);
  }

  @override
  Future<List<PodcastEpisodeItem>> fetchLatestEpisodes(
    String libraryId, {
    int limit = 25,
    int page = 0,
    Future<void>? cancelled,
  }) async {
    final dto = await _client.requestObject<AbsRecentEpisodesResponseDto>(
      '/api/libraries/${Uri.encodeComponent(libraryId)}/recent-episodes',
      method: 'GET',
      fromJson: AbsRecentEpisodesResponseDto.fromJson,
      queryParameters: <String, dynamic>{'limit': limit, 'page': page},
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      noCache: true,
    );

    return dto.episodes
        .where((episode) => episode.id?.isNotEmpty ?? false)
        .map(
          (episode) => PodcastEpisodeItem(
            id: episode.id!,
            itemId: episode.libraryItemId ?? '',
            title: episode.title ?? '',
            subtitle: episode.subtitle,
            description: episode.description,
            durationSeconds: episode.duration,
            publishedAtEpochMs: episode.publishedAt,
            season: episode.season,
            episodeNumber: episode.episode,
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<PagedResult<PodcastShowSummary>> listShows(
    String libraryId, {
    int page = 0,
    int limit = 50,
    String? cursor,
  }) async {
    final result = await _libraries.listItems(LibraryItemsQuery(libraryId: libraryId, page: page, limit: limit));

    final shows = result.items
        .where((item) => item.kind == MediaKind.podcast)
        .map(
          (item) => PodcastShowSummary(
            id: item.id,
            libraryId: item.libraryId,
            title: item.title,
            author: item.creators.isNotEmpty ? item.creators.first.name : null,
            description: item.description,
            feedUrl: item.podcast?.feedUrl,
            cover: item.cover,
            episodeCount: item.podcast?.episodeCount ?? 0,
            isFollowed: true,
          ),
        )
        .toList(growable: false);

    return PagedResult<PodcastShowSummary>(
      items: shows,
      page: result.page,
      totalCount: result.totalCount,
      hasMore: result.hasMore,
    );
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
    final item = await _client.requestObject<LibraryItem>(
      '/api/items/${Uri.encodeComponent(showId)}',
      method: 'GET',
      fromJson: LibraryItem.fromJson,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      noCache: true,
    );
    if (item.id != showId || (item.libraryId != null && item.libraryId != libraryId)) {
      throw const BackendNotFoundException('Podcast unavailable');
    }

    final episodes = item.media?.podcastMedia?.episodes ?? const <Episode>[];
    final playable = episodes.where((episode) {
      return episode.libraryItemId == showId && (episode.audioFile != null || episode.audioTrack != null);
    }).toList();
    playable.sort((left, right) => (right.publishedAt ?? 0).compareTo(left.publishedAt ?? 0));
    final slice = PagedResult<Episode>.fromSlice(playable, page: page, limit: limit);
    return PagedResult<PodcastEpisodeItem>(
      items: [
        for (final episode in slice.items)
          PodcastEpisodeItem(
            id: episode.id,
            itemId: showId,
            title: episode.title ?? '',
            subtitle: episode.subtitle ?? item.title,
            description: episode.description,
            durationSeconds: episode.duration ?? episode.audioTrack?.duration ?? episode.audioFile?.duration,
            publishedAtEpochMs: episode.publishedAt,
            season: episode.season,
            episodeNumber: episode.episode,
          ),
      ],
      page: slice.page,
      totalCount: slice.totalCount,
      hasMore: slice.hasMore,
    );
  }

  @override
  Future<List<PodcastDiscoveryResult>> searchPodcasts(String query, {int limit = 20}) async {
    final normalized = query.trim();
    if (normalized.isEmpty) {
      return const <PodcastDiscoveryResult>[];
    }

    final response = await _client.request<dynamic>(
      '/api/search/podcast',
      method: 'GET',
      queryParameters: <String, dynamic>{'term': normalized},
      noCache: true,
    );

    final rawList = response.data;
    if (rawList is! List) {
      return const <PodcastDiscoveryResult>[];
    }

    final results = <PodcastDiscoveryResult>[];
    for (final entry in rawList) {
      if (limit > 0 && results.length >= limit) {
        break;
      }
      if (entry is! Map) {
        continue;
      }

      final map = Map<String, dynamic>.from(entry);
      final title = jsonStringFromDynamic(map['title']) ?? '';
      final feedUrl = jsonStringFromDynamic(map['feedUrl']) ?? '';
      if (title.isEmpty || feedUrl.isEmpty) {
        continue;
      }

      results.add(
        PodcastDiscoveryResult(
          title: title,
          author: jsonStringFromDynamic(map['artist']),
          feedUrl: feedUrl,
          description: jsonStringFromDynamic(map['description']),
          artworkUrl: jsonStringFromDynamic(map['cover']),
          genres: jsonStringListFromDynamic(map['genres']),
        ),
      );
    }

    return results;
  }

  @override
  Future<List<PodcastShowSummary>> listMyPodcasts() {
    throw UnsupportedError('Audiobookshelf does not support per-user podcast subscriptions');
  }

  @override
  Future<PodcastFollowRequest> followPodcast({required String feedUrl, String? libraryId, bool isPrivate = false}) {
    throw UnsupportedError('Audiobookshelf does not support per-user podcast subscriptions');
  }

  @override
  Future<void> unfollowPodcast(String showId) {
    throw UnsupportedError('Audiobookshelf does not support per-user podcast subscriptions');
  }

  @override
  Future<void> dismissFollowRequest(String requestId) {
    throw UnsupportedError('Audiobookshelf does not support per-user podcast subscriptions');
  }

  @override
  Future<PodcastEpisodeFetchStatus> fetchEpisodeOnDemand({required String itemId, required String episodeId}) {
    throw UnsupportedError('Audiobookshelf does not support on-demand episode fetching');
  }

  @override
  Future<PodcastEpisodeFetchStatus> getEpisodeFetchStatus({required String itemId, required String episodeId}) {
    throw UnsupportedError('Audiobookshelf does not support on-demand episode fetching');
  }
}
