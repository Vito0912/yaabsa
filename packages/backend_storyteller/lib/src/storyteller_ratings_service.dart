import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_json_helpers.dart';
import 'package:backend_storyteller/src/wire/storyteller_rating_dto.dart';

class StorytellerRatingsService implements BackendRatingsService, BackendDimensionRatings {
  StorytellerRatingsService({required this._client, required this._itemsById});

  final Future<Map<String, MediaItem>> Function(Set<String> ids) _itemsById;

  final BackendDioClient _client;

  @override
  Future<ItemRating?> getRating(String itemId) async {
    try {
      final json = await _client.requestObject<StorytellerRatingDto>(
        '/api/v2/books/${Uri.encodeComponent(itemId)}/rating',
        method: 'GET',
        fromJson: StorytellerRatingDto.fromJson,
        noCache: true,
      );
      return _mapRating(json, fallbackItemId: itemId);
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<ItemRating> setRating({required String itemId, required int rating, String? note}) async {
    final existing = await getRating(itemId);
    return saveReview(itemId, overall: rating.toDouble(), scores: existing?.dimensions ?? const {}, review: note);
  }

  @override
  Future<List<RatingAxis>> axes() async {
    final prefs = await _client.requestObject<StorytellerRatingPreferencesDto>(
      '/api/v2/user/settings',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerRatingPreferencesDto.fromJson,
    );
    final axes = prefs.ratingDimensions;
    if (axes == null) {
      return const [
        (id: 'plot', label: 'Plot'),
        (id: 'personal', label: 'Personal'),
        (id: 'pleasure', label: 'Pleasure'),
        (id: 'purpose', label: 'Purpose'),
        (id: 'prose', label: 'Prose'),
      ];
    }
    return List.unmodifiable(axes.map((axis) => (id: axis.id, label: axis.label)));
  }

  @override
  Future<void> setAxes(List<RatingAxis> axes) async {
    await _client.requestObject<StorytellerRatingPreferencesDto>(
      '/api/v2/user/settings',
      method: 'PUT',
      noCache: true,
      data: {
        'ratingDimensions': [
          for (final axis in axes) {'id': axis.id, 'label': axis.label},
        ],
      },
      fromJson: StorytellerRatingPreferencesDto.fromJson,
    );
  }

  @override
  Future<ItemRating> saveReview(
    String itemId, {
    double? overall,
    required Map<String, double> scores,
    String? review,
  }) async {
    final values = [...scores.values, ?overall];
    if (values.any((value) => !value.isFinite || value < 0 || value > 5) ||
        (values.isEmpty && (review == null || review.trim().isEmpty))) {
      throw const BackendValidationException('Invalid rating');
    }
    final result = await _client.requestObject<StorytellerRatingDto>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}/rating',
      method: 'PUT',
      noCache: true,
      fromJson: StorytellerRatingDto.fromJson,
      data: {'dimensions': scores, if (scores.isEmpty) 'rating': overall, 'review': review},
    );
    return _mapRating(result, fallbackItemId: itemId);
  }

  @override
  Future<void> deleteRating(String itemId) async {
    await _client.request<dynamic>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}/rating',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<void> deleteExternalRating({required String itemId, required String ratingId}) async {
    await _client.request<dynamic>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}/external-ratings/${Uri.encodeComponent(ratingId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<PagedResult<ItemRating>> listRatings({int page = 0, int limit = 50, String? cursor}) async {
    final entries = await _client.requestObjectList<StorytellerRatingDto>(
      '/api/v2/user/ratings',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerRatingDto.fromJson,
    );
    final ratings = entries.where((entry) => entry.bookUuid != null).map(_mapRating).toList(growable: false);
    final slice = PagedResult<ItemRating>.fromSlice(ratings, page: page, limit: limit);
    if (slice.items.isEmpty) {
      return slice;
    }

    final ids = slice.items.map((rating) => rating.itemId).toSet();
    final items = await _itemsById(ids);
    return slice.map((rating) => rating.copyWith(item: items[rating.itemId]));
  }

  ItemRating _mapRating(StorytellerRatingDto dto, {String fallbackItemId = ''}) {
    final dimensions = <String, double>{
      for (final entry in dto.dimensions?.entries ?? const <MapEntry<String, double>>[])
        if (entry.key.trim().isNotEmpty && entry.value.isFinite) entry.key.trim(): entry.value.clamp(0.0, 5.0),
    };

    return ItemRating(
      itemId: dto.bookUuid ?? fallbackItemId,
      rating: dto.rating,
      note: dto.review,
      dimensions: dimensions,
      updatedAtEpochMs: storytellerParseEpochMs(dto.updatedAt) ?? storytellerParseEpochMs(dto.createdAt),
    );
  }
}

class StorytellerItemManagementService implements BackendItemManagementService {
  StorytellerItemManagementService({required this._client, required this._onItemDeleted});

  final BackendDioClient _client;
  final void Function() _onItemDeleted;

  @override
  Future<void> deleteItem(String itemId, {bool hardDelete = false}) async {
    await _client.request<dynamic>('/api/v2/books/${Uri.encodeComponent(itemId)}', method: 'DELETE', noCache: true);
    _onItemDeleted();
  }
}
