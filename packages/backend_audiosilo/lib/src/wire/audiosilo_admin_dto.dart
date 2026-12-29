import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_admin_dto.freezed.dart';
part 'audiosilo_admin_dto.g.dart';

@freezed
abstract class AudioSiloBackupDto with _$AudioSiloBackupDto {
  const factory AudioSiloBackupDto({
    @JsonKey(name: 'name', fromJson: jsonNonEmptyString) String? name,
    @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(name: 'kind', fromJson: jsonNonEmptyString) String? kind,
  }) = _AudioSiloBackupDto;

  factory AudioSiloBackupDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBackupDtoFromJson(json);
}

@freezed
abstract class AudioSiloBackupsResponseDto with _$AudioSiloBackupsResponseDto {
  const factory AudioSiloBackupsResponseDto({required List<AudioSiloBackupDto> backups}) = _AudioSiloBackupsResponseDto;

  factory AudioSiloBackupsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloBackupsResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloAdminBookMutationDto with _$AudioSiloAdminBookMutationDto {
  const factory AudioSiloAdminBookMutationDto({required AudioSiloEditedBookDto book}) = _AudioSiloAdminBookMutationDto;

  factory AudioSiloAdminBookMutationDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloAdminBookMutationDtoFromJson(json);
}

@freezed
abstract class AudioSiloAdminChaptersMutationDto with _$AudioSiloAdminChaptersMutationDto {
  const factory AudioSiloAdminChaptersMutationDto({
    @JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,
    @JsonKey(name: 'path', fromJson: jsonNonEmptyString) String? path,
    @JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString) String? chapterSource,
    @JsonKey(name: 'count', fromJson: jsonIntFromDynamic) int? count,
  }) = _AudioSiloAdminChaptersMutationDto;

  factory AudioSiloAdminChaptersMutationDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloAdminChaptersMutationDtoFromJson(json);
}

@freezed
abstract class AudioSiloAdminCoverResponseDto with _$AudioSiloAdminCoverResponseDto {
  const factory AudioSiloAdminCoverResponseDto({required String status, required String path}) =
      _AudioSiloAdminCoverResponseDto;

  factory AudioSiloAdminCoverResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloAdminCoverResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloLibraryScanJobDto with _$AudioSiloLibraryScanJobDto {
  const factory AudioSiloLibraryScanJobDto({
    @JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,
    @JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic) String? jobId,
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'status', fromJson: jsonNonEmptyString) String? status,
    @JsonKey(name: 'state', fromJson: jsonNonEmptyString) String? state,
    @JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic) bool? queued,
    @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) String? startedAt,
    @JsonKey(name: 'message', fromJson: jsonNonEmptyString) String? message,
  }) = _AudioSiloLibraryScanJobDto;

  factory AudioSiloLibraryScanJobDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLibraryScanJobDtoFromJson(json);
}

@freezed
abstract class AudioSiloMergedBookRefDto with _$AudioSiloMergedBookRefDto {
  const factory AudioSiloMergedBookRefDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'path', fromJson: jsonNonEmptyString) String? path,
    @JsonKey(name: 'previous', fromJson: jsonStringFromDynamic) String? previous,
    @JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic) List<String>? previousValues,
  }) = _AudioSiloMergedBookRefDto;

  factory AudioSiloMergedBookRefDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMergedBookRefDtoFromJson(json);
}

@freezed
abstract class AudioSiloMergeSpellingsResponseDto with _$AudioSiloMergeSpellingsResponseDto {
  const factory AudioSiloMergeSpellingsResponseDto({
    @JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,
    @JsonKey(name: 'field', fromJson: jsonNonEmptyString) String? field,
    @JsonKey(name: 'target', fromJson: jsonNonEmptyString) String? target,
    @JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic) int? updatedCount,
    @JsonKey(name: 'books') @Default(<AudioSiloMergedBookRefDto>[]) List<AudioSiloMergedBookRefDto> books,
  }) = _AudioSiloMergeSpellingsResponseDto;

  factory AudioSiloMergeSpellingsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloMergeSpellingsResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloAdminInviteDto with _$AudioSiloAdminInviteDto {
  const factory AudioSiloAdminInviteDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'code', fromJson: jsonNonEmptyString) String? code,
    @JsonKey(name: 'token', fromJson: jsonNonEmptyString) String? token,
    @JsonKey(name: 'label', fromJson: jsonNonEmptyString) String? label,
    @JsonKey(name: 'role', fromJson: jsonNonEmptyString) String? role,
    @JsonKey(name: 'email', fromJson: jsonNonEmptyString) String? email,
    @JsonKey(name: 'status', fromJson: jsonNonEmptyString) String? status,
    @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) int? uses,
    @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) int? maxUses,
    @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt,
  }) = _AudioSiloAdminInviteDto;

  factory AudioSiloAdminInviteDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminInviteDtoFromJson(json);
}

@freezed
abstract class AudioSiloAdminInvitesResponseDto with _$AudioSiloAdminInvitesResponseDto {
  const factory AudioSiloAdminInvitesResponseDto({
    @JsonKey(name: 'invites') @Default(<AudioSiloAdminInviteDto>[]) List<AudioSiloAdminInviteDto> invites,
  }) = _AudioSiloAdminInvitesResponseDto;

  factory AudioSiloAdminInvitesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloAdminInvitesResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloAdminAuthCodeDto with _$AudioSiloAdminAuthCodeDto {
  const factory AudioSiloAdminAuthCodeDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'code', fromJson: jsonNonEmptyString) String? code,
    @JsonKey(name: 'token', fromJson: jsonNonEmptyString) String? token,
    @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) String? userId,
    @JsonKey(name: 'label', fromJson: jsonNonEmptyString) String? label,
    @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) int? maxUses,
    @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) int? uses,
    @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,
    @JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic) int? ttlDays,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt,
    @JsonKey(name: 'auth_code') AudioSiloAdminAuthCodeDto? authCode,
  }) = _AudioSiloAdminAuthCodeDto;

  factory AudioSiloAdminAuthCodeDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminAuthCodeDtoFromJson(json);
}

@freezed
abstract class AudioSiloSystemInfoDto with _$AudioSiloSystemInfoDto {
  const factory AudioSiloSystemInfoDto({
    @JsonKey(name: 'version', fromJson: jsonNonEmptyString) String? version,
    @JsonKey(name: 'commit', fromJson: jsonNonEmptyString) String? commit,
    @JsonKey(name: 'build_date', fromJson: jsonNonEmptyString) String? buildDate,
    @JsonKey(name: 'go_version', fromJson: jsonNonEmptyString) String? goVersion,
    @JsonKey(name: 'os', fromJson: jsonNonEmptyString) String? os,
    @JsonKey(name: 'arch', fromJson: jsonNonEmptyString) String? arch,
    @JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic) int? uptimeSeconds,
    @JsonKey(name: 'uptime', fromJson: jsonNonEmptyString) String? uptime,
    @JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString) String? dataDir,
    @JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic) int? dbSizeBytes,
    @JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic) int? cacheSizeBytes,
    @JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic) int? librariesCount,
    @JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic) int? booksCount,
    @JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic) int? usersCount,
  }) = _AudioSiloSystemInfoDto;

  factory AudioSiloSystemInfoDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSystemInfoDtoFromJson(json);
}

@freezed
abstract class AudioSiloUpdateStatusDto with _$AudioSiloUpdateStatusDto {
  const factory AudioSiloUpdateStatusDto({
    @JsonKey(name: 'current_version', fromJson: jsonNonEmptyString) String? currentVersion,
    @JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString) String? latestVersion,
    @JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic) bool? updateAvailable,
    @JsonKey(name: 'release_url', fromJson: jsonNonEmptyString) String? releaseUrl,
    @JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic) String? releaseNotes,
    @JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString) String? checkedAt,
    @JsonKey(name: 'channel', fromJson: jsonNonEmptyString) String? channel,
    @JsonKey(name: 'error', fromJson: jsonNonEmptyString) String? error,
  }) = _AudioSiloUpdateStatusDto;

  factory AudioSiloUpdateStatusDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUpdateStatusDtoFromJson(json);
}

@freezed
abstract class AudioSiloLogAttributeDto with _$AudioSiloLogAttributeDto {
  const factory AudioSiloLogAttributeDto({required String key, required String value}) = _AudioSiloLogAttributeDto;

  factory AudioSiloLogAttributeDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLogAttributeDtoFromJson(json);
}

@freezed
abstract class AudioSiloAdminLogEntryDto with _$AudioSiloAdminLogEntryDto {
  const factory AudioSiloAdminLogEntryDto({
    required int seq,
    required String level,
    required String message,
    required String time,
    @Default(<AudioSiloLogAttributeDto>[]) List<AudioSiloLogAttributeDto> attrs,
  }) = _AudioSiloAdminLogEntryDto;

  factory AudioSiloAdminLogEntryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminLogEntryDtoFromJson(json);
}

@freezed
abstract class AudioSiloAdminLogsResponseDto with _$AudioSiloAdminLogsResponseDto {
  const factory AudioSiloAdminLogsResponseDto({
    required List<AudioSiloAdminLogEntryDto> entries,
    @JsonKey(name: 'last_seq') required int lastSeq,
    required bool truncated,
  }) = _AudioSiloAdminLogsResponseDto;

  factory AudioSiloAdminLogsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloAdminLogsResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloEditedBookDto with _$AudioSiloEditedBookDto {
  const factory AudioSiloEditedBookDto({required String title, required String path}) = _AudioSiloEditedBookDto;
  factory AudioSiloEditedBookDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEditedBookDtoFromJson(json);
}
