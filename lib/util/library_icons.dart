const libraryIconNames = <String>{
  'audiobookshelf',
  'book-1',
  'books-1',
  'books-2',
  'database',
  'database-1',
  'file-picture',
  'headphones',
  'heart',
  'microphone-1',
  'microphone-2',
  'microphone-3',
  'music',
  'podcast',
  'power',
  'radio',
  'rocket',
  'rss',
  'star',
  'video',
};

String libraryIconResourceName(String name) {
  final normalized = name.trim().toLowerCase();
  final icon = libraryIconNames.contains(normalized) ? normalized : 'audiobookshelf';
  return 'abs_library_${icon.replaceAll('-', '_')}';
}
