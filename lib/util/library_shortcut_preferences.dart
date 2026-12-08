import 'dart:convert';

import 'package:yaabsa/api/library/library.dart';
import 'package:yaabsa/api/json/value_parsers.dart';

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

List<Library> selectShortcutLibraries(List<Library> libraries, List<String>? selectedIds) {
  final selected = <Library>[];
  final seen = <String>{};
  for (final library in libraries) {
    if (library.id.isEmpty || library.name.trim().isEmpty || !seen.add(library.id)) {
      continue;
    }
    if (selectedIds != null && !selectedIds.contains(library.id)) {
      continue;
    }

    selected.add(library);
    if (selected.length == libraryShortcutLimit) {
      break;
    }
  }

  return List<Library>.unmodifiable(selected);
}
