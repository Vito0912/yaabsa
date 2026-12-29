// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'podcast_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PodcastShowSummary _$PodcastShowSummaryFromJson(Map<String, dynamic> json) => _PodcastShowSummary(
  id: json['id'] as String,
  libraryId: json['libraryId'] as String,
  title: json['title'] as String,
  author: json['author'] as String?,
  description: json['description'] as String?,
  feedUrl: json['feedUrl'] as String?,
  cover: json['cover'] == null ? null : CoverAsset.fromJson(json['cover'] as Map<String, dynamic>),
  episodeCount: (json['episodeCount'] as num?)?.toInt() ?? 0,
  isFollowed: json['isFollowed'] as bool? ?? false,
);

Map<String, dynamic> _$PodcastShowSummaryToJson(_PodcastShowSummary instance) => <String, dynamic>{
  'id': instance.id,
  'libraryId': instance.libraryId,
  'title': instance.title,
  'author': instance.author,
  'description': instance.description,
  'feedUrl': instance.feedUrl,
  'cover': instance.cover,
  'episodeCount': instance.episodeCount,
  'isFollowed': instance.isFollowed,
};

_PodcastDiscoveryResult _$PodcastDiscoveryResultFromJson(Map<String, dynamic> json) => _PodcastDiscoveryResult(
  title: json['title'] as String,
  author: json['author'] as String?,
  feedUrl: json['feedUrl'] as String,
  description: json['description'] as String?,
  artworkUrl: json['artworkUrl'] as String?,
  genres: (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
);

Map<String, dynamic> _$PodcastDiscoveryResultToJson(_PodcastDiscoveryResult instance) => <String, dynamic>{
  'title': instance.title,
  'author': instance.author,
  'feedUrl': instance.feedUrl,
  'description': instance.description,
  'artworkUrl': instance.artworkUrl,
  'genres': instance.genres,
};

_PodcastFollowRequest _$PodcastFollowRequestFromJson(Map<String, dynamic> json) => _PodcastFollowRequest(
  id: json['id'] as String,
  libraryId: json['libraryId'] as String?,
  state: json['state'] as String,
  feedUrl: json['feedUrl'] as String,
  title: json['title'] as String?,
  isPrivate: json['isPrivate'] as bool? ?? false,
  showPath: json['showPath'] as String?,
  errorMessage: json['errorMessage'] as String?,
  createdAtEpochMs: (json['createdAtEpochMs'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$PodcastFollowRequestToJson(_PodcastFollowRequest instance) => <String, dynamic>{
  'id': instance.id,
  'libraryId': instance.libraryId,
  'state': instance.state,
  'feedUrl': instance.feedUrl,
  'title': instance.title,
  'isPrivate': instance.isPrivate,
  'showPath': instance.showPath,
  'errorMessage': instance.errorMessage,
  'createdAtEpochMs': instance.createdAtEpochMs,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
};

_PodcastEpisodeFetchStatus _$PodcastEpisodeFetchStatusFromJson(Map<String, dynamic> json) => _PodcastEpisodeFetchStatus(
  state: json['state'] as String,
  errorMessage: json['errorMessage'] as String?,
  progress: (json['progress'] as num?)?.toDouble(),
);

Map<String, dynamic> _$PodcastEpisodeFetchStatusToJson(_PodcastEpisodeFetchStatus instance) => <String, dynamic>{
  'state': instance.state,
  'errorMessage': instance.errorMessage,
  'progress': instance.progress,
};
