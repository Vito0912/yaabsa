import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_data.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/core/user_providers.dart';

part 'library_filter_data_provider.g.dart';

@Riverpod(keepAlive: true)
Future<LibraryFilterData?> libraryFilterData(Ref ref, String libraryId) async {
  final catalog = ref.watch(activeBackendProvider)?.catalogEntities;
  if (catalog != null) {
    final metadata = await catalog.fetchFilterData(libraryId, forceRefresh: ref.isRefresh);
    return metadata.toLegacyFilterData();
  }

  final api = ref.watch(absApiProvider);
  if (api == null) {
    return null;
  }

  final response = await api.getLibraryApi().getLibraryFilterData(
    libraryId,
    extra: const <String, dynamic>{'doNotCache': true},
  );
  return response.data?.filterData;
}
