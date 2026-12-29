import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class StorytellerCatalogBulkService implements BackendCatalogBulkService {
  StorytellerCatalogBulkService({required this._client, required this._baseUrlProvider, required this._onMutated});

  final BackendDioClient _client;
  final String Function() _baseUrlProvider;
  final void Function() _onMutated;

  @override
  Future<void> bulkAddTags({required List<String> itemIds, required List<String> tags}) async {
    if (itemIds.isEmpty || tags.isEmpty) {
      return;
    }

    final body = <String, dynamic>{'books': itemIds, 'tags': tags};
    await _client.request<dynamic>('/api/v2/books/tags', method: 'POST', data: body, noCache: true);
    _onMutated();
  }

  @override
  Future<void> bulkRemoveTags({required List<String> itemIds, required List<String> tags}) async {
    if (itemIds.isEmpty || tags.isEmpty) {
      return;
    }

    final body = <String, dynamic>{'books': itemIds, 'tags': tags};
    await _client.request<dynamic>('/api/v2/books/tags', method: 'DELETE', data: body, noCache: true);
    _onMutated();
  }

  @override
  Future<void> bulkDeleteItems(List<String> itemIds) async {
    if (itemIds.isEmpty) {
      return;
    }

    final body = <String, dynamic>{'books': itemIds};
    await _client.request<dynamic>('/api/v2/books', method: 'DELETE', data: body, noCache: true);
    _onMutated();
  }

  @override
  Uri? buildBulkExportZipUri(List<String> itemIds) {
    final cleanedIds = <String>[];
    for (final rawId in itemIds) {
      final trimmed = rawId.trim();
      if (trimmed.isNotEmpty) {
        cleanedIds.add(trimmed);
      }
    }

    if (cleanedIds.isEmpty) {
      return null;
    }

    final baseUrl = _baseUrlProvider().trim();
    if (baseUrl.isEmpty) {
      return null;
    }

    final endpointUrl = joinUrlPath(baseUrl, '/api/v2/books/export');
    final parsedUri = Uri.tryParse(endpointUrl);
    if (parsedUri == null) {
      return null;
    }

    return parsedUri.replace(
      queryParameters: <String, String>{...parsedUri.queryParameters, 'books': cleanedIds.join(',')},
    );
  }
}
