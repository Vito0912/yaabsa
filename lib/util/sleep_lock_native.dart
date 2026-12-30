import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/sleep_lock.dart' as fallback;

export 'package:yaabsa/util/sleep_lock.dart' show ReleaseSleepLock;

Future<fallback.ReleaseSleepLock> acquireSleepLock() async {
  if (Platform.isWindows) {
    return _preventWindowsSleep();
  }

  if (Platform.isMacOS) {
    return _startInhibitor('/usr/bin/caffeinate', ['-i', '/bin/cat']);
  }

  if (Platform.isLinux) {
    return _preventLinuxSleep();
  }

  return fallback.acquireSleepLock();
}

Future<fallback.ReleaseSleepLock> _preventLinuxSleep() async {
  const suspend = 4;
  const portal = 'org.freedesktop.portal.Desktop';
  final client = DBusClient.session();
  try {
    final desktop = DBusRemoteObject(client, name: portal, path: DBusObjectPath('/org/freedesktop/portal/desktop'));
    final response = await desktop.callMethod('org.freedesktop.portal.Inhibit', 'Inhibit', [
      const DBusString(''),
      const DBusUint32(suspend),
      DBusDict.stringVariant({'reason': const DBusString('yaabsa')}),
    ], replySignature: DBusSignature('o'));

    final request = DBusRemoteObject(client, name: portal, path: response.returnValues.single.asObjectPath());
    return () async {
      try {
        await request.callMethod('org.freedesktop.portal.Request', 'Close', [], replySignature: DBusSignature.empty);
      } finally {
        await client.close();
      }
    };
  } catch (_) {
    await client.close();
    rethrow;
  }
}

Future<fallback.ReleaseSleepLock> _startInhibitor(String command, List<String> arguments) async {
  final process = await Process.start(command, arguments);
  unawaited(process.stdout.drain<void>());
  unawaited(process.stderr.drain<void>());
  unawaited(
    process.exitCode.then((code) {
      if (code != 0) {
        logger('$command exited with code $code', tag: 'SleepInhibitor', level: InfoLevel.warning);
      }
    }),
  );

  return () async {
    await process.stdin.close();
    await process.exitCode;
  };
}

fallback.ReleaseSleepLock _preventWindowsSleep() {
  const systemRequired = 0x00000001;
  final kernel = DynamicLibrary.open('kernel32.dll');
  final setExecutionState = kernel.lookupFunction<Uint32 Function(Uint32), int Function(int)>(
    'SetThreadExecutionState',
  );

  void refresh() {
    if (setExecutionState(systemRequired) == 0) {
      logger('Windows rejected sleep prevention', tag: 'SleepInhibitor', level: InfoLevel.warning);
    }
  }

  refresh();
  final timer = Timer.periodic(const Duration(seconds: 15), (_) => refresh());
  return () async {
    timer.cancel();
  };
}
