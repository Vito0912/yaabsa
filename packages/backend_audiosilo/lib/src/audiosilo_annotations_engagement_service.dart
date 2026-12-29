import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_engagement_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloRatingsService implements BackendRatingsService {
  AudioSiloRatingsService({
    required this._client,
    required this._coverResolver,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final AudioSiloCoverResolver _coverResolver;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<ItemRating?> getRating(String itemId) async {
    final ref = requireAudioSiloRef(itemId);
    final response = await _client.requestObject<AudioSiloRatingResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/rating',
      method: 'GET',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      fromJson: AudioSiloRatingResponseDto.fromJson,
      noCache: true,
    );

    final ratingNode = response.rating;
    if (ratingNode == null) {
      return null;
    }

    return _parseRating(ratingNode, fallbackItemId: itemId);
  }

  @override
  Future<ItemRating> setRating({required String itemId, required int rating, String? note}) async {
    final ref = requireAudioSiloRef(itemId);
    final response = await _client.requestObject<AudioSiloRatingResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/rating',
      method: 'PUT',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: <String, dynamic>{'rating': rating, 'note': ?note},
      fromJson: AudioSiloRatingResponseDto.fromJson,
      noCache: true,
    );

    final ratingNode = response.rating;
    if (ratingNode == null) {
      throw const BackendServerException('AudioSilo rating response missing rating');
    }

    return _parseRating(ratingNode, fallbackItemId: itemId);
  }

  @override
  Future<void> deleteRating(String itemId) async {
    final ref = requireAudioSiloRef(itemId);
    await _client.request<dynamic>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/rating',
      method: 'DELETE',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      noCache: true,
    );
  }

  @override
  Future<void> deleteExternalRating({required String itemId, required String ratingId}) {
    throw const BackendUnsupportedException('AudioSilo does not support external ratings');
  }

  @override
  Future<PagedResult<ItemRating>> listRatings({int page = 0, int limit = 50, String? cursor}) async {
    final response = await _client.requestObject<AudioSiloRatingsDto>(
      '/api/v1/me/ratings',
      method: 'GET',
      fromJson: AudioSiloRatingsDto.fromJson,
      noCache: true,
    );

    final ratings = <ItemRating>[];
    for (final dto in response.ratings) {
      ratings.add(_parseRating(dto));
    }

    return PagedResult.fromSlice(ratings, page: page, limit: limit);
  }

  ItemRating _parseRating(AudioSiloRatingDto map, {String? fallbackItemId}) {
    final libraryId = map.libraryId;
    final relPath = map.path;
    final itemId = (libraryId != null && relPath != null)
        ? AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath)
        : (fallbackItemId ?? '');

    final item = parseMediaItemFromBook(
      map.book,
      coverResolver: _coverResolver,
      baseUrlProvider: _baseUrlProvider,
      authHeadersProvider: _authHeadersProvider,
      fallbackLibraryId: libraryId,
      fallbackRelPath: relPath,
    );

    return ItemRating(
      itemId: itemId,
      rating: map.rating ?? 0,
      maxRating: 5,
      note: map.note,
      createdAtEpochMs: parseIsoEpochMs(map.createdAt),
      updatedAtEpochMs: parseIsoEpochMs(map.updatedAt),
      item: item,
    );
  }
}

class AudioSiloFavouritesService implements BackendFavouritesService {
  AudioSiloFavouritesService({required this._client, required this._coverResolver});

  final BackendDioClient _client;
  final AudioSiloCoverResolver _coverResolver;

  @override
  Future<PagedResult<MediaItem>> listFavourites({int page = 0, int limit = 50, String? cursor}) async {
    final response = await _client.requestObject<AudioSiloFavouritesDto>(
      '/api/v1/me/favourites',
      method: 'GET',
      fromJson: AudioSiloFavouritesDto.fromJson,
      noCache: true,
    );

    final items = mapAudioSiloFavourites(response.favourites, coverResolver: _coverResolver);
    return PagedResult.fromSlice(items, page: page, limit: limit);
  }

  @override
  Future<void> addFavourite(String itemId) async {
    final ref = requireAudioSiloRef(itemId);
    await _client.request<dynamic>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/favourites',
      method: 'POST',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      noCache: true,
    );
  }

  @override
  Future<void> removeFavourite(String itemId) async {
    final ref = requireAudioSiloRef(itemId);
    await _client.request<dynamic>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/favourites',
      method: 'DELETE',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      noCache: true,
    );
  }
}
