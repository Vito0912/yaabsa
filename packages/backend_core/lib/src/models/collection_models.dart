import 'package:backend_core/src/models/cover_asset.dart';
import 'package:backend_core/src/models/media_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

export 'package:backend_core/src/models/stats_models.dart' show ListeningStatItem, ListeningStatsSummary;

part 'collection_models.freezed.dart';
part 'collection_models.g.dart';

@freezed
abstract class ShareTargetUser with _$ShareTargetUser {
  const factory ShareTargetUser({required String id, required String username}) = _ShareTargetUser;

  factory ShareTargetUser.fromJson(Map<String, dynamic> json) => _$ShareTargetUserFromJson(json);
}

@freezed
abstract class MediaCollection with _$MediaCollection {
  const factory MediaCollection({
    required String id,
    required String name,
    String? libraryId,
    String? description,
    @Default(0) int itemCount,
    @Default(<CoverAsset>[]) List<CoverAsset> previewCovers,
    @Default(<String>[]) List<String> previewItemIds,
    @Default(true) bool isOwned,
    ShareTargetUser? owner,
    @Default(<ShareTargetUser>[]) List<ShareTargetUser> sharedWith,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) = _MediaCollection;

  factory MediaCollection.fromJson(Map<String, dynamic> json) => _$MediaCollectionFromJson(json);
}

@freezed
abstract class MediaPlaylist with _$MediaPlaylist {
  const factory MediaPlaylist({
    required String id,
    required String name,
    String? libraryId,
    String? description,
    String? ownerId,
    @Default(0) int itemCount,
    @Default(<CoverAsset>[]) List<CoverAsset> previewCovers,
    @Default(<String>[]) List<String> previewItemIds,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) = _MediaPlaylist;

  factory MediaPlaylist.fromJson(Map<String, dynamic> json) => _$MediaPlaylistFromJson(json);
}

@freezed
abstract class MediaPlaylistEntry with _$MediaPlaylistEntry {
  const factory MediaPlaylistEntry({
    required int position,
    required String itemId,
    String? episodeId,
    MediaItem? item,
    PodcastEpisodeItem? episode,
  }) = _MediaPlaylistEntry;

  factory MediaPlaylistEntry.fromJson(Map<String, dynamic> json) => _$MediaPlaylistEntryFromJson(json);
}
