import 'package:backend_core/backend_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/backend/backend_providers.dart';

part 'item_statuses_provider.g.dart';

@riverpod
Future<List<ItemStatus>> itemStatuses(Ref ref) async {
  final service = ref.watch(activeBackendProvider)?.itemStatuses;
  if (service == null) {
    return const <ItemStatus>[];
  }

  return service.listStatuses();
}

@riverpod
Future<ItemStatus?> itemStatus(Ref ref, String itemId) async {
  final service = ref.watch(activeBackendProvider)?.itemStatuses;
  if (service == null) {
    return null;
  }

  return service.getItemStatus(itemId);
}

@riverpod
Future<LibraryAccess?> itemLibraryAccess(Ref ref) async {
  final library = ref.watch(activeBackendProvider)?.libraries;
  if (library is! BackendLibraryAccess) {
    final caps = ref.watch(effectiveCapabilitiesProvider);
    if (library is BackendBookFields && caps.backend.management.supportsBookFields) {
      return (process: false, configure: false, update: caps.permissions.canUpdate, create: false);
    }
    return null;
  }

  return (library as BackendLibraryAccess).access();
}
