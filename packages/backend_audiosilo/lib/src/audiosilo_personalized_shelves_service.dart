import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/audiosilo_library_service.dart';
import 'package:backend_audiosilo/src/audiosilo_progress_sync_service.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_engagement_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloPersonalizedShelvesService implements BackendPersonalizedShelvesService {
  AudioSiloPersonalizedShelvesService({
    required this._client,
    required this._libraries,
    required this._progress,
    required this._coverResolver,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final AudioSiloLibraryService _libraries;
  final AudioSiloProgressSyncService _progress;
  final AudioSiloCoverResolver _coverResolver;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<List<ListeningItem>> continueListening({required int limit, Future<void>? cancelled}) async {
    final items = await _fetchContinueListening(libraryId: '', limit: limit, forceRefresh: true, cancelled: cancelled);
    return [for (final item in items) (item: item, episodeId: null)];
  }

  @override
  Future<List<ShelfSection>> fetchShelves(String libraryId, {int limit = 15, bool forceRefresh = false}) async {
    final safeLimit = limit.clamp(1, 50);

    final continueListeningFuture = _fetchContinueListening(
      libraryId: libraryId,
      limit: safeLimit,
      forceRefresh: forceRefresh,
    );
    final recentFuture = _fetchRecentBooks(libraryId: libraryId, limit: safeLimit, forceRefresh: forceRefresh);
    final favouritesFuture = _fetchFavourites(libraryId: libraryId, limit: safeLimit, forceRefresh: forceRefresh);

    final results = await Future.wait<List<MediaItem>>(<Future<List<MediaItem>>>[
      continueListeningFuture,
      recentFuture,
      favouritesFuture,
    ]);

    final continueListening = results[0];
    final recentItems = results[1];
    final favouriteItems = results[2];

    final shelves = <ShelfSection>[];
    if (continueListening.isNotEmpty) {
      shelves.add(
        ShelfSection(id: 'continue-listening', label: 'Continue Listening', type: 'book', items: continueListening),
      );
    }

    if (recentItems.isNotEmpty) {
      shelves.add(ShelfSection(id: 'recently-added', label: 'Recently Added', type: 'book', items: recentItems));
    }

    if (favouriteItems.isNotEmpty) {
      shelves.add(ShelfSection(id: 'favourites', label: 'Favourites', type: 'book', items: favouriteItems));
    }

    return shelves;
  }

  Future<List<MediaItem>> _fetchContinueListening({
    Future<void>? cancelled,
    required String libraryId,
    required int limit,
    required bool forceRefresh,
  }) async {
    try {
      final progress = await _progress.fetchProgressDtos(forceRefresh: forceRefresh, cancelled: cancelled);

      final inProgress = progress.where((entry) {
        final entryLibraryId = entry.libraryId ?? '';
        final relPath = entry.path ?? '';
        if (relPath.isEmpty || entryLibraryId.isEmpty) {
          return false;
        }

        if (libraryId.isNotEmpty && entryLibraryId != libraryId) {
          return false;
        }

        return !entry.finished && entry.position > 0;
      }).toList();

      inProgress.sort((left, right) {
        final rightTime = parseIsoEpochMs(right.updatedAt) ?? 0;
        final leftTime = parseIsoEpochMs(left.updatedAt) ?? 0;
        return rightTime.compareTo(leftTime);
      });

      final targetEntries = inProgress.take(limit).toList(growable: false);
      if (targetEntries.isEmpty) {
        return const <MediaItem>[];
      }

      final fetched = await Future.wait<MediaItem?>(
        targetEntries.map((entry) async {
          final itemId = AudioSiloIdCodec.encode(libraryId: entry.libraryId!, relPath: entry.path!);
          try {
            return await _libraries.getItemDetails(itemId, forceRefresh: forceRefresh, cancelled: cancelled);
          } on BackendNotFoundException {
            return null;
          } on BackendForbiddenException {
            return null;
          }
        }),
      );

      return List<MediaItem>.unmodifiable(fetched.whereType<MediaItem>());
    } on BackendException {
      return const <MediaItem>[];
    }
  }

  Future<List<MediaItem>> _fetchRecentBooks({
    required String libraryId,
    required int limit,
    required bool forceRefresh,
  }) async {
    final dto = await _client.requestObject<AudioSiloBooksResponseDto>(
      '/api/v1/books/recent',
      method: 'GET',
      queryParameters: <String, dynamic>{'limit': limit},
      fromJson: AudioSiloBooksResponseDto.fromJson,
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );

    final items = <MediaItem>[];
    for (final book in dto.books) {
      final mapped = mapAudioSiloBookDto(
        book,
        coverResolver: _coverResolver,
        baseUrlProvider: _baseUrlProvider,
        authHeadersProvider: _authHeadersProvider,
      );
      if (libraryId.isEmpty || mapped.libraryId == libraryId) {
        items.add(mapped);
      }
    }

    return items;
  }

  Future<List<MediaItem>> _fetchFavourites({
    required String libraryId,
    required int limit,
    required bool forceRefresh,
  }) async {
    try {
      final json = await _client.requestObject<AudioSiloFavouritesDto>(
        '/api/v1/me/favourites',
        method: 'GET',
        fromJson: AudioSiloFavouritesDto.fromJson,
        noCache: forceRefresh,
      );

      return mapAudioSiloFavourites(
        json.favourites,
        coverResolver: _coverResolver,
        libraryFilter: libraryId,
        limit: limit,
      );
    } on BackendException {
      return const <MediaItem>[];
    }
  }
}
