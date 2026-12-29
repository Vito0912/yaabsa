import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:yaabsa/models/internal_media.dart' show notificationArtworkDecodeMaxDimension;
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/device_capabilities.dart';
import 'package:yaabsa/util/audio_handler/bg_audio_handler.dart';
import 'package:yaabsa/util/audio_handler/playback_diagnostics.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/handler/download_handler.dart';
import 'package:yaabsa/util/handler/shake_handler.dart';
import 'package:yaabsa/util/handler/sleep_timer_handler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:just_audio_media_kit/just_audio_media_kit.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:yaabsa/database/connection/cache_db.dart' show openCacheDatabase;
import 'package:audio_service_mpris/audio_service_mpris.dart';

import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:yaabsa/util/l10n.dart';

import 'logger.dart';

class Init {
  static void initLogger() async {
    FlutterError.onError = (details) {
      logger('FlutterError: ${details.exceptionAsString()}', tag: 'FlutterError', level: InfoLevel.error);
      FlutterError.presentError(details);
    };
    logger('Logger initialized', tag: 'Init', level: InfoLevel.info);
  }

  static Future<BGAudioHandler>? _audioHandlerInitialization;
  static bool _sleepTimerKeepAliveAttached = false;

  static bool _isContainerRuntime() {
    if (kIsWeb) return false;
    return Platform.environment.containsKey('CONTAINER') ||
        Platform.environment.containsKey('container') ||
        Platform.environment.containsKey('FLATPAK_ID');
  }

  static bool _isSnapRuntime() {
    if (kIsWeb) return false;
    final snapRoot = Platform.environment['SNAP'];
    return snapRoot != null && snapRoot.isNotEmpty;
  }

  static String? _snapRoot() {
    if (kIsWeb) return null;
    final snapRoot = Platform.environment['SNAP'];
    if (snapRoot == null || snapRoot.isEmpty) {
      return null;
    }

    return snapRoot;
  }

  static String? _discoverLibmpvPath() {
    final searchDirectories = <String>{'/app/lib', '/app/lib64', '/app/yaabsa/lib'};

    final snapRoot = _snapRoot();
    if (snapRoot != null) {
      searchDirectories.add('$snapRoot/usr/lib/x86_64-linux-gnu');
    }

    for (final searchDirectory in searchDirectories) {
      final directory = Directory(searchDirectory);
      if (!directory.existsSync()) {
        continue;
      }

      try {
        final matches =
            directory
                .listSync(followLinks: true)
                .whereType<File>()
                .map((file) => file.path)
                .where((path) => p.basename(path).startsWith('libmpv.so'))
                .toList()
              ..sort((a, b) => a.length.compareTo(b.length));

        if (matches.isNotEmpty) {
          return matches.first;
        }
      } catch (e) {
        logger('Failed to scan $searchDirectory for libmpv: $e', tag: 'Init', level: InfoLevel.warning);
      }
    }

    return null;
  }

  static String? _resolveLibmpvPath() {
    if (kIsWeb || !Platform.isLinux) {
      return null;
    }

    final configuredPath = Platform.environment['LIBMPV_LIBRARY_PATH'];
    if (configuredPath != null && configuredPath.isNotEmpty) {
      if (!p.isAbsolute(configuredPath) || File(configuredPath).existsSync()) {
        logger('Using libmpv path from environment: $configuredPath', tag: 'Init', level: InfoLevel.info);
        return configuredPath;
      }

      logger('Configured libmpv path does not exist: $configuredPath', tag: 'Init', level: InfoLevel.warning);
    }

    if (!_isContainerRuntime()) {
      if (!_isSnapRuntime()) {
        logger('No Flatpak or Snap runtime detected', tag: 'Init', level: InfoLevel.debug);
        return null;
      }

      logger('Running as Snap', tag: 'Init', level: InfoLevel.debug);
    } else {
      logger('Running as Flatpak', tag: 'Init', level: InfoLevel.debug);
    }

    final fallbackCandidates = <String>['/app/lib/libmpv.so', '/app/lib64/libmpv.so'];

    final snapRoot = _snapRoot();
    if (snapRoot != null) {
      fallbackCandidates.addAll(<String>['$snapRoot/usr/lib/x86_64-linux-gnu/libmpv.so.2']);
    }

    for (final candidate in fallbackCandidates) {
      if (File(candidate).existsSync()) {
        return candidate;
      }
    }

    final discoveredPath = _discoverLibmpvPath();
    if (discoveredPath != null) {
      logger('Discovered libmpv path: $discoveredPath', tag: 'Init', level: InfoLevel.info);
      return discoveredPath;
    }

    logger('Libmpv path is not available', tag: 'Init', level: InfoLevel.error);

    return null;
  }

  static Future<BGAudioHandler> initAudioHandler() {
    return _audioHandlerInitialization ??= _initAudioHandler();
  }

  static Future<BGAudioHandler> _initAudioHandler() async {
    if (!kIsWeb && Platform.isLinux) {
      AudioServiceMpris.registerWith();
      AudioServiceMpris.init(
        dBusName: 'de.vito0912.yaabsa.audio',
        identity: appName,
        desktopEntry: 'de.vito0912.yaabsa',
        canControl: true,
        canPlay: true,
        canPause: true,
        canGoNext: true,
        canGoPrevious: true,
        minimumRate: 0.25,
        maximumRate: 3.0,
      );
    }

    final settingsManager = containerRef.read(settingsManagerProvider.notifier);
    if (!kIsWeb && Platform.isLinux) {
      final libmpvPath = _resolveLibmpvPath();
      if (libmpvPath != null) {
        logger('Using libmpv at $libmpvPath', tag: 'Init', level: InfoLevel.info);
      }

      JustAudioMediaKit.prefetchPlaylist = false;
      JustAudioMediaKit.mpvLogLevel = MPVLogLevel.warn;
      JustAudioMediaKit.nativeLogCallback = (playerId, level, prefix, message) {
        final user = containerRef.read(currentUserProvider).value;
        logNativePlaybackDiagnostic(
          playerId,
          level,
          prefix,
          message,
          secrets: [
            user?.token,
            user?.accessToken,
            user?.refreshToken,
            user?.apiKey,
            ...?user?.server?.headers?.values,
          ],
        );
      };
      JustAudioMediaKit.ensureInitialized(linux: true, windows: false, libmpv: libmpvPath);
      final disableFdk = settingsManager.getGlobalSetting<bool>(SettingKeys.disableFdkAacDecoder);
      JustAudioMediaKit.excludedAudioDecoders = disableFdk ? const {'libfdk_aac'} : const {};
      logger('FDK AAC decoder disabled by setting: $disableFdk', tag: 'Init', level: InfoLevel.info);
    } else if (!kIsWeb && Platform.isWindows) {
      logger('Using Windows MediaPlayer', tag: 'Init', level: InfoLevel.info);
    }

    final ffSeconds = settingsManager.getGlobalSetting<int>(SettingKeys.fastForwardInterval, defaultValue: 10);
    final rwSeconds = settingsManager.getGlobalSetting<int>(SettingKeys.rewindInterval, defaultValue: 10);

    final handler = await AudioService.init(
      builder: () => BGAudioHandler(containerRef),
      config: AudioServiceConfig(
        androidNotificationChannelId: 'de.vito0912.yaabsa.audio',
        androidNotificationChannelName: currentAppLocalizations().playbackTitle,
        androidNotificationIcon: 'drawable/ic_launcher_monochrome',
        androidNotificationOngoing: false,
        androidStopForegroundOnPause: false,
        preloadArtwork: true,
        artDownscaleWidth: notificationArtworkDecodeMaxDimension,
        artDownscaleHeight: notificationArtworkDecodeMaxDimension,
        fastForwardInterval: Duration(seconds: ffSeconds),
        rewindInterval: Duration(seconds: rwSeconds),
        androidBrowsableRootExtras: <String, dynamic>{
          AndroidContentStyle.supportedKey: true,
          AndroidContentStyle.playableHintKey: AndroidContentStyle.listItemHintValue,
          AndroidContentStyle.browsableHintKey: AndroidContentStyle.listItemHintValue,
          'android.media.browse.SEARCH_SUPPORTED': true,
        },
      ),
    );

    logger('AudioHandler initialized', tag: 'Init', level: InfoLevel.info);
    return handler;
  }

  static Future<void> globals() async {
    WidgetsFlutterBinding.ensureInitialized();

    final cacheDbFuture = openCacheDatabase();
    final packageInfoFuture = PackageInfo.fromPlatform().timeout(const Duration(seconds: 2));

    cacheDb = await cacheDbFuture;

    try {
      packageInfo = await packageInfoFuture;
    } catch (e, s) {
      logger('Failed to retrieve package info on startup: $e\n$s', tag: 'Init', level: InfoLevel.warning);
      packageInfo = PackageInfo(
        appName: 'Yaabsa',
        packageName: 'de.vito0912.yaabsa',
        version: '9.9.9',
        buildNumber: '99999',
      );
    }
    downloadHandler = DownloadHandler(containerRef);
  }

  static Future<void> late() async {
    if (!_sleepTimerKeepAliveAttached) {
      containerRef.listen<SleepTimerData>(sleepTimerHandlerProvider, (previous, next) {}, fireImmediately: true);
      _sleepTimerKeepAliveAttached = true;
    }

    if (DeviceCapabilities.supportsShakeActions) {
      rewindShakeHandler = ShakeRewindHandler();
    } else {
      rewindShakeHandler = null;
    }
  }
}
