import 'package:backend_core/src/identity/backend_type_id.dart';
import 'package:backend_core/src/models/cover_asset.dart';
import 'package:backend_core/src/models/media_kind.dart';
import 'package:backend_core/src/models/media_track.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_item.freezed.dart';
part 'media_item.g.dart';

enum ItemAvailabilityStatus { available, missing, invalid }

@freezed
abstract class PersonReference with _$PersonReference {
  const factory PersonReference({String? id, required String name}) = _PersonReference;

  factory PersonReference.fromJson(Map<String, dynamic> json) => _$PersonReferenceFromJson(json);
}

@freezed
abstract class SeriesReference with _$SeriesReference {
  const factory SeriesReference({String? id, required String name, String? sequence}) = _SeriesReference;

  factory SeriesReference.fromJson(Map<String, dynamic> json) => _$SeriesReferenceFromJson(json);
}

@freezed
abstract class SeriesGroupSummary with _$SeriesGroupSummary {
  const factory SeriesGroupSummary({
    required String id,
    required String name,
    @Default(0) int itemCount,
    @Default(<String>[]) List<String> itemIds,
    String? sequenceRange,
  }) = _SeriesGroupSummary;

  factory SeriesGroupSummary.fromJson(Map<String, dynamic> json) => _$SeriesGroupSummaryFromJson(json);
}

@freezed
abstract class MediaItem with _$MediaItem {
  const MediaItem._();

  const factory MediaItem({
    required String id,
    required String libraryId,
    required String backendType,
    required MediaKind kind,
    @Default(<MediaFacet>{}) Set<MediaFacet> facets,
    required String title,
    String? subtitle,
    @Default(<PersonReference>[]) List<PersonReference> creators,
    @Default(<PersonReference>[]) List<PersonReference> narrators,
    @Default(<SeriesReference>[]) List<SeriesReference> series,
    SeriesGroupSummary? seriesGroup,
    String? description,
    String? language,
    String? publisher,
    String? publishedYear,
    @Default(<String>[]) List<String> genres,
    @Default(<String>[]) List<String> tags,
    double? durationSeconds,
    int? sizeBytes,
    int? addedAtEpochMs,
    int? updatedAtEpochMs,
    int? fileCreatedAtEpochMs,
    int? fileModifiedAtEpochMs,
    @Default(ItemAvailabilityStatus.available) ItemAvailabilityStatus availability,
    String? availabilityMessage,
    String? coverVersion,
    CoverAsset? cover,
    String? workId,
    bool? isAbridged,
    @Default(false) bool hasGeneratedCompanion,
    String? readAlongState,
    AudioFacetDetails? audio,
    EbookFacetDetails? ebook,
    PodcastFacetDetails? podcast,
    MusicFacetDetails? music,
    VideoFacetDetails? video,
  }) = _MediaItem;

  factory MediaItem.fromJson(Map<String, dynamic> json) => _$MediaItemFromJson(json);

  bool get hasAudio => facets.contains(MediaFacet.audio);
  bool get hasEbook => facets.contains(MediaFacet.ebook);
  bool get hasVideo => facets.contains(MediaFacet.video);
  bool get isHybridAudiobookEbook => hasAudio && hasEbook;
  bool get hasIssue => availability != ItemAvailabilityStatus.available;

  SeriesReference? get primarySeries => series.isEmpty ? null : series.first;
  String? get creatorDisplay => creators.isEmpty ? null : creators.map((entry) => entry.name).join(', ');
  String? get narratorDisplay => narrators.isEmpty ? null : narrators.map((entry) => entry.name).join(', ');
  BackendTypeId get backendTypeId => BackendTypeId(backendType);
}

@freezed
abstract class AudioFacetDetails with _$AudioFacetDetails {
  const factory AudioFacetDetails({
    required double durationSeconds,
    @Default(0) int trackCount,
    @Default(<MediaTrack>[]) List<MediaTrack> tracks,
    @Default(<MediaChapter>[]) List<MediaChapter> chapters,
    String? codec,
  }) = _AudioFacetDetails;

  factory AudioFacetDetails.fromJson(Map<String, dynamic> json) => _$AudioFacetDetailsFromJson(json);
}

@freezed
abstract class EbookFacetDetails with _$EbookFacetDetails {
  const factory EbookFacetDetails({required String format, String? fileId, int? sizeBytes}) = _EbookFacetDetails;

  factory EbookFacetDetails.fromJson(Map<String, dynamic> json) => _$EbookFacetDetailsFromJson(json);
}

@freezed
abstract class PodcastFacetDetails with _$PodcastFacetDetails {
  const factory PodcastFacetDetails({
    @Default(0) int episodeCount,
    String? feedUrl,
    @Default(<PodcastEpisodeItem>[]) List<PodcastEpisodeItem> episodes,
  }) = _PodcastFacetDetails;

  factory PodcastFacetDetails.fromJson(Map<String, dynamic> json) => _$PodcastFacetDetailsFromJson(json);
}

@freezed
abstract class PodcastEpisodeItem with _$PodcastEpisodeItem {
  const factory PodcastEpisodeItem({
    required String id,
    required String itemId,
    required String title,
    String? subtitle,
    String? description,
    double? durationSeconds,
    int? publishedAtEpochMs,
    String? season,
    String? episodeNumber,
  }) = _PodcastEpisodeItem;

  factory PodcastEpisodeItem.fromJson(Map<String, dynamic> json) => _$PodcastEpisodeItemFromJson(json);
}

@freezed
abstract class MusicFacetDetails with _$MusicFacetDetails {
  const factory MusicFacetDetails({
    String? albumName,
    int? trackNumber,
    int? discNumber,
    @Default(<MediaTrack>[]) List<MediaTrack> tracks,
  }) = _MusicFacetDetails;

  factory MusicFacetDetails.fromJson(Map<String, dynamic> json) => _$MusicFacetDetailsFromJson(json);
}

@freezed
abstract class VideoFacetDetails with _$VideoFacetDetails {
  const factory VideoFacetDetails({double? durationSeconds, int? width, int? height, String? containerFormat}) =
      _VideoFacetDetails;

  factory VideoFacetDetails.fromJson(Map<String, dynamic> json) => _$VideoFacetDetailsFromJson(json);
}
