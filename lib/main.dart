import 'dart:async';

import 'package:yaabsa/components/common/android_edge_to_edge_inset_guard.dart';
import 'package:yaabsa/components/common/app_startup_view.dart';
import 'package:yaabsa/components/common/desktop_navigation_controls.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/core/socket_provider.dart';
import 'package:yaabsa/provider/library/smart_download_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/core/oidc_provider.dart';
import 'package:yaabsa/provider/core/locale_provider.dart';
import 'package:yaabsa/provider/core/app_links_provider.dart';
import 'package:yaabsa/provider/wear/wear_providers.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/globals.dart'
    show
        appName,
        audioHandler,
        containerRef,
        isAudioHandlerInitialized,
        packageInfo,
        resolveAndroidSystemNavigationBarColor,
        useOpaqueAndroidSystemNavigationBar;
import 'package:yaabsa/util/aaos_service.dart';
import 'package:yaabsa/util/library_shortcuts.dart';
import 'package:yaabsa/util/app_theme.dart';
import 'package:yaabsa/util/changelog.dart';
import 'package:yaabsa/util/handler/tray_handler.dart' show TrayManager;
import 'package:yaabsa/util/handler/desktop_window_state.dart';
import 'package:yaabsa/util/init.dart' show Init;
import 'package:yaabsa/util/reader/reader_speech_providers.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/router.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

Future<void> _detectAndroidNavigationBarPolicy() async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
    return;
  }

  try {
    final androidInfo = await DeviceInfoPlugin().androidInfo;

    useOpaqueAndroidSystemNavigationBar = androidInfo.version.sdkInt < 29;
  } catch (error) {
    logger('Failed to detect Android SDK version: $error', tag: 'Main', level: InfoLevel.warning);
  }
}

SystemUiOverlayStyle _systemUiOverlayStyleForTheme(ThemeData theme) {
  final isDark = theme.brightness == Brightness.dark;
  final iconBrightness = isDark ? Brightness.light : Brightness.dark;
  final statusBarBrightness = isDark ? Brightness.dark : Brightness.light;
  final navigationBarColor = resolveAndroidSystemNavigationBarColor(theme.colorScheme.surface);

  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: iconBrightness,
    statusBarBrightness: statusBarBrightness,
    systemNavigationBarColor: navigationBarColor,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: iconBrightness,
    systemNavigationBarContrastEnforced: false,
  );
}

Future<void> _resumeLastPlayedOnStartup() async {
  try {
    if (AaosService.instance.currentState.isAutomotiveDevice) {
      return;
    }

    await containerRef.read(currentUserProvider.future);

    if (isAudioHandlerInitialized) {
      if (containerRef.read(appDeepLinksProvider.notifier).hasPlaybackRequest) {
        return;
      }

      await audioHandler.playLastPlayedIfEnabledOnStartup();
    }
  } catch (e, s) {
    logger('Startup last-played resume failed: $e\n$s', tag: 'Main', level: InfoLevel.warning);
  }
}

Future<void> _configureAndroidEdgeToEdge() async {
  if (defaultTargetPlatform != TargetPlatform.android) {
    return;
  }

  if (AaosService.instance.currentState.isAutomotiveDevice) {
    return;
  }

  try {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge).timeout(const Duration(seconds: 2));
  } catch (e, s) {
    logger('Failed to configure edge-to-edge UI: $e\n$s', tag: 'Main', level: InfoLevel.warning);
  }
}

void main(List<String> arguments) {
  runZonedGuarded(
    () async {
      await Init.globals();

      final settingsManager = containerRef.read(settingsManagerProvider.notifier);

      await settingsManager.ensureInitialized();

      try {
        await Changelog.prepareStartup(settingsManager, packageInfo.version);
      } catch (error, stack) {
        logger('Changelog initialization failed: $error\n$stack', tag: 'Changelog', level: InfoLevel.warning);
      }

      registerReaderSpeechProviders(containerRef);

      final startupLogLevelSetting = settingsManager.getGlobalSetting<String>(
        SettingKeys.appLogLevel,
        defaultValue: InfoLevel.warning.toString(),
      );

      appLoggerService.setMinimumLevel(InfoLevel.fromSettingValue(startupLogLevelSetting));

      unawaited(containerRef.read(currentUserProvider.future));
      unawaited(containerRef.read(serverStatusProvider.future));
      containerRef.read(absSocketClientProvider);
      containerRef.read(oidcStateProvider.notifier).initializeDeepLinkListener();
      final appLinks = containerRef.read(appDeepLinksProvider.notifier);
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.linux && arguments.isNotEmpty) {
        final initialLink = Uri.tryParse(arguments.first);
        if (initialLink != null) {
          appLinks.receive(initialLink);
        }
      }

      Init.initLogger();

      await DesktopWindowState.initialize(settingsManager);
      await _detectAndroidNavigationBarPolicy();

      // resolve cold shortcuts before mounting the existing router
      final initialization = _initializePlayback().then((_) {
        return libraryShortcuts.initialize(() => globalRouter.go('/'));
      });
      unawaited(
        initialization.catchError((Object error, StackTrace stack) {
          logger('Startup initialization failed: $error\n$stack', tag: 'Main', level: InfoLevel.error);
        }),
      );

      runApp(
        UncontrolledProviderScope(
          container: containerRef,
          child: MyApp(initialization: initialization),
        ),
      );
    },
    (error, stack) {
      logger('Uncaught Dart error: $error\n$stack', tag: 'ZoneError', level: InfoLevel.error);
    },
  );
}

Future<void> _initializePlayback() async {
  final handler = await Init.initAudioHandler();

  audioHandler = handler;
  unawaited(handler.restoreLastPlayedMiniPlayerIfEnabled());

  try {
    await AaosService.instance.initialize().timeout(const Duration(seconds: 2));
  } catch (error, stack) {
    logger('AaosService initialization failed: $error\n$stack', tag: 'Main', level: InfoLevel.error);
  }

  await Init.late();

  if (!AaosService.instance.currentState.isAutomotiveDevice) {
    initPhoneWearHandler();
  }

  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(
      _finishPlaybackStartup().catchError((Object error, StackTrace stack) {
        logger('Post-frame startup failed: $error\n$stack', tag: 'Main', level: InfoLevel.error);
      }),
    );
  });
}

Future<void> _finishPlaybackStartup() async {
  await TrayManager.update();
  await _configureAndroidEdgeToEdge();
  containerRef.read(smartDownloadManagerProvider.notifier).markAppReady();
  unawaited(_resumeLastPlayedOnStartup());
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key, required this.initialization});

  final Future<void> initialization;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLogLevelSetting = ref.watch(globalSettingByKeyProvider(SettingKeys.appLogLevel)).asData?.value;
    final locale = ref.watch(localeProvider);
    ref.watch(localeEffectsProvider);

    appLoggerService.setMinimumLevel(InfoLevel.fromSettingValue(appLogLevelSetting));

    final themeSelection = watchAppThemeSelection(ref);

    return FutureBuilder<void>(
      future: initialization,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done || snapshot.hasError) {
          return MaterialApp(
            title: appName,
            debugShowCheckedModeBanner: false,
            localizationsDelegates: yaabsaLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: locale,
            themeMode: themeSelection.materialThemeMode,
            theme: themeSelection.themeData(Brightness.light),
            darkTheme: themeSelection.themeData(Brightness.dark),
            builder: (context, child) {
              if (child == null) {
                return const SizedBox.shrink();
              }

              return AnnotatedRegion<SystemUiOverlayStyle>(
                value: _systemUiOverlayStyleForTheme(Theme.of(context)),
                child: child,
              );
            },
            home: AppStartupView(error: snapshot.error),
          );
        }

        return const _ReadyApp();
      },
    );
  }
}

class _ReadyApp extends ConsumerStatefulWidget {
  const _ReadyApp();

  @override
  ConsumerState<_ReadyApp> createState() => _ReadyAppState();
}

class _ReadyAppState extends ConsumerState<_ReadyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        libraryShortcuts.routerReady();
        ref.read(appDeepLinksProvider.notifier).routerReady();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeSelection = watchAppThemeSelection(ref);
    final locale = ref.watch(localeProvider);
    ref.watch(localeEffectsProvider);

    ref.watch(mediaProgressProvider);

    return MaterialApp.router(
      routerConfig: globalRouter,
      title: appName,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        if (child == null) {
          return const SizedBox.shrink();
        }

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: _systemUiOverlayStyleForTheme(Theme.of(context)),
          child: ScaffoldMessenger(
            child: DesktopNavigationControls(
              router: globalRouter,
              history: desktopNavigationHistory,
              child: AndroidEdgeToEdgeInsetGuard(child: child),
            ),
          ),
        );
      },
      localizationsDelegates: yaabsaLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      themeMode: themeSelection.materialThemeMode,
      theme: themeSelection.themeData(Brightness.light),
      darkTheme: themeSelection.themeData(Brightness.dark),
    );
  }
}
