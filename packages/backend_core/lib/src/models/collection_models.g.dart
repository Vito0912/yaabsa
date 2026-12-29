// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShareTargetUser _$ShareTargetUserFromJson(Map<String, dynamic> json) =>
    _ShareTargetUser(id: json['id'] as String, username: json['username'] as String);

Map<String, dynamic> _$ShareTargetUserToJson(_ShareTargetUser instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
};

_MediaCollection _$MediaCollectionFromJson(Map<String, dynamic> json) => _MediaCollection(
  id: json['id'] as String,
  name: json['name'] as String,
  libraryId: json['libraryId'] as String?,
  description: json['description'] as String?,
  itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
  previewCovers:
      (json['previewCovers'] as List<dynamic>?)?.map((e) => CoverAsset.fromJson(e as Map<String, dynamic>)).toList() ??
      const <CoverAsset>[],
  previewItemIds: (json['previewItemIds'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  isOwned: json['isOwned'] as bool? ?? true,
  owner: json['owner'] == null ? null : ShareTargetUser.fromJson(json['owner'] as Map<String, dynamic>),
  sharedWith:
      (json['sharedWith'] as List<dynamic>?)
          ?.map((e) => ShareTargetUser.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ShareTargetUser>[],
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$MediaCollectionToJson(_MediaCollection instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'libraryId': instance.libraryId,
  'description': instance.description,
  'itemCount': instance.itemCount,
  'previewCovers': instance.previewCovers,
  'previewItemIds': instance.previewItemIds,
  'isOwned': instance.isOwned,
  'owner': instance.owner,
  'sharedWith': instance.sharedWith,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
};

_MediaPlaylist _$MediaPlaylistFromJson(Map<String, dynamic> json) => _MediaPlaylist(
  id: json['id'] as String,
  name: json['name'] as String,
  libraryId: json['libraryId'] as String?,
  description: json['description'] as String?,
  ownerId: json['ownerId'] as String?,
  itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
  previewCovers:
      (json['previewCovers'] as List<dynamic>?)?.map((e) => CoverAsset.fromJson(e as Map<String, dynamic>)).toList() ??
      const <CoverAsset>[],
  previewItemIds: (json['previewItemIds'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$MediaPlaylistToJson(_MediaPlaylist instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'libraryId': instance.libraryId,
  'description': instance.description,
  'ownerId': instance.ownerId,
  'itemCount': instance.itemCount,
  'previewCovers': instance.previewCovers,
  'previewItemIds': instance.previewItemIds,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
};

_MediaPlaylistEntry _$MediaPlaylistEntryFromJson(Map<String, dynamic> json) => _MediaPlaylistEntry(
  position: (json['position'] as num).toInt(),
  itemId: json['itemId'] as String,
  episodeId: json['episodeId'] as String?,
  item: json['item'] == null ? null : MediaItem.fromJson(json['item'] as Map<String, dynamic>),
  episode: json['episode'] == null ? null : PodcastEpisodeItem.fromJson(json['episode'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MediaPlaylistEntryToJson(_MediaPlaylistEntry instance) => <String, dynamic>{
  'position': instance.position,
  'itemId': instance.itemId,
  'episodeId': instance.episodeId,
  'item': instance.item,
  'episode': instance.episode,
};
