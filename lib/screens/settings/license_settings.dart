import 'dart:io';

import 'package:flutter/foundation.dart' show LicenseEntryWithLineBreaks, LicenseRegistry, kIsWeb;
import 'package:yaabsa/util/globals.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:material_ui/material_ui.dart';

class LicenseSettings {
  static bool _backendAssetLicensesRegistered = false;

  static void _ensureBackendAssetLicensesRegistered() {
    if (_backendAssetLicensesRegistered) {
      return;
    }

    _backendAssetLicensesRegistered = true;
    LicenseRegistry.addLicense(() async* {
      yield const LicenseEntryWithLineBreaks(
        <String>['Audiobookshelf logo (assets/backends/audiobookshelf.svg)'],
        'Source: https://github.com/advplyr/audiobookshelf/blob/master/client/static/icon.svg\n'
        'Copyright: Audiobookshelf contributors (advplyr)\n'
        'License: GNU General Public License v3.0 (GPL-3.0)\n'
        'Note: Inlined CSS fill classes and gradient stop colors as SVG attributes for flutter_svg compatibility.',
      );
      yield const LicenseEntryWithLineBreaks(
        <String>['AudioSilo logo (assets/backends/audiosilo.svg)'],
        'Source: https://github.com/KodeStar/audiosilo-site/blob/master/public/logo.svg\n'
        'Copyright: AudioSilo / KodeStar contributors\n'
        'License: GNU Affero General Public License v3.0 (AGPL-3.0-only)\n'
        'Note: Root CSS transform replaced with an equivalent SVG <g transform> for flutter_svg compatibility.',
      );
      yield const LicenseEntryWithLineBreaks(
        <String>['Storyteller logo (assets/backends/storyteller.png)'],
        'Source: https://storyteller-platform.dev/img/Storyteller_Logo.png\n'
        'Copyright: Storyteller platform contributors\n'
        'License: MIT License\n'
        'Note: Resized from 2048x2048 to 256x256 and stripped metadata for app bundle size.',
      );
    });
  }

  static Future<void> showLicensePage({required BuildContext context, bool useRootNavigator = false}) async {
    _ensureBackendAssetLicensesRegistered();

    final navigator = Navigator.of(context, rootNavigator: useRootNavigator);
    final CapturedThemes themes = InheritedTheme.capture(from: context, to: navigator.context);

    final String deviceInfo = await _getDeviceInfo();
    if (!context.mounted) {
      return;
    }

    navigator.push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => themes.wrap(
          SelectionArea(
            child: LicensePage(
              applicationName: packageInfo.appName,
              applicationVersion: packageInfo.version,
              applicationLegalese: _buildLegalese(deviceInfo),
            ),
          ),
        ),
      ),
    );
  }

  static Future<String> _getDeviceInfo() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    try {
      if (kIsWeb) {
        final WebBrowserInfo webInfo = await deviceInfo.webBrowserInfo;
        return '''
Device Information:
Browser: ${webInfo.browserName.name}
Platform: ${webInfo.platform}
User Agent: ${webInfo.userAgent}
''';
      } else if (Platform.isAndroid) {
        final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        return '''
Device Information:
Device: ${androidInfo.manufacturer} ${androidInfo.model}
Android Version: ${androidInfo.version.release} (API ${androidInfo.version.sdkInt})
Brand: ${androidInfo.brand}
Hardware: ${androidInfo.hardware}
Device ID: ${androidInfo.id}
''';
      } else if (Platform.isIOS) {
        final IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        return '''
Device Information:
Device: ${iosInfo.name}
Model: ${iosInfo.model}
iOS Version: ${iosInfo.systemVersion}
System Name: ${iosInfo.systemName}
Device ID: ${iosInfo.identifierForVendor}
''';
      } else if (Platform.isLinux) {
        final LinuxDeviceInfo linuxInfo = await deviceInfo.linuxInfo;
        return '''
Device Information:
Platform: Linux
Distribution: ${linuxInfo.name}
Version: ${linuxInfo.version}
ID: ${linuxInfo.id}
Build ID: ${linuxInfo.buildId}
Machine Type: ${linuxInfo.machineId}
''';
      } else if (Platform.isWindows) {
        final WindowsDeviceInfo windowsInfo = await deviceInfo.windowsInfo;
        return '''
Device Information:
Platform: Windows
Computer Name: ${windowsInfo.computerName}
Product Name: ${windowsInfo.productName}
Display Version: ${windowsInfo.displayVersion}
Major Version: ${windowsInfo.majorVersion}
Minor Version: ${windowsInfo.minorVersion}
Build Number: ${windowsInfo.buildNumber}
''';
      } else if (Platform.isMacOS) {
        final MacOsDeviceInfo macInfo = await deviceInfo.macOsInfo;
        return '''
Device Information:
Platform: macOS
Computer Name: ${macInfo.computerName}
Host Name: ${macInfo.hostName}
Model: ${macInfo.model}
Kernel Version: ${macInfo.kernelVersion}
OS Release: ${macInfo.osRelease}
Major Version: ${macInfo.majorVersion}
Minor Version: ${macInfo.minorVersion}
Patch Version: ${macInfo.patchVersion}
''';
      } else {
        return 'Device Information: Platform not supported for device info';
      }
    } catch (e) {
      return 'Device Information: Unable to retrieve device details - $e';
    }
  }

  static String _buildLegalese(String deviceInfo) {
    return '''
$deviceInfo

Legal Information:
This application is provided "as is" without warranty of any kind, express or implied, including but not limited to the warranties of merchantability, fitness for a particular purpose and noninfringement.

© ${DateTime.now().year} Vito
See LICENSE file for more details on GitHub.
''';
  }
}
