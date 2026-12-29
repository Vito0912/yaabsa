import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_server_dto.freezed.dart';
part 'audiosilo_server_dto.g.dart';

@freezed
abstract class AudioSiloServerOidcDto with _$AudioSiloServerOidcDto {
  const factory AudioSiloServerOidcDto({@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name}) =
      _AudioSiloServerOidcDto;

  factory AudioSiloServerOidcDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerOidcDtoFromJson(json);
}

@freezed
abstract class AudioSiloServerAuthDto with _$AudioSiloServerAuthDto {
  const factory AudioSiloServerAuthDto({
    @JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> methods,
    @JsonKey(name: 'oidc') AudioSiloServerOidcDto? oidc,
  }) = _AudioSiloServerAuthDto;

  factory AudioSiloServerAuthDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerAuthDtoFromJson(json);
}

@freezed
abstract class AudioSiloServerDemoDto with _$AudioSiloServerDemoDto {
  const factory AudioSiloServerDemoDto({
    @JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool enabled,
  }) = _AudioSiloServerDemoDto;

  factory AudioSiloServerDemoDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerDemoDtoFromJson(json);
}

@freezed
abstract class AudioSiloServerCapabilitiesDto with _$AudioSiloServerCapabilitiesDto {
  const factory AudioSiloServerCapabilitiesDto({
    @JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic) bool? apiKeys,
    @JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic) bool? coverSizes,
    @JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic) bool? transcode,
    @JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic) bool? listeningSync,
    @JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic) bool? listeningStay,
    @JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic) bool? websocket,
    @JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic) bool? oidc,
    @JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic) bool? browsePeople,
    @JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic) bool? seriesMemberships,
    @JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic) bool? seriesBooks,
    @JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic) bool? collections,
    @JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic) bool? userStats,
    @JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic) bool? annotations,
    @JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic) bool? bookmarkClientId,
    @JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic) bool? progressEdit,
    @JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic) bool? ebooks,
    @JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic) bool? readalong,
    @JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic) bool? podcasts,
    @JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic) bool? podcastFetch,
    @JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic) bool? podcastDiscovery,
    @JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic) bool? podcastOpml,
    @JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic) bool? podcastRequestDismiss,
    @JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic) bool? nextBook,
    @JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic) bool? ratings,
    @JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic) bool? queue,
    @JsonKey(name: 'household', fromJson: jsonBoolFromDynamic) bool? household,
    @JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic) bool? householdMembers,
    @JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic) bool? cast,
    @JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic) bool? metadata,
    @JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic) bool? metaBundle,
    @JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic) bool? metaCovers,
    @JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic) bool? otherRecordings,
    @JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic) bool? personPortraits,
    @JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic) bool? personDescriptions,
    @JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic) bool? addresses,
    @JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic) bool? myDevices,
    @JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic) bool? upcoming,
    @JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic) bool? upcomingCalendar,
    @JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic) bool? upcomingCovers,
    @JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic) bool? renditions,
    @JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic) bool? kosync,
    @JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic) bool? opds,
    @JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic) bool? bridge,
    @JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic) bool? upload,
    @JsonKey(name: 'export', fromJson: jsonBoolFromDynamic) bool? export,
    @JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic) bool? unauthorizedMark,
    @JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic) bool? adminUi,
    @JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic) bool? webPlayer,
    @JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic) bool? audible,
    @JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic) bool? contributions,
  }) = _AudioSiloServerCapabilitiesDto;

  factory AudioSiloServerCapabilitiesDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloServerCapabilitiesDtoFromJson(json);
}

@freezed
abstract class AudioSiloServerDto with _$AudioSiloServerDto {
  const factory AudioSiloServerDto({
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,
    @JsonKey(name: 'version', fromJson: jsonStringFromDynamic) String? version,
    @JsonKey(name: 'api', fromJson: jsonStringFromDynamic) String? api,
    @JsonKey(name: 'capabilities') AudioSiloServerCapabilitiesDto? capabilities,
    @JsonKey(name: 'auth') AudioSiloServerAuthDto? auth,
    @JsonKey(name: 'demo') AudioSiloServerDemoDto? demo,
    @JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> renditions,
  }) = _AudioSiloServerDto;

  factory AudioSiloServerDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerDtoFromJson(json);
}
