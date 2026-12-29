// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_optional_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsAuthorSummaryDto _$AbsAuthorSummaryDtoFromJson(Map<String, dynamic> json) => _AbsAuthorSummaryDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonStringFromDynamic(json['name']),
  description: jsonStringFromDynamic(json['description']),
  addedAt: jsonIntFromDynamic(json['addedAt']),
  updatedAt: jsonIntFromDynamic(json['updatedAt']),
  imagePath: jsonStringFromDynamic(json['imagePath']),
  numBooks: json['numBooks'] == null ? 0 : jsonIntRequiredFromDynamic(json['numBooks']),
);

Map<String, dynamic> _$AbsAuthorSummaryDtoToJson(_AbsAuthorSummaryDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'addedAt': instance.addedAt,
  'updatedAt': instance.updatedAt,
  'imagePath': instance.imagePath,
  'numBooks': instance.numBooks,
};

_AbsAuthorsResponseDto _$AbsAuthorsResponseDtoFromJson(Map<String, dynamic> json) => _AbsAuthorsResponseDto(
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => AbsAuthorSummaryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsAuthorSummaryDto>[],
  total: jsonIntFromDynamic(json['total']),
  authors:
      (json['authors'] as List<dynamic>?)
          ?.map((e) => AbsAuthorSummaryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsAuthorSummaryDto>[],
);

Map<String, dynamic> _$AbsAuthorsResponseDtoToJson(_AbsAuthorsResponseDto instance) => <String, dynamic>{
  'results': instance.results,
  'total': instance.total,
  'authors': instance.authors,
};

_AbsSeriesSummaryDto _$AbsSeriesSummaryDtoFromJson(Map<String, dynamic> json) => _AbsSeriesSummaryDto(
  id: jsonStringFromDynamic(json['id']),
  name: jsonStringFromDynamic(json['name']),
  description: jsonStringFromDynamic(json['description']),
  addedAt: jsonIntFromDynamic(json['addedAt']),
  updatedAt: jsonIntFromDynamic(json['updatedAt']),
  numBooks: jsonIntFromDynamic(json['numBooks']),
  totalDuration: jsonDoubleFromDynamic(json['totalDuration']),
  books:
      (json['books'] as List<dynamic>?)?.map((e) => AbsLibraryItemDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsLibraryItemDto>[],
);

Map<String, dynamic> _$AbsSeriesSummaryDtoToJson(_AbsSeriesSummaryDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'addedAt': instance.addedAt,
  'updatedAt': instance.updatedAt,
  'numBooks': instance.numBooks,
  'totalDuration': instance.totalDuration,
  'books': instance.books,
};

_AbsSeriesResponseDto _$AbsSeriesResponseDtoFromJson(Map<String, dynamic> json) => _AbsSeriesResponseDto(
  results:
      (json['results'] as List<dynamic>?)
          ?.map((e) => AbsSeriesSummaryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsSeriesSummaryDto>[],
  total: json['total'] == null ? 0 : jsonIntRequiredFromDynamic(json['total']),
  page: json['page'] == null ? 0 : jsonIntRequiredFromDynamic(json['page']),
  limit: jsonIntFromDynamic(json['limit']),
);

Map<String, dynamic> _$AbsSeriesResponseDtoToJson(_AbsSeriesResponseDto instance) => <String, dynamic>{
  'results': instance.results,
  'total': instance.total,
  'page': instance.page,
  'limit': instance.limit,
};

_AbsRecentEpisodeDto _$AbsRecentEpisodeDtoFromJson(Map<String, dynamic> json) => _AbsRecentEpisodeDto(
  id: jsonStringFromDynamic(json['id']),
  libraryItemId: jsonStringFromDynamic(json['libraryItemId']),
  title: jsonStringFromDynamic(json['title']),
  subtitle: jsonStringFromDynamic(json['subtitle']),
  description: jsonStringFromDynamic(json['description']),
  duration: jsonDoubleFromDynamic(json['duration']),
  publishedAt: jsonIntFromDynamic(json['publishedAt']),
  season: jsonStringFromDynamic(json['season']),
  episode: jsonStringFromDynamic(json['episode']),
);

Map<String, dynamic> _$AbsRecentEpisodeDtoToJson(_AbsRecentEpisodeDto instance) => <String, dynamic>{
  'id': instance.id,
  'libraryItemId': instance.libraryItemId,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'duration': instance.duration,
  'publishedAt': instance.publishedAt,
  'season': instance.season,
  'episode': instance.episode,
};

_AbsRecentEpisodesResponseDto _$AbsRecentEpisodesResponseDtoFromJson(Map<String, dynamic> json) =>
    _AbsRecentEpisodesResponseDto(
      episodes:
          (json['episodes'] as List<dynamic>?)
              ?.map((e) => AbsRecentEpisodeDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AbsRecentEpisodeDto>[],
    );

Map<String, dynamic> _$AbsRecentEpisodesResponseDtoToJson(_AbsRecentEpisodesResponseDto instance) => <String, dynamic>{
  'episodes': instance.episodes,
};

_AbsFilesystemDirDto _$AbsFilesystemDirDtoFromJson(Map<String, dynamic> json) => _AbsFilesystemDirDto(
  path: jsonStringFromDynamic(json['path']),
  dirname: jsonStringFromDynamic(json['dirname']),
  level: json['level'] == null ? 0 : jsonIntRequiredFromDynamic(json['level']),
);

Map<String, dynamic> _$AbsFilesystemDirDtoToJson(_AbsFilesystemDirDto instance) => <String, dynamic>{
  'path': instance.path,
  'dirname': instance.dirname,
  'level': instance.level,
};

_AbsFilesystemResponseDto _$AbsFilesystemResponseDtoFromJson(Map<String, dynamic> json) => _AbsFilesystemResponseDto(
  directories:
      (json['directories'] as List<dynamic>?)
          ?.map((e) => AbsFilesystemDirDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsFilesystemDirDto>[],
);

Map<String, dynamic> _$AbsFilesystemResponseDtoToJson(_AbsFilesystemResponseDto instance) => <String, dynamic>{
  'directories': instance.directories,
};

_AbsFilterDataDto _$AbsFilterDataDtoFromJson(Map<String, dynamic> json) => _AbsFilterDataDto(
  authors:
      (json['authors'] as List<dynamic>?)
          ?.map((e) => AbsAuthorSummaryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsAuthorSummaryDto>[],
  series:
      (json['series'] as List<dynamic>?)
          ?.map((e) => AbsAuthorSummaryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsAuthorSummaryDto>[],
  publishedDecades: json['publishedDecades'] == null
      ? const <String>[]
      : jsonStringListFromDynamic(json['publishedDecades']),
  numIssues: json['numIssues'] == null ? 0 : jsonIntRequiredFromDynamic(json['numIssues']),
  bookCount: json['bookCount'] == null ? 0 : jsonIntRequiredFromDynamic(json['bookCount']),
  podcastCount: json['podcastCount'] == null ? 0 : jsonIntRequiredFromDynamic(json['podcastCount']),
  authorCount: json['authorCount'] == null ? 0 : jsonIntRequiredFromDynamic(json['authorCount']),
  seriesCount: json['seriesCount'] == null ? 0 : jsonIntRequiredFromDynamic(json['seriesCount']),
  genres: json['genres'] == null ? const <String>[] : jsonStringListFromDynamic(json['genres']),
  tags: json['tags'] == null ? const <String>[] : jsonStringListFromDynamic(json['tags']),
  narrators: json['narrators'] == null ? const <String>[] : jsonStringListFromDynamic(json['narrators']),
  languages: json['languages'] == null ? const <String>[] : jsonStringListFromDynamic(json['languages']),
  publishers: json['publishers'] == null ? const <String>[] : jsonStringListFromDynamic(json['publishers']),
);

Map<String, dynamic> _$AbsFilterDataDtoToJson(_AbsFilterDataDto instance) => <String, dynamic>{
  'authors': instance.authors,
  'series': instance.series,
  'publishedDecades': instance.publishedDecades,
  'numIssues': instance.numIssues,
  'bookCount': instance.bookCount,
  'podcastCount': instance.podcastCount,
  'authorCount': instance.authorCount,
  'seriesCount': instance.seriesCount,
  'genres': instance.genres,
  'tags': instance.tags,
  'narrators': instance.narrators,
  'languages': instance.languages,
  'publishers': instance.publishers,
};

_AbsLibraryFilterDetailsResponseDto _$AbsLibraryFilterDetailsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AbsLibraryFilterDetailsResponseDto(
      filterData: json['filterdata'] == null
          ? null
          : AbsFilterDataDto.fromJson(json['filterdata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AbsLibraryFilterDetailsResponseDtoToJson(_AbsLibraryFilterDetailsResponseDto instance) =>
    <String, dynamic>{'filterdata': instance.filterData};

_AbsCollectionDto _$AbsCollectionDtoFromJson(Map<String, dynamic> json) => _AbsCollectionDto(
  id: jsonStringFromDynamic(json['id']),
  libraryId: jsonStringFromDynamic(json['libraryId']),
  name: jsonStringFromDynamic(json['name']),
  description: jsonStringFromDynamic(json['description']),
  books:
      (json['books'] as List<dynamic>?)?.map((e) => AbsLibraryItemDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsLibraryItemDto>[],
  createdAt: jsonIntFromDynamic(json['createdAt']),
  lastUpdate: jsonIntFromDynamic(json['lastUpdate']),
);

Map<String, dynamic> _$AbsCollectionDtoToJson(_AbsCollectionDto instance) => <String, dynamic>{
  'id': instance.id,
  'libraryId': instance.libraryId,
  'name': instance.name,
  'description': instance.description,
  'books': instance.books,
  'createdAt': instance.createdAt,
  'lastUpdate': instance.lastUpdate,
};

_AbsCollectionsResponseDto _$AbsCollectionsResponseDtoFromJson(Map<String, dynamic> json) => _AbsCollectionsResponseDto(
  total: jsonIntFromDynamic(json['total']),
  limit: jsonIntFromDynamic(json['limit']),
  results:
      (json['results'] as List<dynamic>?)?.map((e) => AbsCollectionDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsCollectionDto>[],
  collections:
      (json['collections'] as List<dynamic>?)
          ?.map((e) => AbsCollectionDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AbsCollectionDto>[],
);

Map<String, dynamic> _$AbsCollectionsResponseDtoToJson(_AbsCollectionsResponseDto instance) => <String, dynamic>{
  'total': instance.total,
  'limit': instance.limit,
  'results': instance.results,
  'collections': instance.collections,
};

_AbsPlaylistItemDto _$AbsPlaylistItemDtoFromJson(Map<String, dynamic> json) => _AbsPlaylistItemDto(
  itemId: jsonStringFromDynamic(json['libraryItemId']),
  episodeId: jsonStringFromDynamic(json['episodeId']),
  libraryItem: json['libraryItem'] == null
      ? null
      : AbsLibraryItemDto.fromJson(json['libraryItem'] as Map<String, dynamic>),
  episode: json['episode'] == null ? null : AbsEpisodeDto.fromJson(json['episode'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AbsPlaylistItemDtoToJson(_AbsPlaylistItemDto instance) => <String, dynamic>{
  'libraryItemId': instance.itemId,
  'episodeId': instance.episodeId,
  'libraryItem': instance.libraryItem,
  'episode': instance.episode,
};

_AbsPlaylistDto _$AbsPlaylistDtoFromJson(Map<String, dynamic> json) => _AbsPlaylistDto(
  id: jsonStringFromDynamic(json['id']),
  libraryId: jsonStringFromDynamic(json['libraryId']),
  userId: jsonStringFromDynamic(json['userId']),
  name: jsonStringFromDynamic(json['name']),
  description: jsonStringFromDynamic(json['description']),
  items:
      (json['items'] as List<dynamic>?)?.map((e) => AbsPlaylistItemDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsPlaylistItemDto>[],
  createdAt: jsonIntFromDynamic(json['createdAt']),
  lastUpdate: jsonIntFromDynamic(json['lastUpdate']),
);

Map<String, dynamic> _$AbsPlaylistDtoToJson(_AbsPlaylistDto instance) => <String, dynamic>{
  'id': instance.id,
  'libraryId': instance.libraryId,
  'userId': instance.userId,
  'name': instance.name,
  'description': instance.description,
  'items': instance.items,
  'createdAt': instance.createdAt,
  'lastUpdate': instance.lastUpdate,
};

_AbsPlaylistsResponseDto _$AbsPlaylistsResponseDtoFromJson(Map<String, dynamic> json) => _AbsPlaylistsResponseDto(
  total: jsonIntFromDynamic(json['total']),
  limit: jsonIntFromDynamic(json['limit']),
  results:
      (json['results'] as List<dynamic>?)?.map((e) => AbsPlaylistDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsPlaylistDto>[],
  playlists:
      (json['playlists'] as List<dynamic>?)?.map((e) => AbsPlaylistDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsPlaylistDto>[],
);

Map<String, dynamic> _$AbsPlaylistsResponseDtoToJson(_AbsPlaylistsResponseDto instance) => <String, dynamic>{
  'total': instance.total,
  'limit': instance.limit,
  'results': instance.results,
  'playlists': instance.playlists,
};

_AbsListeningStatsDto _$AbsListeningStatsDtoFromJson(Map<String, dynamic> json) => _AbsListeningStatsDto(
  totalTime: json['totalTime'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['totalTime']),
  today: json['today'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['today']),
  items: json['items'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  days: json['days'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  dayOfWeek: json['dayOfWeek'] as Map<String, dynamic>? ?? const <String, dynamic>{},
);

Map<String, dynamic> _$AbsListeningStatsDtoToJson(_AbsListeningStatsDto instance) => <String, dynamic>{
  'totalTime': instance.totalTime,
  'today': instance.today,
  'items': instance.items,
  'days': instance.days,
  'dayOfWeek': instance.dayOfWeek,
};

_AbsShelfDto _$AbsShelfDtoFromJson(Map<String, dynamic> json) => _AbsShelfDto(
  id: jsonStringFromDynamic(json['id']),
  label: jsonStringFromDynamic(json['label']),
  type: jsonStringFromDynamic(json['type']),
  entities: json['entities'] as List<dynamic>? ?? const <dynamic>[],
);

Map<String, dynamic> _$AbsShelfDtoToJson(_AbsShelfDto instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'type': instance.type,
  'entities': instance.entities,
};
