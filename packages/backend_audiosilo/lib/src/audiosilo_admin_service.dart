import 'dart:typed_data';

import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_admin_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:dio/dio.dart';

class AudioSiloLibraryExportResult {
  const AudioSiloLibraryExportResult({required this.bytes, this.contentType, this.contentDisposition});

  final Uint8List bytes;
  final String? contentType;
  final String? contentDisposition;
}

class AudioSiloServerBackupsService implements BackendServerBackupsService {
  AudioSiloServerBackupsService({required this._client, required this._baseUrlProvider});

  final BackendDioClient _client;
  final String Function() _baseUrlProvider;

  @override
  Future<List<ServerBackup>> listBackups() async {
    final response = await _client.requestObject<AudioSiloBackupsResponseDto>(
      '/api/v1/admin/backups',
      method: 'GET',
      fromJson: AudioSiloBackupsResponseDto.fromJson,
      noCache: true,
    );

    final backups = <ServerBackup>[];
    for (final dto in response.backups) {
      final mapped = _mapBackupDto(dto);
      if (mapped != null) {
        backups.add(mapped);
      }
    }

    return List<ServerBackup>.unmodifiable(backups);
  }

  @override
  Future<ServerBackup?> createBackup() async {
    await _client.requestObject<AudioSiloBackupsResponseDto>(
      '/api/v1/admin/backups',
      method: 'POST',
      fromJson: AudioSiloBackupsResponseDto.fromJson,
      noCache: true,
    );

    return null;
  }

  @override
  Future<void> deleteBackup(String backupId) async {
    await _client.request<dynamic>(
      '/api/v1/admin/backups/${Uri.encodeComponent(backupId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<void> restoreBackup(String backupId) async {
    await _client.requestObject<AudioSiloBackupsResponseDto>(
      '/api/v1/admin/backups/${Uri.encodeComponent(backupId)}/restore',
      method: 'POST',
      fromJson: AudioSiloBackupsResponseDto.fromJson,
      noCache: true,
    );
  }

  Uri downloadBackupUri(String name) {
    final path = joinUrlPath(_baseUrlProvider(), '/api/v1/admin/backups/${Uri.encodeComponent(name)}');
    return Uri.parse(path);
  }

  ServerBackup? _mapBackupDto(AudioSiloBackupDto dto) {
    final name = dto.name;
    if (name == null || name.isEmpty) {
      return null;
    }

    return ServerBackup(
      id: name,
      filename: name,
      sizeBytes: dto.size,
      createdAtEpochMs: parseIsoEpochMs(dto.createdAt),
      canRestore: true,
    );
  }
}

class AudioSiloAdminService {
  AudioSiloAdminService({required this._client, this._serverCapabilitiesProvider});

  final BackendDioClient _client;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;

  Future<AudioSiloAdminBookMutationDto> editBook({
    required String itemId,
    Map<String, Object?>? set,
    List<String>? revert,
    Map<String, List<String>>? add,
    Map<String, List<String>>? remove,
    String? source,
    String? chapterSource,
    Map<String, Object?>? match,
  }) async {
    final ref = requireAudioSiloRef(itemId);
    final body = <String, dynamic>{
      if (set != null && set.isNotEmpty) 'set': set,
      if (revert != null && revert.isNotEmpty) 'revert': revert,
      if (add != null && add.isNotEmpty) 'add': add,
      if (remove != null && remove.isNotEmpty) 'remove': remove,
      'source': ?source,
      'chapter_source': ?chapterSource,
      if (match != null && match.isNotEmpty) 'match': match,
    };

    return _client.requestObject<AudioSiloAdminBookMutationDto>(
      '/api/v1/admin/libraries/${Uri.encodeComponent(ref.libraryId)}/book',
      method: 'PATCH',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: body,
      fromJson: AudioSiloAdminBookMutationDto.fromJson,
      noCache: true,
    );
  }

  Future<AudioSiloAdminChaptersMutationDto> editChapters({
    required String itemId,
    required Map<String, Object?> basis,
    required List<Map<String, Object?>> chapters,
  }) async {
    final ref = requireAudioSiloRef(itemId);

    return _client.requestObject<AudioSiloAdminChaptersMutationDto>(
      '/api/v1/admin/libraries/${Uri.encodeComponent(ref.libraryId)}/book/chapters',
      method: 'PUT',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: <String, dynamic>{'basis': basis, 'chapters': chapters},
      fromJson: AudioSiloAdminChaptersMutationDto.fromJson,
      noCache: true,
    );
  }

  Future<void> revertChapters(String itemId) async {
    final ref = requireAudioSiloRef(itemId);

    await _client.request<dynamic>(
      '/api/v1/admin/libraries/${Uri.encodeComponent(ref.libraryId)}/book/chapters',
      method: 'DELETE',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      noCache: true,
    );
  }

  Future<AudioSiloAdminCoverResponseDto> setCover({
    required String itemId,
    required List<int> bytes,
    String? contentType,
  }) async {
    final ref = requireAudioSiloRef(itemId);
    return _client.requestObject<AudioSiloAdminCoverResponseDto>(
      '/api/v1/admin/libraries/${Uri.encodeComponent(ref.libraryId)}/cover',
      method: 'PUT',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: Uint8List.fromList(bytes),
      contentType: contentType ?? 'image/jpeg',
      fromJson: AudioSiloAdminCoverResponseDto.fromJson,
      noCache: true,
    );
  }

  Future<void> deleteCover(String itemId) async {
    final ref = requireAudioSiloRef(itemId);

    await _client.request<dynamic>(
      '/api/v1/admin/libraries/${Uri.encodeComponent(ref.libraryId)}/cover',
      method: 'DELETE',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      noCache: true,
    );
  }

  Future<AudioSiloLibraryScanJobDto> scanLibrary(String libraryId) async {
    return _client.requestObject<AudioSiloLibraryScanJobDto>(
      '/api/v1/admin/libraries/${Uri.encodeComponent(libraryId)}/scan',
      method: 'POST',
      fromJson: AudioSiloLibraryScanJobDto.fromJson,
      noCache: true,
    );
  }

  Future<AudioSiloLibraryExportResult> exportLibrary({
    required String libraryId,
    List<String>? include,
    String? copies,
  }) async {
    if (_serverCapabilitiesProvider?.call()?.export == false) {
      throw const BackendUnsupportedException('AudioSilo server does not support library export');
    }

    final queryParameters = <String, dynamic>{
      if (include != null && include.isNotEmpty) 'include': include.join(','),
      if (copies != null && copies.trim().isNotEmpty) 'copies': copies.trim(),
    };

    try {
      final response = await _client.dio.request<List<int>>(
        '/api/v1/admin/libraries/${Uri.encodeComponent(libraryId)}/export',
        queryParameters: queryParameters,
        options: Options(
          method: 'GET',
          responseType: ResponseType.bytes,
          extra: <String, dynamic>{CacheBucket.noCacheExtraKey: true},
        ),
      );

      final rawBytes = response.data;
      if (rawBytes == null) {
        throw const BackendServerException('AudioSilo library export returned an empty response');
      }

      return AudioSiloLibraryExportResult(
        bytes: Uint8List.fromList(rawBytes),
        contentType: response.headers.value('content-type'),
        contentDisposition: response.headers.value('content-disposition'),
      );
    } on BackendException {
      rethrow;
    } catch (error, stackTrace) {
      throw mapDioErrorToBackendException(error, stackTrace);
    }
  }

  Future<AudioSiloMergeSpellingsResponseDto> mergeSpellings({
    required String field,
    required List<String> sources,
    required String target,
    String? libraryId,
  }) async {
    final trimmedLibraryId = libraryId?.trim();
    final body = <String, dynamic>{
      'field': field,
      'sources': sources,
      'target': target,
      if (trimmedLibraryId != null && trimmedLibraryId.isNotEmpty) 'library_id': libraryIdForBody(trimmedLibraryId),
    };

    return _client.requestObject<AudioSiloMergeSpellingsResponseDto>(
      '/api/v1/admin/books/merge',
      method: 'POST',
      data: body,
      fromJson: AudioSiloMergeSpellingsResponseDto.fromJson,
      noCache: true,
    );
  }

  Future<AudioSiloMergeSpellingsResponseDto> undoMergeSpellings({
    required String field,
    required String target,
    required List<AudioSiloMergedBookRefDto> books,
  }) async {
    final body = <String, dynamic>{
      'field': field,
      'target': target,
      'books': books.map((book) => book.toJson()).toList(growable: false),
    };

    return _client.requestObject<AudioSiloMergeSpellingsResponseDto>(
      '/api/v1/admin/books/merge/undo',
      method: 'POST',
      data: body,
      fromJson: AudioSiloMergeSpellingsResponseDto.fromJson,
      noCache: true,
    );
  }

  Future<AudioSiloAdminInvitesResponseDto> listInvites() async {
    return _client.requestObject<AudioSiloAdminInvitesResponseDto>(
      '/api/v1/admin/invites',
      method: 'GET',
      fromJson: AudioSiloAdminInvitesResponseDto.fromJson,
      noCache: true,
    );
  }

  Future<AudioSiloAdminAuthCodeDto> createUserAuthCode({
    required String userId,
    String? label,
    int? maxUses,
    int? ttlDays,
  }) async {
    final trimmedLabel = label?.trim();
    final body = <String, dynamic>{
      if (trimmedLabel != null && trimmedLabel.isNotEmpty) 'label': trimmedLabel,
      'max_uses': ?maxUses,
      'ttl_days': ?ttlDays,
    };

    final response = await _client.requestObject<AudioSiloAdminAuthCodeDto>(
      '/api/v1/admin/users/${Uri.encodeComponent(userId)}/authcode',
      method: 'POST',
      data: body,
      fromJson: AudioSiloAdminAuthCodeDto.fromJson,
      noCache: true,
    );

    return response.authCode ?? response;
  }

  Future<void> revokeAuthCode(String authCodeId) async {
    await _client.request<dynamic>(
      '/api/v1/admin/authcodes/${Uri.encodeComponent(authCodeId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  Future<AudioSiloSystemInfoDto> getSystemInfo() async {
    return _client.requestObject<AudioSiloSystemInfoDto>(
      '/api/v1/admin/system',
      method: 'GET',
      fromJson: AudioSiloSystemInfoDto.fromJson,
      noCache: true,
    );
  }

  Future<AudioSiloUpdateStatusDto> getUpdateStatus() async {
    return _client.requestObject<AudioSiloUpdateStatusDto>(
      '/api/v1/admin/update',
      method: 'GET',
      fromJson: AudioSiloUpdateStatusDto.fromJson,
      noCache: true,
    );
  }

  Future<AudioSiloAdminLogsResponseDto> fetchLogs({String? level, String? query, int? afterSeq, int? limit}) async {
    final trimmedLevel = level?.trim();
    final trimmedQuery = query?.trim();
    final queryParameters = <String, dynamic>{
      if (trimmedLevel != null && trimmedLevel.isNotEmpty) 'level': trimmedLevel,
      if (trimmedQuery != null && trimmedQuery.isNotEmpty) 'q': trimmedQuery,
      'after': ?afterSeq,
      'limit': ?limit,
    };

    return _client.requestObject<AudioSiloAdminLogsResponseDto>(
      '/api/v1/admin/logs',
      method: 'GET',
      queryParameters: queryParameters,
      fromJson: AudioSiloAdminLogsResponseDto.fromJson,
      noCache: true,
    );
  }
}
