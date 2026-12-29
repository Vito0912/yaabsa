import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fetchFilterData requests at most one book page instead of the whole library', () async {
    final requests = <RequestOptions>[];
    final dio = Dio(BaseOptions(baseUrl: 'https://audiosilo.test'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add(request);
          final data = switch (request.path) {
            '/api/v1/libraries/lib-1/authors' => <String, dynamic>{
              'authors': [
                {'name': 'Author A', 'books': 500, 'duration': 1000},
              ],
              'total_books': 500,
            },
            '/api/v1/libraries/lib-1/series' => <String, dynamic>{
              'series': [
                {'name': 'Series A', 'author': 'Author A', 'books': 3, 'duration': 300},
              ],
            },
            '/api/v1/libraries/lib-1/narrators' => <String, dynamic>{
              'narrators': [
                {'name': 'Narrator A', 'books': 10, 'duration': 500},
              ],
            },
            '/api/v1/libraries/lib-1/books' => <String, dynamic>{
              'books': [
                {
                  'id': 'b1',
                  'library_id': 'lib-1',
                  'rel_path': 'book1.m4b',
                  'title': 'Book 1',
                  'genres': ['Sci-Fi'],
                  'tags': ['Favorite'],
                  'language': 'en',
                  'publisher': 'Acme',
                  'published': '2024',
                },
              ],
              'next_cursor': 'cursor-page-2',
            },
            _ => throw StateError('Unexpected request ${request.method} ${request.path}'),
          };
          handler.resolve(Response(requestOptions: request, statusCode: 200, data: data));
        },
      ),
    );

    final backend = AudioSiloBackend(dio: dio, baseUrl: 'https://audiosilo.test');
    addTearDown(backend.dispose);

    final filterData = await backend.catalogEntities!.fetchFilterData('lib-1');
    final bookRequests = requests.where((request) => request.path == '/api/v1/libraries/lib-1/books').toList();

    expect(bookRequests, hasLength(1));
    expect(filterData.genres, ['Sci-Fi']);
    expect(filterData.tags, ['Favorite']);
    expect(filterData.languages, ['en']);
    expect(filterData.publishers, ['Acme']);
    expect(filterData.publishedDecades, ['2020s']);
    expect(filterData.bookCount, 500);
  });

  test('random sorting keeps a stable order across pages until refreshed', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://audiosilo.test'));
    final allBooks = List<Map<String, dynamic>>.generate(
      10,
      (index) => <String, dynamic>{
        'id': 'b$index',
        'library_id': 'lib-1',
        'rel_path': 'book$index.m4b',
        'title': 'Book $index',
      },
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          handler.resolve(
            Response(
              requestOptions: request,
              statusCode: 200,
              data: <String, dynamic>{'books': allBooks, 'next_cursor': null},
            ),
          );
        },
      ),
    );

    final backend = AudioSiloBackend(dio: dio, baseUrl: 'https://audiosilo.test');
    addTearDown(backend.dispose);

    final page0 = await backend.libraries.listItems(
      const LibraryItemsQuery(libraryId: 'lib-1', page: 0, limit: 5, sort: LibrarySortField.random),
    );
    final page1 = await backend.libraries.listItems(
      const LibraryItemsQuery(libraryId: 'lib-1', page: 1, limit: 5, sort: LibrarySortField.random),
    );

    final ids0 = page0.items.map((item) => item.id).toSet();
    final ids1 = page1.items.map((item) => item.id).toSet();

    expect(ids0, hasLength(5));
    expect(ids1, hasLength(5));
    expect(ids0.intersection(ids1), isEmpty);
    expect(ids0.union(ids1), hasLength(10));
  });

  test('listItems does not report page item length as totalCount on later pages', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://audiosilo.test'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          handler.resolve(
            Response(
              requestOptions: request,
              statusCode: 200,
              data: <String, dynamic>{
                'books': [
                  {'id': 'b1', 'library_id': 'lib-1', 'rel_path': 'b1.m4b', 'title': 'Last Book'},
                ],
                'next_cursor': null,
              },
            ),
          );
        },
      ),
    );

    final backend = AudioSiloBackend(dio: dio, baseUrl: 'https://audiosilo.test');
    addTearDown(backend.dispose);

    final lastPage = await backend.libraries.listItems(
      const LibraryItemsQuery(libraryId: 'lib-1', page: 2, limit: 50, cursor: 'c2'),
    );
    final singlePage = await backend.libraries.listItems(
      const LibraryItemsQuery(libraryId: 'lib-1', page: 0, limit: 50),
    );

    expect(lastPage.hasMore, isFalse);
    expect(lastPage.totalCount, isNull);
    expect(singlePage.hasMore, isFalse);
    expect(singlePage.totalCount, 1);
  });
}
