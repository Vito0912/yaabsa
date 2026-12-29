import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/util/app_deep_link.dart';

class ResolvedAppLink {
  const ResolvedAppLink({required this.location, this.libraries, this.library, this.item, this.episode});

  final String location;
  final List<MediaLibrary>? libraries;
  final MediaLibrary? library;
  final MediaItem? item;
  final PodcastEpisodeItem? episode;
}

class AppLinkResolver {
  const AppLinkResolver(this.backend);

  final MediaBackend backend;

  Future<ResolvedAppLink> resolve(
    AppDeepLink link, {
    required Future<void> cancelled,
    String? selectedLibraryId,
  }) async {
    String? libraryId = link.libraryId;
    MediaItem? item;
    PodcastEpisodeItem? episode;
    String location;

    switch (link.kind) {
      case AppDeepLinkKind.item:
        item = await backend.libraries.getItemDetails(link.destination, forceRefresh: true, cancelled: cancelled);
        if (item.id != link.destination || item.libraryId.isEmpty) {
          throw const FormatException('Item unavailable');
        }
        libraryId = _resolveLibraryId(libraryId, item.libraryId);
        if (link.episodeId != null) {
          episode = item.podcast?.episodes.where((entry) => entry.id == link.episodeId).firstOrNull;
          if (episode == null || episode.itemId != item.id) {
            throw const FormatException('Episode unavailable');
          }
        }
        if (link.play && ((item.kind == MediaKind.podcast && episode == null) || !item.hasAudio)) {
          throw const FormatException('Playback target unavailable');
        }

        location = Uri(
          path: '/item/${item.id}',
          queryParameters: {if (episode != null) 'episodeId': episode.id},
        ).toString();
      case AppDeepLinkKind.collection:
        final collection = await backend.collections?.getCollection(
          link.destination,
          forceRefresh: true,
          cancelled: cancelled,
        );
        if (collection == null || collection.id != link.destination) {
          throw const FormatException('Collection unavailable');
        }
        libraryId = _resolveLibraryId(libraryId, collection.libraryId);
        location = '/collection/${collection.id}';
      case AppDeepLinkKind.playlist:
        final playlist = await backend.playlists?.getPlaylist(
          link.destination,
          forceRefresh: true,
          cancelled: cancelled,
        );
        if (playlist == null || playlist.id != link.destination) {
          throw const FormatException('Playlist unavailable');
        }
        libraryId = _resolveLibraryId(libraryId, playlist.libraryId);
        location = '/playlist/${playlist.id}';
      case AppDeepLinkKind.author:
        final authors = backend.authorDetails;
        if (authors case BackendAuthorLibraryService service) {
          final owner = await service.resolveAuthorLibrary(link.destination, cancelled: cancelled);
          libraryId = _resolveLibraryId(libraryId, owner);
        } else if (!backend.capabilities.browse.supportsAuthors || backend.catalogEntities == null) {
          throw const FormatException('Author unavailable');
        }
        location = '/author/${link.destination}';
      case AppDeepLinkKind.library:
        libraryId = link.destination;
        location = '/library';
      case AppDeepLinkKind.series:
        location = '/series/${link.destination}';
      case AppDeepLinkKind.narrator:
        location = Uri(pathSegments: ['', 'narrator', link.destination]).toString();
      case AppDeepLinkKind.page:
        location = link.destination;
        if (link.query != null) {
          location = Uri(path: '/search', queryParameters: {'q': link.query}).toString();
        }
        if (libraryId == null && const {'/', '/downloads', '/stats', '/player', '/?tab=settings'}.contains(location)) {
          return ResolvedAppLink(location: location);
        }
    }

    final libraries = await backend.libraries.listLibraries(forceRefresh: true, cancelled: cancelled);
    if (libraries.isEmpty) {
      throw const FormatException('Libraries unavailable');
    }

    final requestedId = libraryId ?? selectedLibraryId;
    MediaLibrary? library = libraries.where((entry) => entry.id == requestedId).firstOrNull;
    if (library == null && libraryId == null) {
      library = libraries.first;
    }
    if (library == null) {
      throw const FormatException('Library unavailable');
    }

    if (link.kind == AppDeepLinkKind.collection || link.kind == AppDeepLinkKind.playlist) {
      location = Uri(path: location, queryParameters: {'libraryId': library.id}).toString();
    }

    return ResolvedAppLink(
      location: location,
      libraries: List.unmodifiable(libraries),
      library: library,
      item: item,
      episode: episode,
    );
  }

  String? _resolveLibraryId(String? requested, String? actual) {
    if (actual == null) {
      return requested;
    }
    if (requested != null && requested != actual) {
      throw const FormatException('Library mismatch');
    }
    return actual;
  }
}
