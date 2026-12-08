import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/util/app_deep_link.dart';

void main() {
  test('collection lists and collection details remain distinct destinations', () {
    final list = AppDeepLink.parse(Uri.parse('yaabsa://collections?libraryId=books'))!;
    final detail = AppDeepLink.parse(Uri.parse('yaabsa://collection/favorites?libraryId=books'))!;
    expect(list.kind, AppDeepLinkKind.page);
    expect(list.destination, '/collections');
    expect(detail.kind, AppDeepLinkKind.collection);
    expect(detail.destination, 'favorites');
    expect(detail.libraryId, 'books');
  });

  test('page aliases and trailing slashes resolve without enabling playback', () {
    for (final page in AppDeepLink.pages.keys) {
      for (final uri in ['yaabsa://$page', 'yaabsa://page/$page', 'yaabsa://$page/']) {
        final link = AppDeepLink.parse(Uri.parse(uri))!;
        expect(link.kind, AppDeepLinkKind.page);
        expect(link.destination, AppDeepLink.pages[page]);
        expect(link.play, isFalse);
      }
    }
  });

  test('playback requires an explicit play action and preserves episode identity', () {
    final play = AppDeepLink.parse(Uri.parse('yaabsa://play/podcast?episodeId=episode-1'))!;
    final open = AppDeepLink.parse(Uri.parse('yaabsa://item/podcast?episodeId=episode-1'))!;
    expect(play.play, isTrue);
    expect(play.episodeId, 'episode-1');
    expect(open.play, isFalse);
    expect(open.episodeId, play.episodeId);
  });

  test('search text is decoded as text rather than a route', () {
    final link = AppDeepLink.parse(Uri.parse('yaabsa://search?q=Hello%20%26%20goodbye'))!;
    expect(link.query, 'Hello & goodbye');
    expect(link.destination, '/search');
  });

  for (final raw in [
    'https://item/book',
    'yaabsa://oauth?code=secret',
    'yaabsa://item',
    'yaabsa://item/book/extra',
    'yaabsa://item/book?server=https://attacker.invalid',
    'yaabsa://item/book?token=secret',
    'yaabsa://item/book?autoplay=true',
    'yaabsa://item/book?episodeId=a&episodeId=b',
    'yaabsa://library/books?libraryId=other',
    'yaabsa://collection/favorites?episodeId=episode',
    'yaabsa://collections?q=unexpected',
    'yaabsa://item:123/book',
    'yaabsa://user@item/book',
    'yaabsa://item/book#play',
    'yaabsa://item/book%2F..%2Fsecret',
    'yaabsa://item/book%3Ftoken%3Dsecret',
    'yaabsa://item/book%00',
    'yaabsa://item/book%0A',
    'yaabsa://item/%FF',
    'yaabsa://page/add-user',
    'yaabsa://page/settings/admin-server',
    'yaabsa://narrator/%2F..%2Fsettings',
    'yaabsa://search?q=%0Asecret',
  ]) {
    test('rejects unsafe or unsupported link $raw', () {
      expect(AppDeepLink.parse(Uri.parse(raw)), isNull);
    });
  }

  test('oversized links are rejected', () {
    final text = List.filled(5000, 'a').join();
    expect(AppDeepLink.parse(Uri.parse('yaabsa://search?q=$text')), isNull);
  });
}
