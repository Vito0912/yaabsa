import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AudioSilo exposes legacy entries as bookmarks and keeps their mutation routes separate', () async {
    final requests = <RequestOptions>[];
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add(request);
          final body = switch ((request.method, request.path)) {
            ('GET', '/api/v1/me/bookmarks') => {
              'bookmarks': [
                {'id': 7, 'library_id': 1, 'path': 'Book', 'position': 24, 'note': 'Bookmark'},
              ],
            },
            ('GET', '/api/v1/me/notes') => {
              'notes': [
                {'id': 7, 'library_id': 1, 'path': 'Book', 'body': 'Imported bookmark'},
              ],
            },
            ('PATCH', '/api/v1/notes/7') => {'id': 7, 'body': 'Updated bookmark'},
            ('DELETE', '/api/v1/notes/7') => null,
            ('POST', '/api/v1/libraries/1/bookmarks') => {
              'id': 8,
              'library_id': 1,
              'path': 'Book',
              'position': 25,
              'note': 'New bookmark',
            },
            _ => throw StateError('Unexpected request: ${request.method} ${request.path}'),
          };

          handler.resolve(Response(requestOptions: request, data: body, statusCode: 200));
        },
      ),
    );
    final backend = AudioSiloBackend(dio: dio, baseUrl: 'https://example.test');
    addTearDown(backend.dispose);
    final service = backend.bookmarks!;

    final bookmarks = await service.fetchBookmarks();
    final regular = bookmarks.singleWhere((bookmark) => bookmark.title == 'Bookmark');
    final imported = bookmarks.singleWhere((bookmark) => bookmark.title == 'Imported bookmark');
    expect(imported.itemId, regular.itemId);
    expect(imported.id, isNot(regular.id));
    expect(imported.timeSeconds, 0);
    expect(imported.supportsLabels, isFalse);
    expect(imported.supportsOfflineMutations, isFalse);

    final updated = await service.updateBookmark(
      itemId: imported.itemId,
      timeSeconds: imported.timeSeconds,
      title: 'Updated bookmark',
      bookmarkId: imported.id,
    );
    expect(updated.title, 'Updated bookmark');
    expect(updated.id, imported.id);

    await service.deleteBookmark(
      itemId: imported.itemId,
      timeSeconds: imported.timeSeconds,
      bookmarkId: imported.id,
    );
    await service.createBookmark(itemId: regular.itemId, timeSeconds: 25, title: 'New bookmark');

    expect(requests.map((request) => (request.method, request.path)), containsAll([
      ('GET', '/api/v1/me/bookmarks'),
      ('GET', '/api/v1/me/notes'),
      ('PATCH', '/api/v1/notes/7'),
      ('DELETE', '/api/v1/notes/7'),
      ('POST', '/api/v1/libraries/1/bookmarks'),
    ]));
  });
}
