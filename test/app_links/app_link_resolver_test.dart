import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:backend_abs/api/library_items/media.dart';
import 'package:backend_abs/backend_abs.dart';
import 'package:backend_storyteller/backend_storyteller.dart';
import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';
import 'package:yaabsa/util/app_deep_link.dart';
import 'package:yaabsa/util/app_link_resolver.dart';

void main() {
  final library = previewUploadLibrary();
  final podcast = previewPodcastLibraryItem();
  final episodes = previewPodcastEpisodes();
  final item = podcast.copyWith(
    libraryId: library.id,
    media: Media(podcastMedia: podcast.media!.podcastMedia!.copyWith(episodes: episodes)),
  );

  AppLinkResolver resolver(Map<String, Object> responses, {int statusCode = 200}) {
    final adapter = _LinkAdapter(responses, statusCode);
    final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'))..httpClientAdapter = adapter;
    addTearDown(() => dio.close(force: true));
    return AppLinkResolver(AbsBackend(dio: dio, baseUrl: dio.options.baseUrl));
  }

  test('library links preserve the adapter identity without an ABS conversion', () async {
    const server = 'https://example.invalid';
    final dio = Dio(BaseOptions(baseUrl: server))
      ..httpClientAdapter = _LinkAdapter({
        '/api/v1/libraries': {
          'libraries': [
            {'id': 'audio', 'name': 'Books'},
          ],
        },
      }, 404);
    addTearDown(() => dio.close(force: true));
    final targets = <MediaBackend, String>{
      AudioSiloBackend(dio: dio, baseUrl: server): 'audio',
      StorytellerBackend(dio: dio, baseUrl: server): 'storyteller-library',
    };
    for (final entry in targets.entries) {
      final link = AppDeepLink.parse(Uri.parse('yaabsa://library/${entry.value}'))!;
      final result = await AppLinkResolver(entry.key)
          .resolve(link, cancelled: CancelToken().whenCancel.then<void>((_) {}));
      expect(result.library?.backendType, entry.key.typeId.value);
      expect(result.library?.id, entry.value);
      expect(result.library, same(result.libraries!.single));
    }
  });

  test('an episode is resolved against its parent podcast and accessible library', () async {
    final subject = resolver({
      '/api/items/${item.id}': item.toJson(),
      '/api/libraries': {
        'libraries': [library.toJson()],
      },
    });
    final link = AppDeepLink.parse(Uri.parse('yaabsa://play/${item.id}?episodeId=${episodes.first.id}'))!;
    final resolved = await subject.resolve(
      link,
      cancelled: CancelToken().whenCancel.then<void>((_) {}),
      selectedLibraryId: 'other',
    );
    expect(resolved.item?.id, item.id);
    expect(resolved.episode?.id, episodes.first.id);
    expect(resolved.library?.id, library.id);
    expect(Uri.parse(resolved.location).queryParameters['episodeId'], episodes.first.id);
  });

  test('a collection in another accessible library supplies its own library context', () async {
    final subject = resolver({
      '/api/collections/favorites': {
        'id': 'favorites',
        'libraryId': library.id,
        'name': 'Favorites',
        'createdAt': 1,
        'lastUpdate': 1,
      },
      '/api/libraries': {
        'libraries': [library.toJson()],
      },
    });
    final resolved = await subject.resolve(
      AppDeepLink.parse(Uri.parse('yaabsa://collection/favorites'))!,
      cancelled: CancelToken().whenCancel.then<void>((_) {}),
      selectedLibraryId: 'other',
    );
    expect(resolved.library?.id, library.id);
    expect(Uri.parse(resolved.location).path, '/collection/favorites');
  });

  test('an inaccessible library is never replaced with an accessible fallback', () async {
    final subject = resolver({
      '/api/libraries': {
        'libraries': [library.toJson()],
      },
    });
    await expectLater(
      subject.resolve(
        AppDeepLink.parse(Uri.parse('yaabsa://library/forbidden'))!,
        cancelled: CancelToken().whenCancel.then<void>((_) {}),
      ),
      throwsFormatException,
    );
  });

  test('an unknown podcast episode cannot become audiobook playback', () async {
    final subject = resolver({'/api/items/${item.id}': item.toJson()});
    await expectLater(
      subject.resolve(
        AppDeepLink.parse(Uri.parse('yaabsa://play/${item.id}?episodeId=missing'))!,
        cancelled: CancelToken().whenCancel.then<void>((_) {}),
      ),
      throwsFormatException,
    );
  });

  test('a supplied library cannot override the actual item library', () async {
    final subject = resolver({'/api/items/${item.id}': item.toJson()});
    await expectLater(
      subject.resolve(
        AppDeepLink.parse(Uri.parse('yaabsa://item/${item.id}?libraryId=other'))!,
        cancelled: CancelToken().whenCancel.then<void>((_) {}),
      ),
      throwsFormatException,
    );
  });

  test('a server refusal is propagated without falling back to cached content', () async {
    final subject = resolver({}, statusCode: 403);
    await expectLater(
      subject.resolve(
        AppDeepLink.parse(Uri.parse('yaabsa://item/book'))!,
        cancelled: CancelToken().whenCancel.then<void>((_) {}),
      ),
      throwsA(isA<BackendForbiddenException>()),
    );
  });
}

class _LinkAdapter implements HttpClientAdapter {
  _LinkAdapter(this.responses, this.statusCode);
  final Map<String, Object> responses;
  final int statusCode;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.extra['noCache'], isTrue);
    expect(options.extra['skipCacheOnError'], isTrue);
    final data = responses[options.uri.path];
    return ResponseBody.fromString(
      jsonEncode(data ?? {}),
      data == null ? statusCode : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
