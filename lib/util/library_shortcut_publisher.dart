import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:yaabsa/provider/common/library_shortcuts_provider.dart';
import 'package:yaabsa/util/library_shortcut_activation.dart';
import 'package:yaabsa/util/library_shortcut_preferences.dart';
import 'package:yaabsa/util/logger.dart';

const publishedLibraryShortcutOwnerKey = 'publishedLibraryShortcutOwner';

class LibraryShortcutPublisher {
  LibraryShortcutPublisher({
    required this.readLatest,
    required this.setItems,
    required this.clearItems,
    required this.saveOwner,
    String? savedOwner,
    this.budget = const Duration(seconds: 5),
    this.iconResourceSuffix = '',
  }) {
    try {
      final decoded = savedOwner == null ? null : jsonDecode(savedOwner);
      if (decoded case [String? account, String? scope]) {
        _published = (account: account, scope: scope, libraries: null);
      }
    } on FormatException {
      _published = null;
    }
  }

  final LibraryShortcutUpdate? Function() readLatest;
  final Future<void> Function(List<ShortcutItem>) setItems;
  final Future<void> Function() clearItems;
  final Future<void> Function(String) saveOwner;
  final Duration budget;
  final String iconResourceSuffix;

  LibraryShortcutUpdate? _published;
  Future<void>? _pending;
  bool _dirty = false;
  bool _disposed = false;

  Future<void> queue() {
    if (_disposed) {
      return Future.value();
    }

    _dirty = true;
    return _pending ??= _drain().whenComplete(() => _pending = null);
  }

  Future<void> _drain() async {
    while (_dirty && !_disposed) {
      _dirty = false;
      final update = readLatest();
      if (update == null) {
        continue;
      }

      try {
        await _publish(update);
      } catch (error) {
        logger(
          'Library shortcuts could not be published: ${error.runtimeType}',
          tag: 'LibraryShortcuts',
          level: InfoLevel.warning,
        );
      }
    }
  }

  Future<void> _write(Future<void> request) async {
    try {
      await request.timeout(budget);
    } on TimeoutException {
      unawaited(
        request.then<void>((_) {
          if (!_disposed) {
            _published = null;
            unawaited(queue());
          }
        }, onError: (Object _, StackTrace _) {}),
      );
      rethrow;
    }
  }

  Future<void> _publish(LibraryShortcutUpdate update) async {
    final previous = _published;
    final ownerChanged =
        previous == null ||
        previous.account != update.account ||
        (update.scope != null && previous.scope != update.scope);
    if (ownerChanged) {
      await _write(clearItems());
      await saveOwner(jsonEncode([update.account, update.scope]));
      _published = (account: update.account, scope: update.scope, libraries: const []);
    }

    final libraries = update.libraries;
    if (_disposed || libraries == null || listEquals(_published?.libraries, libraries)) {
      return;
    }

    if (libraries.isEmpty) {
      await _write(clearItems());
    } else {
      final items = <ShortcutItem>[];
      for (final library in libraries.take(libraryShortcutLimit)) {
        items.add(
          ShortcutItem(
            type: libraryShortcutType(update.scope!, library.id),
            localizedTitle: library.name,
            icon: '${library.icon}$iconResourceSuffix',
          ),
        );
      }
      await _write(setItems(items));
    }

    _published = update;
  }

  void dispose() {
    _disposed = true;
    _dirty = false;
  }
}
