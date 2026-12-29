import 'package:backend_core/src/models/cover_asset.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'podcast_models.freezed.dart';
part 'podcast_models.g.dart';

@freezed
abstract class PodcastShowSummary with _$PodcastShowSummary {
  const factory PodcastShowSummary({
    required String id,
    required String libraryId,
    required String title,
    String? author,
    String? description,
    String? feedUrl,
    CoverAsset? cover,
    @Default(0) int episodeCount,
    @Default(false) bool isFollowed,
  }) = _PodcastShowSummary;

  factory PodcastShowSummary.fromJson(Map<String, dynamic> json) => _$PodcastShowSummaryFromJson(json);
}

@freezed
abstract class PodcastDiscoveryResult with _$PodcastDiscoveryResult {
  const factory PodcastDiscoveryResult({
    required String title,
    String? author,
    required String feedUrl,
    String? description,
    String? artworkUrl,
    @Default(<String>[]) List<String> genres,
  }) = _PodcastDiscoveryResult;

  factory PodcastDiscoveryResult.fromJson(Map<String, dynamic> json) => _$PodcastDiscoveryResultFromJson(json);
}

@freezed
abstract class PodcastFollowRequest with _$PodcastFollowRequest {
  const factory PodcastFollowRequest({
    required String id,
    String? libraryId,
    required String state,
    required String feedUrl,
    String? title,
    @Default(false) bool isPrivate,
    String? showPath,
    String? errorMessage,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) = _PodcastFollowRequest;

  factory PodcastFollowRequest.fromJson(Map<String, dynamic> json) => _$PodcastFollowRequestFromJson(json);
}

@freezed
abstract class PodcastEpisodeFetchStatus with _$PodcastEpisodeFetchStatus {
  const factory PodcastEpisodeFetchStatus({required String state, String? errorMessage, double? progress}) =
      _PodcastEpisodeFetchStatus;

  factory PodcastEpisodeFetchStatus.fromJson(Map<String, dynamic> json) => _$PodcastEpisodeFetchStatusFromJson(json);
}
