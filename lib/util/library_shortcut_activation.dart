import 'dart:convert';

import 'package:yaabsa/api/library/library.dart';

String libraryShortcutType(String scope, String id) => jsonEncode([scope, id]);

Future<bool> activateLibraryShortcut(
  String type, {
  required Future<String?> Function() readScope,
  required Future<List<Library>?> Function() fetchLibraries,
  required Future<bool> Function(Library library, bool Function() isCurrent) selectLibrary,
  required bool Function() canActivate,
}) async {
  Object? payload;
  try {
    payload = jsonDecode(type);
  } on FormatException {
    return false;
  }

  if (payload case [String scope, String id]) {
    if (id.isEmpty || !canActivate() || await readScope() != scope) {
      return false;
    }

    final libraries = await fetchLibraries();
    final library = libraries?.where((library) => library.id == id).firstOrNull;
    if (library == null || await readScope() != scope || !canActivate()) {
      return false;
    }

    final committed = await selectLibrary(library, canActivate);
    return committed && canActivate();
  }

  return false;
}
