import 'dart:async';
import 'dart:convert';

import 'package:backend_abs/api/library_items/audio_track.dart';
import 'package:backend_abs/api/library_items/media.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';
import 'package:backend_abs/backend_abs.dart';
import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_storyteller/backend_storyteller.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:yaabsa/provider/wear/wear_phone_channel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';
import 'package:yaabsa/util/browse/compact_browse_repository.dart';
import 'package:yaabsa/util/browse/compact_browse_models.dart';

const _server = 'https://books.invalid';

CompactBrowseRepository _repository(MediaBackend backend) {
  addTearDown(backend.dispose);
  return CompactBrowseRepository(
    backend,
    EffectiveCapabilities(
      backend: backend.capabilities,
      permissions: const AccountPermissions(canDownload: true),
      device: const AppDeviceCapabilities(
        isWeb: false,
        supportsCast: false,
        supportsCamera: false,
        supportsShakeActions: false,
        supportsCustomDownloadLocation: false,
      ),
    ),
  );
}

Dio _client(Object Function(RequestOptions) respond) {
  final dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (request, handler) {
        handler.resolve(Response(requestOptions: request, statusCode: 200, data: respond(request)));
      },
    ),
  );
  return dio;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('pairing forwards the backend, authentication kind and headers', () async {
    const channel = MethodChannel('de.vito0912.yaabsa/wear_data');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    for (final type in [BackendTypeId.abs, BackendTypeId.storyteller, BackendTypeId.audiosilo]) {
      final key = type == BackendTypeId.audiosilo;
      MethodCall? sent;
      messenger.setMockMethodCallHandler(channel, (call) async {
        sent = call;
        return true;
      });
      expect(
        await sendWearCredentialsToWatch(
          backendType: type,
          isApiKey: key,
          serverUrl: _server,
          accessToken: 'token',
          refreshToken: key ? null : 'refresh',
          headers: const {'Tenant': 'books'},
        ),
        isTrue,
      );
      expect(sent?.method, 'sendWearCredentials');
      expect(sent?.arguments, {
        'backendType': type.value,
        'isApiKey': key,
        'serverUrl': _server,
        'accessToken': 'token',
        'refreshToken': key ? null : 'refresh',
        'headers': {'Tenant': 'books'},
      });
    }
  });

  final root = compactBrowseQuery(CompactBrowseSection.libraries);
  final resume = compactBrowseQuery(CompactBrowseSection.continueListening);

  test('ABS resumes the recent episode and pages playable episodes newest first', () async {
    final show = previewPodcastLibraryItem();
    final fixtures = previewPodcastEpisodes();
    const track = AudioTrack(startOffset: 0, duration: 12, title: 'Track', contentUrl: '/play', mimeType: 'audio/mp4');
    final episodes = [
      fixtures.first,
      for (var index = 0; index < 21; index++)
        fixtures.last.copyWith(id: 'ep-$index', audioTrack: track, publishedAt: index),
    ];
    final podcast = show.copyWith(
      libraryId: 'lib',
      recentEpisode: episodes.last,
      media: Media(podcastMedia: show.media!.podcastMedia!.copyWith(episodes: episodes)),
    );
    final book = previewDescriptionLibraryItem.copyWith(
      libraryId: 'lib',
      media: Media(bookMedia: previewDescriptionLibraryItem.media!.bookMedia!.copyWith(numAudioFiles: 1)),
    );
    final dio = _client((request) {
      if (request.path == '/api/me/items-in-progress') {
        expect(request.queryParameters['limit'], 20);
        return jsonDecode(
          jsonEncode({
            'libraryItems': [podcast, book, previewDescriptionLibraryItem],
          }),
        );
      }
      expect(request.path, '/api/items/${show.id}');
      return jsonDecode(jsonEncode(podcast));
    });
    final repo = _repository(AbsBackend(dio: dio, baseUrl: _server));
    final listening = await repo.load(resume);
    expect(listening.entries.map((entry) => entry.itemId), [show.id, book.id]);
    expect(listening.entries.first.episodeId, 'ep-20');
    expect(listening.entries.first.subtitle, show.title);

    final first = await repo.load(compactBrowseQuery(CompactBrowseSection.episodes, libraryId: 'lib', itemId: show.id));
    expect(first.entries, hasLength(20));
    expect(first.entries.first.episodeId, 'ep-20');
    expect(first.entries.first.itemId, show.id);
    expect(first.hasMore, isTrue);
    final second = await repo.load(
      compactBrowseQuery(CompactBrowseSection.episodes, libraryId: 'lib', itemId: show.id, page: 1),
    );
    expect(second.entries.single.episodeId, 'ep-0');
    expect(second.hasMore, isFalse);
  });

  test('ABS cancels outstanding history and episode requests on disposal', () async {
    for (final section in [
      CompactBrowseSection.episodes,
      CompactBrowseSection.latestEpisodes,
      CompactBrowseSection.continueListening,
    ]) {
      final started = Completer<CancelToken>();
      final cancelled = Completer<void>();
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) async {
            final token = request.cancelToken!;
            started.complete(token);
            handler.reject(await token.whenCancel);
          },
        ),
      );
      final backend = AbsBackend(dio: dio, baseUrl: _server);
      final repo = CompactBrowseRepository(backend, _repository(backend).capabilities, cancelled: cancelled.future);
      final pending = repo.load(compactBrowseQuery(section, libraryId: 'lib', itemId: 'show'));
      final failed = expectLater(pending, throwsA(anything));
      final token = await started.future.timeout(const Duration(seconds: 2));
      cancelled.complete();
      await failed.timeout(const Duration(seconds: 2));
      expect(token.isCancelled, isTrue);
    }
  });

  test('ABS author and series rows open filtered books and retain sequence ordering', () async {
    final requests = <RequestOptions>[];
    final dio = _client((request) {
      requests.add(request);
      if (request.path.endsWith('/items')) {
        return {
          'results': [
            {
              'id': 'audio',
              'media': {'numTracks': 1},
            },
            {
              'id': 'ebook',
              'media': {'ebookFormat': 'epub'},
            },
          ],
        };
      }
      return {
        'results': [
          {'id': 'id', 'name': 'Name'},
        ],
      };
    });
    final repo = _repository(AbsBackend(dio: dio, baseUrl: _server));
    final categories = await repo.load(compactBrowseQuery(CompactBrowseSection.library, libraryId: 'lib'));
    expect(categories.entries.map((entry) => entry.destination?.section), contains(CompactBrowseSection.recent));
    final recent = await repo.load(compactBrowseQuery(CompactBrowseSection.recent, libraryId: 'lib'));
    expect(recent.entries.single.itemId, 'audio');
    expect(requests.last.queryParameters['sort'], 'addedAt');
    expect(requests.last.queryParameters['desc'], 1);
    for (final section in [CompactBrowseSection.authors, CompactBrowseSection.series]) {
      final query = categories.entries.singleWhere((entry) => entry.destination?.section == section).destination!;
      final entities = await repo.load(query);
      final filtered = await repo.load(entities.entries.single.destination!);
      expect(filtered.entries.single.itemId, 'audio');
      expect(requests.last.queryParameters['filter'], '${section.name}.aWQ=');
      expect(
        requests.last.queryParameters['sort'],
        section == CompactBrowseSection.series ? 'sequence' : 'media.metadata.title',
      );
    }
  });

  test('ABS podcast shows lead to episodes and latest episodes preserve page and playback IDs', () async {
    final dio = _client((request) {
      if (request.path.endsWith('/libraries')) {
        return {
          'libraries': [
            {'id': 'lib', 'name': 'Talk', 'mediaType': 'podcast'},
          ],
        };
      }
      if (request.path.endsWith('/items')) {
        return {
          'results': [
            {
              'id': 'show',
              'mediaType': 'podcast',
              'media': {'numEpisodes': 1},
            },
          ],
        };
      }
      expect(request.queryParameters['page'], 2);
      return {
        'episodes': [
          {'id': 'ep', 'libraryItemId': 'show', 'title': 'News'},
        ],
      };
    });
    final repo = _repository(AbsBackend(dio: dio, baseUrl: _server));
    final libraries = await repo.load(root);
    final categories = await repo.load(libraries.entries.single.destination!);
    final sections = {for (final entry in categories.entries) entry.destination!.section: entry.destination!};
    expect(sections, isNot(contains(CompactBrowseSection.authors)));
    expect(sections, contains(CompactBrowseSection.latestEpisodes));
    final shows = await repo.load(sections[CompactBrowseSection.items]!);
    expect(shows.entries.single.destination?.section, CompactBrowseSection.episodes);
    expect(shows.entries.single.destination?.itemId, 'show');
    final latest = await repo.load(compactBrowseQuery(CompactBrowseSection.latestEpisodes, libraryId: 'lib', page: 2));
    expect(latest.entries.single.itemId, 'show');
    expect(latest.entries.single.episodeId, 'ep');
  });

  test('restored AudioSilo sessions discover podcast libraries once', () async {
    var probes = 0;
    final dio = _client((request) {
      if (request.path == '/api/v1/server') {
        probes++;
        return {
          'api': 'v1',
          'server_id': 'server',
          'capabilities': {'podcasts': true},
        };
      }
      expect(request.path, '/api/v1/libraries');
      return {
        'libraries': [
          {'id': 'shows', 'name': 'Shows', 'kind': 'podcasts'},
        ],
      };
    });
    final backend = AudioSiloBackend(dio: dio, baseUrl: _server);
    await Future.wait([backend.ensureCapabilities(), backend.ensureCapabilities()]);
    await backend.ensureCapabilities();
    expect(probes, 1);
    final repo = _repository(backend);
    final libraries = await repo.load(root);
    final podcasts = libraries.entries.single.destination!;
    expect(podcasts.podcast, isTrue);
    final categories = await repo.load(podcasts);
    expect(
      categories.entries.map((entry) => entry.destination?.section),
      contains(CompactBrowseSection.latestEpisodes),
    );
  });

  test('AudioSilo carries opaque cursors and resolves account-wide listening progress', () async {
    final book = {'library_id': 'lib', 'rel_path': 'A', 'title': 'First'};
    final dio = _client((request) {
      return switch (request.path) {
        '/api/v1/libraries' => {
          'libraries': [
            {'id': 'lib', 'name': 'Books'},
          ],
        },
        '/api/v1/libraries/lib/books' when request.queryParameters['cursor'] == 'next' => {
          'books': [
            {...book, 'rel_path': 'B', 'title': 'Second'},
          ],
        },
        '/api/v1/libraries/lib/books' => {
          'books': [book],
          'next_cursor': 'next',
        },
        '/api/v1/me/progress' => {
          'progress': [
            {'library_id': 'lib', 'path': 'A', 'position': 1},
          ],
        },
        '/api/v1/libraries/lib/item' => book,
        _ => fail(request.path),
      };
    });
    final repo = _repository(AudioSiloBackend(dio: dio, baseUrl: _server));
    final libraries = await repo.load(root);
    final categories = await repo.load(libraries.entries.single.destination!);
    final items = categories.entries.singleWhere((entry) => entry.destination?.section == CompactBrowseSection.items);
    final first = await repo.load(items.destination!);
    expect(first.nextCursor, 'next');
    final next = await repo.load(
      compactBrowseQuery(CompactBrowseSection.items, libraryId: 'lib', page: 1, cursor: first.nextCursor),
    );
    expect(next.entries.single.title, 'Second');
    expect(next.hasMore, isFalse);
    final listening = await repo.load(resume);
    expect(listening.entries.single.itemId, first.entries.single.itemId);
  });

  test('Storyteller hides ebooks and uses recent and reading queries for watch playback', () async {
    final requests = <RequestOptions>[];
    final dio = _client((request) {
      requests.add(request);
      return [
        {'uuid': 'text', 'title': 'Text', 'ebook': {}},
        {'uuid': 'audio', 'title': 'Audio', 'audiobook': {}},
      ];
    });
    final repo = _repository(StorytellerBackend(dio: dio, baseUrl: _server));
    final libraries = await repo.load(root);
    final categories = await repo.load(libraries.entries.single.destination!);
    final recent = categories.entries.singleWhere((entry) => entry.destination?.section == CompactBrowseSection.recent);
    expect((await repo.load(recent.destination!)).entries.single.itemId, 'audio');
    expect(requests.last.queryParameters['orderBy'], 'createdAt');
    expect(requests.last.queryParameters['orderDirection'], 'desc');
    expect((await repo.load(resume)).entries.single.itemId, 'audio');
    expect(requests.last.queryParameters['orderBy'], 'lastRead');
  });
}
