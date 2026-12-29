import 'package:backend_abs/src/abs_catalog_cache.dart';
import 'package:backend_abs/src/mappers/abs_item_mapper.dart';
import 'package:backend_abs/src/wire/abs_optional_dtos.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

export 'package:backend_abs/src/abs_collections_service.dart';

typedef _Playlist = ({MediaPlaylist summary, List<MediaPlaylistEntry> entries});

class AbsPlaylistsService implements BackendPlaylistsService {
  AbsPlaylistsService({required this._client, required this._coverResolver});

  final BackendDioClient _client;
  final AbsCoverResolver _coverResolver;
  final _playlists = AbsCatalogCache<String, _Playlist>();

  @override
  Future<PagedResult<MediaPlaylist>> listPlaylists(
    String libraryId, {
    int page = 0,
    int limit = 50,
    bool forceRefresh = false,
  }) async {
    final dto = await _client.requestObject<AbsPlaylistsResponseDto>(
      '/api/libraries/${Uri.encodeComponent(libraryId)}/playlists',
      method: 'GET',
      fromJson: AbsPlaylistsResponseDto.fromJson,
      queryParameters: {'page': page, 'limit': limit},
      cacheBucket: CacheBucket.playlists,
      noCache: forceRefresh,
      fallbackOnNetworkErrorOnly: true,
      extra: forceRefresh ? const {'skipCacheOnError': true} : null,
    );

    final summaries = <MediaPlaylist>[];
    final entries = dto.results.isEmpty ? dto.playlists : dto.results;
    for (final entry in entries) {
      final playlist = _mapPlaylist(entry, libraryId: libraryId);
      _playlists.put(playlist.summary.id, playlist);
      summaries.add(playlist.summary);
    }

    return _listPage(summaries, page: page, limit: dto.limit ?? limit, total: dto.total);
  }

  @override
  Future<MediaPlaylist> getPlaylist(String playlistId, {bool forceRefresh = false, Future<void>? cancelled}) async {
    final playlist = await _loadPlaylist(playlistId, forceRefresh: forceRefresh, cancelled: cancelled);
    return playlist.summary;
  }

  @override
  Future<List<MediaPlaylistEntry>> getPlaylistEntries(String playlistId, {bool forceRefresh = false}) async {
    final playlist = await _loadPlaylist(playlistId, forceRefresh: forceRefresh);
    return playlist.entries;
  }

  Future<_Playlist> _loadPlaylist(String playlistId, {required bool forceRefresh, Future<void>? cancelled}) {
    return _playlists.load(playlistId, () async {
      final dto = await _client.requestObject<AbsPlaylistDto>(
        '/api/playlists/${Uri.encodeComponent(playlistId)}',
        method: 'GET',
        fromJson: AbsPlaylistDto.fromJson,
        cacheBucket: CacheBucket.playlists,
        cancelToken: BackendDioClient.cancelTokenFor(cancelled),
        extra: forceRefresh ? const {'skipCacheOnError': true} : null,
        noCache: forceRefresh,
        fallbackOnNetworkErrorOnly: true,
      );
      return _mapPlaylist(dto);
    }, forceRefresh: forceRefresh);
  }

  @override
  void invalidatePlaylist(String playlistId) => _playlists.invalidate(playlistId);

  void clear() => _playlists.clear();

  _Playlist _mapPlaylist(AbsPlaylistDto dto, {String? libraryId}) {
    final entries = List<MediaPlaylistEntry>.unmodifiable(
      dto.items.indexed.map((entry) => _mapEntry(entry.$2, position: entry.$1)),
    );
    final preview = <MediaPlaylistEntry>[];
    final seen = <String>{};
    for (final entry in entries) {
      if (seen.add(entry.itemId)) {
        preview.add(entry);
      }
      if (preview.length == 5) {
        break;
      }
    }

    return (
      summary: MediaPlaylist(
        id: dto.id ?? '',
        name: dto.name ?? '',
        libraryId: dto.libraryId ?? libraryId,
        ownerId: dto.userId,
        description: dto.description,
        itemCount: entries.length,
        previewCovers: preview.map((entry) => entry.item?.cover).whereType<CoverAsset>().toList(growable: false),
        previewItemIds: preview.map((entry) => entry.itemId).toList(growable: false),
        createdAtEpochMs: dto.createdAt,
        updatedAtEpochMs: dto.lastUpdate,
      ),
      entries: entries,
    );
  }

  MediaPlaylistEntry _mapEntry(AbsPlaylistItemDto dto, {required int position}) {
    final itemId = dto.itemId ?? dto.libraryItem?.id ?? '';
    final itemDto = dto.libraryItem;
    final item = itemDto == null ? null : mapAbsLibraryItemDto(itemDto, coverResolver: _coverResolver);
    final episodeId = dto.episodeId;
    final episodeDto = dto.episode;
    final episode = episodeDto == null
        ? item?.podcast?.episodes.where((episode) => episode.id == episodeId).firstOrNull
        : mapAbsEpisodeDto(episodeDto, itemId: itemId);

    return MediaPlaylistEntry(position: position, itemId: itemId, episodeId: episodeId, item: item, episode: episode);
  }
}

PagedResult<T> _listPage<T>(List<T> items, {required int page, required int limit, required int? total}) {
  return PagedResult<T>.fromOffsetPage(items: items, page: page, limit: limit, totalCount: total ?? items.length);
}
