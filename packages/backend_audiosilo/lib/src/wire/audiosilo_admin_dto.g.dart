// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_admin_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloBackupDto _$AudioSiloBackupDtoFromJson(Map<String, dynamic> json) => _AudioSiloBackupDto(
  name: jsonNonEmptyString(json['name']),
  size: jsonIntFromDynamic(json['size']),
  createdAt: jsonNonEmptyString(json['created_at']),
  kind: jsonNonEmptyString(json['kind']),
);

Map<String, dynamic> _$AudioSiloBackupDtoToJson(_AudioSiloBackupDto instance) => <String, dynamic>{
  'name': instance.name,
  'size': instance.size,
  'created_at': instance.createdAt,
  'kind': instance.kind,
};

_AudioSiloBackupsResponseDto _$AudioSiloBackupsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloBackupsResponseDto(
      backups: (json['backups'] as List<dynamic>)
          .map((e) => AudioSiloBackupDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AudioSiloBackupsResponseDtoToJson(_AudioSiloBackupsResponseDto instance) => <String, dynamic>{
  'backups': instance.backups,
};

_AudioSiloAdminBookMutationDto _$AudioSiloAdminBookMutationDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloAdminBookMutationDto(book: AudioSiloEditedBookDto.fromJson(json['book'] as Map<String, dynamic>));

Map<String, dynamic> _$AudioSiloAdminBookMutationDtoToJson(_AudioSiloAdminBookMutationDto instance) =>
    <String, dynamic>{'book': instance.book};

_AudioSiloAdminChaptersMutationDto _$AudioSiloAdminChaptersMutationDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloAdminChaptersMutationDto(
      ok: jsonBoolFromDynamic(json['ok']),
      path: jsonNonEmptyString(json['path']),
      chapterSource: jsonNonEmptyString(json['chapter_source']),
      count: jsonIntFromDynamic(json['count']),
    );

Map<String, dynamic> _$AudioSiloAdminChaptersMutationDtoToJson(_AudioSiloAdminChaptersMutationDto instance) =>
    <String, dynamic>{
      'ok': instance.ok,
      'path': instance.path,
      'chapter_source': instance.chapterSource,
      'count': instance.count,
    };

_AudioSiloAdminCoverResponseDto _$AudioSiloAdminCoverResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloAdminCoverResponseDto(status: json['status'] as String, path: json['path'] as String);

Map<String, dynamic> _$AudioSiloAdminCoverResponseDtoToJson(_AudioSiloAdminCoverResponseDto instance) =>
    <String, dynamic>{'status': instance.status, 'path': instance.path};

_AudioSiloLibraryScanJobDto _$AudioSiloLibraryScanJobDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloLibraryScanJobDto(
      ok: jsonBoolFromDynamic(json['ok']),
      jobId: jsonStringFromDynamic(json['job_id']),
      id: jsonStringFromDynamic(json['id']),
      libraryId: jsonStringFromDynamic(json['library_id']),
      status: jsonNonEmptyString(json['status']),
      state: jsonNonEmptyString(json['state']),
      queued: jsonBoolFromDynamic(json['queued']),
      startedAt: jsonNonEmptyString(json['started_at']),
      message: jsonNonEmptyString(json['message']),
    );

Map<String, dynamic> _$AudioSiloLibraryScanJobDtoToJson(_AudioSiloLibraryScanJobDto instance) => <String, dynamic>{
  'ok': instance.ok,
  'job_id': instance.jobId,
  'id': instance.id,
  'library_id': instance.libraryId,
  'status': instance.status,
  'state': instance.state,
  'queued': instance.queued,
  'started_at': instance.startedAt,
  'message': instance.message,
};

_AudioSiloMergedBookRefDto _$AudioSiloMergedBookRefDtoFromJson(Map<String, dynamic> json) => _AudioSiloMergedBookRefDto(
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  previous: jsonStringFromDynamic(json['previous']),
  previousValues: jsonStringListFromDynamic(json['previous_values']),
);

Map<String, dynamic> _$AudioSiloMergedBookRefDtoToJson(_AudioSiloMergedBookRefDto instance) => <String, dynamic>{
  'library_id': instance.libraryId,
  'path': instance.path,
  'previous': instance.previous,
  'previous_values': instance.previousValues,
};

_AudioSiloMergeSpellingsResponseDto _$AudioSiloMergeSpellingsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloMergeSpellingsResponseDto(
      ok: jsonBoolFromDynamic(json['ok']),
      field: jsonNonEmptyString(json['field']),
      target: jsonNonEmptyString(json['target']),
      updatedCount: jsonIntFromDynamic(json['updated_count']),
      books:
          (json['books'] as List<dynamic>?)
              ?.map((e) => AudioSiloMergedBookRefDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloMergedBookRefDto>[],
    );

Map<String, dynamic> _$AudioSiloMergeSpellingsResponseDtoToJson(_AudioSiloMergeSpellingsResponseDto instance) =>
    <String, dynamic>{
      'ok': instance.ok,
      'field': instance.field,
      'target': instance.target,
      'updated_count': instance.updatedCount,
      'books': instance.books,
    };

_AudioSiloAdminInviteDto _$AudioSiloAdminInviteDtoFromJson(Map<String, dynamic> json) => _AudioSiloAdminInviteDto(
  id: jsonStringFromDynamic(json['id']),
  code: jsonNonEmptyString(json['code']),
  token: jsonNonEmptyString(json['token']),
  label: jsonNonEmptyString(json['label']),
  role: jsonNonEmptyString(json['role']),
  email: jsonNonEmptyString(json['email']),
  status: jsonNonEmptyString(json['status']),
  uses: jsonIntFromDynamic(json['uses']),
  maxUses: jsonIntFromDynamic(json['max_uses']),
  usesRemaining: jsonIntFromDynamic(json['uses_remaining']),
  createdAt: jsonNonEmptyString(json['created_at']),
  expiresAt: jsonNonEmptyString(json['expires_at']),
);

Map<String, dynamic> _$AudioSiloAdminInviteDtoToJson(_AudioSiloAdminInviteDto instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'token': instance.token,
  'label': instance.label,
  'role': instance.role,
  'email': instance.email,
  'status': instance.status,
  'uses': instance.uses,
  'max_uses': instance.maxUses,
  'uses_remaining': instance.usesRemaining,
  'created_at': instance.createdAt,
  'expires_at': instance.expiresAt,
};

_AudioSiloAdminInvitesResponseDto _$AudioSiloAdminInvitesResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloAdminInvitesResponseDto(
      invites:
          (json['invites'] as List<dynamic>?)
              ?.map((e) => AudioSiloAdminInviteDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloAdminInviteDto>[],
    );

Map<String, dynamic> _$AudioSiloAdminInvitesResponseDtoToJson(_AudioSiloAdminInvitesResponseDto instance) =>
    <String, dynamic>{'invites': instance.invites};

_AudioSiloAdminAuthCodeDto _$AudioSiloAdminAuthCodeDtoFromJson(Map<String, dynamic> json) => _AudioSiloAdminAuthCodeDto(
  id: jsonStringFromDynamic(json['id']),
  code: jsonNonEmptyString(json['code']),
  token: jsonNonEmptyString(json['token']),
  userId: jsonStringFromDynamic(json['user_id']),
  label: jsonNonEmptyString(json['label']),
  maxUses: jsonIntFromDynamic(json['max_uses']),
  uses: jsonIntFromDynamic(json['uses']),
  usesRemaining: jsonIntFromDynamic(json['uses_remaining']),
  ttlDays: jsonIntFromDynamic(json['ttl_days']),
  createdAt: jsonNonEmptyString(json['created_at']),
  expiresAt: jsonNonEmptyString(json['expires_at']),
  authCode: json['auth_code'] == null
      ? null
      : AudioSiloAdminAuthCodeDto.fromJson(json['auth_code'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioSiloAdminAuthCodeDtoToJson(_AudioSiloAdminAuthCodeDto instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'token': instance.token,
  'user_id': instance.userId,
  'label': instance.label,
  'max_uses': instance.maxUses,
  'uses': instance.uses,
  'uses_remaining': instance.usesRemaining,
  'ttl_days': instance.ttlDays,
  'created_at': instance.createdAt,
  'expires_at': instance.expiresAt,
  'auth_code': instance.authCode,
};

_AudioSiloSystemInfoDto _$AudioSiloSystemInfoDtoFromJson(Map<String, dynamic> json) => _AudioSiloSystemInfoDto(
  version: jsonNonEmptyString(json['version']),
  commit: jsonNonEmptyString(json['commit']),
  buildDate: jsonNonEmptyString(json['build_date']),
  goVersion: jsonNonEmptyString(json['go_version']),
  os: jsonNonEmptyString(json['os']),
  arch: jsonNonEmptyString(json['arch']),
  uptimeSeconds: jsonIntFromDynamic(json['uptime_seconds']),
  uptime: jsonNonEmptyString(json['uptime']),
  dataDir: jsonNonEmptyString(json['data_dir']),
  dbSizeBytes: jsonIntFromDynamic(json['db_size_bytes']),
  cacheSizeBytes: jsonIntFromDynamic(json['cache_size_bytes']),
  librariesCount: jsonIntFromDynamic(json['libraries_count']),
  booksCount: jsonIntFromDynamic(json['books_count']),
  usersCount: jsonIntFromDynamic(json['users_count']),
);

Map<String, dynamic> _$AudioSiloSystemInfoDtoToJson(_AudioSiloSystemInfoDto instance) => <String, dynamic>{
  'version': instance.version,
  'commit': instance.commit,
  'build_date': instance.buildDate,
  'go_version': instance.goVersion,
  'os': instance.os,
  'arch': instance.arch,
  'uptime_seconds': instance.uptimeSeconds,
  'uptime': instance.uptime,
  'data_dir': instance.dataDir,
  'db_size_bytes': instance.dbSizeBytes,
  'cache_size_bytes': instance.cacheSizeBytes,
  'libraries_count': instance.librariesCount,
  'books_count': instance.booksCount,
  'users_count': instance.usersCount,
};

_AudioSiloUpdateStatusDto _$AudioSiloUpdateStatusDtoFromJson(Map<String, dynamic> json) => _AudioSiloUpdateStatusDto(
  currentVersion: jsonNonEmptyString(json['current_version']),
  latestVersion: jsonNonEmptyString(json['latest_version']),
  updateAvailable: jsonBoolFromDynamic(json['update_available']),
  releaseUrl: jsonNonEmptyString(json['release_url']),
  releaseNotes: jsonStringFromDynamic(json['release_notes']),
  checkedAt: jsonNonEmptyString(json['checked_at']),
  channel: jsonNonEmptyString(json['channel']),
  error: jsonNonEmptyString(json['error']),
);

Map<String, dynamic> _$AudioSiloUpdateStatusDtoToJson(_AudioSiloUpdateStatusDto instance) => <String, dynamic>{
  'current_version': instance.currentVersion,
  'latest_version': instance.latestVersion,
  'update_available': instance.updateAvailable,
  'release_url': instance.releaseUrl,
  'release_notes': instance.releaseNotes,
  'checked_at': instance.checkedAt,
  'channel': instance.channel,
  'error': instance.error,
};

_AudioSiloLogAttributeDto _$AudioSiloLogAttributeDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloLogAttributeDto(key: json['key'] as String, value: json['value'] as String);

Map<String, dynamic> _$AudioSiloLogAttributeDtoToJson(_AudioSiloLogAttributeDto instance) => <String, dynamic>{
  'key': instance.key,
  'value': instance.value,
};

_AudioSiloAdminLogEntryDto _$AudioSiloAdminLogEntryDtoFromJson(Map<String, dynamic> json) => _AudioSiloAdminLogEntryDto(
  seq: (json['seq'] as num).toInt(),
  level: json['level'] as String,
  message: json['message'] as String,
  time: json['time'] as String,
  attrs:
      (json['attrs'] as List<dynamic>?)
          ?.map((e) => AudioSiloLogAttributeDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudioSiloLogAttributeDto>[],
);

Map<String, dynamic> _$AudioSiloAdminLogEntryDtoToJson(_AudioSiloAdminLogEntryDto instance) => <String, dynamic>{
  'seq': instance.seq,
  'level': instance.level,
  'message': instance.message,
  'time': instance.time,
  'attrs': instance.attrs,
};

_AudioSiloAdminLogsResponseDto _$AudioSiloAdminLogsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloAdminLogsResponseDto(
      entries: (json['entries'] as List<dynamic>)
          .map((e) => AudioSiloAdminLogEntryDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastSeq: (json['last_seq'] as num).toInt(),
      truncated: json['truncated'] as bool,
    );

Map<String, dynamic> _$AudioSiloAdminLogsResponseDtoToJson(_AudioSiloAdminLogsResponseDto instance) =>
    <String, dynamic>{'entries': instance.entries, 'last_seq': instance.lastSeq, 'truncated': instance.truncated};

_AudioSiloEditedBookDto _$AudioSiloEditedBookDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloEditedBookDto(title: json['title'] as String, path: json['path'] as String);

Map<String, dynamic> _$AudioSiloEditedBookDtoToJson(_AudioSiloEditedBookDto instance) => <String, dynamic>{
  'title': instance.title,
  'path': instance.path,
};
