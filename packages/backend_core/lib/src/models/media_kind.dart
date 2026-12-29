enum MediaKind {
  audiobook,
  ebook,
  podcast,
  music,
  video,
  unknown;

  static MediaKind fromWireName(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();

    switch (normalized) {
      case 'book':
      case 'audiobook':
        return MediaKind.audiobook;
      case 'ebook':
        return MediaKind.ebook;
      case 'podcast':
        return MediaKind.podcast;
      case 'music':
      case 'audio':
        return MediaKind.music;
      case 'video':
      case 'movie':
      case 'tv':
      case 'show':
        return MediaKind.video;
      default:
        return MediaKind.unknown;
    }
  }
}

enum MediaFacet { audio, ebook, video, subtitles, readAlong }
