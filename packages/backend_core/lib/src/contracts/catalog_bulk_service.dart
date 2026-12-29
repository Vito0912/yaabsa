abstract interface class BackendCatalogBulkService {
  Future<void> bulkAddTags({required List<String> itemIds, required List<String> tags});

  Future<void> bulkRemoveTags({required List<String> itemIds, required List<String> tags});

  Future<void> bulkDeleteItems(List<String> itemIds);

  Uri? buildBulkExportZipUri(List<String> itemIds);
}
