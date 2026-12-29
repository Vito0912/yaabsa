import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_podcast_dto.freezed.dart';
part 'audiosilo_podcast_dto.g.dart';

@freezed
abstract class AudioSiloShowsDto with _$AudioSiloShowsDto {
  const factory AudioSiloShowsDto({@Default(<AudioSiloShowDto>[]) List<AudioSiloShowDto> shows}) = _AudioSiloShowsDto;

  factory AudioSiloShowsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloShowsDtoFromJson(json);
}

@freezed
abstract class AudioSiloShowDto with _$AudioSiloShowDto {
  const factory AudioSiloShowDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? author,
    @JsonKey(fromJson: jsonNonEmptyString) String? description,
    @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) String? feedUrl,
    @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) int? episodeCount,
    @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? following,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? private,
  }) = _AudioSiloShowDto;

  factory AudioSiloShowDto.fromJson(Map<String, dynamic> json) => _$AudioSiloShowDtoFromJson(json);
}

@freezed
abstract class AudioSiloEpisodesDto with _$AudioSiloEpisodesDto {
  const factory AudioSiloEpisodesDto({
    @Default(<AudioSiloEpisodeDto>[]) List<AudioSiloEpisodeDto> episodes,
    @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor,
  }) = _AudioSiloEpisodesDto;

  factory AudioSiloEpisodesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEpisodesDtoFromJson(json);
}

@freezed
abstract class AudioSiloEpisodeDto with _$AudioSiloEpisodeDto {
  const factory AudioSiloEpisodeDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? published,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,
    @JsonKey(fromJson: jsonStringFromDynamic) String? season,
    @JsonKey(fromJson: jsonStringFromDynamic) String? episode,
    @JsonKey(fromJson: jsonNonEmptyString) String? description,
  }) = _AudioSiloEpisodeDto;

  factory AudioSiloEpisodeDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEpisodeDtoFromJson(json);
}

@freezed
abstract class AudioSiloFollowDto with _$AudioSiloFollowDto {
  const factory AudioSiloFollowDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? state,
    AudioSiloPodcastRequestDto? request,
    AudioSiloShowDto? show,
  }) = _AudioSiloFollowDto;

  factory AudioSiloFollowDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFollowDtoFromJson(json);
}

@freezed
abstract class AudioSiloPodcastRequestDto with _$AudioSiloPodcastRequestDto {
  const factory AudioSiloPodcastRequestDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? state,
    @JsonKey(fromJson: jsonNonEmptyString) String? feed,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? private,
    @JsonKey(name: 'show_path', fromJson: jsonNonEmptyString) String? showPath,
    AudioSiloPodcastErrorDto? error,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,
  }) = _AudioSiloPodcastRequestDto;

  factory AudioSiloPodcastRequestDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPodcastRequestDtoFromJson(json);
}

@freezed
abstract class AudioSiloPodcastErrorDto with _$AudioSiloPodcastErrorDto {
  const factory AudioSiloPodcastErrorDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? code,
    @JsonKey(fromJson: jsonNonEmptyString) String? message,
  }) = _AudioSiloPodcastErrorDto;

  factory AudioSiloPodcastErrorDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPodcastErrorDtoFromJson(json);
}

@freezed
abstract class AudioSiloSearchDto with _$AudioSiloSearchDto {
  const factory AudioSiloSearchDto({@Default(<AudioSiloSearchResultDto>[]) List<AudioSiloSearchResultDto> results}) =
      _AudioSiloSearchDto;

  factory AudioSiloSearchDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSearchDtoFromJson(json);
}

@freezed
abstract class AudioSiloSearchResultDto with _$AudioSiloSearchResultDto {
  const factory AudioSiloSearchResultDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? author,
    @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) String? feedUrl,
    @JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString) String? artworkUrl,
    @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) int? episodeCount,
  }) = _AudioSiloSearchResultDto;

  factory AudioSiloSearchResultDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSearchResultDtoFromJson(json);
}

@freezed
abstract class AudioSiloFetchResponseDto with _$AudioSiloFetchResponseDto {
  const factory AudioSiloFetchResponseDto({required AudioSiloFetchDto fetch}) = _AudioSiloFetchResponseDto;

  factory AudioSiloFetchResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFetchResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloFetchDto with _$AudioSiloFetchDto {
  const factory AudioSiloFetchDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? state,
    @JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic) int? bytesReceived,
    @JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic) int? bytesTotal,
    AudioSiloPodcastErrorDto? error,
  }) = _AudioSiloFetchDto;

  factory AudioSiloFetchDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFetchDtoFromJson(json);
}

@freezed
abstract class AudioSiloOpmlImportResponseDto with _$AudioSiloOpmlImportResponseDto {
  const factory AudioSiloOpmlImportResponseDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @Default(<AudioSiloOpmlImportRowDto>[]) List<AudioSiloOpmlImportRowDto> rows,
  }) = _AudioSiloOpmlImportResponseDto;

  factory AudioSiloOpmlImportResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloOpmlImportResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloOpmlImportRowDto with _$AudioSiloOpmlImportRowDto {
  const factory AudioSiloOpmlImportRowDto({
    @JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic) int? outlineIndex,
    @JsonKey(fromJson: jsonNonEmptyString) String? status,
    @JsonKey(fromJson: jsonNonEmptyString) String? feed,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? private,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic) String? requestId,
    @JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic) int? duplicateOf,
    AudioSiloPodcastErrorDto? error,
  }) = _AudioSiloOpmlImportRowDto;

  factory AudioSiloOpmlImportRowDto.fromJson(Map<String, dynamic> json) => _$AudioSiloOpmlImportRowDtoFromJson(json);
}
