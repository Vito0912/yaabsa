import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:backend_abs/api/library/search_library.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/logger.dart';

part 'library_search_provider.g.dart';

typedef LibrarySearchProviderArgs = ({String query, int? limit, String? libraryId});

@riverpod
Future<SearchLibrary?> librarySearch(Ref ref, LibrarySearchProviderArgs args) async {
  final capabilities = ref.watch(effectiveCapabilitiesProvider);
  if (!capabilities.canSearch) {
    return null;
  }

  final api = ref.watch(absApiProvider);
  final libraryId = args.libraryId ?? ref.watch(selectedLibraryProvider)?.id;
  final trimmedQuery = args.query.trim();
  if (libraryId == null || trimmedQuery.isEmpty) {
    return null;
  }

  if (api == null) {
    final backend = ref.watch(activeBackendProvider);
    if (backend == null) {
      return null;
    }

    final result = await backend.libraries.search(libraryId: libraryId, query: trimmedQuery, limit: args.limit ?? 25);
    return result.toLegacySearchLibrary(libraryId: libraryId);
  }

  final cancelToken = CancelToken();
  ref.onDispose(() => cancelToken.cancel('Search no longer observed'));
  try {
    final response = await api.getLibraryApi().getSearchLibrary(
      libraryId,
      trimmedQuery,
      limit: args.limit,
      cancelToken: cancelToken,
    );
    return response.data;
  } catch (error, stack) {
    if (error is! DioException || !CancelToken.isCancel(error)) {
      logger('Error searching library: $error\n$stack', tag: 'LibrarySearchProvider', level: InfoLevel.warning);
    }
    rethrow;
  }
}

@riverpod
Future<LibrarySearchResult> backendLibrarySearch(Ref ref, LibrarySearchProviderArgs args) async {
  final capabilities = ref.watch(effectiveCapabilitiesProvider);
  final backend = ref.watch(activeBackendProvider);
  final libraryId = args.libraryId ?? ref.watch(selectedLibraryProvider)?.id;
  final trimmedQuery = args.query.trim();

  if (!capabilities.canSearch || backend == null || libraryId == null || trimmedQuery.isEmpty) {
    return const LibrarySearchResult();
  }

  return backend.libraries.search(libraryId: libraryId, query: trimmedQuery, limit: args.limit ?? 25);
}
