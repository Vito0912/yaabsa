import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

const libraryShortcutLimit = 3;
const libraryShortcutIdsKey = 'launcherLibraryIds';

List<String>? decodeLibraryShortcutIds(String? raw) {
  if (raw == null || raw.isEmpty) {
    return null;
  }

  try {
    final decoded = jsonDecode(raw);
    if (decoded is List && decoded.every((id) => id is String)) {
      return List<String>.unmodifiable(jsonStringListFromDynamic(decoded));
    }
  } on FormatException {
    return null;
  }

  return null;
}

List<MediaLibrary> selectShortcutLibraries(List<MediaLibrary> libraries, List<String>? selectedIds) {
  final selected = <MediaLibrary>[];
  final seen = <String>{};
  for (final library in libraries) {
    final id = library.id;
    final name = library.name;
    if (id.isEmpty || name.trim().isEmpty || !seen.add(id)) {
      continue;
    }
    if (selectedIds != null && !selectedIds.contains(id)) {
      continue;
    }

    selected.add(library);
    if (selected.length == libraryShortcutLimit) {
      break;
    }
  }

  return List<MediaLibrary>.unmodifiable(selected);
}
