part of 'collection_provider.dart';

mixin _CollectionServerSync on _$CollectionsNotifier {
  Map<String, int> get itemRevisions;

  Future<Collection> _toLegacyCollectionWithItems(MediaCollection collection);
  void invalidateListRequests();
  void applyServerUpdate(Collection item);
  void applyServerRemoval(String id);

  Future<void> synchronizeCollection(String id) async {
    final revision = itemRevisions.update(id, (value) => value + 1, ifAbsent: () => 1);
    invalidateListRequests();

    try {
      final api = ref.read(absApiProvider);
      final Collection? item;
      if (api != null) {
        item = (await api.getListApi().getCollection(
          id,
          extra: const {'noCache': true, 'skipCacheOnError': true},
        )).data;
      } else {
        final collectionsService = ref.read(activeBackendProvider)?.collections;
        if (collectionsService == null) {
          throw Exception('API not available.');
        }

        final fetched = await collectionsService.getCollection(id, forceRefresh: true);
        item = fetched == null ? null : await _toLegacyCollectionWithItems(fetched);
      }

      if (!ref.mounted || itemRevisions[id] != revision) {
        return;
      }
      if (item == null) {
        applyServerRemoval(id);
        return;
      }
      if (item.id != id || item.libraryId != libraryId) {
        throw const FormatException('Invalid collection response.');
      }

      applyServerUpdate(item);
    } on BackendNotFoundException {
      if (!ref.mounted || itemRevisions[id] != revision) {
        return;
      }

      applyServerRemoval(id);
    } catch (error, stackTrace) {
      if (!ref.mounted || itemRevisions[id] != revision) {
        return;
      }

      final status = error is DioException ? error.response?.statusCode : null;
      if (status == 403 || status == 404) {
        applyServerRemoval(id);
        return;
      }

      final current = state.value;
      if (current != null) {
        state = AsyncData(current.copyWith(error: error, stackTrace: stackTrace, isLoadingNextPage: false));
      }
    }
  }
}
