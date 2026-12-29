// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PersonReference _$PersonReferenceFromJson(Map<String, dynamic> json) =>
    _PersonReference(id: json['id'] as String?, name: json['name'] as String);

Map<String, dynamic> _$PersonReferenceToJson(_PersonReference instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_SeriesReference _$SeriesReferenceFromJson(Map<String, dynamic> json) =>
    _SeriesReference(id: json['id'] as String?, name: json['name'] as String, sequence: json['sequence'] as String?);

Map<String, dynamic> _$SeriesReferenceToJson(_SeriesReference instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'sequence': instance.sequence,
};

_SeriesGroupSummary _$SeriesGroupSummaryFromJson(Map<String, dynamic> json) => _SeriesGroupSummary(
  id: json['id'] as String,
  name: json['name'] as String,
  itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
  itemIds: (json['itemIds'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  sequenceRange: json['sequenceRange'] as String?,
);

Map<String, dynamic> _$SeriesGroupSummaryToJson(_SeriesGroupSummary instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'itemCount': instance.itemCount,
  'itemIds': instance.itemIds,
  'sequenceRange': instance.sequenceRange,
};

_MediaItem _$MediaItemFromJson(Map<String, dynamic> json) => _MediaItem(
  id: json['id'] as String,
  libraryId: json['libraryId'] as String,
  backendType: json['backendType'] as String,
  kind: $enumDecode(_$MediaKindEnumMap, json['kind']),
  facets:
      (json['facets'] as List<dynamic>?)?.map((e) => $enumDecode(_$MediaFacetEnumMap, e)).toSet() ??
      const <MediaFacet>{},
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  creators:
      (json['creators'] as List<dynamic>?)?.map((e) => PersonReference.fromJson(e as Map<String, dynamic>)).toList() ??
      const <PersonReference>[],
  narrators:
      (json['narrators'] as List<dynamic>?)?.map((e) => PersonReference.fromJson(e as Map<String, dynamic>)).toList() ??
      const <PersonReference>[],
  series:
      (json['series'] as List<dynamic>?)?.map((e) => SeriesReference.fromJson(e as Map<String, dynamic>)).toList() ??
      const <SeriesReference>[],
  seriesGroup: json['seriesGroup'] == null
      ? null
      : SeriesGroupSummary.fromJson(json['seriesGroup'] as Map<String, dynamic>),
  description: json['description'] as String?,
  language: json['language'] as String?,
  publisher: json['publisher'] as String?,
  publishedYear: json['publishedYear'] as String?,
  genres: (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble(),
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
  addedAtEpochMs: (json['addedAtEpochMs'] as num?)?.toInt(),
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
  fileCreatedAtEpochMs: (json['fileCreatedAtEpochMs'] as num?)?.toInt(),
  fileModifiedAtEpochMs: (json['fileModifiedAtEpochMs'] as num?)?.toInt(),
  availability:
      $enumDecodeNullable(_$ItemAvailabilityStatusEnumMap, json['availability']) ?? ItemAvailabilityStatus.available,
  availabilityMessage: json['availabilityMessage'] as String?,
  coverVersion: json['coverVersion'] as String?,
  cover: json['cover'] == null ? null : CoverAsset.fromJson(json['cover'] as Map<String, dynamic>),
  workId: json['workId'] as String?,
  isAbridged: json['isAbridged'] as bool?,
  hasGeneratedCompanion: json['hasGeneratedCompanion'] as bool? ?? false,
  readAlongState: json['readAlongState'] as String?,
  audio: json['audio'] == null ? null : AudioFacetDetails.fromJson(json['audio'] as Map<String, dynamic>),
  ebook: json['ebook'] == null ? null : EbookFacetDetails.fromJson(json['ebook'] as Map<String, dynamic>),
  podcast: json['podcast'] == null ? null : PodcastFacetDetails.fromJson(json['podcast'] as Map<String, dynamic>),
  music: json['music'] == null ? null : MusicFacetDetails.fromJson(json['music'] as Map<String, dynamic>),
  video: json['video'] == null ? null : VideoFacetDetails.fromJson(json['video'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MediaItemToJson(_MediaItem instance) => <String, dynamic>{
  'id': instance.id,
  'libraryId': instance.libraryId,
  'backendType': instance.backendType,
  'kind': _$MediaKindEnumMap[instance.kind]!,
  'facets': instance.facets.map((e) => _$MediaFacetEnumMap[e]!).toList(),
  'title': instance.title,
  'subtitle': instance.subtitle,
  'creators': instance.creators,
  'narrators': instance.narrators,
  'series': instance.series,
  'seriesGroup': instance.seriesGroup,
  'description': instance.description,
  'language': instance.language,
  'publisher': instance.publisher,
  'publishedYear': instance.publishedYear,
  'genres': instance.genres,
  'tags': instance.tags,
  'durationSeconds': instance.durationSeconds,
  'sizeBytes': instance.sizeBytes,
  'addedAtEpochMs': instance.addedAtEpochMs,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
  'fileCreatedAtEpochMs': instance.fileCreatedAtEpochMs,
  'fileModifiedAtEpochMs': instance.fileModifiedAtEpochMs,
  'availability': _$ItemAvailabilityStatusEnumMap[instance.availability]!,
  'availabilityMessage': instance.availabilityMessage,
  'coverVersion': instance.coverVersion,
  'cover': instance.cover,
  'workId': instance.workId,
  'isAbridged': instance.isAbridged,
  'hasGeneratedCompanion': instance.hasGeneratedCompanion,
  'readAlongState': instance.readAlongState,
  'audio': instance.audio,
  'ebook': instance.ebook,
  'podcast': instance.podcast,
  'music': instance.music,
  'video': instance.video,
};

const _$MediaKindEnumMap = {
  MediaKind.audiobook: 'audiobook',
  MediaKind.ebook: 'ebook',
  MediaKind.podcast: 'podcast',
  MediaKind.music: 'music',
  MediaKind.video: 'video',
  MediaKind.unknown: 'unknown',
};

const _$MediaFacetEnumMap = {
  MediaFacet.audio: 'audio',
  MediaFacet.ebook: 'ebook',
  MediaFacet.video: 'video',
  MediaFacet.subtitles: 'subtitles',
  MediaFacet.readAlong: 'readAlong',
};

const _$ItemAvailabilityStatusEnumMap = {
  ItemAvailabilityStatus.available: 'available',
  ItemAvailabilityStatus.missing: 'missing',
  ItemAvailabilityStatus.invalid: 'invalid',
};

_AudioFacetDetails _$AudioFacetDetailsFromJson(Map<String, dynamic> json) => _AudioFacetDetails(
  durationSeconds: (json['durationSeconds'] as num).toDouble(),
  trackCount: (json['trackCount'] as num?)?.toInt() ?? 0,
  tracks:
      (json['tracks'] as List<dynamic>?)?.map((e) => MediaTrack.fromJson(e as Map<String, dynamic>)).toList() ??
      const <MediaTrack>[],
  chapters:
      (json['chapters'] as List<dynamic>?)?.map((e) => MediaChapter.fromJson(e as Map<String, dynamic>)).toList() ??
      const <MediaChapter>[],
  codec: json['codec'] as String?,
);

Map<String, dynamic> _$AudioFacetDetailsToJson(_AudioFacetDetails instance) => <String, dynamic>{
  'durationSeconds': instance.durationSeconds,
  'trackCount': instance.trackCount,
  'tracks': instance.tracks,
  'chapters': instance.chapters,
  'codec': instance.codec,
};

_EbookFacetDetails _$EbookFacetDetailsFromJson(Map<String, dynamic> json) => _EbookFacetDetails(
  format: json['format'] as String,
  fileId: json['fileId'] as String?,
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
);

Map<String, dynamic> _$EbookFacetDetailsToJson(_EbookFacetDetails instance) => <String, dynamic>{
  'format': instance.format,
  'fileId': instance.fileId,
  'sizeBytes': instance.sizeBytes,
};

_PodcastFacetDetails _$PodcastFacetDetailsFromJson(Map<String, dynamic> json) => _PodcastFacetDetails(
  episodeCount: (json['episodeCount'] as num?)?.toInt() ?? 0,
  feedUrl: json['feedUrl'] as String?,
  episodes:
      (json['episodes'] as List<dynamic>?)
          ?.map((e) => PodcastEpisodeItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PodcastEpisodeItem>[],
);

Map<String, dynamic> _$PodcastFacetDetailsToJson(_PodcastFacetDetails instance) => <String, dynamic>{
  'episodeCount': instance.episodeCount,
  'feedUrl': instance.feedUrl,
  'episodes': instance.episodes,
};

_PodcastEpisodeItem _$PodcastEpisodeItemFromJson(Map<String, dynamic> json) => _PodcastEpisodeItem(
  id: json['id'] as String,
  itemId: json['itemId'] as String,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  description: json['description'] as String?,
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble(),
  publishedAtEpochMs: (json['publishedAtEpochMs'] as num?)?.toInt(),
  season: json['season'] as String?,
  episodeNumber: json['episodeNumber'] as String?,
);

Map<String, dynamic> _$PodcastEpisodeItemToJson(_PodcastEpisodeItem instance) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'durationSeconds': instance.durationSeconds,
  'publishedAtEpochMs': instance.publishedAtEpochMs,
  'season': instance.season,
  'episodeNumber': instance.episodeNumber,
};

_MusicFacetDetails _$MusicFacetDetailsFromJson(Map<String, dynamic> json) => _MusicFacetDetails(
  albumName: json['albumName'] as String?,
  trackNumber: (json['trackNumber'] as num?)?.toInt(),
  discNumber: (json['discNumber'] as num?)?.toInt(),
  tracks:
      (json['tracks'] as List<dynamic>?)?.map((e) => MediaTrack.fromJson(e as Map<String, dynamic>)).toList() ??
      const <MediaTrack>[],
);

Map<String, dynamic> _$MusicFacetDetailsToJson(_MusicFacetDetails instance) => <String, dynamic>{
  'albumName': instance.albumName,
  'trackNumber': instance.trackNumber,
  'discNumber': instance.discNumber,
  'tracks': instance.tracks,
};

_VideoFacetDetails _$VideoFacetDetailsFromJson(Map<String, dynamic> json) => _VideoFacetDetails(
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble(),
  width: (json['width'] as num?)?.toInt(),
  height: (json['height'] as num?)?.toInt(),
  containerFormat: json['containerFormat'] as String?,
);

Map<String, dynamic> _$VideoFacetDetailsToJson(_VideoFacetDetails instance) => <String, dynamic>{
  'durationSeconds': instance.durationSeconds,
  'width': instance.width,
  'height': instance.height,
  'containerFormat': instance.containerFormat,
};
