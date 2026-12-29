import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:yaabsa/util/globals.dart' show appName, packageInfo;

String getBackendClientName() {
  return appName;
}

String getBackendClientVersion() {
  try {
    final version = packageInfo.version.trim();
    if (version.isNotEmpty) {
      return version;
    }
  } catch (_) {}

  return '0.0.0';
}

String getBackendDeviceName() {
  if (kIsWeb) {
    return 'Web';
  }

  if (Platform.isAndroid) {
    return 'Android';
  }

  if (Platform.isIOS) {
    return 'iOS';
  }

  if (Platform.isMacOS) {
    return 'macOS';
  }

  if (Platform.isWindows) {
    return 'Windows';
  }

  if (Platform.isLinux) {
    return 'Linux';
  }

  return Platform.operatingSystem;
}
