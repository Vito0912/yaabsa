import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_storyteller/backend_storyteller.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late List<RequestOptions> requests;
  late Dio dio;
  late StorytellerBackend backend;
  final decisions = {
    'chapters': {'intro': 'approved', 'end': 'excluded'},
    'audio': [
      {'track': 'a', 'start': 1.5, 'end': null},
    ],
  };
  final book = {
    'uuid': 'one',
    'title': 'Dune',
    'tags': [],
    'authors': [
      {'name': 'Frank Herbert'},
    ],
  };
  final candidate = {
    'title': 'Dune',
    'authors': ['Frank Herbert'],
    'narrators': <String>[],
  };
  setUp(() {
    requests = [];
    dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add(request);
          final data = switch ((request.method, request.path)) {
            ('GET', '/api/v2/books/one/transcoded-audio') => [
              {'name': 'part.mp3', 'duration': null, 'present': false},
            ],
            ('POST', '/api/v2/books/one/upgrade-epub') => {'ebook': 'upgraded'},
            ('POST', '/api/v2/books/two/upgrade-epub') => {'readaloud': 'error'},
            ('POST', '/api/v2/books/one/scan') ||
            ('POST', '/api/v2/books/one/relocate-to-internal') ||
            ('POST', '/api/v2/books/one/metadata-import') => {},
            ('GET', '/api/v2/metadata') => [
              {...candidate, 'provider': 'example', 'id': 'abc'},
            ],
            ('GET', '/api/v2/metadata/book') => {
              ...candidate,
              'series': [
                {'name': 'Dune'},
              ],
            },
            ('GET', '/api/v2/books/one/alignment-decisions') ||
            ('PUT', '/api/v2/books/one/alignment-decisions') => decisions,
            ('GET', '/api/v2/books/one') || ('PUT', '/api/v2/books/one') => book,
            ('GET', '/api/v2/books') => [book],
            ('GET', '/api/v2/user/ratings') => [
              {'bookUuid': 'one', 'rating': 4},
              {'bookUuid': 'removed', 'rating': 2},
            ],
            ('GET', '/api/v1/libraries/2/item') => {'title': 'Dune', 'rel_path': 'A/B'},
            ('PATCH', '/api/v1/admin/libraries/2/book') => {
              'book': {'path': 'A/B', 'title': 'Updated'},
            },
            _ => throw StateError('Unexpected request ${request.method} ${request.path}'),
          };
          handler.resolve(Response(requestOptions: request, data: data, statusCode: 200));
        },
      ),
    );
    backend = StorytellerBackend(dio: dio, baseUrl: 'https://example.test');
    addTearDown(backend.dispose);
  });
  test('File actions use the book routes and surface partial upgrade failures', () async {
    final service = backend.bookFiles!;
    final files = await service.listTranscodedFiles('one');
    expect(files.single, const BookTranscodedFile(filename: 'part.mp3', present: false));
    await service.rescanBook('one');
    await service.relocateBook('one');
    await service.upgradeEpub('one');
    expect(requests.last.data, {'createBackup': true});
    await expectLater(service.upgradeEpub('two'), throwsA(isA<BackendServerException>()));
  });
  test('Ratings reuse one catalog load and preserve unavailable books', () async {
    final service = backend.ratings!;
    final ratings = await service.listRatings();
    expect(ratings.items.first.item?.title, 'Dune');
    expect(ratings.items.last.item, isNull);
    await service.listRatings();
    expect(requests.where((request) => request.path == '/api/v2/books'), hasLength(1));
  });
  test('Alignment decisions retain approvals and audio exclusions on save', () async {
    final service = backend.alignmentDecisions!;
    final loaded = await service.getDecisions('one');
    await service.saveDecisions(itemId: 'one', decisions: loaded);
    expect(requests.last.method, 'PUT');
    expect(requests.last.data, decisions);
  });
  test('Search resolves details and sends only selected fields with provenance', () async {
    final service = backend.metadataProviders!;
    final matches = await service.searchMetadata(itemId: 'one', query: 'Dune', author: 'Frank Herbert');
    expect(requests.last.queryParameters, {'title': 'Dune', 'author': 'Frank Herbert'});
    final match = await (service as BackendMetadataDetails).loadMatch(matches.single);
    expect(requests.last.queryParameters, {'provider': 'example', 'id': 'abc'});
    await service.applyMetadata(itemId: 'one', match: match, fields: {BookFieldSelection.series});
    expect(requests.last.data, {
      'fields': {
        'series': [
          {'name': 'Dune'},
        ],
      },
      'sources': [
        {'provider': 'example', 'id': 'abc'},
      ],
    });
  });
  test('Storyteller field editor writes only changed multipart fields', () async {
    final service = backend.libraries as BackendBookFields;
    expect((await service.bookFields('one'))[BookField.title], 'Dune');
    await service.patchBook('one', {BookField.title: 'Updated'});
    expect((requests.last.data as FormData).fields.map((e) => [e.key, e.value]), [
      ['fields', 'title'],
      ['title', '"Updated"'],
    ]);
  });
  test('AudioSilo uses the same book editor with limited fields and a path-scoped patch', () async {
    final silo = AudioSiloBackend(dio: dio, baseUrl: 'https://example.test');
    addTearDown(silo.dispose);
    final service = silo.libraries as BackendBookFields;
    final id = AudioSiloIdCodec.encode(libraryId: '2', relPath: 'A/B');
    final fields = await service.bookFields(id);
    expect(fields[BookField.title], 'Dune');
    expect(fields.containsKey(BookField.pageCount), isFalse);
    await service.patchBook(id, {BookField.title: 'Updated'});
    expect(requests.last.queryParameters, {'path': 'A/B'});
    expect(requests.last.data, {
      'set': {'title': 'Updated'},
    });
    await expectLater(service.patchBook(id, {BookField.pageCount: '120'}), throwsA(isA<BackendValidationException>()));
  });
}
