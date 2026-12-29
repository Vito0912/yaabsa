import 'package:backend_core/backend_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/backend/backend_providers.dart';

part 'folders_provider.g.dart';

@riverpod
Future<List<FilesystemEntry>> folderEntries(Ref ref, {required String libraryId, String path = ''}) async {
  final filesystem = ref.watch(activeBackendProvider)?.filesystem;
  if (filesystem == null) {
    return const <FilesystemEntry>[];
  }

  return filesystem.listDirectory(libraryId: libraryId, path: path);
}

@riverpod
BackendServerFolderService? serverFolders(Ref ref) {
  final capabilities = ref.watch(effectiveCapabilitiesProvider);
  if (!capabilities.backend.management.supportsServerFolderBrowse || !capabilities.permissions.isAdmin) {
    return null;
  }

  final filesystem = ref.watch(activeBackendProvider)?.filesystem;
  if (filesystem is! BackendServerFolderService) {
    return null;
  }

  return filesystem as BackendServerFolderService;
}
