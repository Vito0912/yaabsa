import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/api/library/request/library_sort.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/util/logger.dart';

typedef LibrarySortScope = ({String userId, String mediaType});

const _defaultSort = LibrarySortSelection(sort: defaultLibrarySortWireValue, desc: defaultLibrarySortDesc);

// keep one write queue per database
final librarySortPreferencesProvider = Provider<LibrarySortPreferences>((ref) {
  return LibrarySortPreferences(ref.watch(appDatabaseProvider));
});

// reject temporary and unsupported preferences
LibrarySortSelection? validateLibrarySortPreference(String sort, int desc, {required String mediaType}) {
  final value = LibrarySortValueX.tryParse(sort);
  // only accept a complete pair usable without a filter
  if ((desc != 0 && desc != 1) ||
      !getLibrarySortOptions(libraryMediaType: mediaType, activeFilter: null).contains(value)) {
    return null;
  }
  return LibrarySortSelection(sort: sort, desc: desc);
}

class LibrarySortPreferences {
  // bind storage and pending writes to the same database
  LibrarySortPreferences(this._db);

  final AppDatabase _db;
  final _pendingWrites = <(String, String), Future<void>>{};

  // restore the last committed ordinary sort
  Future<LibrarySortSelection> load(String libraryId, LibrarySortScope scope) async {
    final key = (scope.userId, 'library_sort:$libraryId');
    // drain writes queued before or during restoration
    for (var pending = _pendingWrites[key]; pending != null; pending = _pendingWrites[key]) {
      await pending;
    }
    try {
      final row = await _db.getUserSetting(key.$1, key.$2);
      // keep missing settings on the default
      if (row == null) return _defaultSort;
      // validate the stored field and direction together
      if (jsonDecode(row.value) case {'sort': final String sort, 'desc': final int desc}) {
        return validateLibrarySortPreference(sort, desc, mediaType: scope.mediaType) ?? _defaultSort;
      }
    } on FormatException {
      return _defaultSort;
    } catch (error) {
      logger('Could not load library sorting: $error', tag: 'LibrarySortPreferences', level: InfoLevel.warning);
    }
    return _defaultSort;
  }

  // serialize writes to the same preference without blocking list requests
  Future<void> save(String libraryId, LibrarySortScope scope, LibrarySortSelection sort) {
    final key = (scope.userId, 'library_sort:$libraryId');
    final previous = _pendingWrites[key] ?? Future<void>.value();
    late final Future<void> write;
    // continue the queue even if storage is unavailable
    write = previous
        .then((_) async {
          try {
            await _db.setUserSetting(key.$1, key.$2, jsonEncode({'sort': sort.sort, 'desc': sort.desc}));
          } catch (error) {
            logger('Could not save library sorting: $error', tag: 'LibrarySortPreferences', level: InfoLevel.warning);
          }
        })
        .whenComplete(() {
          // clear the queue only if no newer write followed
          if (identical(_pendingWrites[key], write)) _pendingWrites.remove(key);
        });
    _pendingWrites[key] = write;
    return write;
  }
}
