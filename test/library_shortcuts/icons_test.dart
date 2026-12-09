import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/util/library_icons.dart';

void main() {
  test('configured library icons use the corresponding native resource', () {
    expect(libraryIconResourceName('books-1'), 'abs_library_books_1');
    expect(libraryIconResourceName(' PODCAST '), 'abs_library_podcast');
    expect(libraryIconResourceName('music'), 'abs_library_music');
  });

  test('unsupported library icons use the library fallback rather than the app icon', () {
    expect(libraryIconResourceName('unknown'), 'abs_library_audiobookshelf');
    expect(libraryIconResourceName(''), 'abs_library_audiobookshelf');
  });
}
