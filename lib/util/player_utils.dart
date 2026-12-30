import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dbus/dbus.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:backend_abs/api/library_items/device_info.dart';
import 'package:yaabsa/database/settings_manager.dart' show settingsManagerProvider;
import 'package:yaabsa/util/globals.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:yaabsa/util/setting_key.dart';

class PlayerUtils {
  static final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  static const String _playbackWakelockReason = 'playback';
  static const String _uploadWakelockReason = 'upload';
  static final _inhibitor = SleepInhibitor(_acquireSleepLock);

  static void enableWakelock(ProviderContainer ref) {
    final keepScreenOn = ref.read(settingsManagerProvider.notifier).getGlobalSetting<bool>(SettingKeys.keepScreenOn);
    if (keepScreenOn == true) {
      _inhibitor.enable(_playbackWakelockReason);
    }
  }

  static void disableWakelock(ProviderContainer ref) {
    _inhibitor.disable(_playbackWakelockReason);
  }

  static void enableUploadWakelock() {
    _inhibitor.enable(_uploadWakelockReason);
  }

  static void disableUploadWakelock() {
    _inhibitor.disable(_uploadWakelockReason);
  }

  static Future<DeviceInfo> getDeviceInfo() async {
    String? deviceId;
    String? manufacturer;
    String? model;

    if (kIsWeb) {
      final WebBrowserInfo webInfo = await _deviceInfoPlugin.webBrowserInfo;
      deviceId = webInfo.userAgent;
      manufacturer = webInfo.browserName.name;
      model = webInfo.platform;
    } else if (Platform.isAndroid) {
      final AndroidDeviceInfo androidInfo = await _deviceInfoPlugin.androidInfo;
      deviceId = androidInfo.id;
      manufacturer = androidInfo.manufacturer;
      model = androidInfo.model;
    } else if (Platform.isIOS) {
      final IosDeviceInfo iosInfo = await _deviceInfoPlugin.iosInfo;
      deviceId = iosInfo.identifierForVendor;
      manufacturer = 'Apple';
      model = iosInfo.utsname.machine;
    } else if (Platform.isMacOS) {
      final MacOsDeviceInfo macosInfo = await _deviceInfoPlugin.macOsInfo;
      deviceId = macosInfo.systemGUID;
      manufacturer = 'Apple';
      model = macosInfo.model;
    } else if (Platform.isWindows) {
      final WindowsDeviceInfo windowsInfo = await _deviceInfoPlugin.windowsInfo;
      deviceId = windowsInfo.productId;
      manufacturer = 'Windows';
      model = windowsInfo.productName;
    } else if (Platform.isLinux) {
      final LinuxDeviceInfo linuxInfo = await _deviceInfoPlugin.linuxInfo;
      deviceId = linuxInfo.machineId;
      manufacturer = 'Linux';
      model = linuxInfo.name;
    } else {
      throw UnsupportedError('Unsupported platform: ${Platform.operatingSystem}');
    }

    return DeviceInfo(
      deviceId: deviceId,
      clientName: appName,
      clientVersion: packageInfo.version,
      manufacturer: manufacturer,
      model: model,
    );
  }

  // TODO: Add actual mime type detection
  static Future<List<String>> getSupportedMimeTypes() async {
    return [
      'audio/aac',
      'audio/mpeg',
      'audio/ogg',
      'audio/opus',
      'audio/wav',
      'audio/webm',
      'audio/mp4',
      'audio/x-aiff',
      'audio/x-mpegurl',
      "audio/x-matroska",
    ];
  }
}

typedef ReleaseSleepLock = Future<void> Function();

class SleepInhibitor {
  SleepInhibitor(this._acquire);

  final Future<ReleaseSleepLock> Function() _acquire;
  final _reasons = <String>{};
  ReleaseSleepLock? _release;
  Future<void> _pending = Future<void>.value();

  Future<void> enable(String reason) {
    _reasons.add(reason);
    return _schedule();
  }

  Future<void> disable(String reason) {
    _reasons.remove(reason);
    return _schedule();
  }

  Future<void> _schedule() {
    _pending = _pending.then((_) async {
      try {
        if (_reasons.isEmpty) {
          await _release?.call();
          _release = null;
        } else {
          _release ??= await _acquire();
        }
      } catch (error) {
        logger('Could not update sleep inhibitor: $error', tag: 'SleepInhibitor', level: InfoLevel.warning);
      }
    });
    return _pending;
  }
}

Future<ReleaseSleepLock> _acquireSleepLock() async {
  if (Platform.isWindows) {
    return _preventWindowsSleep();
  }

  if (Platform.isMacOS) {
    return _startInhibitor('/usr/bin/caffeinate', ['-i', '/bin/cat']);
  }

  if (Platform.isLinux) {
    return _preventLinuxSleep();
  }

  await WakelockPlus.enable();
  return WakelockPlus.disable;
}

Future<ReleaseSleepLock> _preventLinuxSleep() async {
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

Future<ReleaseSleepLock> _startInhibitor(String command, List<String> arguments) async {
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

ReleaseSleepLock _preventWindowsSleep() {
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
