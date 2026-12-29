import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_settings_dto.dart';

class StorytellerServerConfigService implements BackendServerConfigService {
  StorytellerServerConfigService({required this._client});

  final BackendDioClient _client;

  @override
  Future<ServerConfigSnapshot> getServerConfig() async {
    final dto = await _client.requestObject<StorytellerSettingsDto>(
      '/api/v2/settings',
      method: 'GET',
      fromJson: StorytellerSettingsDto.fromJson,
      noCache: true,
    );

    return ServerConfigSnapshot(
      libraryName: dto.libraryName ?? '',
      webUrl: dto.webUrl ?? '',
      opdsEnabled: dto.opdsEnabled ?? false,
      opdsPageSize: dto.opdsPageSize ?? 50,
      epub2ImportStrategy: dto.epub2ImportStrategy ?? '',
      importMode: dto.importMode ?? '',
      scanCronExpression: dto.scanCronExpression ?? '',
      parallelTranscodes: dto.parallelTranscodes ?? 1,
      disablePasswordLogin: dto.disablePasswordLogin ?? false,
    );
  }

  @override
  Future<void> updateServerConfig(Map<String, Object?> patch) async {
    await _client.request<dynamic>(
      '/api/v2/settings',
      method: 'PUT',
      data: Map<String, Object?>.from(patch),
      noCache: true,
    );
  }

  @override
  Future<ServerOrphansSummary> getOrphans() async {
    final dto = await _client.requestObject<StorytellerOrphansDto>(
      '/api/v2/maintenance/orphans',
      method: 'GET',
      fromJson: StorytellerOrphansDto.fromJson,
      noCache: true,
    );

    return ServerOrphansSummary(
      folderCount: dto.folders.length,
      imageCount: dto.images.count ?? 0,
      imageBytes: dto.images.bytes ?? 0,
    );
  }

  @override
  Future<void> cleanStaleUploads() async {
    await _client.request<dynamic>('/api/v2/maintenance/uploads', method: 'DELETE', noCache: true);
  }
}
