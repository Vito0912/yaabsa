import 'package:backend_abs/api/admin/admin_backup_list_response.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsServerBackupsService implements BackendServerBackupsService {
  AbsServerBackupsService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<ServerBackup>> listBackups() => _requestBackups('GET');

  Future<List<ServerBackup>> _requestBackups(String method) async {
    final response = await _client.requestObject<AdminBackupListResponse>(
      '/api/backups',
      method: method,
      fromJson: AdminBackupListResponse.fromJson,
      noCache: true,
    );
    return List<ServerBackup>.unmodifiable(
      response.backups.map(
        (backup) => ServerBackup(
          id: backup.id,
          filename: backup.filename,
          path: backup.fullPath ?? backup.path,
          sizeBytes: backup.fileSize,
          createdAtEpochMs: backup.createdAt,
          serverVersion: backup.serverVersion,
          canRestore: backup.canRestore,
        ),
      ),
    );
  }

  @override
  Future<ServerBackup> createBackup() async {
    final backups = await _requestBackups('POST');
    if (backups.isEmpty) {
      throw const BackendServerException('Audiobookshelf backup creation returned no backup record');
    }
    return backups.first;
  }

  @override
  Future<void> deleteBackup(String backupId) async {
    await _client.request<dynamic>('/api/backups/${Uri.encodeComponent(backupId)}', method: 'DELETE', noCache: true);
  }

  @override
  Future<void> restoreBackup(String backupId) async {
    await _client.request<dynamic>(
      '/api/backups/${Uri.encodeComponent(backupId)}/apply',
      method: 'POST',
      noCache: true,
    );
  }
}
