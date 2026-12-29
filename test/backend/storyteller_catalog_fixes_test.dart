import 'package:backend_storyteller/backend_storyteller.dart';
import 'package:backend_storyteller/src/mappers/storyteller_item_mapper.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('series listing and getSeriesById reuse cached typed wire DTOs', () async {
    final requests = <RequestOptions>[];
    final dio = Dio(BaseOptions(baseUrl: 'https://storyteller.test'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add(request);
          final data = switch ((request.method, request.path)) {
            ('GET', '/api/v2/series') => [
              {
                'uuid': 'series-1',
                'name': 'Dune Chronicles',
                'description': 'Desert saga',
                'bookCount': 6,
                'books': [
                  {'uuid': 'book-1'},
                ],
              },
            ],
            ('GET', '/api/v2/creators') => [
              {'uuid': 'author-1', 'name': 'Frank Herbert', 'bookCount': 6},
            ],
            ('GET', '/api/v2/creators/author-1') => {
              'uuid': 'author-1',
              'name': 'Frank Herbert',
              'books': [
                {'uuid': 'book-1', 'title': 'Dune', 'tags': <String>[]},
              ],
            },
            _ => throw StateError('Unexpected request ${request.method} ${request.path}'),
          };
          handler.resolve(Response(requestOptions: request, statusCode: 200, data: data));
        },
      ),
    );

    final backend = StorytellerBackend(dio: dio, baseUrl: 'https://storyteller.test');
    addTearDown(backend.dispose);

    final page = await backend.catalogEntities!.listSeries(kStorytellerDefaultLibraryId);
    final byId = await backend.catalogEntities!.getSeriesById(kStorytellerDefaultLibraryId, 'series-1');
    final missing = await backend.catalogEntities!.getSeriesById(kStorytellerDefaultLibraryId, 'does-not-exist');
    final authors = await backend.catalogEntities!.listAuthors(kStorytellerDefaultLibraryId);
    final authorItems = await backend.catalogEntities!.getAuthorItems(kStorytellerDefaultLibraryId, 'author-1');

    expect(page.items.single.name, 'Dune Chronicles');
    expect(byId?.name, 'Dune Chronicles');
    expect(missing, isNull);
    expect(requests.where((request) => request.path == '/api/v2/series'), hasLength(1));
    expect(authors.items.single.name, 'Frank Herbert');
    expect(authorItems.single.title, 'Dune');
  });

  test('custom shelf without a display name is skipped instead of showing its UUID', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://storyteller.test'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          final data = switch ((request.method, request.path)) {
            ('GET', '/api/v2/home/sections') => [
              {'kind': 'custom', 'shelfUuid': 'raw-uuid-1234', 'enabled': true, 'position': 0},
            ],
            ('GET', '/api/v2/shelves') => <Map<String, dynamic>>[],
            _ => throw StateError('Unexpected request ${request.method} ${request.path}'),
          };
          handler.resolve(Response(requestOptions: request, statusCode: 200, data: data));
        },
      ),
    );

    final backend = StorytellerBackend(dio: dio, baseUrl: 'https://storyteller.test');
    addTearDown(backend.dispose);

    final shelves = await backend.shelves!.fetchShelves(kStorytellerDefaultLibraryId);
    expect(shelves, isEmpty);
  });
}
