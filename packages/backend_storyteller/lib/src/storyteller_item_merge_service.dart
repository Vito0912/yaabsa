import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class StorytellerItemMergeService implements BackendItemMergeService {
  StorytellerItemMergeService({required this._client, required this._onMerged});

  final BackendDioClient _client;
  final void Function() _onMerged;

  @override
  Future<void> mergeItems(MergeItemsRequest request) async {
    final body = <String, dynamic>{
      'from': request.sourceItemIds,
      'update': <String, dynamic>{
        'title': request.title,
        'subtitle': request.subtitle,
        'language': request.language,
        'description': request.description,
        'publicationDate': request.publicationDate,
      },
      'relations': const <String, dynamic>{},
    };

    await _client.request<dynamic>('/api/v2/books/merge', method: 'POST', data: body, noCache: true);
    _onMerged();
  }
}
