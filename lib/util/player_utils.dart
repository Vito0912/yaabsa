import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:backend_abs/api/library_items/device_info.dart';
import 'package:yaabsa/database/settings_manager.dart'
    show settingsManagerProvider;
import 'package:yaabsa/util/globals.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:yaabsa/util/setting_key.dart';

import 'package:yaabsa/util/sleep_lock.dart'
    if (dart.library.ffi) 'package:yaabsa/util/sleep_lock_native.dart';

export 'package:yaabsa/util/sleep_lock.dart' show ReleaseSleepLock;

class PlayerUtils {
  static final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  static const String _playbackWakelockReason = 'playback';
  static const String _uploadWakelockReason = 'upload';
  static final _inhibitor = SleepInhibitor(acquireSleepLock);

  static void enableWakelock(ProviderContainer ref) {
    final keepScreenOn = ref
        .read(settingsManagerProvider.notifier)
        .getGlobalSetting<bool>(SettingKeys.keepScreenOn);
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
      throw UnsupportedError(
        'Unsupported platform: ${Platform.operatingSystem}',
      );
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
        logger(
          'Could not update sleep inhibitor: $error',
          tag: 'SleepInhibitor',
          level: InfoLevel.warning,
        );
      }
    });
    return _pending;
  }
}
