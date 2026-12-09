import 'package:dio/dio.dart';
import 'package:yaabsa/api/library/library.dart';
import 'package:yaabsa/api/library_items/episode.dart';
import 'package:yaabsa/api/library_items/library_item.dart';
import 'package:yaabsa/api/routes/abs_api.dart';
import 'package:yaabsa/util/app_deep_link.dart';

class ResolvedAppLink {
  const ResolvedAppLink({required this.location, this.libraries, this.library, this.item, this.episode});

  final String location;
  final List<Library>? libraries;
  final Library? library;
  final LibraryItem? item;
  final Episode? episode;
}

class AppLinkResolver {
  const AppLinkResolver(this.api);

  final ABSApi api;
  static const _fresh = {'noCache': true, 'skipCacheOnError': true};

  Future<ResolvedAppLink> resolve(
    AppDeepLink link, {
    required CancelToken cancelToken,
    String? selectedLibraryId,
  }) async {
    String? libraryId = link.libraryId;
    LibraryItem? item;
    Episode? episode;
    String location;

    switch (link.kind) {
      case AppDeepLinkKind.item:
        final response = await api.getLibraryItemApi().getLibraryItem(
          itemId: link.destination,
          cancelToken: cancelToken,
          extra: _fresh,
        );
        item = response.data;
        if (item == null || item.id != link.destination || item.libraryId == null) {
          throw const FormatException('Item unavailable');
        }

        libraryId = _resolveLibraryId(link.libraryId, item.libraryId!);
        if (link.episodeId != null) {
          episode = item.media?.podcastMedia?.episodes?.where((entry) => entry.id == link.episodeId).firstOrNull;
          if (episode == null || episode.libraryItemId != item.id) {
            throw const FormatException('Episode unavailable');
          }
        }
        final hasPlayableMedia = item.media?.hasAudio == true;
        if (link.play && ((item.mediaType == 'podcast' && episode == null) || !hasPlayableMedia)) {
          throw const FormatException('Playback target unavailable');
        }

        location = Uri(
          path: '/item/${item.id}',
          queryParameters: {if (episode != null) 'episodeId': episode.id},
        ).toString();
      case AppDeepLinkKind.collection:
        final response = await api.getListApi().getCollection(
          link.destination,
          cancelToken: cancelToken,
          extra: _fresh,
        );
        final collection = response.data;
        if (collection == null || collection.id != link.destination) {
          throw const FormatException('Collection unavailable');
        }
        libraryId = _resolveLibraryId(link.libraryId, collection.libraryId);
        location = Uri(path: '/collection/${collection.id}', queryParameters: {'libraryId': libraryId}).toString();
      case AppDeepLinkKind.playlist:
        final response = await api.getListApi().getPlaylist(link.destination, cancelToken: cancelToken, extra: _fresh);
        final playlist = response.data;
        if (playlist == null || playlist.id != link.destination) {
          throw const FormatException('Playlist unavailable');
        }
        libraryId = _resolveLibraryId(link.libraryId, playlist.libraryId);
        location = Uri(path: '/playlist/${playlist.id}', queryParameters: {'libraryId': libraryId}).toString();
      case AppDeepLinkKind.author:
        final response = await api.getLibraryApi().getAuthorById(
          link.destination,
          cancelToken: cancelToken,
          extra: _fresh,
        );
        final author = response.data;
        if (author == null || author.id != link.destination) {
          throw const FormatException('Author unavailable');
        }
        libraryId = _resolveLibraryId(link.libraryId, author.libraryId);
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

    final response = await api.getLibraryApi().getLibraries(cancelToken: cancelToken, extra: _fresh);
    final libraries = response.data?.libraries;
    if (libraries == null || libraries.isEmpty) {
      throw const FormatException('Libraries unavailable');
    }

    final requestedId = libraryId ?? selectedLibraryId;
    Library? library = libraries.where((entry) => entry.id == requestedId).firstOrNull;
    if (library == null && libraryId == null) {
      library = libraries.first;
    }
    if (library == null) {
      throw const FormatException('Library unavailable');
    }

    return ResolvedAppLink(
      location: location,
      libraries: List.unmodifiable(libraries),
      library: library,
      item: item,
      episode: episode,
    );
  }

  String _resolveLibraryId(String? requested, String actual) {
    if (requested != null && requested != actual) {
      throw const FormatException('Library mismatch');
    }
    return actual;
  }
}
