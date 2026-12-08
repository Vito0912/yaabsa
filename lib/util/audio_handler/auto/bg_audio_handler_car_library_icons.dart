part of '../bg_audio_handler.dart';

extension _BGAudioHandlerCarLibraryIcons on BGAudioHandler {
  Uri? _androidAutoLibraryIconUri(Library library) {
    if (kIsWeb || !Platform.isAndroid) {
      return null;
    }

    final drawable = libraryIconResourceName(library.icon);
    return _androidAutoDrawableIconUri(drawable);
  }
}
