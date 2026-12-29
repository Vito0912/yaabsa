import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_backup_dto.dart';

class StorytellerServerBackupsService implements BackendServerBackupsService {
  StorytellerServerBackupsService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<ServerBackup>> listBackups() async {
    final dto = await _client.requestObject<StorytellerBackupsDto>(
      '/api/v2/backups',
      method: 'GET',
      fromJson: StorytellerBackupsDto.fromJson,
      noCache: true,
    );

    return List<ServerBackup>.unmodifiable([
      for (final backup in dto.backups)
        if (backup.name case final name?)
          ServerBackup(
            id: name,
            filename: name,
            sizeBytes: backup.size,
            createdAtEpochMs: parseIsoEpochMs(backup.createdAt),
            canRestore: false,
          ),
    ]);
  }

  @override
  Future<ServerBackup> createBackup() async {
    final dto = await _client.requestObject<StorytellerBackupDto>(
      '/api/v2/backups',
      method: 'POST',
      fromJson: StorytellerBackupDto.fromJson,
      noCache: true,
    );

    final name = dto.name;
    if (name == null) {
      throw const BackendServerException('Storyteller create backup response missing name');
    }

    return ServerBackup(id: name, filename: name, canRestore: false);
  }

  @override
  Future<void> deleteBackup(String backupId) async {
    await _client.request<dynamic>('/api/v2/backups/${Uri.encodeComponent(backupId)}', method: 'DELETE', noCache: true);
  }

  @override
  Future<void> restoreBackup(String backupId) {
    throw const BackendUnsupportedException('Storyteller does not expose an API endpoint to restore backups');
  }
}
