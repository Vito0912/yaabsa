import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:backend_core/backend_core.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class UploadCheckpoints implements UploadCheckpointStore {
  UploadCheckpoints._(this._directory, this.id);

  final Directory _directory;
  final String id;

  static String _digest(String input) => sha256.convert(utf8.encode(input)).toString();

  static Future<UploadCheckpoints> open(String owner, List<String> paths, Future<void> cancelled) async {
    final hashes = <String>[];
    for (final location in paths) {
      final hash = await _hash(location, cancelled);
      hashes.add('${path.basename(location)}:$hash');
    }
    hashes.sort();
    final root = await getApplicationSupportDirectory();
    final directory = Directory(path.join(root.path, 'uploads-v1', _digest(owner), _digest(jsonEncode(hashes))));
    await directory.create(recursive: true);
    final marker = File(path.join(directory.path, 'id'));
    if (await marker.exists()) {
      return UploadCheckpoints._(directory, await marker.readAsString());
    }
    final id = const Uuid().v4();
    await _write(marker, id);
    return UploadCheckpoints._(directory, id);
  }

  static Future<String> _hash(String location, Future<void> cancelled) async {
    final port = ReceivePort();
    final worker = await Isolate.spawn(_compute, (location, port.sendPort), onError: port.sendPort);
    try {
      final result = await Future.any<Object?>([port.first, cancelled.then((_) => null)]);
      if (result is! String) {
        throw const FileSystemException('Unable to verify upload');
      }
      return result;
    } finally {
      worker.kill(priority: Isolate.immediate);
      port.close();
    }
  }

  static Future<void> _compute((String, SendPort) args) async {
    final hash = await sha256.bind(File(args.$1).openRead()).single;
    args.$2.send(hash.toString());
  }

  static Future<void> _write(File file, String value) async {
    final temporary = File('${file.path}.${const Uuid().v4()}.tmp');
    try {
      await temporary.writeAsString(value, flush: true);
      await temporary.rename(file.path);
    } finally {
      if (await temporary.exists()) {
        await temporary.delete();
      }
    }
  }

  File _entry(String name) => File(path.join(_directory.path, _digest(name)));

  @override
  Future<({String resource, bool complete})?> read(String name) async {
    final entry = _entry(name);
    if (!await entry.exists()) {
      return null;
    }
    final data = await entry.readAsLines();
    if (data.length != 2 || !const {'complete', 'pending'}.contains(data.first)) {
      throw const FormatException('Invalid upload checkpoint');
    }
    return (resource: data.last, complete: data.first == 'complete');
  }

  @override
  Future<void> save(String name, String resource, {required bool complete}) async {
    await _write(_entry(name), "${complete ? 'complete' : 'pending'}\n$resource");
  }

  Future<void> discard() async {
    if (await _directory.exists()) {
      await _directory.delete(recursive: true);
    }
  }
}
