// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_podcast_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloShowsDto _$AudioSiloShowsDtoFromJson(Map<String, dynamic> json) => _AudioSiloShowsDto(
  shows:
      (json['shows'] as List<dynamic>?)?.map((e) => AudioSiloShowDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AudioSiloShowDto>[],
);

Map<String, dynamic> _$AudioSiloShowsDtoToJson(_AudioSiloShowsDto instance) => <String, dynamic>{
  'shows': instance.shows,
};

_AudioSiloShowDto _$AudioSiloShowDtoFromJson(Map<String, dynamic> json) => _AudioSiloShowDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  title: jsonNonEmptyString(json['title']),
  author: jsonNonEmptyString(json['author']),
  description: jsonNonEmptyString(json['description']),
  feedUrl: jsonNonEmptyString(json['feed_url']),
  episodeCount: jsonIntFromDynamic(json['episode_count']),
  coverVersion: jsonNonEmptyString(json['cover_version']),
  following: jsonBoolFromDynamic(json['following']),
  private: jsonBoolFromDynamic(json['private']),
);

Map<String, dynamic> _$AudioSiloShowDtoToJson(_AudioSiloShowDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'title': instance.title,
  'author': instance.author,
  'description': instance.description,
  'feed_url': instance.feedUrl,
  'episode_count': instance.episodeCount,
  'cover_version': instance.coverVersion,
  'following': instance.following,
  'private': instance.private,
};

_AudioSiloEpisodesDto _$AudioSiloEpisodesDtoFromJson(Map<String, dynamic> json) => _AudioSiloEpisodesDto(
  episodes:
      (json['episodes'] as List<dynamic>?)
          ?.map((e) => AudioSiloEpisodeDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloEpisodeDto>[],
  nextCursor: jsonNonEmptyString(json['next_cursor']),
);

Map<String, dynamic> _$AudioSiloEpisodesDtoToJson(_AudioSiloEpisodesDto instance) => <String, dynamic>{
  'episodes': instance.episodes,
  'next_cursor': instance.nextCursor,
};

_AudioSiloEpisodeDto _$AudioSiloEpisodeDtoFromJson(Map<String, dynamic> json) => _AudioSiloEpisodeDto(
  path: jsonNonEmptyString(json['path']),
  title: jsonNonEmptyString(json['title']),
  published: jsonNonEmptyString(json['published']),
  duration: jsonDoubleFromDynamic(json['duration']),
  season: jsonStringFromDynamic(json['season']),
  episode: jsonStringFromDynamic(json['episode']),
  description: jsonNonEmptyString(json['description']),
);

Map<String, dynamic> _$AudioSiloEpisodeDtoToJson(_AudioSiloEpisodeDto instance) => <String, dynamic>{
  'path': instance.path,
  'title': instance.title,
  'published': instance.published,
  'duration': instance.duration,
  'season': instance.season,
  'episode': instance.episode,
  'description': instance.description,
};

_AudioSiloFollowDto _$AudioSiloFollowDtoFromJson(Map<String, dynamic> json) => _AudioSiloFollowDto(
  state: jsonNonEmptyString(json['state']),
  request: json['request'] == null
      ? null
      : AudioSiloPodcastRequestDto.fromJson(json['request'] as Map<String, dynamic>),
  show: json['show'] == null ? null : AudioSiloShowDto.fromJson(json['show'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloFollowDtoToJson(_AudioSiloFollowDto instance) => <String, dynamic>{
  'state': instance.state,
  'request': instance.request,
  'show': instance.show,
};

_AudioSiloPodcastRequestDto _$AudioSiloPodcastRequestDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloPodcastRequestDto(
      id: jsonStringFromDynamic(json['id']),
      libraryId: jsonStringFromDynamic(json['library_id']),
      state: jsonNonEmptyString(json['state']),
      feed: jsonNonEmptyString(json['feed']),
      title: jsonNonEmptyString(json['title']),
      private: jsonBoolFromDynamic(json['private']),
      showPath: jsonNonEmptyString(json['show_path']),
      error: json['error'] == null ? null : AudioSiloPodcastErrorDto.fromJson(json['error'] as Map<String, dynamic>),
      createdAt: jsonNonEmptyString(json['created_at']),
      updatedAt: jsonNonEmptyString(json['updated_at']),
    );

Map<String, dynamic> _$AudioSiloPodcastRequestDtoToJson(_AudioSiloPodcastRequestDto instance) => <String, dynamic>{
  'id': instance.id,
  'library_id': instance.libraryId,
  'state': instance.state,
  'feed': instance.feed,
  'title': instance.title,
  'private': instance.private,
  'show_path': instance.showPath,
  'error': instance.error,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

_AudioSiloPodcastErrorDto _$AudioSiloPodcastErrorDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloPodcastErrorDto(code: jsonNonEmptyString(json['code']), message: jsonNonEmptyString(json['message']));

Map<String, dynamic> _$AudioSiloPodcastErrorDtoToJson(_AudioSiloPodcastErrorDto instance) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
};

_AudioSiloSearchDto _$AudioSiloSearchDtoFromJson(Map<String, dynamic> json) => _AudioSiloSearchDto(
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => AudioSiloSearchResultDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloSearchResultDto>[],
);

Map<String, dynamic> _$AudioSiloSearchDtoToJson(_AudioSiloSearchDto instance) => <String, dynamic>{
  'results': instance.results,
};

_AudioSiloSearchResultDto _$AudioSiloSearchResultDtoFromJson(Map<String, dynamic> json) => _AudioSiloSearchResultDto(
  title: jsonNonEmptyString(json['title']),
  author: jsonNonEmptyString(json['author']),
  feedUrl: jsonNonEmptyString(json['feed_url']),
  artworkUrl: jsonNonEmptyString(json['artwork_url']),
  episodeCount: jsonIntFromDynamic(json['episode_count']),
);

Map<String, dynamic> _$AudioSiloSearchResultDtoToJson(_AudioSiloSearchResultDto instance) => <String, dynamic>{
  'title': instance.title,
  'author': instance.author,
  'feed_url': instance.feedUrl,
  'artwork_url': instance.artworkUrl,
  'episode_count': instance.episodeCount,
};

_AudioSiloFetchResponseDto _$AudioSiloFetchResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloFetchResponseDto(fetch: AudioSiloFetchDto.fromJson(json['fetch'] as Map<String, dynamic>));

Map<String, dynamic> _$AudioSiloFetchResponseDtoToJson(_AudioSiloFetchResponseDto instance) => <String, dynamic>{
  'fetch': instance.fetch,
};

_AudioSiloFetchDto _$AudioSiloFetchDtoFromJson(Map<String, dynamic> json) => _AudioSiloFetchDto(
  state: jsonNonEmptyString(json['state']),
  bytesReceived: jsonIntFromDynamic(json['bytes_received']),
  bytesTotal: jsonIntFromDynamic(json['bytes_total']),
  error: json['error'] == null ? null : AudioSiloPodcastErrorDto.fromJson(json['error'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloFetchDtoToJson(_AudioSiloFetchDto instance) => <String, dynamic>{
  'state': instance.state,
  'bytes_received': instance.bytesReceived,
  'bytes_total': instance.bytesTotal,
  'error': instance.error,
};

_AudioSiloOpmlImportResponseDto _$AudioSiloOpmlImportResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloOpmlImportResponseDto(
      libraryId: jsonStringFromDynamic(json['library_id']),
      rows:
          (json['rows'] as List<dynamic>?)
              ?.map((e) => AudioSiloOpmlImportRowDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloOpmlImportRowDto>[],
    );

Map<String, dynamic> _$AudioSiloOpmlImportResponseDtoToJson(_AudioSiloOpmlImportResponseDto instance) =>
    <String, dynamic>{'library_id': instance.libraryId, 'rows': instance.rows};

_AudioSiloOpmlImportRowDto _$AudioSiloOpmlImportRowDtoFromJson(Map<String, dynamic> json) => _AudioSiloOpmlImportRowDto(
  outlineIndex: jsonIntFromDynamic(json['outline_index']),
  status: jsonNonEmptyString(json['status']),
  feed: jsonNonEmptyString(json['feed']),
  private: jsonBoolFromDynamic(json['private']),
  path: jsonNonEmptyString(json['path']),
  requestId: jsonStringFromDynamic(json['request_id']),
  duplicateOf: jsonIntFromDynamic(json['duplicate_of']),
  error: json['error'] == null ? null : AudioSiloPodcastErrorDto.fromJson(json['error'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloOpmlImportRowDtoToJson(_AudioSiloOpmlImportRowDto instance) => <String, dynamic>{
  'outline_index': instance.outlineIndex,
  'status': instance.status,
  'feed': instance.feed,
  'private': instance.private,
  'path': instance.path,
  'request_id': instance.requestId,
  'duplicate_of': instance.duplicateOf,
  'error': instance.error,
};
