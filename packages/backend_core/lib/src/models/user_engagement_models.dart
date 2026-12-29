import 'package:backend_core/src/models/cover_asset.dart';
import 'package:backend_core/src/models/media_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_engagement_models.freezed.dart';
part 'user_engagement_models.g.dart';

@freezed
abstract class ExternalItemRating with _$ExternalItemRating {
  const factory ExternalItemRating({
    required String id,
    required String source,
    required double rating,
    @Default(5) double maxRating,
    int? ratingCount,
    String? url,
    int? updatedAtEpochMs,
  }) = _ExternalItemRating;

  factory ExternalItemRating.fromJson(Map<String, dynamic> json) => _$ExternalItemRatingFromJson(json);
}

@freezed
abstract class ItemRating with _$ItemRating {
  const factory ItemRating({
    required String itemId,
    required num? rating,
    @Default(5) int maxRating,
    String? note,
    @Default(<String, double>{}) Map<String, double> dimensions,
    @Default(<ExternalItemRating>[]) List<ExternalItemRating> externalRatings,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
    MediaItem? item,
  }) = _ItemRating;

  factory ItemRating.fromJson(Map<String, dynamic> json) => _$ItemRatingFromJson(json);
}

@freezed
abstract class PlayQueueEntry with _$PlayQueueEntry {
  const factory PlayQueueEntry({required int position, required String itemId, MediaItem? item}) = _PlayQueueEntry;

  factory PlayQueueEntry.fromJson(Map<String, dynamic> json) => _$PlayQueueEntryFromJson(json);
}

@freezed
abstract class NextItemRecommendation with _$NextItemRecommendation {
  const factory NextItemRecommendation({
    required String source,
    String? itemId,
    MediaItem? item,
    String? workTitle,
    String? seriesName,
    String? seriesPosition,
  }) = _NextItemRecommendation;

  factory NextItemRecommendation.fromJson(Map<String, dynamic> json) => _$NextItemRecommendationFromJson(json);
}

@freezed
abstract class UpcomingRelease with _$UpcomingRelease {
  const factory UpcomingRelease({
    required String id,
    required String kind,
    required String title,
    @Default(<String>[]) List<String> authors,
    String? seriesName,
    String? seriesPosition,
    String? releaseDate,
    CoverAsset? cover,
    String? webUrl,
    String? libraryId,
  }) = _UpcomingRelease;

  factory UpcomingRelease.fromJson(Map<String, dynamic> json) => _$UpcomingReleaseFromJson(json);
}

@freezed
abstract class CalendarFeedStatus with _$CalendarFeedStatus {
  const factory CalendarFeedStatus({@Default(false) bool active, int? createdAtEpochMs, String? feedPath}) =
      _CalendarFeedStatus;

  factory CalendarFeedStatus.fromJson(Map<String, dynamic> json) => _$CalendarFeedStatusFromJson(json);
}

double? averageRating(Iterable<double> scores) {
  if (scores.isEmpty) {
    return null;
  }

  final sum = scores.fold<double>(0, (total, score) => total + score);
  return (sum * 100 / scores.length).round() / 100;
}

extension ItemRatingDisplay on ItemRating {
  double? get displayScore {
    if (dimensions.isNotEmpty) {
      return averageRating(dimensions.values);
    }
    return rating?.toDouble();
  }
}
