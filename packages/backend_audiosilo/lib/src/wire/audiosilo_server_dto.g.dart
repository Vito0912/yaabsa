// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_server_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloServerOidcDto _$AudioSiloServerOidcDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloServerOidcDto(name: jsonStringFromDynamic(json['name']));

Map<String, dynamic> _$AudioSiloServerOidcDtoToJson(_AudioSiloServerOidcDto instance) => <String, dynamic>{
  'name': instance.name,
};

_AudioSiloServerAuthDto _$AudioSiloServerAuthDtoFromJson(Map<String, dynamic> json) => _AudioSiloServerAuthDto(
  methods: json['methods'] == null ? const <String>[] : jsonStringListFromDynamic(json['methods']),
  oidc: json['oidc'] == null ? null : AudioSiloServerOidcDto.fromJson(json['oidc'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloServerAuthDtoToJson(_AudioSiloServerAuthDto instance) => <String, dynamic>{
  'methods': instance.methods,
  'oidc': instance.oidc,
};

_AudioSiloServerDemoDto _$AudioSiloServerDemoDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloServerDemoDto(enabled: json['enabled'] == null ? false : jsonBoolRequiredFromDynamic(json['enabled']));

Map<String, dynamic> _$AudioSiloServerDemoDtoToJson(_AudioSiloServerDemoDto instance) => <String, dynamic>{
  'enabled': instance.enabled,
};

_AudioSiloServerCapabilitiesDto _$AudioSiloServerCapabilitiesDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloServerCapabilitiesDto(
      apiKeys: jsonBoolFromDynamic(json['api_keys']),
      coverSizes: jsonBoolFromDynamic(json['cover_sizes']),
      transcode: jsonBoolFromDynamic(json['transcode']),
      listeningSync: jsonBoolFromDynamic(json['listening_sync']),
      listeningStay: jsonBoolFromDynamic(json['listening_stay']),
      websocket: jsonBoolFromDynamic(json['websocket']),
      oidc: jsonBoolFromDynamic(json['oidc']),
      browsePeople: jsonBoolFromDynamic(json['browse_people']),
      seriesMemberships: jsonBoolFromDynamic(json['series_memberships']),
      seriesBooks: jsonBoolFromDynamic(json['series_books']),
      collections: jsonBoolFromDynamic(json['collections']),
      userStats: jsonBoolFromDynamic(json['user_stats']),
      annotations: jsonBoolFromDynamic(json['annotations']),
      bookmarkClientId: jsonBoolFromDynamic(json['bookmark_client_id']),
      progressEdit: jsonBoolFromDynamic(json['progress_edit']),
      ebooks: jsonBoolFromDynamic(json['ebooks']),
      readalong: jsonBoolFromDynamic(json['readalong']),
      podcasts: jsonBoolFromDynamic(json['podcasts']),
      podcastFetch: jsonBoolFromDynamic(json['podcast_fetch']),
      podcastDiscovery: jsonBoolFromDynamic(json['podcast_discovery']),
      podcastOpml: jsonBoolFromDynamic(json['podcast_opml']),
      podcastRequestDismiss: jsonBoolFromDynamic(json['podcast_request_dismiss']),
      nextBook: jsonBoolFromDynamic(json['next_book']),
      ratings: jsonBoolFromDynamic(json['ratings']),
      queue: jsonBoolFromDynamic(json['queue']),
      household: jsonBoolFromDynamic(json['household']),
      householdMembers: jsonBoolFromDynamic(json['household_members']),
      cast: jsonBoolFromDynamic(json['cast']),
      metadata: jsonBoolFromDynamic(json['metadata']),
      metaBundle: jsonBoolFromDynamic(json['meta_bundle']),
      metaCovers: jsonBoolFromDynamic(json['meta_covers']),
      otherRecordings: jsonBoolFromDynamic(json['other_recordings']),
      personPortraits: jsonBoolFromDynamic(json['person_portraits']),
      personDescriptions: jsonBoolFromDynamic(json['person_descriptions']),
      addresses: jsonBoolFromDynamic(json['addresses']),
      myDevices: jsonBoolFromDynamic(json['my_devices']),
      upcoming: jsonBoolFromDynamic(json['upcoming']),
      upcomingCalendar: jsonBoolFromDynamic(json['upcoming_calendar']),
      upcomingCovers: jsonBoolFromDynamic(json['upcoming_covers']),
      renditions: jsonBoolFromDynamic(json['renditions']),
      kosync: jsonBoolFromDynamic(json['kosync']),
      opds: jsonBoolFromDynamic(json['opds']),
      bridge: jsonBoolFromDynamic(json['bridge']),
      upload: jsonBoolFromDynamic(json['upload']),
      export: jsonBoolFromDynamic(json['export']),
      unauthorizedMark: jsonBoolFromDynamic(json['unauthorized_mark']),
      adminUi: jsonBoolFromDynamic(json['admin_ui']),
      webPlayer: jsonBoolFromDynamic(json['web_player']),
      audible: jsonBoolFromDynamic(json['audible']),
      contributions: jsonBoolFromDynamic(json['contributions']),
    );

Map<String, dynamic> _$AudioSiloServerCapabilitiesDtoToJson(_AudioSiloServerCapabilitiesDto instance) =>
    <String, dynamic>{
      'api_keys': instance.apiKeys,
      'cover_sizes': instance.coverSizes,
      'transcode': instance.transcode,
      'listening_sync': instance.listeningSync,
      'listening_stay': instance.listeningStay,
      'websocket': instance.websocket,
      'oidc': instance.oidc,
      'browse_people': instance.browsePeople,
      'series_memberships': instance.seriesMemberships,
      'series_books': instance.seriesBooks,
      'collections': instance.collections,
      'user_stats': instance.userStats,
      'annotations': instance.annotations,
      'bookmark_client_id': instance.bookmarkClientId,
      'progress_edit': instance.progressEdit,
      'ebooks': instance.ebooks,
      'readalong': instance.readalong,
      'podcasts': instance.podcasts,
      'podcast_fetch': instance.podcastFetch,
      'podcast_discovery': instance.podcastDiscovery,
      'podcast_opml': instance.podcastOpml,
      'podcast_request_dismiss': instance.podcastRequestDismiss,
      'next_book': instance.nextBook,
      'ratings': instance.ratings,
      'queue': instance.queue,
      'household': instance.household,
      'household_members': instance.householdMembers,
      'cast': instance.cast,
      'metadata': instance.metadata,
      'meta_bundle': instance.metaBundle,
      'meta_covers': instance.metaCovers,
      'other_recordings': instance.otherRecordings,
      'person_portraits': instance.personPortraits,
      'person_descriptions': instance.personDescriptions,
      'addresses': instance.addresses,
      'my_devices': instance.myDevices,
      'upcoming': instance.upcoming,
      'upcoming_calendar': instance.upcomingCalendar,
      'upcoming_covers': instance.upcomingCovers,
      'renditions': instance.renditions,
      'kosync': instance.kosync,
      'opds': instance.opds,
      'bridge': instance.bridge,
      'upload': instance.upload,
      'export': instance.export,
      'unauthorized_mark': instance.unauthorizedMark,
      'admin_ui': instance.adminUi,
      'web_player': instance.webPlayer,
      'audible': instance.audible,
      'contributions': instance.contributions,
    };

_AudioSiloServerDto _$AudioSiloServerDtoFromJson(Map<String, dynamic> json) => _AudioSiloServerDto(
  name: jsonStringFromDynamic(json['name']),
  serverId: jsonStringFromDynamic(json['server_id']),
  version: jsonStringFromDynamic(json['version']),
  api: jsonStringFromDynamic(json['api']),
  capabilities: json['capabilities'] == null
      ? null
      : AudioSiloServerCapabilitiesDto.fromJson(json['capabilities'] as Map<String, dynamic>),
  auth: json['auth'] == null ? null : AudioSiloServerAuthDto.fromJson(json['auth'] as Map<String, dynamic>),
  demo: json['demo'] == null ? null : AudioSiloServerDemoDto.fromJson(json['demo'] as Map<String, dynamic>),
  renditions: json['renditions'] == null ? const <String>[] : jsonStringListFromDynamic(json['renditions']),
);

Map<String, dynamic> _$AudioSiloServerDtoToJson(_AudioSiloServerDto instance) => <String, dynamic>{
  'name': instance.name,
  'server_id': instance.serverId,
  'version': instance.version,
  'api': instance.api,
  'capabilities': instance.capabilities,
  'auth': instance.auth,
  'demo': instance.demo,
  'renditions': instance.renditions,
};
