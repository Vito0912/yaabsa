enum AppDeepLinkKind { page, library, item, collection, playlist, series, author, narrator }

class AppDeepLink {
  const AppDeepLink({
    required this.kind,
    required this.destination,
    this.libraryId,
    this.episodeId,
    this.query,
    this.play = false,
  });

  final AppDeepLinkKind kind;
  final String destination;
  final String? libraryId;
  final String? episodeId;
  final String? query;
  final bool play;

  static const pages = <String, String>{
    'home': '/',
    'shelf': '/shelf',
    'library': '/library',
    'collections': '/collections',
    'playlists': '/playlists',
    'series': '/series',
    'authors': '/authors',
    'narrators': '/narrators',
    'latest-episodes': '/latest-episodes',
    'downloads': '/downloads',
    'stats': '/stats',
    'search': '/search',
    'settings': '/?tab=settings',
    'player': '/player',
  };

  static final _identifier = RegExp(r'^[A-Za-z0-9_-]{1,256}$');
  static final _controlCharacters = RegExp(r'[\x00-\x1f\x7f]');

  static bool _validIdentifier(String value) {
    final match = _identifier.matchAsPrefix(value);
    return match != null && match.end == value.length;
  }

  static AppDeepLink? parse(Uri uri) {
    if (uri.toString().length > 4096 ||
        uri.scheme != 'yaabsa' ||
        uri.userInfo.isNotEmpty ||
        uri.hasPort ||
        uri.hasFragment) {
      return null;
    }

    try {
      return _parseDestination(uri);
    } on FormatException {
      return null;
    }
  }

  static AppDeepLink? _parseDestination(Uri uri) {
    final parameters = uri.queryParametersAll;
    for (final entry in parameters.entries) {
      if (entry.value.length != 1 || !const {'libraryId', 'episodeId', 'q'}.contains(entry.key)) {
        return null;
      }
    }

    final libraryId = uri.queryParameters['libraryId'];
    final episodeId = uri.queryParameters['episodeId'];
    final query = uri.queryParameters['q'];
    if ((libraryId != null && !_validIdentifier(libraryId)) ||
        (episodeId != null && !_validIdentifier(episodeId)) ||
        (query != null && (query.length > 512 || _controlCharacters.hasMatch(query)))) {
      return null;
    }

    final segments = uri.pathSegments.toList();
    if (segments.isNotEmpty && segments.last.isEmpty) {
      segments.removeLast();
    }
    final host = uri.host;
    String? page;
    if (host == 'page' && segments.length == 1) {
      page = segments.single;
    } else if (segments.isEmpty && pages.containsKey(host)) {
      page = host;
    }

    if (page != null) {
      final location = pages[page];
      if (location == null || episodeId != null || (query != null && page != 'search')) {
        return null;
      }

      return AppDeepLink(kind: AppDeepLinkKind.page, destination: location, libraryId: libraryId, query: query);
    }

    if (segments.length != 1 || query != null) {
      return null;
    }

    final kind = switch (host) {
      'library' => AppDeepLinkKind.library,
      'item' || 'play' => AppDeepLinkKind.item,
      'collection' => AppDeepLinkKind.collection,
      'playlist' => AppDeepLinkKind.playlist,
      'series' => AppDeepLinkKind.series,
      'author' => AppDeepLinkKind.author,
      'narrator' => AppDeepLinkKind.narrator,
      _ => null,
    };
    if (kind == null || (episodeId != null && kind != AppDeepLinkKind.item)) {
      return null;
    }

    final destination = segments.single;
    if (kind == AppDeepLinkKind.narrator) {
      if (destination.trim().isEmpty ||
          destination.length > 256 ||
          destination == '.' ||
          destination == '..' ||
          destination.contains(RegExp(r'[/\\?#%]')) ||
          _controlCharacters.hasMatch(destination)) {
        return null;
      }
    } else if (!_validIdentifier(destination)) {
      return null;
    }

    if (kind == AppDeepLinkKind.library && libraryId != null && libraryId != destination) {
      return null;
    }

    return AppDeepLink(
      kind: kind,
      destination: destination,
      libraryId: libraryId,
      episodeId: episodeId,
      play: host == 'play',
    );
  }
}
