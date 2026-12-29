// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_engagement_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExternalItemRating _$ExternalItemRatingFromJson(Map<String, dynamic> json) => _ExternalItemRating(
  id: json['id'] as String,
  source: json['source'] as String,
  rating: (json['rating'] as num).toDouble(),
  maxRating: (json['maxRating'] as num?)?.toDouble() ?? 5,
  ratingCount: (json['ratingCount'] as num?)?.toInt(),
  url: json['url'] as String?,
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$ExternalItemRatingToJson(_ExternalItemRating instance) => <String, dynamic>{
  'id': instance.id,
  'source': instance.source,
  'rating': instance.rating,
  'maxRating': instance.maxRating,
  'ratingCount': instance.ratingCount,
  'url': instance.url,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
};

_ItemRating _$ItemRatingFromJson(Map<String, dynamic> json) => _ItemRating(
  itemId: json['itemId'] as String,
  rating: json['rating'] as num?,
  maxRating: (json['maxRating'] as num?)?.toInt() ?? 5,
  note: json['note'] as String?,
  dimensions:
      (json['dimensions'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toDouble())) ??
      const <String, double>{},
  externalRatings:
      (json['externalRatings'] as List<dynamic>?)
          ?.map((e) => ExternalItemRating.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ExternalItemRating>[],
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
  item: json['item'] == null ? null : MediaItem.fromJson(json['item'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ItemRatingToJson(_ItemRating instance) => <String, dynamic>{
  'itemId': instance.itemId,
  'rating': instance.rating,
  'maxRating': instance.maxRating,
  'note': instance.note,
  'dimensions': instance.dimensions,
  'externalRatings': instance.externalRatings,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
  'item': instance.item,
};

_PlayQueueEntry _$PlayQueueEntryFromJson(Map<String, dynamic> json) => _PlayQueueEntry(
  position: (json['position'] as num).toInt(),
  itemId: json['itemId'] as String,
  item: json['item'] == null ? null : MediaItem.fromJson(json['item'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlayQueueEntryToJson(_PlayQueueEntry instance) => <String, dynamic>{
  'position': instance.position,
  'itemId': instance.itemId,
  'item': instance.item,
};

_NextItemRecommendation _$NextItemRecommendationFromJson(Map<String, dynamic> json) => _NextItemRecommendation(
  source: json['source'] as String,
  itemId: json['itemId'] as String?,
  item: json['item'] == null ? null : MediaItem.fromJson(json['item'] as Map<String, dynamic>),
  workTitle: json['workTitle'] as String?,
  seriesName: json['seriesName'] as String?,
  seriesPosition: json['seriesPosition'] as String?,
);

Map<String, dynamic> _$NextItemRecommendationToJson(_NextItemRecommendation instance) => <String, dynamic>{
  'source': instance.source,
  'itemId': instance.itemId,
  'item': instance.item,
  'workTitle': instance.workTitle,
  'seriesName': instance.seriesName,
  'seriesPosition': instance.seriesPosition,
};

_UpcomingRelease _$UpcomingReleaseFromJson(Map<String, dynamic> json) => _UpcomingRelease(
  id: json['id'] as String,
  kind: json['kind'] as String,
  title: json['title'] as String,
  authors: (json['authors'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  seriesName: json['seriesName'] as String?,
  seriesPosition: json['seriesPosition'] as String?,
  releaseDate: json['releaseDate'] as String?,
  cover: json['cover'] == null ? null : CoverAsset.fromJson(json['cover'] as Map<String, dynamic>),
  webUrl: json['webUrl'] as String?,
  libraryId: json['libraryId'] as String?,
);

Map<String, dynamic> _$UpcomingReleaseToJson(_UpcomingRelease instance) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'title': instance.title,
  'authors': instance.authors,
  'seriesName': instance.seriesName,
  'seriesPosition': instance.seriesPosition,
  'releaseDate': instance.releaseDate,
  'cover': instance.cover,
  'webUrl': instance.webUrl,
  'libraryId': instance.libraryId,
};

_CalendarFeedStatus _$CalendarFeedStatusFromJson(Map<String, dynamic> json) => _CalendarFeedStatus(
  active: json['active'] as bool? ?? false,
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  feedPath: json['feedPath'] as String?,
);

Map<String, dynamic> _$CalendarFeedStatusToJson(_CalendarFeedStatus instance) => <String, dynamic>{
  'active': instance.active,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'feedPath': instance.feedPath,
};
