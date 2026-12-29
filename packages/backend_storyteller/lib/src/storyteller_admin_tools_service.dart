import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_account_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_path_rewrite_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_storage_dto.dart';

class StorytellerServerAdminToolsService implements BackendServerAdminToolsService {
  StorytellerServerAdminToolsService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<ServerInvite>> listInvites() async {
    final response = await _client.request<dynamic>('/api/v2/invites', method: 'GET', noCache: true);
    final raw = response.data;
    if (raw is! List) {
      return const <ServerInvite>[];
    }

    final invites = <ServerInvite>[];
    for (final entry in raw) {
      if (entry is! Map) {
        continue;
      }

      final map = jsonMapFromDynamic(entry);
      final key = jsonNonEmptyString(map['key']);
      final email = jsonNonEmptyString(map['email']);
      if (key == null || email == null) {
        continue;
      }

      invites.add(
        ServerInvite(
          key: key,
          email: email,
          status: jsonNonEmptyString(map['status']),
          createdAtEpochMs: parseIsoEpochMs(map['createdAt']),
        ),
      );
    }

    return List<ServerInvite>.unmodifiable(invites);
  }

  @override
  Future<ServerInvite> createInvite({required String email}) async {
    final dto = await _client.requestObject<StorytellerInviteDto>(
      '/api/v2/invites',
      method: 'POST',
      data: <String, dynamic>{'email': email, 'bookList': true, 'bookRead': true, 'bookDownload': true},
      fromJson: StorytellerInviteDto.fromJson,
      noCache: true,
    );

    final key = dto.key;
    if (key == null) {
      throw const BackendServerException('Storyteller create invite response missing key');
    }

    return ServerInvite(key: key, email: dto.email ?? email);
  }

  @override
  Future<void> deleteInvite(String inviteKey) async {
    await _client.request<dynamic>(
      '/api/v2/invites/${Uri.encodeComponent(inviteKey)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<ServerStorageUsage> getStorageUsage() async {
    final dto = await _client.requestObject<StorytellerStorageDto>(
      '/api/v2/maintenance/storage',
      method: 'GET',
      fromJson: StorytellerStorageDto.fromJson,
      noCache: true,
    );

    return ServerStorageUsage(
      imageCacheBytes: dto.imageCache.bytes ?? 0,
      staleUploadsBytes: dto.uploads.bytes ?? 0,
      logsBytes: dto.logs.bytes ?? 0,
    );
  }

  @override
  Future<ServerPathInfo> getPathInfo() async {
    final dto = await _client.requestObject<StorytellerPathsDto>(
      '/api/v2/paths',
      method: 'GET',
      fromJson: StorytellerPathsDto.fromJson,
      noCache: true,
    );

    return ServerPathInfo(anchor: dto.anchor, currentDataDir: dto.currentDataDir);
  }

  @override
  Future<PathRewriteResult> rewritePaths({required String from, required String to, bool dryRun = true}) async {
    final dto = await _client.requestObject<StorytellerRewriteDto>(
      '/api/v2/paths/rewrite',
      method: 'POST',
      data: <String, dynamic>{'from': from, 'to': to, 'dryRun': dryRun},
      fromJson: StorytellerRewriteDto.fromJson,
      noCache: true,
    );

    return PathRewriteResult(
      dryRun: dryRun,
      details: {
        if (dto.preview case final preview?) 'preview': preview.toJson(),
        if (dto.result case final result?) 'result': result.toJson(),
      },
    );
  }
}
