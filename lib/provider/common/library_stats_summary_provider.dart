import 'package:backend_core/backend_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/backend/backend_providers.dart';

part 'library_stats_summary_provider.g.dart';

@riverpod
Future<LibraryStatsSummary?> libraryStatsSummary(Ref ref) async {
  final service = ref.watch(activeBackendProvider)?.libraryStats;
  if (service == null) {
    return null;
  }

  return service.fetchLibraryStats();
}
