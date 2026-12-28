import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/globals.dart' show audioHandler, containerRef, isAudioHandlerInitialized;
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/router.dart';
import 'package:yaabsa/util/setting_key.dart';

class AaosTelemetryState {
  const AaosTelemetryState({required this.isAndroid, required this.isAutomotiveDevice, this.statusMessage});

  AaosTelemetryState.initial()
    : isAndroid = false,
      isAutomotiveDevice = false,
      statusMessage = currentAppLocalizations().aaosInactiveStatus;

  final bool isAndroid;
  final bool isAutomotiveDevice;
  final String? statusMessage;

  AaosTelemetryState copyWith({
    bool? isAndroid,
    bool? isAutomotiveDevice,
    String? statusMessage,
    bool clearStatusMessage = false,
  }) {
    return AaosTelemetryState(
      isAndroid: isAndroid ?? this.isAndroid,
      isAutomotiveDevice: isAutomotiveDevice ?? this.isAutomotiveDevice,
      statusMessage: clearStatusMessage ? null : (statusMessage ?? this.statusMessage),
    );
  }
}

class AaosService {
  AaosService._();

  static final AaosService instance = AaosService._();

  static const String _automotiveFeatureFlag = 'android.hardware.type.automotive';
  static const String _transitionParkToDrive = 'park_to_drive';
  static const String _transitionToPark = 'to_park';
  static const MethodChannel _channel = MethodChannel('de.vito0912.yaabsa/aaos');

  final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  final StreamController<AaosTelemetryState> _stateController = StreamController<AaosTelemetryState>.broadcast();

  AaosTelemetryState _state = AaosTelemetryState.initial();
  bool _initialized = false;
  final _gearActions = GearActionQueue();

  Stream<AaosTelemetryState> get stream => _stateController.stream;
  AaosTelemetryState get currentState => _state;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    _initialized = true;

    if (kIsWeb || !Platform.isAndroid) {
      _emit(_state.copyWith(statusMessage: currentAppLocalizations().aaosAndroidOnlyStatus));
      return;
    }

    _channel.setMethodCallHandler((call) async {
      if (call.method == 'readinessProbe') {
        if (currentState.isAutomotiveDevice) {
          unawaited(syncDrivingStateMonitorWithSettings());
        }
        return true;
      } else if (call.method == 'openSettings') {
        final currentUri = globalRouter.routeInformationProvider.value.uri;
        if (currentUri.path == '/boot' || currentUri.path.startsWith('/add-user')) {
          return null;
        }

        final isAlreadyInSettings = currentUri.path == '/' && currentUri.queryParameters['tab'] == 'settings';
        if (isAlreadyInSettings) {
          return null;
        }

        final intent = DateTime.now().microsecondsSinceEpoch;
        globalRouter.go('/?tab=settings&intent=aaos-$intent');
      } else if (call.method == 'openSignIn') {
        final currentUri = globalRouter.routeInformationProvider.value.uri;
        final alreadyForcedSignIn =
            currentUri.path.startsWith('/add-user') && currentUri.queryParameters['authRequired'] == '1';
        if (alreadyForcedSignIn) {
          return null;
        }

        final intent = DateTime.now().microsecondsSinceEpoch;
        globalRouter.go('/add-user?authRequired=1&intent=aaos-signin-$intent');
      } else if (call.method == 'onDrivingStateTransition') {
        final arguments = call.arguments;
        final transition = arguments is Map ? arguments['transition'] as String? : null;
        final source = arguments is Map ? arguments['source'] as String? : null;
        unawaited(_handleDrivingStateTransition(transition: transition ?? 'unknown', source: source ?? 'unknown'));
        return true;
      }
      return null;
    });

    final isAutomotiveDevice = await _detectAutomotiveDevice();
    _emit(
      _state.copyWith(
        isAndroid: true,
        isAutomotiveDevice: isAutomotiveDevice,
        statusMessage: isAutomotiveDevice
            ? currentAppLocalizations().aaosDetectedStatus
            : currentAppLocalizations().aaosNotDetectedStatus,
      ),
    );

    if (isAutomotiveDevice) {
      await syncDrivingStateMonitorWithSettings();
    }

    try {
      await _channel.invokeMethod<void>('ready');
    } catch (error) {
      logger('Failed to signal AAOS Flutter readiness: $error', tag: 'AAOS', level: InfoLevel.warning);
    }
  }

  Future<void> syncDrivingStateMonitorWithSettings() async {
    if (kIsWeb || !Platform.isAndroid || !currentState.isAutomotiveDevice) {
      return;
    }

    final shouldMonitor = _hasAnyGearChangeActionEnabled();

    try {
      await _channel
          .invokeMethod<void>('setDrivingStateSyncEnabled', <String, Object>{'enabled': shouldMonitor})
          .timeout(const Duration(seconds: 2));
    } on MissingPluginException {
      logger(
        'Native AAOS driving-state channel unavailable while updating setting',
        tag: 'AAOS',
        level: InfoLevel.debug,
      );
    } catch (error) {
      logger('Failed to update AAOS driving-state monitor state: $error', tag: 'AAOS', level: InfoLevel.warning);
    }
  }

  bool _hasAnyGearChangeActionEnabled() {
    final settingsManager = containerRef.read(settingsManagerProvider.notifier);

    return settingsManager.getGlobalSetting<bool>(SettingKeys.aaosOnDriveSyncProgress) ||
        settingsManager.getGlobalSetting<bool>(SettingKeys.aaosOnDriveRefreshProgress) ||
        settingsManager.getGlobalSetting<bool>(SettingKeys.aaosOnDriveResumePlayback) ||
        settingsManager.getGlobalSetting<bool>(SettingKeys.aaosOnParkSyncProgress) ||
        settingsManager.getGlobalSetting<bool>(SettingKeys.aaosOnParkPausePlayback);
  }

  Future<void> _handleDrivingStateTransition({required String transition, required String source}) async {
    if (kIsWeb || !Platform.isAndroid || !currentState.isAutomotiveDevice) {
      return;
    }

    if (!_hasAnyGearChangeActionEnabled()) {
      return;
    }

    final settings = containerRef.read(settingsManagerProvider.notifier);
    final driving = transition == _transitionParkToDrive;
    if (!driving && transition != _transitionToPark) {
      return;
    }

    final syncKey = driving ? SettingKeys.aaosOnDriveSyncProgress : SettingKeys.aaosOnParkSyncProgress;
    final playbackKey = driving ? SettingKeys.aaosOnDriveResumePlayback : SettingKeys.aaosOnParkPausePlayback;
    final shouldSync = settings.getGlobalSetting<bool>(syncKey);
    final shouldRefresh = driving && settings.getGlobalSetting<bool>(SettingKeys.aaosOnDriveRefreshProgress);
    final shouldControlPlayback = settings.getGlobalSetting<bool>(playbackKey);
    final userId = containerRef.read(currentUserProvider).value?.id;

    Future<void> sync() async {
      if (containerRef.read(currentUserProvider).value?.id == userId) {
        await _runSyncFlushAction(transition: transition, source: source);
      }
    }

    Future<void> refresh() async {
      if (containerRef.read(currentUserProvider).value?.id == userId) {
        await _runRefreshProgressAction(transition: transition, source: source);
      }
    }

    await _gearActions.schedule(
      driving: driving,
      sync: shouldSync ? sync : null,
      refresh: shouldRefresh ? refresh : null,
      playback: () async {
        if (!shouldControlPlayback || containerRef.read(currentUserProvider).value?.id != userId) {
          return;
        }

        if (driving) {
          await _runResumePlaybackAction(transition: transition, source: source);
        } else {
          await _runPausePlaybackAction(transition: transition, source: source);
        }
      },
    );
  }

  Future<void> _runSyncFlushAction({required String transition, required String source}) async {
    try {
      final userId = containerRef.read(currentUserProvider).value?.id;
      if (isAudioHandlerInitialized) {
        await audioHandler.flushSyncNow(attemptRemoteEvenIfUnreachable: true);
      }

      if (userId == null || containerRef.read(currentUserProvider).value?.id != userId) {
        return;
      }

      await replayPendingOfflineSyncs(
        containerRef,
        reason: 'aaos:$transition:$source',
        attemptRemoteEvenIfUnreachable: true,
      );
    } catch (error, stackTrace) {
      logger(
        'AAOS sync flush failed for $transition ($source): $error\n$stackTrace',
        tag: 'AAOS',
        level: InfoLevel.warning,
      );
    }
  }

  Future<void> _runRefreshProgressAction({required String transition, required String source}) async {
    try {
      final currentUser = containerRef.read(currentUserProvider).value;
      if (currentUser == null) {
        return;
      }

      await containerRef.read(mediaProgressProvider.notifier).refreshAllProgress(clearBefore: false);

      if (isAudioHandlerInitialized) {
        audioHandler.invalidateAndroidAutoBrowseState(notify: true);
      }
    } catch (error, stackTrace) {
      logger(
        'AAOS progress refresh failed for $transition ($source): $error\n$stackTrace',
        tag: 'AAOS',
        level: InfoLevel.warning,
      );
    }
  }

  Future<void> _runResumePlaybackAction({required String transition, required String source}) async {
    try {
      if (!isAudioHandlerInitialized || audioHandler.playbackState.value.playing) {
        return;
      }

      await audioHandler.playLastPlayed();
    } catch (error, stackTrace) {
      logger(
        'AAOS resume playback failed for $transition ($source): $error\n$stackTrace',
        tag: 'AAOS',
        level: InfoLevel.warning,
      );
    }
  }

  Future<void> _runPausePlaybackAction({required String transition, required String source}) async {
    try {
      if (!isAudioHandlerInitialized || !audioHandler.playbackState.value.playing) {
        return;
      }

      await audioHandler.pause(waitForSync: false);
    } catch (error, stackTrace) {
      logger(
        'AAOS pause playback failed for $transition ($source): $error\n$stackTrace',
        tag: 'AAOS',
        level: InfoLevel.warning,
      );
    }
  }

  Future<bool> _detectAutomotiveDevice() async {
    try {
      final androidInfo = await _deviceInfoPlugin.androidInfo.timeout(const Duration(seconds: 2));

      return androidInfo.systemFeatures.contains(_automotiveFeatureFlag);
    } catch (error) {
      logger('Failed to detect AAOS feature flag: $error', tag: 'AAOS', level: InfoLevel.warning);
    }

    try {
      final connectionType = await const MethodChannel('com.ryanheise.audio_service.client.methods')
          .invokeMethod<int>('getCarConnectionType')
          .timeout(const Duration(seconds: 1));

      if (connectionType != null) {
        return connectionType == 1;
      }
    } catch (error) {
      logger('Native AAOS detection unavailable: $error', tag: 'AAOS', level: InfoLevel.debug);
    }

    return false;
  }

  Future<bool> launchMediaCenter({bool finishActivity = false}) async {
    try {
      if (kIsWeb || !Platform.isAndroid || !currentState.isAutomotiveDevice) {
        return false;
      }
      if (isAudioHandlerInitialized) {
        unawaited(
          audioHandler.prepareAndroidAutoBrowse().catchError((Object error, StackTrace stackTrace) {
            logger(
              'AAOS browse preparation failed before media center launch: $error\n$stackTrace',
              tag: 'AAOS',
              level: InfoLevel.warning,
            );
          }),
        );
      }
      final result = await _channel
          .invokeMethod<bool>('launchMediaCenter', {'finishActivity': finishActivity})
          .timeout(const Duration(seconds: 2));
      final launched = result ?? false;
      logger('AAOS media center launch result: $launched', tag: 'AAOS', level: InfoLevel.info);
      if (launched && isAudioHandlerInitialized) {
        audioHandler.completeAndroidAutoBrowseLaunch();
      }
      return launched;
    } catch (e) {
      logger('Failed to launch AAOS Media Center: $e', tag: 'AAOS', level: InfoLevel.error);
      return false;
    }
  }

  void _emit(AaosTelemetryState nextState) {
    _state = nextState;
    if (!_stateController.isClosed) {
      _stateController.add(nextState);
    }
  }
}

class GearActionQueue {
  Future<void> _playback = Future<void>.value();
  Future<void> _network = Future<void>.value();

  int _transition = 0;

  Future<void> schedule({
    required bool driving,
    required Future<void> Function() playback,
    Future<void> Function()? sync,
    Future<void> Function()? refresh,
  }) async {
    final transition = ++_transition;
    final pause = driving ? Future<void>.value() : _enqueuePlayback(playback);

    if (sync != null || refresh != null) {
      final work = Future.wait([_network, pause]).then((_) async {
        if (sync != null) {
          await sync();
        }
        if (refresh != null && transition == _transition) {
          await refresh();
        }
      });
      _network = work.catchError((_) {});
      await work;
    } else {
      await pause;
    }

    if (driving && transition == _transition) {
      await _enqueuePlayback(() async {
        if (transition == _transition) {
          await playback();
        }
      });
    }
  }

  Future<void> _enqueuePlayback(Future<void> Function() action) {
    final control = _playback.then((_) => action());
    _playback = control.catchError((_) {});
    return control;
  }
}
