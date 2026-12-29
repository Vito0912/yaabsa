import 'package:backend_core/backend_core.dart' as core show MediaItem, PodcastEpisodeItem;
import 'package:backend_core/backend_core.dart' show BackendPlayQueueService, CoverAsset, PlayMethod, PlayQueueEntry;
import 'package:yaabsa/util/browse/audio_browse_policy.dart';
import 'package:yaabsa/models/playback_feature.dart';
// ignore_for_file: unused_element_parameter

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:audio_service/audio_service.dart';
import 'package:yaabsa/util/android_cover_cache.dart';
import 'package:yaabsa/util/library_icons.dart';
import 'package:yaabsa/components/common/library_item_api_cover_widget.dart';
import 'package:yaabsa/util/local_cover_path.dart';
import 'package:audio_session/audio_session.dart';
import 'package:background_downloader/background_downloader.dart' show TaskRecord, TaskStatus;
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb, listEquals, visibleForTesting;
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter/services.dart' show MethodChannel, PlatformException;
import 'package:yaabsa/util/cast/cast_backend.dart';
import 'package:yaabsa/util/cast/cast_service.dart';
import 'package:yaabsa/util/cast/cast_track_resolver.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_data.dart';
import 'package:backend_abs/api/library/library.dart';
import 'package:backend_abs/api/library/library_settings.dart';
import 'package:backend_abs/api/library/personalized_library.dart';
import 'package:backend_abs/api/library/request/library_filter.dart';
import 'package:backend_abs/api/library/request/library_items_request.dart';
import 'package:backend_abs/api/library/search_library.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/series.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/list/collection.dart';
import 'package:backend_abs/api/list/playlist.dart';
import 'package:backend_abs/api/list/response/library_list_page.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/models/internal_download.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_item_events.dart';
import 'package:yaabsa/models/internal_media.dart';
import 'package:yaabsa/util/audio_handler/playback_request_headers.dart';
import 'package:yaabsa/models/epub_narration_clip.dart';
import 'package:yaabsa/util/reader/reader_speech_engine.dart';
import 'package:yaabsa/util/reader/reader_speech_playback.dart';
import 'package:yaabsa/util/reader/reader_speech_timeline.dart';
import 'package:yaabsa/util/reader/reader_progress_sync.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/library/personalized_shelf_refresh.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/common/collection_provider.dart';
import 'package:yaabsa/provider/common/playlist_provider.dart';
import 'package:yaabsa/provider/player/session_provider.dart';
import 'package:yaabsa/provider/player/queue_source_provider.dart';
import 'package:yaabsa/provider/library/smart_download_provider.dart';
import 'package:yaabsa/models/queue_source.dart';
import 'package:yaabsa/util/globals.dart' show packageInfo, downloadHandler;
import 'package:yaabsa/util/handler/sleep_timer_handler.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/extensions.dart';
import 'package:yaabsa/util/audio_handler/playback_error_classifier.dart';
import 'package:yaabsa/util/audio_handler/playback_keep_alive.dart';
import 'package:yaabsa/util/audio_handler/playback_keep_alive_level.dart';
import 'package:yaabsa/util/audio_handler/playback_diagnostics.dart';
import 'package:yaabsa/util/audio_handler/playback_sync_service.dart';
import 'package:yaabsa/util/bluetooth_auto_resume.dart';
import 'package:yaabsa/util/audio_handler/player_history_handler.dart';
import 'package:yaabsa/util/audio_handler/auto/android_auto_browse_models.dart';
import 'package:yaabsa/util/audio_handler/auto/car_list_ranges.dart';
import 'package:yaabsa/util/handler/tray_handler.dart' show TrayManager;
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/android_live_updates.dart';
import 'package:yaabsa/util/network/request_headers.dart';
import 'package:yaabsa/util/player_utils.dart' show PlayerUtils;
import 'package:yaabsa/util/setting_key.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_media_kit/just_audio_media_kit.dart';
import 'package:rxdart/rxdart.dart';

part 'bg_audio_handler_live_updates.dart';
part 'bg_audio_handler_models.dart';
part 'bg_audio_handler_runtime.dart';
part 'bg_audio_handler_resume.dart';
part 'bg_audio_handler_sleep_timer.dart';
part 'bg_audio_handler_queue.dart';
part 'bg_audio_handler_server_queue.dart';
part 'bg_audio_handler_preferences.dart';
part 'bg_audio_handler_keep_alive.dart';
part 'bg_audio_handler_audio_session.dart';
part 'bg_audio_handler_state.dart';
part 'bg_audio_handler_cast.dart';
part 'bg_audio_handler_playback_internal.dart';
part 'bg_audio_handler_source.dart';
part 'bg_audio_handler_download_handoff.dart';
part 'bg_audio_handler_reader.dart';
part 'bg_audio_handler_speech.dart';
part 'bg_audio_handler_reader_progress.dart';
part 'bg_audio_handler_custom_actions.dart';
part 'bg_audio_handler_auto_queue.dart';
part 'auto/bg_audio_handler_android_auto.dart';
part 'auto/bg_audio_handler_android_auto_ids.dart';
part 'auto/bg_audio_handler_android_auto_data.dart';
part 'auto/bg_audio_handler_android_auto_media.dart';
part 'auto/bg_audio_handler_android_auto_browse.dart';
part 'auto/bg_audio_handler_automotive.dart';
part 'auto/bg_audio_handler_car_requests.dart';
part 'auto/bg_audio_handler_car_lists.dart';
part 'auto/bg_audio_handler_car_support.dart';
part 'auto/bg_audio_handler_car_library_icons.dart';
part 'auto/bg_audio_handler_automotive_browse_actions.dart';
part 'auto/bg_audio_handler_automotive_lifecycle.dart';
part 'auto/bg_audio_handler_android_auto_preferences.dart';
part 'auto/bg_audio_handler_car_queue.dart';
part 'auto/bg_audio_handler_android_auto_library_browse.dart';

const String _androidAutoCustomActionRewind = 'aa.custom.rewind';
const String _androidAutoCustomActionFastForward = 'aa.custom.fast_forward';
const String _androidAutoCustomActionSpeed = 'aa.custom.speed';
const String _androidAutoCustomActionMoreMenu = 'aa.custom.more.menu';
const String _androidAutoCustomActionMoreClose = 'aa.custom.more.close';
const String _androidAutoCustomActionStop = 'aa.custom.stop';
const String _widgetCustomActionPlayLast = 'widget.play_last';

const String _androidAutoIconReplay = 'drawable/replay';
const String _androidAutoIconForwardMedia = 'drawable/forward_media';
const String _androidAutoIconSpeed = 'drawable/speed';
const String _androidAutoIconStop = 'drawable/stop';
const String _androidAutoIconMoreVert = 'drawable/more_vert';
const int _streamRecoveryMaxAttempts = 6;
const Duration _streamRecoveryResetWindow = Duration(seconds: 45);
const int _streamRecoveryMinDelayMs = 400;
const int _streamRecoveryMaxDelayMs = 5000;

class BGAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  late final AudioPlayer _player;
  final CastService casting = CastService();
  Stream<Duration>? _subtitlePositionStream;
  final ProviderContainer _ref;
  late final PlaybackSyncService _syncService;
  late final ReaderProgressSync _readerProgressSync;
  StreamSubscription<PlayerException>? _errorSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<int?>? _playerCurrentIndexSubscription;
  StreamSubscription<bool>? _castSessionSubscription;
  StreamSubscription<RemoteMediaStatus?>? _castMediaStatusSubscription;
  StreamSubscription<Duration>? _castPositionSubscription;
  late final StreamSubscription<String?> _activeUserIdSubscription;
  late final StreamSubscription<String?> _showLastPlayedMiniPlayerSettingSubscription;
  late final StreamSubscription<String?> _mediaNotificationTypeSubscription;
  StreamSubscription<String?>? _liveUpdatesSettingSubscription;
  ProviderSubscription<SleepTimerData>? _liveUpdatesSleepTimerSubscription;
  bool _liveUpdatesActive = false;
  AndroidLiveUpdateMode _liveUpdateMode = AndroidLiveUpdateMode.off;
  late final StreamSubscription<String?> _mediaNotificationPagesSubscription;
  late final StreamSubscription<String?> _showSkipInsteadOfFastForwardSubscription;
  late final StreamSubscription<String?> _mediaSkipControlsSeekSubscription;
  late final ProviderSubscription<ABSApi?> _androidAutoApiSubscription;
  late final ProviderSubscription<bool> _androidAutoServerReachabilitySubscription;
  late final ProviderSubscription<int> _androidAutoMediaProgressSubscription;
  ProviderSubscription<LibraryItemMutation?>? _aaosLibraryMutationSubscription;
  StreamSubscription<List<InternalDownload>>? _aaosDownloadsSubscription;
  StreamSubscription<List<TaskRecord>>? _aaosBrowseTasksSubscription;
  Timer? _aaosBrowseActionRefreshTimer;
  final Map<(String, String?), InternalDownload> _aaosBrowseDownloads = {};
  final Set<(String, String?)> _aaosBrowseActiveDownloads = {};
  final Set<(String, String, String?)> _aaosBrowsePreparingDownloads = {};
  bool _aaosBrowseDownloadsReady = false;
  final Map<String, BehaviorSubject<Map<String, dynamic>>> _aaosChildrenSignals = {};
  final Map<String, ({DateTime startedAt, Future<Object?> future})> _carBrowseRequests = {};
  Timer? _aaosContentRefreshTimer;
  Timer? _aaosRetryTimer;
  DateTime? _aaosPostSignInLoadingDeadline;
  Future<void>? _aaosContinueRefreshFuture;
  String? _aaosDownloadsUserId;
  int _currentNotificationPageIndex = 0;
  List<List<String>> _notificationPages = const [
    ['rewind', 'fastForward', 'speed', 'stop'],
  ];
  StreamSubscription<InternalChapter?>? _chapterSubscription;
  StreamSubscription<String?>? _skipSilenceSubscription;
  final PlaybackKeepAlive _playbackKeepAlive = PlaybackKeepAlive();
  final List<StreamSubscription<Object?>> _playbackKeepAliveSubscriptions = [];
  PlaybackKeepAliveLevel _playbackKeepAliveLevel = PlaybackKeepAliveLevel.off;

  StreamSubscription<AudioEffectStatus>? _volumeBoostAvailabilitySubscription;
  StreamSubscription<String?>? _equalizerEnabledSubscription;
  StreamSubscription<String?>? _equalizerBandGainsSubscription;
  StreamSubscription<int?>? _equalizerSessionSubscription;
  StreamSubscription<String?>? _autoResumeOnBluetoothSubscription;
  StreamSubscription<String?>? _audioAnnouncementModeSubscription;
  Future<void> _audioSessionConfigurationFuture = Future<void>.value();
  bool? _configuredPauseForAnnouncements;
  StreamSubscription<String?>? _autoResumeBluetoothRestrictionSubscription;
  StreamSubscription<String?>? _autoResumeBluetoothDeviceAddressesSubscription;
  AndroidLoudnessEnhancer? _loudnessEnhancer;
  AndroidEqualizer? _equalizer;
  AndroidEqualizer? get equalizer => _equalizer;
  static bool get supportsVolumeBoostPlatform => !kIsWeb && (Platform.isAndroid || Platform.isLinux);
  Stream<int?> get androidAudioSessionIdStream => _player.androidAudioSessionIdStream;
  int? get androidAudioSessionId => _player.androidAudioSessionId;
  final BehaviorSubject<bool> _volumeBoostAvailableSubject = BehaviorSubject<bool>.seeded(supportsVolumeBoostPlatform);
  Stream<bool> get volumeBoostAvailableStream => _volumeBoostAvailableSubject.stream;
  bool get volumeBoostAvailable => _volumeBoostAvailableSubject.value;
  double get maxVolume =>
      !casting.hasConnectedSession && supportsVolumeBoostPlatform && volumeBoostAvailable ? 2.0 : 1.0;
  double get volume => _volumeSubject.value;
  Stream<double> get effectivePlaybackSpeedStream {
    return _speechPlaybackSubject.switchMap((speech) {
      if (speech != null) {
        return speech.states.map((_) => speech.rate);
      }

      return Rx.combineLatest3<double, RemoteMediaStatus?, bool, double>(
        _player.speedStream,
        casting.mediaStatusStream,
        casting.connected,
        (localSpeed, status, connected) => connected ? status?.playbackRate ?? 1 : localSpeed,
      );
    }).distinct();
  }

  double get effectivePlaybackSpeed {
    final speech = _speechPlayback;

    if (speech != null) {
      return speech.rate;
    }

    if (isCastControlActive) {
      return casting.mediaStatus?.playbackRate.toDouble() ?? _player.speed;
    }

    return _player.speed;
  }

  int _sleepTimerPendingSeeks = 0;
  Future<void> _sleepTimerSeekQueue = Future<void>.value();
  int _sleepTimerSeekRequestGeneration = 0;
  bool get sleepTimerSeekInProgress => _sleepTimerPendingSeeks > 0;
  int _sleepTimerNavigationGeneration = 0;
  int get sleepTimerNavigationGeneration => _sleepTimerNavigationGeneration;
  int _sleepTimerPlaybackGeneration = 0;
  int get sleepTimerPlaybackGeneration => _sleepTimerPlaybackGeneration;
  late final BehaviorSubject<double> _volumeSubject;
  bool _isDisposing = false;

  _AndroidCarQueueMode _carQueueMode = _AndroidCarQueueMode.none;
  List<PlayerQueueEntry> _carQueueEntries = const <PlayerQueueEntry>[];
  List<InternalChapter> _carQueueChapters = const <InternalChapter>[];
  int _carQueueChapterWindowStart = 0;
  int? _carQueueActiveIndex;
  String? _carQueueSignature;
  int _carQueueSyncGeneration = 0;

  bool _downloadHandoffInProgress = false;
  List<PlayerQueueEntry> queueList = [];
  List<PlayerQueueEntry> _originalQueueList = [];
  QueueItem? _lastQueueItem;
  Future<void> _skipOperationQueue = Future.value();
  int _queueEntryCounter = 0;
  String? _activeMusicLibraryId;
  String? _activeMusicLibraryFilter;
  bool _ignoreProgressOnNextPlay = false;
  int _autoQueueGeneration = 0;
  _AutoQueueState? _autoQueueState;
  final Set<String> _autoQueueSuppressedReferences = <String>{};
  bool _autoQueueDisabledForCurrentSession = false;
  bool _manualQueueSessionPending = false;
  MediaSourceDescriptor? _restoredQueueSource;
  PlayableRef? _restoredQueueAnchor;
  bool _skipQueueIntentPersistence = false;
  Timer? _queueIntentPersistenceTimer;
  String? _queueOwnerId;
  Future<void> _queueAccountTransition = Future<void>.value();

  String? _directQueuePlaybackEntryId;
  List<_ServerQueueChange>? _serverQueueChanges;
  Timer? _serverQueueSyncTimer;
  bool _serverQueueSyncRunning = false;
  late final AppLifecycleListener _serverQueueLifecycle;
  late final ProviderSubscription<BackendPlayQueueService?> _serverQueueServiceSubscription;
  DateTime? _pausedAt;
  String? _pausedItemId;
  String? _pausedEpisodeId;
  Duration? _pausedManualSeekPosition;
  String? _pausedManualSeekItemId;
  String? _pausedManualSeekEpisodeId;
  Timer? _streamRecoveryRetryTimer;
  DateTime? _lastStreamRecoveryAttemptAt;
  int _streamRecoveryAttempts = 0;
  bool _streamRecoveryInFlight = false;
  Object? _streamRecoveryPendingError;
  int _streamRecoveryGeneration = 0;
  Duration? _streamRecoveryResumePosition;
  Future<void>? _streamSourceReloadFuture;
  bool _transcodeFallbackInFlight = false;
  String? _transcodeAttemptedFor;
  Future<bool>? _transcodeFallbackFuture;
  Future<bool>? _localStreamingFallbackFuture;
  Completer<PlayerException>? _sourceLoadErrorCompleter;
  int _internalSeekGuardDepth = 0;
  bool _chapterNotificationEnabled = false;
  Duration _chapterNotificationOffset = Duration.zero;
  Duration _chapterNotificationDuration = Duration.zero;
  bool _isInternalSeek = false;
  bool _historyWasPlayingReady = false;
  bool _historyWasCompleted = false;
  bool _hasFiredCompleted = false;
  final BehaviorSubject<int> _queueLengthSubject = BehaviorSubject<int>.seeded(0);
  final BehaviorSubject<PlayerQueueSnapshot> _queueSnapshotSubject = BehaviorSubject<PlayerQueueSnapshot>.seeded(
    const PlayerQueueSnapshot(),
  );
  final BehaviorSubject<bool> _queueTransitionLoadingSubject = BehaviorSubject<bool>.seeded(false);
  final BehaviorSubject<bool> _showPlayerSubject = BehaviorSubject<bool>.seeded(false);
  final BehaviorSubject<LastPlayedMiniPlayerSnapshot?> _lastPlayedMiniPlayerSnapshotSubject =
      BehaviorSubject<LastPlayedMiniPlayerSnapshot?>.seeded(null);
  final Map<String, Future<LibraryItem?>> _queueItemDetailsCache = <String, Future<LibraryItem?>>{};
  bool _queueTransitionLoading = false;
  String? _queueTransitionItemId;
  String? _queueTransitionEpisodeId;
  bool _forceQueueSwitchOnNextPlay = false;
  bool _androidAutoMoreMenuVisible = false;
  Timer? _androidAutoMoreMenuTimer;
  Future<void>? _androidAutoBrowsePreparationFuture;
  bool _androidAutoPreparedForNextLaunch = false;
  int _androidAutoBrowseSession = 0;
  String? _androidAutoBrowseUserId;
  ABSApi? _androidAutoBrowseApi;
  final AndroidAutoBrowseSnapshotCache _androidAutoBrowseCache = AndroidAutoBrowseSnapshotCache();
  Timer? _androidAutoContinueRefreshDebounce;
  final Map<String, List<MediaItem>> _androidAutoPrimedChildren = <String, List<MediaItem>>{};
  late final BehaviorSubject<PlayerState> _playerControlStateSubject;
  final BehaviorSubject<bool> _castControlActiveSubject = BehaviorSubject<bool>.seeded(false);
  String? _castControlledContentId;
  int _castControlledTrackIndex = 0;
  bool _castTrackLoading = false;
  bool _castConnecting = false;
  Future<void>? _castDeactivation;
  bool? _castRequestedPlaying;
  Duration? _lastObservedCastPosition;
  DateTime? _lastCastPositionAdvance;
  bool _hasObservedActiveUserId = false;
  String? _observedActiveUserId;
  Future<void>? _lastPlayedMiniPlayerRestoreFuture;
  String? _lastPlayedMiniPlayerRestoreUserId;
  int _lastPlayedMiniPlayerRestoreGeneration = 0;
  int? _lastPlayedMiniPlayerRestoreActiveGeneration;
  Future<bool>? _lastPlayedPlaybackFuture;
  MediaItem? _restoredMediaItem;
  Duration _restoredPosition = Duration.zero;
  BehaviorSubject<InternalMedia?> mediaItemStream = BehaviorSubject<InternalMedia?>();
  InternalMedia? get currentMediaItem => _currentMediaItem;
  Directory? _readerNarrationDirectory;
  List<AudioSource>? _readerNarrationSources;
  List<({double start, double end, String target})> _readerNarrationCues = const [];
  int _readerNarrationRequestGeneration = 0;
  ReaderSpeechPlayback? _speechPlayback;
  final BehaviorSubject<ReaderSpeechPlayback?> _speechPlaybackSubject = BehaviorSubject.seeded(null);
  StreamSubscription<ReaderSpeechPlaybackState>? _speechPlaybackSubscription;
  final List<StreamSubscription<String?>> _speechSettingsSubscriptions = [];
  Future<void> _speechSettingsTransition = Future.value();
  LibraryItem? _speechItem;
  Uri? _speechCover;
  String? _speechProgressUserId;
  String? _lastSpeechProgressCfi;
  DateTime? _lastSpeechProgressSavedAt;

  Future<void> saveEpubProgress({
    required String userId,
    required String itemId,
    required String location,
    required double progress,
  }) {
    return _readerProgressSync.save(userId: userId, itemId: itemId, location: location, progress: progress);
  }

  Future<String?> pendingEpubLocation(String userId, String itemId) {
    return _readerProgressSync.pendingLocation(userId, itemId);
  }

  bool get isReaderSpeech => _speechPlayback != null;
  bool isReaderSpeechFor(String itemId) => isReaderSpeech && _currentMediaItem?.itemId == itemId;
  bool get readerSpeechIsEstimated => _speechPlayback?.state.isEstimated ?? false;
  String? get readerSpeechCfi => _speechPlayback?.state.cfi;
  Stream<ReaderSpeechPlaybackState?> get readerSpeechStateStream {
    return _speechPlaybackSubject.switchMap(
      (session) =>
          session == null ? Stream.value(null) : session.states.map<ReaderSpeechPlaybackState?>((state) => state),
    );
  }

  Future<void> playReaderSpeech({
    required LibraryItem item,
    required List<Map<String, String>> sentences,
    Uri? cover,
  }) => _prepareReaderSpeech(item: item, sentences: sentences, cover: cover);

  Future<void> seekReaderSpeechCfi(String cfi) async {
    final session = _speechPlayback;

    if (session == null) {
      return;
    }

    _sleepTimerNavigationGeneration++;
    await session.seekCfi(cfi);

    if (identical(_speechPlayback, session)) {
      _ref
          .read(sleepTimerHandlerProvider.notifier)
          .handlePlaybackNavigation(position, navigationGeneration: _sleepTimerNavigationGeneration);
    }
  }

  bool get isReaderNarration => _currentMediaItem?.sessionId.startsWith('epub:') ?? false;
  bool isReaderNarrationFor(String itemId) =>
      isReaderNarration && !isReaderSpeech && _currentMediaItem?.itemId == itemId;

  String? readerNarrationTarget(Duration position) {
    final seconds = position.inMicroseconds / 1e6;
    var left = 0;
    var right = _readerNarrationCues.length - 1;

    while (left <= right) {
      final middle = (left + right) ~/ 2;
      final cue = _readerNarrationCues[middle];

      if (seconds < cue.start) {
        right = middle - 1;
      } else if (seconds >= cue.end) {
        left = middle + 1;
      } else {
        return cue.target;
      }
    }

    return null;
  }

  Future<void> seekReaderNarrationTarget(String target) async {
    if (!isReaderNarration) {
      return;
    }

    final cue = _readerNarrationCues.where((cue) => cue.target == target).firstOrNull;

    if (cue == null) {
      return;
    }

    await seek(Duration(microseconds: (cue.start * 1e6).round()));
  }

  Future<void> playReaderNarration({
    required LibraryItem item,
    required List<EpubNarrationClip> clips,
    required Map<int, String> chapterTitles,
    Uri? cover,
  }) => _prepareReaderNarration(item: item, clips: clips, chapterTitles: chapterTitles, cover: cover);

  Stream<PlayerQueueSnapshot> get queueSnapshotStream => _queueSnapshotSubject.stream;
  PlayerQueueSnapshot get queueSnapshot => _buildQueueSnapshot();
  Stream<bool> get queueTransitionLoadingStream => _queueTransitionLoadingSubject.stream;
  bool get queueTransitionLoading => _queueTransitionLoading;
  Stream<LastPlayedMiniPlayerSnapshot?> get lastPlayedMiniPlayerSnapshotStream =>
      _lastPlayedMiniPlayerSnapshotSubject.stream;
  LastPlayedMiniPlayerSnapshot? get lastPlayedMiniPlayerSnapshot => _lastPlayedMiniPlayerSnapshotSubject.value;
  bool isQueueTransitionForItem(String itemId, {String? episodeId}) {
    final transitionItemId = _queueTransitionItemId;

    if (!_queueTransitionLoading || transitionItemId == null || transitionItemId.isEmpty) {
      return false;
    }

    return _queueItemsMatch(
      leftItemId: transitionItemId,
      leftEpisodeId: _queueTransitionEpisodeId,
      rightItemId: itemId,
      rightEpisodeId: episodeId,
    );
  }

  late final Stream<PlayerState> _playerControlStateStream = _playerControlStateSubject.stream.distinct(
    (previous, next) => previous.playing == next.playing && previous.processingState == next.processingState,
  );
  Stream<PlayerState> get playerControlStateStream => _playerControlStateStream;

  PlayerState get playerControlState => _playerControlStateSubject.value;
  bool supportsFeature(PlaybackFeature feature) => casting.features.value.contains(feature);

  Stream<bool> featureAvailability(PlaybackFeature feature) {
    return casting.features.map((available) => available.contains(feature)).distinct();
  }

  late final Stream<bool> _castControlActiveStream = _castControlActiveSubject.stream.distinct();
  Stream<bool> get castControlActiveStream => _castControlActiveStream;
  bool get isCastControlActive => _castControlActiveSubject.value;

  bool get _supportsCastPlatform => CastService.isSupportedPlatform;

  Future<void> applySleepTimerAutoRewindNow() async {
    return _applySleepTimerAutoRewindNowInternal();
  }

  Future<bool> playLastPlayed({bool requireStartupSettingEnabled = false, bool resumeCurrentIfPaused = true}) async {
    return _playLastPlayedInternal(
      requireStartupSettingEnabled: requireStartupSettingEnabled,
      resumeCurrentIfPaused: resumeCurrentIfPaused,
    );
  }

  Future<bool> playLastPlayedIfEnabledOnStartup() {
    return _playLastPlayedIfEnabledOnStartupInternal();
  }

  Future<void> restoreLastPlayedMiniPlayerIfEnabled({String? explicitUserId}) {
    return _restoreLastPlayedMiniPlayerIfEnabledInternal(explicitUserId: explicitUserId);
  }

  Future<void> androidAutoAuthenticationChanged({required bool authenticated}) {
    return _androidAutoAuthenticationChanged(this, authenticated: authenticated);
  }

  Future<void> prepareAndroidAutoBrowse() {
    return _androidAutoPrepareBrowse(this);
  }

  void invalidateAndroidAutoBrowseState({bool notify = true}) {
    unawaited(_aaosScheduleContentRefresh(this, notify: notify));
  }

  AndroidAutoBrowseResult<AndroidAutoBrowseSnapshot> get androidAutoBrowseState => _androidAutoBrowseCache.state;

  @override
  ValueStream<Map<String, dynamic>> subscribeToChildren(String parentMediaId) {
    return _aaosChildrenSignals.putIfAbsent(
      parentMediaId,
      () => BehaviorSubject<Map<String, dynamic>>.seeded(<String, dynamic>{}),
    );
  }

  void completeAndroidAutoBrowseLaunch() {
    _androidAutoPreparedForNextLaunch = false;
  }

  bool isInQueue(String itemId, {String? episodeId}) {
    if (episodeId == null) {
      return queueList.any((entry) => entry.item.itemId == itemId);
    }

    return queueList.any(
      (entry) => _queueItemsMatch(
        leftItemId: entry.item.itemId,
        leftEpisodeId: entry.item.episodeId,
        rightItemId: itemId,
        rightEpisodeId: episodeId,
      ),
    );
  }

  bool isQueueItemInQueue(QueueItem item) {
    return isInQueue(item.itemId, episodeId: item.episodeId);
  }

  void setQueue(QueueItem item, {QueueDisplayInfo displayInfo = QueueDisplayInfo.empty}) {
    _clearAutoQueueState();
    _autoQueueSuppressedReferences.clear();
    _autoQueueDisabledForCurrentSession = false;
    _manualQueueSessionPending = false;
    _restoredQueueSource = null;
    _restoredQueueAnchor = null;
    _directQueuePlaybackEntryId = null;
    if (_hasServerQueue) {
      final upcoming = queueList.where((entry) => !entry.autoQueued);
      final target = PlayerQueueEntry(
        id: 'q_${_queueEntryCounter++}',
        item: item,
        displayInfo: displayInfo,
        autoQueued: true,
      );
      _directQueuePlaybackEntryId = target.id;
      queueList = [target, ...upcoming];
    } else {
      queueList = [];
      _enqueueItem(item, displayInfo: displayInfo);
    }
    _originalQueueList.clear();
    _forceQueueSwitchOnNextPlay = true;
    _emitQueueState();
    _persistQueueIntentSoon();
  }

  void clearQueue() {
    final before = _serverQueueItemIds();

    _clearAutoQueueState();
    _activeMusicLibraryId = null;
    _activeMusicLibraryFilter = null;
    _autoQueueSuppressedReferences.clear();
    _manualQueueSessionPending = false;
    _restoredQueueSource = null;
    _restoredQueueAnchor = null;
    queueList.clear();
    _directQueuePlaybackEntryId = null;
    _originalQueueList.clear();
    _forceQueueSwitchOnNextPlay = false;
    _emitQueueState();
    _recordServerQueueChange(before);
    _persistQueueIntentSoon();
  }

  void setQueueFromLibraryItem(LibraryItem item) {
    setQueue(QueueItem(itemId: item.id), displayInfo: _displayInfoFromLibraryItem(item));
  }

  void setQueueFromPodcastEpisode(LibraryItem item, Episode episode) {
    setQueue(
      QueueItem(itemId: item.id, episodeId: episode.id),
      displayInfo: _displayInfoFromPodcastEpisode(item, episode),
    );
  }

  void addToQueue(
    QueueItem item, {
    QueueDisplayInfo displayInfo = QueueDisplayInfo.empty,
    bool allowCurrent = false,
    bool markAsManual = true,
  }) {
    final before = _serverQueueItemIds();

    if (markAsManual) {
      final generatedMatch = queueList
          .where(
            (entry) =>
                entry.autoQueued &&
                _queueItemsMatch(
                  leftItemId: entry.item.itemId,
                  leftEpisodeId: entry.item.episodeId,
                  rightItemId: item.itemId,
                  rightEpisodeId: item.episodeId,
                ),
          )
          .firstOrNull;

      if (generatedMatch != null) {
        queueList = queueList.where((entry) => entry.id != generatedMatch.id).toList(growable: false);
        _originalQueueList.removeWhere((entry) => entry.id == generatedMatch.id);
      }
    }

    final didAdd = _enqueueItem(
      item,
      displayInfo: displayInfo,
      allowCurrent: allowCurrent,
      autoQueued: !markAsManual && _hasServerQueue,
    );
    final hasMatchingManualEntry = queueList.any(
      (entry) =>
          !entry.autoQueued &&
          _queueItemsMatch(
            leftItemId: entry.item.itemId,
            leftEpisodeId: entry.item.episodeId,
            rightItemId: item.itemId,
            rightEpisodeId: item.episodeId,
          ),
    );

    if (markAsManual && (didAdd || hasMatchingManualEntry)) {
      _manualQueueSessionPending = true;
      _destroyAutoQueueAfterLastManualEntry();
    }

    _emitQueueState();
    _recordServerQueueChange(before);
    _persistQueueIntentSoon();
  }

  void _destroyAutoQueueAfterLastManualEntry() {
    _clearAutoQueueState();
    _restoredQueueSource = null;
    _restoredQueueAnchor = null;
    _autoQueueSuppressedReferences.clear();

    final lastManualIndex = queueList.lastIndexWhere((entry) => !entry.autoQueued);

    if (lastManualIndex >= 0 && lastManualIndex < queueList.length - 1) {
      queueList = queueList.take(lastManualIndex + 1).toList(growable: false);
    }

    final retainedIds = queueList.map((entry) => entry.id).toSet();

    _originalQueueList.removeWhere((entry) => !retainedIds.contains(entry.id));
  }

  void addLibraryItemToQueue(LibraryItem item) {
    addToQueue(QueueItem(itemId: item.id), displayInfo: _displayInfoFromLibraryItem(item));
  }

  void addPodcastEpisodeToQueue(LibraryItem item, Episode episode) {
    addToQueue(
      QueueItem(itemId: item.id, episodeId: episode.id),
      displayInfo: _displayInfoFromPodcastEpisode(item, episode),
    );
  }

  void removeFromQueueByItemId(String itemId, {String? episodeId}) {
    final before = _serverQueueItemIds();
    for (final entry in queueList) {
      final matches = episodeId == null
          ? entry.item.itemId == itemId
          : _queueItemsMatch(
              leftItemId: entry.item.itemId,
              leftEpisodeId: entry.item.episodeId,
              rightItemId: itemId,
              rightEpisodeId: episodeId,
            );

      if (matches && entry.autoQueued) {
        _autoQueueSuppressedReferences.add(
          _queueItemReferenceKey(itemId: entry.item.itemId, episodeId: entry.item.episodeId),
        );
      }
    }

    _removeFromQueueByItemIdInternal(itemId, episodeId: episodeId);
    _clearManualQueueSessionPendingIfNeeded();
    _recordServerQueueChange(before);
    _persistQueueIntentSoon();
  }

  void removeFromQueueItem(QueueItem item) {
    removeFromQueueByItemId(item.itemId, episodeId: item.episodeId);
  }

  void removeQueueEntry(String queueEntryId) {
    final before = _serverQueueItemIds();
    final removedEntry = queueList.where((entry) => entry.id == queueEntryId).firstOrNull;
    final nextQueue = queueList.where((entry) => entry.id != queueEntryId).toList();

    if (nextQueue.length == queueList.length) {
      return;
    }

    queueList = nextQueue;
    _originalQueueList.removeWhere((entry) => entry.id == queueEntryId);

    if (removedEntry?.autoQueued ?? false) {
      _autoQueueSuppressedReferences.add(
        _queueItemReferenceKey(itemId: removedEntry!.item.itemId, episodeId: removedEntry.item.episodeId),
      );
    }

    _clearManualQueueSessionPendingIfNeeded();
    _emitQueueState();
    _recordServerQueueChange(before);
    _persistQueueIntentSoon();
  }

  void reorderQueue(int oldIndex, int newIndex) {
    final before = _serverQueueItemIds();
    final movedEntry = oldIndex >= 0 && oldIndex < queueList.length ? queueList[oldIndex] : null;
    final didReorder = _reorderQueueInternal(oldIndex, newIndex);

    if (didReorder && (movedEntry?.autoQueued ?? false)) {
      _manualQueueSessionPending = true;
    }

    _recordServerQueueChange(before);
    _persistQueueIntentSoon();
  }

  void disableAutoQueueForCurrentSession() {
    if (_autoQueueDisabledForCurrentSession) {
      return;
    }

    _autoQueueDisabledForCurrentSession = true;
    _clearAutoQueueState();
    _emitQueueState();
  }

  bool get autoQueueDisabledForCurrentSession => _autoQueueDisabledForCurrentSession;

  void _clearManualQueueSessionPendingIfNeeded() {
    if (!queueList.any((entry) => !entry.autoQueued)) {
      _manualQueueSessionPending = false;
    }
  }

  void _markManualQueueItemPlayed(PlayerQueueEntry entry) {
    if (entry.autoQueued) {
      return;
    }

    _markPendingManualQueueSessionPlayed();
  }

  void _markPendingManualQueueSessionPlayed() {
    if (!_manualQueueSessionPending) {
      return;
    }

    _manualQueueSessionPending = false;
    disableAutoQueueForCurrentSession();
  }

  void refreshServerQueue() => _scheduleServerQueueSync();

  Future<void> loadMoreAutoQueue() {
    return _loadMoreAutoQueue();
  }

  void _persistQueueIntentSoon() {
    _queueIntentPersistenceTimer?.cancel();
    _queueIntentPersistenceTimer = Timer(const Duration(milliseconds: 150), () {
      unawaited(_persistQueueIntent());
    });
  }

  Future<void> _persistQueueIntent() async {
    if (isReaderNarration && !_hasServerQueue) {
      return;
    }

    final userId = _queueOwnerId;

    if (userId == null || _skipQueueIntentPersistence) {
      return;
    }

    final sourceState = _autoQueueState;
    final source = sourceState == null ? null : _sourceDescriptorFromContext(sourceState.context);
    final manualEntries = queueList
        .where((entry) => !entry.autoQueued)
        .map(
          (entry) => QueueIntentEntry(
            ref: PlayableRef(itemId: entry.item.itemId, episodeId: entry.item.episodeId),
            title: entry.displayInfo.title,
            subtitle: entry.displayInfo.subtitle,
            author: entry.displayInfo.author,
          ),
        )
        .toList(growable: false);
    final anchorMedia = isReaderNarration ? null : _currentMediaItem;
    final anchor = anchorMedia == null
        ? sourceState == null
              ? null
              : _playableRefFromKey(sourceState.currentItemReferenceKey)
        : PlayableRef(itemId: anchorMedia.itemId, episodeId: anchorMedia.episodeId);

    final snapshot = QueueIntentSnapshot(
      manualEntries: manualEntries,
      source: source,
      anchor: anchor,
      suppressed: _autoQueueSuppressedReferences
          .map(_playableRefFromKey)
          .whereType<PlayableRef>()
          .toList(growable: false),
      sourceRevision: null,
    );

    final json = snapshot.toJson();
    final pendingServerChanges = _serverQueueChanges;
    if (pendingServerChanges != null) {
      json[_serverQueueChangesKey] = pendingServerChanges.map((change) => change.toJson()).toList();
    }

    try {
      await _ref.read(appDatabaseProvider).setUserSetting(userId, SettingKeys.queueIntent, jsonEncode(json));
    } catch (e, s) {
      logger('Failed to persist queue intent: $e\n$s', tag: 'AudioHandler', level: InfoLevel.warning);
    }
  }

  Future<void> _restoreQueueIntent(String userId) async {
    if (_isDisposing || queueList.isNotEmpty || _currentMediaItem != null) {
      return;
    }

    final raw = (await _ref.read(appDatabaseProvider).getUserSetting(userId, SettingKeys.queueIntent))?.value;

    if (_isDisposing || _observedActiveUserId != userId || raw == null || raw.trim().isEmpty) {
      return;
    }

    try {
      final decoded = jsonDecode(raw);

      if (decoded is! Map) {
        return;
      }

      final json = Map<String, dynamic>.from(decoded);
      final snapshot = QueueIntentSnapshot.fromJson(json);
      final changes = json[_serverQueueChangesKey];
      if (changes is List) {
        _serverQueueChanges = changes.whereType<Map<String, dynamic>>().map(_ServerQueueChange.fromJson).toList();
      }

      _autoQueueSuppressedReferences
        ..clear()
        ..addAll(
          snapshot.suppressed.map((ref) => _queueItemReferenceKey(itemId: ref.itemId, episodeId: ref.episodeId)),
        );
      _restoredQueueSource = snapshot.source;
      _restoredQueueAnchor = snapshot.anchor;

      for (final entry in snapshot.manualEntries) {
        _enqueueItem(
          QueueItem(itemId: entry.ref.itemId, episodeId: entry.ref.episodeId),
          displayInfo: QueueDisplayInfo(title: entry.title, subtitle: entry.subtitle, author: entry.author),
          allowCurrent: true,
        );
      }

      _manualQueueSessionPending = snapshot.manualEntries.isNotEmpty;

      if (queueList.isNotEmpty) {
        _emitQueueState();
      }
    } catch (e, s) {
      logger('Failed to restore queue intent for user $userId: $e\n$s', tag: 'AudioHandler', level: InfoLevel.warning);
    }
  }

  MediaSourceDescriptor? _sourceDescriptorFromContext(_AutoQueueRequestContext context) {
    return switch (context.sourceType) {
      _AutoQueueSourceType.series => MediaSourceDescriptor(
        type: MediaSourceType.series,
        sourceId: context.seriesId ?? '',
        libraryId: context.libraryId,
      ),
      _AutoQueueSourceType.playlist => MediaSourceDescriptor(
        type: MediaSourceType.playlist,
        sourceId: context.playlistId ?? '',
        libraryId: context.libraryId,
      ),
      _AutoQueueSourceType.collection => MediaSourceDescriptor(
        type: MediaSourceType.collection,
        sourceId: context.collectionId ?? '',
        libraryId: context.libraryId,
      ),
      _AutoQueueSourceType.podcast => MediaSourceDescriptor(
        type: MediaSourceType.podcast,
        sourceId: context.podcastItemId ?? '',
        libraryId: context.libraryId,
        descending: false,
      ),
    };
  }

  PlayableRef? _playableRefFromKey(String key) {
    final separator = key.indexOf('::');

    if (separator < 0) {
      return key.isEmpty ? null : PlayableRef(itemId: key);
    }

    final itemId = key.substring(0, separator);
    final episodeId = key.substring(separator + 2);

    return itemId.isEmpty ? null : PlayableRef(itemId: itemId, episodeId: episodeId.isEmpty ? null : episodeId);
  }

  void toggleMix() {
    final before = _serverQueueItemIds();
    final manager = _ref.read(settingsManagerProvider.notifier);
    final currentMix = manager.getGlobalSetting<bool>(SettingKeys.mixQueue, defaultValue: false);
    final nextMix = !currentMix;

    manager.setGlobalSetting<bool>(SettingKeys.mixQueue, nextMix);

    if (nextMix) {
      _originalQueueList = List<PlayerQueueEntry>.from(queueList);

      final shuffled = List<PlayerQueueEntry>.from(queueList)..shuffle();

      queueList = shuffled;
    } else {
      final restored = _originalQueueList.where((orig) => queueList.any((q) => q.id == orig.id)).toList();
      final newItems = queueList.where((q) => !_originalQueueList.any((orig) => orig.id == q.id)).toList();

      queueList = [...restored, ...newItems];
      _originalQueueList.clear();
    }

    _emitQueueState();
    _recordServerQueueChange(before);
    _persistQueueIntentSoon();
  }

  void cycleLoopMode() {
    final manager = _ref.read(settingsManagerProvider.notifier);
    final currentLoop = manager.getGlobalSetting<String>(SettingKeys.loopMode, defaultValue: 'off');
    String nextLoop = currentLoop == 'off' ? 'on' : 'off';

    manager.setGlobalSetting<String>(SettingKeys.loopMode, nextLoop);
  }

  Future<void> _refillMusicQueue(String libraryId, {String? filter}) async {
    final api = _ref.read(absApiProvider);

    if (api == null) {
      return;
    }

    final currentQueueIds = queueList.map((e) => e.item.itemId).toSet();

    if (_currentMediaItem != null) {
      currentQueueIds.add(_currentMediaItem!.itemId);
    }

    int attempts = 0;
    const maxAttempts = 10;

    while (attempts < maxAttempts) {
      attempts++;

      try {
        final request = LibraryItemsRequest(limit: 1, page: 0, sort: 'random', filter: filter);

        final response = await api.getLibraryApi().getLibraryItems(libraryId, request, extra: const {'noCache': true});

        final data = response.data;

        if (data != null && data.results.isNotEmpty) {
          final candidate = data.results.first;

          if (!currentQueueIds.contains(candidate.id)) {
            addToQueue(
              QueueItem(itemId: candidate.id),
              displayInfo: _displayInfoFromLibraryItem(candidate),
              markAsManual: false,
            );
            logger('Successfully refilled music queue with random item ${candidate.id}', tag: 'AudioHandler');
            break;
          } else {
            logger('Fetched duplicate random item ${candidate.id}, retrying request...', tag: 'AudioHandler');
          }
        } else {
          break;
        }
      } catch (e) {
        logger('Failed to refill music queue: $e', tag: 'AudioHandler', level: InfoLevel.warning);
        break;
      }
    }
  }

  @override
  Future<List<MediaItem>> getChildren(String parentMediaId, [Map<String, dynamic>? options]) {
    return runZoned(() async {
      for (var attempt = 0; attempt < 2; attempt++) {
        try {
          final children = await _androidAutoGetChildren(parentMediaId, options: options);

          final actionLimit = options?[_aaosBrowseActionLimitKey] as int? ?? 0;
          final generation = _androidAutoBrowseCache.generation;

          final decorated = await _aaosAttachBrowseActions(this, children, limit: actionLimit);
          final prepared = await prepareAndroidCarArtwork(decorated, packageName: packageInfo.packageName);

          if (generation != _androidAutoBrowseCache.generation) {
            throw const AndroidAutoBrowseStaleRequestException();
          }

          return prepared;
        } on AndroidAutoBrowseStaleRequestException {
          if (!await _androidAutoIsAutomotiveSystem()) {
            rethrow;
          }
        }
      }

      _aaosBeginBrowseLoading(this);
      _aaosScheduleRetry(this);
      throw PlatformException(code: 'browse_not_ready', message: currentAppLocalizations().statusLoadingContent);
    }, zoneValues: {#carBrowseRequest: true});
  }

  @override
  Future<MediaItem?> getMediaItem(String mediaId) {
    return runZoned(() async {
      final item = await _androidAutoGetMediaItem(mediaId);

      if (item == null) {
        return null;
      }

      final decorated = await _aaosAttachBrowseActions(this, [item]);
      final prepared = await prepareAndroidCarArtwork(decorated, packageName: packageInfo.packageName);
      return prepared.first;
    }, zoneValues: {#carBrowseRequest: true});
  }

  @override
  Future<List<MediaItem>> search(String query, [Map<String, dynamic>? extras]) {
    return runZoned(() async {
      final items = await _androidAutoSearch(query, extras: extras);

      final actionLimit = extras?[_aaosBrowseActionLimitKey] as int? ?? 0;

      final decorated = await _aaosAttachBrowseActions(this, items, limit: actionLimit);
      return prepareAndroidCarArtwork(decorated, packageName: packageInfo.packageName);
    }, zoneValues: {#carBrowseRequest: true});
  }

  @override
  Future<void> playFromMediaId(String mediaId, [Map<String, dynamic>? extras]) {
    return _androidAutoPlayFromMediaId(mediaId, extras: extras);
  }

  @override
  Future<void> playFromSearch(String query, [Map<String, dynamic>? extras]) {
    return _androidAutoPlayFromSearch(query, extras: extras);
  }

  @override
  Future<void> skipToQueueItem(int index) {
    return _handleAndroidCarSkipToQueueItem(index);
  }

  @override
  Future<dynamic> customAction(String name, [Map<String, dynamic>? extras]) async {
    final handled = await _handleCustomAction(name, extras: extras);

    return handled ?? super.customAction(name, extras);
  }

  Future<LibraryItem?> resolveQueueLibraryItem(String itemId) {
    return _resolveQueueLibraryItemInternal(itemId);
  }

  AudioPlayer get player => _player;

  int _currentTrackIndex = 0;
  bool _enableIndexSeeking = false;
  InternalMedia? __currentMediaItem;

  InternalMedia? get _currentMediaItem => __currentMediaItem;
  set _currentMediaItem(InternalMedia? mediaItem) {
    final oldKey = __currentMediaItem == null ? null : _mediaKey(__currentMediaItem!);
    final newKey = mediaItem == null ? null : _mediaKey(mediaItem);

    if (oldKey != newKey) {
      _transcodeAttemptedFor = null;
      _sleepTimerNavigationGeneration++;
    }

    __currentMediaItem = mediaItem;
    _streamRecoveryResumePosition = null;
    _currentTrackIndex = 0;
    _clearPausedManualSeekMarker();
    _resetStreamRecoveryState(clearWindow: true);

    if (mediaItem != null && !isReaderNarration) {
      unawaited(_persistLastPlayedQueueItem(itemId: mediaItem.itemId, episodeId: mediaItem.episodeId));
      unawaited(_persistLastPlayedMiniPlayerSnapshot(mediaItem));
      _setLastPlayedMiniPlayerSnapshot(LastPlayedMiniPlayerSnapshot.fromMedia(mediaItem));
      _restoredMediaItem = null;
      _restoredPosition = Duration.zero;
    } else {
      _restoredMediaItem = null;
      _restoredPosition = Duration.zero;
    }

    mediaItemStream.add(mediaItem);
    _refreshPlayerControlState();
    _emitShouldShowPlayer();
    _persistQueueIntentSoon();
    _scheduleAndroidCarQueueSync();

    if (isReaderNarration) {
      return;
    }

    _handleAutoQueueOnCurrentItemChange(
      mediaItem == null ? null : _queueItemReferenceKey(itemId: mediaItem.itemId, episodeId: mediaItem.episodeId),
    );
  }

  String _mediaKey(InternalMedia media) => '${media.itemId}:${media.episodeId ?? ''}';

  Stream<double> get volumeStream => _volumeSubject.stream;

  static const double _minPlaybackSpeed = 0.25;
  static const double _maxPlaybackSpeed = 3.0;
  static const double _playbackPreferenceEpsilon = 0.0001;

  Future<void> setVolume(double volume) async {
    return _setVolumeInternal(volume);
  }

  @override
  Future<void> setSpeed(double speed) async {
    return _setSpeedInternal(speed);
  }

  void activateCastControl({required String contentId, required int trackIndex}) {
    _castControlledContentId = contentId;
    _castControlledTrackIndex = trackIndex < 0 ? 0 : trackIndex;
    _castRequestedPlaying = true;
    _lastKnownCastPosition = _castAbsolutePosition(casting.playerPosition);
    _lastObservedCastPosition = null;
    _lastCastPositionAdvance = null;
    _refreshPlayerControlState();
    unawaited(_updatePlaybackState());
  }

  Duration _lastKnownCastPosition = Duration.zero;
  Duration? _castHandoffPosition;

  Future<void> deactivateCastControl({Duration? fallbackPosition, bool restoreLocalPosition = true}) {
    final pending = _castDeactivation;
    if (pending != null) {
      return pending;
    }

    final operation = _deactivateCastControlInternal(
      fallbackPosition: fallbackPosition,
      restoreLocalPosition: restoreLocalPosition,
    );
    _castDeactivation = operation.whenComplete(() {
      _castDeactivation = null;
    });

    return _castDeactivation!;
  }

  Future<void> _deactivateCastControlInternal({Duration? fallbackPosition, required bool restoreLocalPosition}) async {
    final castPosition = fallbackPosition ?? _lastKnownCastPosition;
    final castMedia = _currentMediaItem;
    final ownsHandoff = _castHandoffPosition == null;
    _castHandoffPosition = castPosition;
    _clearCastControlTracking();
    _lastKnownCastPosition = Duration.zero;
    _refreshPlayerControlState();

    try {
      if (restoreLocalPosition && castMedia != null && identical(_currentMediaItem, castMedia) && !_isDisposing) {
        await _seekInternal(castPosition);
      }

      await _syncService.flush(positionOverride: castPosition, forcePositionSync: true);
    } finally {
      if (ownsHandoff) {
        _castHandoffPosition = null;
      }

      _refreshPlayerControlState();
      unawaited(_updatePlaybackState());
    }
  }

  Stream<Duration> get durationStream {
    return _durationStreamInternal();
  }

  Duration get duration {
    return _durationInternal();
  }

  Stream<Duration> get positionStream {
    return _positionStreamInternal();
  }

  Stream<Duration> get subtitlePositionStream {
    return _subtitlePositionStreamInternal();
  }

  Stream<Duration> get bufferedPositionStream {
    return _bufferedPositionStreamInternal();
  }

  Stream<InternalChapter?> get chapterStream {
    return _chapterStreamInternal();
  }

  Stream<List<InternalChapter>> get chaptersStream {
    return _chaptersStreamInternal();
  }

  Stream<int> get queueLengthStream => _queueLengthStreamInternal();

  bool get canSkipForwardNow {
    return _canSkipForwardNowInternal();
  }

  Stream<bool> get canSkipForwardStream {
    return _canSkipForwardStreamInternal();
  }

  Duration get position {
    return _positionInternal();
  }

  Stream<bool> get shouldShowPlayer {
    return _shouldShowPlayerInternal();
  }

  bool get shouldShowPlayerNow {
    return _shouldShowPlayerNowInternal();
  }

  Future<void> useDownloadedAudio(String itemId, String userId) {
    return _useDownloadedAudio(itemId, userId);
  }

  Future<void> playMediaItemFromLink(core.MediaItem item, {core.PodcastEpisodeItem? episode}) async {
    final backend = _ref.read(activeBackendProvider);
    if (backend == null) {
      return;
    }
    if (isReaderNarration) {
      await stop();
    }

    if (!identical(backend, _ref.read(activeBackendProvider))) {
      return;
    }
    _activeMusicLibraryId = null;
    final target = QueueItem(itemId: item.id, episodeId: episode?.id);
    final episodeTitle = episode?.title.trim();
    final display = QueueDisplayInfo(
      title: episodeTitle == null || episodeTitle.isEmpty ? item.title : episodeTitle,
      subtitle: episode == null ? item.subtitle : episode.subtitle ?? item.title,
      author: item.creatorDisplay,
    );
    setQueue(target, displayInfo: display);
    await play();

    if (!identical(backend, _ref.read(activeBackendProvider)) ||
        episode != null ||
        _currentMediaItem?.itemId != item.id ||
        _currentMediaItem?.episodeId != null) {
      return;
    }
    if (_startMusicQueueIfEnabled(libraryId: item.libraryId, itemId: item.id)) {
      return;
    }
    final seriesId = item.primarySeries?.id;
    if (!_isAutoQueueEnabled || !_isSeriesFallbackAutoQueueEnabled || seriesId == null || seriesId.isEmpty) {
      return;
    }
    final context = await _seriesContextForIds(libraryId: item.libraryId, seriesId: seriesId, itemId: item.id);
    if (context != null && _currentMediaItem?.itemId == item.id) {
      unawaited(_startAutoQueue(context, target));
    }
  }

  Future<void> playLibraryItem(
    LibraryItem item, {
    AutoQueueStart? autoQueueStart,
    String? sort,
    int? desc,
    String? filter,
  }) {
    return _playLibraryItemWithContext(
      item,
      autoQueueStart: autoQueueStart ?? const AutoQueueStart.none(),
      sort: sort,
      desc: desc,
      filter: filter,
    );
  }

  Future<void> playPodcastEpisode(
    LibraryItem item,
    Episode episode, {
    int? episodeIndex,
    List<Episode>? orderedEpisodes,
    AutoQueueStart autoQueueStart = const AutoQueueStart.none(),
  }) async {
    if (isReaderNarration) {
      await stop();
    }

    return _playPodcastEpisodeInternal(
      item,
      episode,
      episodeIndex: episodeIndex,
      orderedEpisodes: orderedEpisodes,
      autoQueueStart: autoQueueStart,
    );
  }

  @override
  Future<void> play() async {
    if (_castConnecting || _castTrackLoading) {
      return;
    }

    if (isReaderNarration && _forceQueueSwitchOnNextPlay && queueList.isNotEmpty) {
      await stop(clearQueue: false);
    }

    final speech = _speechPlayback;

    if (speech != null) {
      _sleepTimerNavigationGeneration++;
      _sleepTimerPlaybackGeneration++;
      await _audioSessionConfigurationFuture;

      if (!identical(_speechPlayback, speech) || _isDisposing) {
        return;
      }

      PlayerUtils.enableWakelock(_ref);
      await speech.play();

      return;
    }

    if (isReaderNarration) {
      _sleepTimerNavigationGeneration++;
      _sleepTimerPlaybackGeneration++;

      if (_player.processingState == ProcessingState.completed) {
        await seek(Duration.zero);
      }

      if (_player.processingState == ProcessingState.idle && _readerNarrationSources != null) {
        await _player.setAudioSources(_readerNarrationSources!);
      }

      await _audioSessionConfigurationFuture;

      PlayerUtils.enableWakelock(_ref);
      unawaited(
        _player.play().catchError((Object error, StackTrace stackTrace) {
          logger('Failed to play book narration: $error\n$stackTrace', tag: 'AudioHandler', level: InfoLevel.error);
        }),
      );

      return;
    }

    _sleepTimerNavigationGeneration++;
    _sleepTimerPlaybackGeneration++;

    final ignoreProgress = _ignoreProgressOnNextPlay || _activeMusicLibraryId != null;
    final forceRestart = _ignoreProgressOnNextPlay;

    _ignoreProgressOnNextPlay = false;

    if (isCastControlActive) {
      PlayerUtils.enableWakelock(_ref);
      _castRequestedPlaying = true;
      _castTrackLoading = true;
      _refreshPlayerControlState();

      try {
        await casting.play();
      } on CastPlaybackException catch (error) {
        final remote = casting.currentMedia;
        if (error.canTranscode && remote != null && !remote.isTranscoded && _ref.read(absApiProvider) != null) {
          await _loadCastPosition(position, autoPlay: true, forceTranscode: true);
        } else {
          await disconnectCast();
          rethrow;
        }
      } finally {
        _castTrackLoading = false;
        _refreshPlayerControlState();
        await _updatePlaybackState();
      }

      return;
    }

    if (_queueTransitionLoading) {
      final queuedCandidate = queueList.isNotEmpty ? queueList.first.item : _lastQueueItem;

      if (queuedCandidate != null &&
          isQueueTransitionForItem(queuedCandidate.itemId, episodeId: queuedCandidate.episodeId)) {
        logger(
          'Ignoring duplicate play request while the same item is already loading.',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
        return Future.value();
      }

      logger(
        'Deferring play request until current queue transition completes.',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
      await queueTransitionLoadingStream.firstWhere((isLoading) => !isLoading);
    }

    _resetStreamRecoveryState(clearWindow: true);
    PlayerUtils.enableWakelock(_ref);

    final shouldSwitchToQueuedItem =
        _currentMediaItem != null &&
        queueList.isNotEmpty &&
        !_queueItemsMatch(
          leftItemId: queueList.first.item.itemId,
          leftEpisodeId: queueList.first.item.episodeId,
          rightItemId: _currentMediaItem!.itemId,
          rightEpisodeId: _currentMediaItem!.episodeId,
        ) &&
        (_forceQueueSwitchOnNextPlay || _player.playerState.processingState == ProcessingState.completed);

    if (shouldSwitchToQueuedItem) {
      _forceQueueSwitchOnNextPlay = false;
      _clearSmartRewindPauseMarker();
      await _prepareForQueuedItemTransition();
    }

    if (_currentMediaItem != null) {
      _forceQueueSwitchOnNextPlay = false;

      if (queueList.isNotEmpty &&
          _queueItemsMatch(
            leftItemId: queueList.first.item.itemId,
            leftEpisodeId: queueList.first.item.episodeId,
            rightItemId: _currentMediaItem!.itemId,
            rightEpisodeId: _currentMediaItem!.episodeId,
          )) {
        final entry = queueList.first;
        if (_hasServerQueue && _isServerQueueEntry(entry)) {
          _markManualQueueItemPlayed(entry);
          removeQueueEntry(entry.id);
        } else {
          queueList = queueList.skip(1).toList();
          _originalQueueList.removeWhere((queued) => queued.id == entry.id);
          _emitQueueState();
        }
        _completeDirectQueuePlayback(entry);
        _maybePrefetchAutoQueue();
      }

      if (_player.playerState.processingState == ProcessingState.completed || forceRestart) {
        await seek(Duration.zero);
      }

      final skipResumeProgressReconcile = _consumePausedManualSeekMarkerForCurrentItem();

      await _applySmartRewindOnResumeIfNeeded();

      _setQueueTransitionLoading(false);
      await _syncedPlay(restoreProgress: !ignoreProgress, skipResumeProgressReconcile: skipResumeProgressReconcile);

      return Future.value();
    }

    final nextEntry = queueList.firstOrNull;
    final keepUntilLoaded = nextEntry != null && _hasServerQueue && _isServerQueueEntry(nextEntry);
    final isPendingManualEntry = nextEntry != null && !nextEntry.autoQueued && _manualQueueSessionPending;

    if (nextEntry != null) {
      if (!keepUntilLoaded) {
        queueList = queueList.skip(1).toList();
        _originalQueueList.removeWhere((entry) => entry.id == nextEntry.id);
      }
      _forceQueueSwitchOnNextPlay = false;
      _emitQueueState();

      if (!isPendingManualEntry) {
        _maybePrefetchAutoQueue();
      }

      final loopMode = _ref
          .read(settingsManagerProvider.notifier)
          .getGlobalSetting<String>(SettingKeys.loopMode, defaultValue: 'off');
      final isLoopOn = loopMode == 'on';

      if (_activeMusicLibraryId != null && !isLoopOn) {
        unawaited(_refillMusicQueue(_activeMusicLibraryId!, filter: _activeMusicLibraryFilter));
      }
    }

    QueueItem? nextItem = nextEntry?.item;

    if (nextEntry == null && _restoredMediaItem != null) {
      final resumed = await _playLastPlayedInternal(requireStartupSettingEnabled: false, resumeCurrentIfPaused: false);

      if (!resumed) {
        _setQueueTransitionLoading(false);
      }

      return Future.value();
    }

    if (nextItem == null && _lastQueueItem != null) {
      // e.g. Android still shows the notification and allows pressing play. This will re-use the last item.
      nextItem = _lastQueueItem;
    }

    if (nextItem == null) {
      final resumed = await _playLastPlayedInternal(requireStartupSettingEnabled: false, resumeCurrentIfPaused: false);

      if (!resumed) {
        _setQueueTransitionLoading(false);
      }

      return Future.value();
    }

    final queueOwner = _queueOwnerId;
    _setQueueTransitionTargetItem(nextItem);
    _setQueueTransitionLoading(true);
    _clearSmartRewindPauseMarker();
    _lastQueueItem = nextItem;

    try {
      _currentMediaItem = await _ref
          .read(sessionRepositoryProvider)
          .openSession(nextItem.itemId, episodeId: nextItem.episodeId);
    } catch (e, s) {
      logger(
        'Exception opening session for ID: ${nextItem.itemId} (${nextItem.episodeId ?? 'item'}): $e\n$s',
        tag: 'AudioHandler',
        level: InfoLevel.error,
      );
      _currentMediaItem = null;
    }

    if (_currentMediaItem == null) {
      logger(
        'No media item found for ID: ${nextItem.itemId} (${nextItem.episodeId ?? 'item'})',
        tag: 'AudioHandler',
        level: InfoLevel.error,
      );
      _lastQueueItem = null;
      _setLastPlayedMiniPlayerSnapshot(null);

      if (nextEntry != null && !nextEntry.autoQueued) {
        _clearManualQueueSessionPendingIfNeeded();
      }

      PlayerUtils.disableWakelock(_ref);
      TrayManager.update();
      _setQueueTransitionLoading(false, emitMediaWhenEmpty: true);

      return Future.value();
    }

    logger(
      'Playing item: ${_currentMediaItem!.itemId} (${_currentMediaItem!.episodeId ?? 'item'})',
      tag: 'AudioHandler',
      level: InfoLevel.debug,
    );

    try {
      await _setSource(ignoreSavedProgress: ignoreProgress);

      logger(
        'Setting source for item: ${_currentMediaItem!.itemId} (${_currentMediaItem!.episodeId ?? 'item'})',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );
      if (nextEntry != null && _queueOwnerId == queueOwner && _observedActiveUserId == queueOwner) {
        _markManualQueueItemPlayed(nextEntry);
        if (keepUntilLoaded) {
          removeQueueEntry(nextEntry.id);
        }
        _completeDirectQueuePlayback(nextEntry);
      }

      _setQueueTransitionLoading(false);
      await _syncedPlay(restoreProgress: !ignoreProgress);

      if (nextEntry == null) {
        unawaited(_setupAutoQueueOnResume(itemId: nextItem.itemId, episodeId: nextItem.episodeId));
      }
    } catch (e) {
      logger('Failed to start playback source: $e', tag: 'AudioHandler', level: InfoLevel.error);

      if (nextEntry != null && !nextEntry.autoQueued) {
        _clearManualQueueSessionPendingIfNeeded();
      }

      PlayerUtils.disableWakelock(_ref);
      _setQueueTransitionLoading(false, emitMediaWhenEmpty: true);
    }

    TrayManager.update();
  }

  Future<bool> playItemFromPosition({
    required String itemId,
    String? episodeId,
    required Duration position,
    bool preserveQueue = false,
  }) async {
    if (isReaderNarration) {
      await stop();
    }

    return _playItemFromPositionInternal(
      itemId: itemId,
      episodeId: episodeId,
      position: position,
      preserveQueue: preserveQueue,
    );
  }

  @override
  Future<void> stop({bool clearQueue = true}) async {
    _readerNarrationRequestGeneration++;

    final narrationDirectory = _readerNarrationDirectory;
    final wasNarration = isReaderNarration;

    await _disposeReaderSpeech();

    _readerNarrationDirectory = null;
    _readerNarrationSources = null;
    _readerNarrationCues = const [];

    _sleepTimerNavigationGeneration++;
    _sleepTimerPlaybackGeneration++;

    if (_currentMediaItem != null && !wasNarration) {
      unawaited(
        refreshPersonalizedShelfForCompletedItem(
          container: _ref,
          itemId: _currentMediaItem!.itemId,
          preferredLibraryId: _currentMediaItem!.libraryId,
          sourceTag: 'AudioHandler',
          reason: 'playback stop',
        ),
      );
    }

    final stopPosition = position;
    final stoppedMedia = _currentMediaItem;
    final shouldStopCastPlayback = isCastControlActive;
    final sessionRepository = _ref.read(sessionRepositoryProvider);
    final stopBinding = sessionRepository.currentSessionBinding;

    if (stoppedMedia != null && !wasNarration) {
      unawaited(
        PlayerHistoryHandler.addPlayerHistory(PlayerHistoryType.stop, media: stoppedMedia, position: stopPosition),
      );
    }

    _setQueueTransitionLoading(false);
    _clearSmartRewindPauseMarker();
    _clearPausedManualSeekMarker();
    _resetStreamRecoveryState(clearWindow: true);
    _currentMediaItem = null;

    if (stopBinding != null) {
      sessionRepository.detachSessionBinding(stopBinding);
    }

    _restoredMediaItem = null;
    _restoredPosition = Duration.zero;
    mediaItem.add(null);
    _currentTrackIndex = 0;
    PlayerUtils.disableWakelock(_ref);

    if (shouldStopCastPlayback) {
      try {
        await casting.stop();
      } catch (e) {
        logger('Error stopping cast playback: $e', tag: 'AudioHandler', level: InfoLevel.warning);
      }

      await deactivateCastControl();
    }

    if (clearQueue) {
      _clearAutoQueueState();
      _activeMusicLibraryId = null;
      _autoQueueSuppressedReferences.clear();
      _autoQueueDisabledForCurrentSession = false;
      _restoredQueueSource = null;
      _restoredQueueAnchor = null;
      if (_hasServerQueue && !_skipQueueIntentPersistence) {
        queueList = queueList.where((entry) => !entry.autoQueued).toList();
      } else {
        queueList.clear();
      }
      _directQueuePlaybackEntryId = null;
      _originalQueueList.clear();
      _manualQueueSessionPending = queueList.isNotEmpty;
      _forceQueueSwitchOnNextPlay = false;
      _emitQueueState();
      _persistQueueIntentSoon();
    }

    final finalSync = stopBinding == null
        ? null
        : _syncService.flush(positionOverride: stopPosition, sessionClosing: true, binding: stopBinding);

    await _safePlayerStop();

    if (narrationDirectory != null) {
      await _player.clearAudioSources();

      if (await narrationDirectory.exists()) {
        await narrationDirectory.delete(recursive: true);
      }
    }

    try {
      if (stopBinding != null) {
        await finalSync;
        await sessionRepository.closeSessionBinding(stopBinding);
      }
    } catch (e) {
      logger('Error closing session: $e', tag: 'AudioHandler', level: InfoLevel.error);
    }

    _androidAutoScheduleContinueRefresh(this);

    return;
  }

  Future<void> _safePlayerStop() async {
    if (!kIsWeb && Platform.isLinux) {
      await _player.pause();
      await _player.seek(Duration.zero);

      return;
    }

    await _player.stop();

    TrayManager.update();
  }

  @override
  Future<void> pause({bool waitForSync = true}) async {
    if (_castConnecting || _castTrackLoading) {
      return;
    }

    _sleepTimerPlaybackGeneration++;
    PlayerUtils.disableWakelock(_ref);
    _resetStreamRecoveryState(clearWindow: true);

    if (_speechPlayback != null) {
      await _speechPlayback!.pause();
      await _saveReaderSpeechProgress(force: true);

      TrayManager.update();

      return;
    }

    if (isCastControlActive) {
      _clearSmartRewindPauseMarker();
      await casting.pause();

      _castRequestedPlaying = false;
      _refreshPlayerControlState();
      await _updatePlaybackState();

      TrayManager.update();

      return Future.value();
    }

    await _player.pause();
    final flush = _syncService.flush();
    if (waitForSync) {
      await flush;
    } else {
      unawaited(
        flush.catchError((Object error, StackTrace stackTrace) {
          logger('Pause sync failed: $error\n$stackTrace', tag: 'AudioHandler', level: InfoLevel.warning);
          return false;
        }),
      );
    }

    _androidAutoScheduleContinueRefresh(this);
    _recordPausedPlaybackMarker();
    TrayManager.update();

    return Future.value();
  }

  static const bool headphoneSkip =
      true; // Later should determine if the skip button just fasts forward or skips chapters

  Duration _skipDurationForKey(String key) {
    final configuredSeconds = _ref.read(settingsManagerProvider.notifier).getGlobalSetting<int>(key);
    final safeSeconds = configuredSeconds < 1 ? 1 : configuredSeconds;

    return Duration(seconds: safeSeconds);
  }

  bool get _seekWithMediaSkipControls {
    return _ref
        .read(settingsManagerProvider.notifier)
        .getGlobalSetting<bool>(SettingKeys.desktopSkipControlsSeek, defaultValue: false);
  }

  @override
  Future<void> fastForward() async {
    if (_currentMediaItem == null) {
      return Future.value();
    }

    final navigationGeneration = ++_sleepTimerNavigationGeneration;
    final skipTime = _skipDurationForKey(SettingKeys.fastForwardInterval);
    final fromPosition = position;
    final newPosition = fromPosition + skipTime;

    await _seekInternal(newPosition);

    _ref
        .read(sleepTimerHandlerProvider.notifier)
        .handlePlaybackNavigation(position, navigationGeneration: navigationGeneration);
    unawaited(
      PlayerHistoryHandler.addPlayerHistory(
        PlayerHistoryType.skipForward,
        details: <String, Object?>{'fromPosition': fromPosition.inSeconds, 'toPosition': position.inSeconds},
      ),
    );
  }

  @override
  Future<void> rewind() async {
    if (_currentMediaItem == null) {
      return Future.value();
    }

    final navigationGeneration = ++_sleepTimerNavigationGeneration;
    final skipTime = _skipDurationForKey(SettingKeys.rewindInterval);
    final fromPosition = position;
    final newPosition = fromPosition - skipTime;

    if (newPosition < Duration.zero) {
      logger('Rewind position is negative, resetting to zero', tag: 'AudioHandler', level: InfoLevel.debug);
      await _seekInternal(Duration.zero);
    } else {
      await _seekInternal(newPosition);
    }

    _ref
        .read(sleepTimerHandlerProvider.notifier)
        .handlePlaybackNavigation(position, navigationGeneration: navigationGeneration);
    unawaited(
      PlayerHistoryHandler.addPlayerHistory(
        PlayerHistoryType.skipBackward,
        details: <String, Object?>{'fromPosition': fromPosition.inSeconds, 'toPosition': position.inSeconds},
      ),
    );
  }

  @override
  Future<void> skipToNext() async {
    if (_currentMediaItem == null) {
      return;
    }
    if (_seekWithMediaSkipControls) {
      return fastForward();
    }

    return skipToNextInApp();
  }

  Future<void> skipToNextInApp() async {
    if (_currentMediaItem == null) {
      return;
    }

    return _queueSkipOperation(() async {
      if (_currentMediaItem == null) {
        return;
      }

      InternalChapter? nextChapter = _currentMediaItem!.getNextChapterForDuration(position);

      if (nextChapter != null) {
        final navigationGeneration = ++_sleepTimerNavigationGeneration;
        final fromPosition = position;
        final newPosition = Duration(microseconds: (nextChapter.start * Duration.microsecondsPerSecond).round());

        logger(
          'Skipping to next chapter: $nextChapter, new position: $newPosition',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
        await _seekInternal(newPosition);

        _ref
            .read(sleepTimerHandlerProvider.notifier)
            .handlePlaybackNavigation(newPosition, navigationGeneration: navigationGeneration);
        unawaited(
          PlayerHistoryHandler.addPlayerHistory(
            PlayerHistoryType.skipForward,
            details: <String, Object?>{
              'fromPosition': fromPosition.inSeconds,
              'toPosition': newPosition.inSeconds,
              'chapterTitle': nextChapter.title,
            },
          ),
        );

        return;
      }

      final navigationGeneration = ++_sleepTimerNavigationGeneration;
      final timer = _ref.read(sleepTimerHandlerProvider.notifier);

      timer.handleEndOfItemNavigation(navigationGeneration);

      if (await timer.handleItemCompletion(_currentMediaItem!)) {
        return;
      }

      logger('No next chapter found, skipping to next item', tag: 'AudioHandler', level: InfoLevel.debug);

      final loopMode = _ref
          .read(settingsManagerProvider.notifier)
          .getGlobalSetting<String>(SettingKeys.loopMode, defaultValue: 'off');
      final isLoopOn = loopMode == 'on';

      if (isLoopOn && _currentMediaItem != null) {
        final finishedMedia = _currentMediaItem!;
        final finishedQueueItem = QueueItem(itemId: finishedMedia.itemId, episodeId: finishedMedia.episodeId);
        final displayInfo = QueueDisplayInfo(
          title: finishedMedia.title,
          subtitle: finishedMedia.subtitle,
          author: finishedMedia.author,
        );

        addToQueue(finishedQueueItem, displayInfo: displayInfo, allowCurrent: true, markAsManual: false);
      }

      if (queueList.isNotEmpty) {
        _forceQueueSwitchOnNextPlay = true;
        _ignoreProgressOnNextPlay = isLoopOn;
        await play();
      } else {
        logger(
          'No next chapter and queue is empty, ignoring skip-to-next',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
      }
    });
  }

  @override
  Future<void> skipToPrevious() async {
    if (_currentMediaItem == null) {
      return;
    }
    if (_seekWithMediaSkipControls) {
      return rewind();
    }

    return skipToPreviousInApp();
  }

  Future<void> skipToPreviousInApp() async {
    if (_currentMediaItem == null) {
      return;
    }

    return _queueSkipOperation(() async {
      if (_currentMediaItem == null) {
        return;
      }

      InternalChapter? previousChapter = _currentMediaItem!.getPreviousChapterForDuration(position);

      if (previousChapter != null) {
        final navigationGeneration = ++_sleepTimerNavigationGeneration;
        final fromPosition = position;
        final newPosition = Duration(microseconds: (previousChapter.start * Duration.microsecondsPerSecond).round());

        logger(
          'Skipping to previous chapter: $previousChapter, new position: $newPosition',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
        await _seekInternal(newPosition);

        _ref
            .read(sleepTimerHandlerProvider.notifier)
            .handlePlaybackNavigation(newPosition, navigationGeneration: navigationGeneration);
        unawaited(
          PlayerHistoryHandler.addPlayerHistory(
            PlayerHistoryType.skipBackward,
            details: <String, Object?>{
              'fromPosition': fromPosition.inSeconds,
              'toPosition': newPosition.inSeconds,
              'chapterTitle': previousChapter.title,
            },
          ),
        );
      }
    });
  }

  Future<void> _queueSkipOperation(Future<void> Function() operation) {
    _skipOperationQueue = _skipOperationQueue.then((_) => operation()).catchError((Object e, StackTrace s) {
      logger('Skip operation failed: $e\n$s', tag: 'AudioHandler', level: InfoLevel.error);
    });
    return _skipOperationQueue;
  }

  @override
  Future<void> seek(Duration position) => _queueSleepTimerAwareSeek(position, internal: false);

  Future<void> _queueSleepTimerAwareSeek(
    Duration position, {
    required bool internal,
    bool Function()? continuationIsCurrent,
  }) {
    final seekMedia = _currentMediaItem;

    if (seekMedia == null || ((_castConnecting || _castTrackLoading) && _castHandoffPosition == null)) {
      return Future.value();
    }

    final seekRequestGeneration = ++_sleepTimerSeekRequestGeneration;
    final navigationGeneration = internal ? null : ++_sleepTimerNavigationGeneration;

    _sleepTimerPendingSeeks++;

    final operation = _sleepTimerSeekQueue.catchError((Object _) {}).then((_) async {
      if (_isDisposing || !identical(_currentMediaItem, seekMedia)) {
        return;
      }

      await _performSleepTimerAwareSeek(
        position,
        internal: internal,
        navigationGeneration: navigationGeneration,
        seekRequestGeneration: seekRequestGeneration,
        continuationIsCurrent: continuationIsCurrent,
      );
    });

    _sleepTimerSeekQueue = operation.catchError((Object _) {});

    return operation.whenComplete(() => _sleepTimerPendingSeeks--);
  }

  Future<void> _performSleepTimerAwareSeek(
    Duration position, {
    required bool internal,
    required int? navigationGeneration,
    required int seekRequestGeneration,
    bool Function()? continuationIsCurrent,
  }) async {
    if (continuationIsCurrent != null && !continuationIsCurrent()) {
      return;
    }
    if (isCastControlActive && seekRequestGeneration != _sleepTimerSeekRequestGeneration) {
      return;
    }

    _isInternalSeek = internal;

    try {
      final seekMedia = _currentMediaItem;

      if (seekMedia == null) {
        return;
      }

      final fromPosition = this.position;

      Duration resolvedPosition = position;

      if (_chapterNotificationEnabled && !_isInternalSeek) {
        resolvedPosition = _chapterNotificationOffset + position;
      }

      final maxPosition = _currentMediaItem!.totalDuration;
      final boundedPosition = resolvedPosition < Duration.zero
          ? Duration.zero
          : (resolvedPosition > maxPosition ? maxPosition : resolvedPosition);

      final speech = _speechPlayback;

      if (speech != null) {
        await speech.seek(boundedPosition);

        if (identical(_speechPlayback, speech) &&
            navigationGeneration != null &&
            navigationGeneration == _sleepTimerNavigationGeneration) {
          _ref
              .read(sleepTimerHandlerProvider.notifier)
              .handlePlaybackNavigation(this.position, navigationGeneration: navigationGeneration);
        }

        return;
      }

      if (!_isInternalSeek && (boundedPosition - fromPosition).abs() >= const Duration(seconds: 1)) {
        _syncService.markProgressDirty();
      }

      if (!_isInternalSeek && _streamRecoveryResumePosition != null) {
        _streamRecoveryResumePosition = boundedPosition;
      }

      final shouldRecordPausedManualSeek =
          _internalSeekGuardDepth == 0 &&
          !playerControlState.playing &&
          (playerControlState.processingState == ProcessingState.ready ||
              playerControlState.processingState == ProcessingState.completed ||
              playerControlState.processingState == ProcessingState.idle);

      if (shouldRecordPausedManualSeek) {
        _markPausedManualSeek(boundedPosition);
      }

      if (isCastControlActive && boundedPosition == maxPosition) {
        await disconnectCast(positionOverride: boundedPosition, restoreLocalPosition: false);
      }

      if (isCastControlActive) {
        final relativePosition = _absoluteToCastRelativePosition(boundedPosition);

        final remote = casting.currentMedia;
        if (remote != null &&
            (boundedPosition < remote.trackOffset || boundedPosition >= remote.trackOffset + remote.duration)) {
          await _loadCastPosition(boundedPosition, autoPlay: playerControlState.playing);
        } else {
          await casting.seek(relativePosition);
        }

        _refreshPlayerControlState();
        _refreshChapterNotificationState(customPosition: boundedPosition);
        _updateMediaItemForChapterNotification(customPosition: boundedPosition);
        await _updatePlaybackState();

        _recordManualSeekIfNeeded(fromPosition, boundedPosition);

        if (navigationGeneration != null && navigationGeneration == _sleepTimerNavigationGeneration) {
          _ref
              .read(sleepTimerHandlerProvider.notifier)
              .handlePlaybackNavigation(boundedPosition, navigationGeneration: navigationGeneration);
        }

        return;
      }

      final newTrackIndex = _currentMediaItem!.getIndexForDuration(boundedPosition);

      if (newTrackIndex < 0) {
        logger(
          'Ignoring seek with invalid track index for position: $boundedPosition',
          tag: 'AudioHandler',
          level: InfoLevel.warning,
        );
        return;
      }

      logger(
        'Seeking to position: $boundedPosition, track index: $newTrackIndex',
        tag: 'AudioHandler',
        level: InfoLevel.debug,
      );

      final relativeTrackPosition = boundedPosition - _currentMediaItem!.startDurationForTrack(newTrackIndex);

      try {
        if (newTrackIndex != _currentTrackIndex) {
          _currentTrackIndex = newTrackIndex;
          await _player.seek(relativeTrackPosition, index: _currentTrackIndex);
        } else {
          await _player.seek(relativeTrackPosition);
        }
      } catch (error) {
        logger('Player seek to $boundedPosition failed: $error', tag: 'AudioHandler', level: InfoLevel.warning);

        return;
      }

      if (_isDisposing || !identical(_currentMediaItem, seekMedia)) {
        return;
      }

      _refreshChapterNotificationState(customPosition: boundedPosition);
      _updateMediaItemForChapterNotification(customPosition: boundedPosition);
      unawaited(_updatePlaybackState());
      _recordManualSeekIfNeeded(fromPosition, boundedPosition);

      if (navigationGeneration != null && navigationGeneration == _sleepTimerNavigationGeneration) {
        _ref
            .read(sleepTimerHandlerProvider.notifier)
            .handlePlaybackNavigation(boundedPosition, navigationGeneration: navigationGeneration);
      }

      return;
    } finally {
      _isInternalSeek = false;
    }
  }

  void _recordManualSeekIfNeeded(Duration fromPosition, Duration toPosition) {
    if (_isInternalSeek || (toPosition - fromPosition).abs() < const Duration(seconds: 1)) {
      return;
    }

    unawaited(
      PlayerHistoryHandler.addPlayerHistory(
        PlayerHistoryType.seek,
        position: toPosition,
        details: <String, Object?>{'fromPosition': fromPosition.inSeconds, 'toPosition': toPosition.inSeconds},
      ),
    );
  }

  void _refreshChapterNotificationState({Duration? customPosition}) {
    final settingValue = _ref
        .read(settingsManagerProvider.notifier)
        .getGlobalSetting<String>(SettingKeys.mediaNotificationType);
    final mode = MediaNotificationType.fromSettingValue(settingValue);

    if (mode != MediaNotificationType.chapter || _androidAutoIsAutomotiveSystemCache == true) {
      _chapterNotificationEnabled = false;
      _chapterNotificationOffset = Duration.zero;
      _chapterNotificationDuration = Duration.zero;

      return;
    }

    final searchPos = customPosition ?? position;
    final chapter = _currentMediaItem?.getChapterForDuration(searchPos);

    if (chapter == null) {
      _chapterNotificationEnabled = false;
      _chapterNotificationOffset = Duration.zero;
      _chapterNotificationDuration = Duration.zero;

      return;
    }

    _chapterNotificationEnabled = true;
    _chapterNotificationOffset = Duration(microseconds: (chapter.start * Duration.microsecondsPerSecond).round());
    _chapterNotificationDuration = Duration(
      microseconds: ((chapter.end - chapter.start) * Duration.microsecondsPerSecond).round(),
    );
  }

  void _updateMediaItemForChapterNotification({Duration? customPosition}) {
    final currentItem = _currentMediaItem;

    if (currentItem == null) {
      return;
    }

    var nextMediaItem = currentItem.toMediaItem(artHeaders: _artRequestHeadersInternal);
    if (_chapterNotificationEnabled) {
      final searchPos = customPosition ?? position;
      final chapter = currentItem.getChapterForDuration(searchPos);
      final title = chapter?.title ?? currentItem.title;

      nextMediaItem = nextMediaItem.copyWith(title: title, displayTitle: title, duration: _chapterNotificationDuration);
    }

    if (_androidAutoIsAutomotiveSystemCache == true) {
      nextMediaItem = nextMediaItem.copyWith(
        id: currentItem.episodeId == null
            ? _androidAutoItemPlaybackId(currentItem.itemId)
            : _androidAutoEpisodePlaybackId(currentItem.itemId, currentItem.episodeId!),
      );
    }

    final publishedMediaItem = mediaItem.valueOrNull;

    if (_hasSameNotificationMetadata(publishedMediaItem, nextMediaItem)) {
      return;
    }

    mediaItem.add(nextMediaItem);
  }

  bool _hasSameNotificationMetadata(MediaItem? current, MediaItem next) {
    return current != null &&
        current.id == next.id &&
        current.album == next.album &&
        current.title == next.title &&
        current.displayTitle == next.displayTitle &&
        current.artist == next.artist &&
        current.displaySubtitle == next.displaySubtitle &&
        current.duration == next.duration &&
        current.isLive == next.isLive &&
        current.artUri == next.artUri;
  }

  Future<void> _seekInternal(Duration position) => _queueSleepTimerAwareSeek(position, internal: true);

  Future<void> seekAbsolute(Duration position) => _seekInternal(position);

  Duration _clampDuration(Duration value, Duration min, Duration max) {
    if (value < min) {
      return min;
    }
    if (value > max) {
      return max;
    }

    return value;
  }

  BGAudioHandler(this._ref) {
    _readerProgressSync = ReaderProgressSync(_ref);

    _activeUserIdSubscription = _ref
        .read(appDatabaseProvider)
        .watchGlobalSetting('activeUserId')
        .map((setting) => setting?.value.trim())
        .distinct()
        .listen((activeUserId) {
          if (_isDisposing) {
            return;
          }

          final userId = activeUserId == null || activeUserId.isEmpty ? null : activeUserId;
          final stopPlayback = _hasObservedActiveUserId && _observedActiveUserId != userId;
          _hasObservedActiveUserId = _hasObservedActiveUserId || userId != null;
          _observedActiveUserId = userId;

          _queueAccountTransition = _queueAccountTransition.then((_) async {
            if (_isDisposing || _observedActiveUserId != userId) {
              return;
            }

            try {
              await _handleActiveUserIdEmission(userId, stopPlayback: stopPlayback);
            } catch (error, stack) {
              logger('Failed to restore playback state: $error\n$stack', tag: 'AudioHandler', level: InfoLevel.warning);
            }
          });
        });

    _serverQueueServiceSubscription = _ref.listen(
      activeBackendProvider.select((backend) => backend?.playQueue),
      (_, _) => _scheduleServerQueueSync(),
    );
    _serverQueueLifecycle = AppLifecycleListener(onResume: refreshServerQueue);

    _androidAutoApiSubscription = _ref.listen<ABSApi?>(absApiProvider, (previous, next) {
      if (_isDisposing || identical(previous, next)) {
        return;
      }

      unawaited(_disconnectCastForUserChange());
      _androidAutoInvalidateBrowseState(this, notify: false);
      unawaited(_aaosHandleApiChanged(this));
    });

    _androidAutoServerReachabilitySubscription = _ref.listen<bool>(serverReachabilityProvider, (previous, next) {
      if (_isDisposing || previous == next || !next) {
        return;
      }

      _scheduleServerQueueSync();
      unawaited(_androidAutoHandleServerReachabilityChanged(this));
    });

    _androidAutoMediaProgressSubscription = _ref.listen<int>(mediaProgressRevisionProvider, (previous, next) {
      if (_isDisposing || previous == next) {
        return;
      }

      _androidAutoScheduleContinueRefresh(this);
    });

    _showLastPlayedMiniPlayerSettingSubscription = _ref
        .read(appDatabaseProvider)
        .watchGlobalSetting(SettingKeys.showLastPlayedMiniPlayerAlways)
        .map((setting) => setting?.value.trim())
        .distinct()
        .listen((_) {
          if (_isDisposing) {
            return;
          }

          _emitShouldShowPlayer();
          unawaited(_updatePlaybackState());
        });

    _mediaNotificationTypeSubscription = _ref
        .read(appDatabaseProvider)
        .watchGlobalSetting(SettingKeys.mediaNotificationType)
        .map((setting) => setting?.value.trim())
        .distinct()
        .listen((_) {
          if (_isDisposing) {
            return;
          }

          _refreshChapterNotificationState();
          _updateMediaItemForChapterNotification();
          unawaited(_updatePlaybackState());
        });

    if (!kIsWeb && Platform.isAndroid) {
      unawaited(_initializeLiveUpdates());
    }

    _loadNotificationPages();
    _mediaNotificationPagesSubscription = _ref
        .read(appDatabaseProvider)
        .watchGlobalSetting(SettingKeys.mediaNotificationPages)
        .map((setting) => setting?.value.trim())
        .distinct()
        .listen((_) {
          if (_isDisposing) {
            return;
          }

          _loadNotificationPages();
          unawaited(_updatePlaybackState());
        });

    _showSkipInsteadOfFastForwardSubscription = _ref
        .read(appDatabaseProvider)
        .watchGlobalSetting(SettingKeys.showSkipInsteadOfFastForward)
        .map((setting) => setting?.value.trim())
        .distinct()
        .listen((_) {
          if (_isDisposing) {
            return;
          }

          unawaited(_updatePlaybackState());
        });

    _mediaSkipControlsSeekSubscription = _ref
        .read(appDatabaseProvider)
        .watchGlobalSetting(SettingKeys.desktopSkipControlsSeek)
        .map((setting) => setting?.value.trim())
        .distinct()
        .listen((_) {
          if (_isDisposing) {
            return;
          }

          unawaited(_updatePlaybackState());
        });

    final settingManager = _ref.read(settingsManagerProvider.notifier);
    final bufferSize = settingManager.getGlobalSetting<int>(SettingKeys.bufferSize);
    _enableIndexSeeking =
        !kIsWeb && Platform.isAndroid && settingManager.getGlobalSetting<bool>(SettingKeys.enableIndexSeeking);

    logger('Buffer size: $bufferSize', tag: 'AudioHandler', level: InfoLevel.debug);

    final AndroidLoadControl androidLoadControl = AndroidLoadControl(
      maxBufferDuration: Duration(seconds: 300),
      bufferForPlaybackDuration: Duration(milliseconds: 500),
      bufferForPlaybackAfterRebufferDuration: Duration(seconds: 5),
      backBufferDuration: Duration(seconds: 120),
      targetBufferBytes: bufferSize,
    );

    if (!kIsWeb && Platform.isLinux) {
      JustAudioMediaKit.bufferSize = bufferSize;
    }

    final DarwinLoadControl iOSLoadControl = DarwinLoadControl(
      // iOS does what iOS wants anyways
      preferredForwardBufferDuration: Duration(seconds: 300),
      canUseNetworkResourcesForLiveStreamingWhilePaused: false,
    );

    AudioLoadConfiguration loadCfg = AudioLoadConfiguration(
      androidLoadControl: androidLoadControl,
      darwinLoadControl: iOSLoadControl,
    );

    if (!kIsWeb && Platform.isAndroid) {
      _loudnessEnhancer = AndroidLoudnessEnhancer();
      _equalizer = AndroidEqualizer();

      final pipeline = AudioPipeline(androidAudioEffects: [_loudnessEnhancer!, _equalizer!]);

      _player = AudioPlayer(
        audioPipeline: pipeline,
        audioLoadConfiguration: loadCfg,
        useProxyForRequestHeaders: _useRequestHeaderProxy,
      );
    } else {
      _player = AudioPlayer(audioLoadConfiguration: loadCfg, useProxyForRequestHeaders: _useRequestHeaderProxy);
    }

    _playerControlStateSubject = BehaviorSubject<PlayerState>.seeded(_player.playerState);
    _volumeSubject = BehaviorSubject<double>.seeded(_readLastVolumeSetting());
    _initializeAudioSession();
    _setupPlaybackKeepAlive();

    if (!kIsWeb && Platform.isAndroid) {
      _volumeBoostAvailabilitySubscription = _loudnessEnhancer!.statusStream.listen((status) {
        if (_isDisposing) {
          return;
        }

        final available = status.availability != AudioEffectAvailability.unavailable;

        _volumeBoostAvailableSubject.add(available);

        if (!available && _volumeSubject.value > 1.0) {
          unawaited(_setVolumeInternal(1.0));
        }
      });
    }

    _errorSubscription = _player.errorStream.listen((error) {
      logger('AudioPlayer error: $error', tag: 'AudioHandler', level: InfoLevel.error);

      final sourceLoadError = _sourceLoadErrorCompleter;

      if (sourceLoadError != null && !sourceLoadError.isCompleted) {
        sourceLoadError.complete(error);
      } else {
        unawaited(_handlePlaybackFailure(error));
      }
    });

    _syncService = PlaybackSyncService(
      _ref,
      playerStateStream: playerControlStateStream.map(
        (state) => isReaderNarration ? PlayerState(false, state.processingState) : state,
      ),
      position: () => position,
    );
    _playerStateSubscription = _player.playerStateStream.listen((PlayerState state) async {
      if (_isDisposing) {
        return;
      }
      if (isReaderSpeech) {
        return;
      }

      logger(state.toString(), tag: 'AudioHandler', level: InfoLevel.debug);

      if (!isReaderNarration) {
        _recordPlayerHistoryForState(state);
      }

      if (state.processingState != ProcessingState.completed) {
        _hasFiredCompleted = false;
      }

      if (state.processingState == ProcessingState.completed) {
        _resetStreamRecoveryState(clearWindow: true);
      }

      if (state.processingState == ProcessingState.completed && isReaderNarration) {
        if (_hasFiredCompleted) {
          return;
        }

        _hasFiredCompleted = true;

        final finishedNarration = _currentMediaItem;

        if (finishedNarration != null) {
          await _ref.read(sleepTimerHandlerProvider.notifier).handleItemCompletion(finishedNarration);
        }

        if (!identical(_currentMediaItem, finishedNarration)) {
          return;
        }

        if (queueList.isNotEmpty) {
          await stop(clearQueue: false);
          await play();

          return;
        }

        if (state.playing) {
          await _player.pause();
        }

        _refreshPlayerControlState();
        await _updatePlaybackState();

        return;
      }

      if (state.processingState == ProcessingState.completed) {
        if (_hasFiredCompleted) {
          return;
        }

        _hasFiredCompleted = true;

        if (sleepTimerSeekInProgress) {
          _hasFiredCompleted = false;
          return;
        }

        final finishedMedia = _currentMediaItem;

        if (finishedMedia == null) {
          return;
        }

        final completionNavigationGeneration = _sleepTimerNavigationGeneration;
        final completionPlaybackGeneration = _sleepTimerPlaybackGeneration;
        final completionBinding = _ref.read(sessionRepositoryProvider).currentSessionBinding;
        final completionSessionId = completionBinding?.sessionId;

        bool completionIsCurrent() {
          return identical(_currentMediaItem, finishedMedia) &&
              _sleepTimerNavigationGeneration == completionNavigationGeneration &&
              _sleepTimerPlaybackGeneration == completionPlaybackGeneration &&
              _ref.read(sessionRepositoryProvider).currentSession?.id == completionSessionId &&
              !sleepTimerSeekInProgress;
        }

        logger(
          'Current track index: $_currentTrackIndex, total tracks: ${finishedMedia.tracks.length}',
          tag: 'AudioHandler',
          level: InfoLevel.debug,
        );
        if (completionBinding != null) {
          await _syncService.flush(
            positionOverride: finishedMedia.totalDuration,
            binding: completionBinding,
            forcePositionSync: true,
          );
        }

        if (!completionIsCurrent()) {
          return;
        }

        _ref
            .read(smartDownloadManagerProvider.notifier)
            .requestReconcile(reason: 'playback completed', refreshSources: false);
        unawaited(
          refreshPersonalizedShelfForCompletedItem(
            container: _ref,
            itemId: finishedMedia.itemId,
            preferredLibraryId: finishedMedia.libraryId,
            sourceTag: 'AudioHandler',
            reason: 'playback completed',
          ).then((_) {
            if (!_isDisposing) {
              _androidAutoScheduleContinueRefresh(this);
            }
          }),
        );

        if (await _ref.read(sleepTimerHandlerProvider.notifier).handleItemCompletion(finishedMedia)) {
          return;
        }
        if (!completionIsCurrent()) {
          return;
        }

        final loopMode = _ref
            .read(settingsManagerProvider.notifier)
            .getGlobalSetting<String>(SettingKeys.loopMode, defaultValue: 'off');
        final isLoopOn = loopMode == 'on';

        if (isLoopOn) {
          if (!completionIsCurrent()) {
            return;
          }

          final finishedQueueItem = QueueItem(itemId: finishedMedia.itemId, episodeId: finishedMedia.episodeId);
          final displayInfo = QueueDisplayInfo(
            title: finishedMedia.title,
            subtitle: finishedMedia.subtitle,
            author: finishedMedia.author,
          );

          addToQueue(finishedQueueItem, displayInfo: displayInfo, allowCurrent: true, markAsManual: false);
        }

        if (queueList.isNotEmpty) {
          if (!completionIsCurrent()) {
            return;
          }

          _forceQueueSwitchOnNextPlay = true;
          _ignoreProgressOnNextPlay = isLoopOn;
          await play();
        } else {
          await pause();
        }
      }

      _refreshPlayerControlState();
      _updatePlaybackState();
    });

    _playerCurrentIndexSubscription = _player.currentIndexStream.listen((index) {
      if (_isDisposing || isReaderSpeech || index == null || index < 0) {
        return;
      }

      if (_currentTrackIndex == index) {
        return;
      }

      _currentTrackIndex = index;
      _refreshPlayerControlState();
      unawaited(_updatePlaybackState());
    });

    _setupCastStateListeners();
    _refreshPlayerControlState();

    _emitQueueState();
    _emitShouldShowPlayer();

    if (!kIsWeb && Platform.isAndroid) {
      _skipSilenceSubscription = _ref
          .read(appDatabaseProvider)
          .watchGlobalSetting(SettingKeys.skipSilence)
          .map((setting) => setting?.value.trim())
          .distinct()
          .listen((value) {
            if (_isDisposing) {
              return;
            }

            final enabled = value == 'true';

            unawaited(_player.setSkipSilenceEnabled(enabled));
          });

      _equalizerEnabledSubscription = _ref
          .read(appDatabaseProvider)
          .watchGlobalSetting(SettingKeys.equalizerEnabled)
          .map((setting) => setting?.value.trim())
          .distinct()
          .listen((value) {
            if (_isDisposing) {
              return;
            }

            final enabled = value == 'true';
            final equalizer = _equalizer;

            if (equalizer != null) {
              unawaited(equalizer.setEnabled(enabled));
            }
          });

      _equalizerBandGainsSubscription = _ref
          .read(appDatabaseProvider)
          .watchGlobalSetting(SettingKeys.equalizerBandGains)
          .map((setting) => setting?.value.trim())
          .distinct()
          .listen((value) async {
            if (_isDisposing || _player.androidAudioSessionId == null) {
              return;
            }

            final equalizer = _equalizer;

            if (equalizer == null) {
              return;
            }

            try {
              final params = await equalizer.parameters;

              final savedGains = _parseEqualizerBandGains(value);

              for (final band in params.bands) {
                final targetGain = savedGains[band.index] ?? 0.0;

                if (band.gain != targetGain) {
                  unawaited(band.setGain(targetGain));
                }
              }
            } catch (e) {
              logger('Failed to apply equalizer gains: $e', tag: 'AudioHandler', level: InfoLevel.error);
            }
          });

      _equalizerSessionSubscription = _player.androidAudioSessionIdStream.distinct().listen((sessionId) async {
        if (_isDisposing || sessionId == null) {
          return;
        }

        try {
          final loudnessEnhancer = _loudnessEnhancer;

          if (loudnessEnhancer != null) {
            await loudnessEnhancer.refreshStatus();
          }

          final equalizer = _equalizer;

          if (equalizer == null) {
            return;
          }

          final effectStatus = await equalizer.refreshStatus();

          if (!effectStatus.isAvailable) {
            return;
          }

          final enabledSetting = _ref
              .read(settingsManagerProvider.notifier)
              .getGlobalSetting<bool>(SettingKeys.equalizerEnabled);

          unawaited(equalizer.setEnabled(enabledSetting));

          final params = await equalizer.parameters;

          final savedGainsStr = _ref
              .read(settingsManagerProvider.notifier)
              .getGlobalSetting<String>(SettingKeys.equalizerBandGains);
          final savedGains = _parseEqualizerBandGains(savedGainsStr);

          for (final band in params.bands) {
            final targetGain = savedGains[band.index] ?? 0.0;

            if (band.gain != targetGain) {
              unawaited(band.setGain(targetGain));
            }
          }
        } catch (e) {
          logger('Failed to apply equalizer on session activation: $e', tag: 'AudioHandler', level: InfoLevel.error);
        }
      });

      Future<void> sendAutoResumeSettingsToNative() async {
        if (_isDisposing) {
          return;
        }

        try {
          final settings = _ref.read(settingsManagerProvider.notifier);
          final bluetooth = settings.getGlobalSetting<bool>(
            SettingKeys.autoResumeOnBluetoothConnection,
            defaultValue: false,
          );
          final restrictToSelectedDevices = settings.getGlobalSetting<bool>(
            SettingKeys.restrictAutoResumeToSelectedBluetoothDevices,
            defaultValue: false,
          );
          final selectedDeviceAddresses = decodeBluetoothDeviceAddresses(
            settings.getGlobalSetting<String>(SettingKeys.autoResumeBluetoothDeviceAddresses, defaultValue: '[]'),
          ).toList()..sort();

          await autoResumeMethodChannel.invokeMethod<void>('updateAutoResumeSettings', {
            'bluetooth': bluetooth,
            'restrictToSelectedDevices': restrictToSelectedDevices,
            'selectedDeviceAddresses': selectedDeviceAddresses,
          });
        } catch (e) {
          logger('Failed to send auto resume settings to native: $e', tag: 'AudioHandler', level: InfoLevel.warning);
        }
      }

      _autoResumeOnBluetoothSubscription = _ref
          .read(appDatabaseProvider)
          .watchGlobalSetting(SettingKeys.autoResumeOnBluetoothConnection)
          .map((setting) => setting?.value.trim())
          .distinct()
          .listen((_) {
            sendAutoResumeSettingsToNative();
          });
      _autoResumeBluetoothRestrictionSubscription = _ref
          .read(appDatabaseProvider)
          .watchGlobalSetting(SettingKeys.restrictAutoResumeToSelectedBluetoothDevices)
          .map((setting) => setting?.value.trim())
          .distinct()
          .listen((_) {
            sendAutoResumeSettingsToNative();
          });
      _autoResumeBluetoothDeviceAddressesSubscription = _ref
          .read(appDatabaseProvider)
          .watchGlobalSetting(SettingKeys.autoResumeBluetoothDeviceAddresses)
          .map((setting) => setting?.value.trim())
          .distinct()
          .listen((_) {
            sendAutoResumeSettingsToNative();
          });
    }

    unawaited(_restorePlaybackPreferencesOnStartup());

    _chapterSubscription = chapterStream.listen((chapter) {
      if (_isDisposing) {
        return;
      }

      _handleAndroidCarChapterChanged(chapter);

      final wasEnabled = _chapterNotificationEnabled;

      _refreshChapterNotificationState();

      if (_chapterNotificationEnabled || wasEnabled) {
        _updateMediaItemForChapterNotification();
        unawaited(_updatePlaybackState());
      }
    });
  }

  Future<bool> restartListeningSession() => isReaderNarration ? Future.value(false) : _syncService.restartSession();

  Future<bool> flushSyncNow({bool attemptRemoteEvenIfUnreachable = false}) async {
    if (isReaderNarration) {
      return false;
    }

    return _syncService.syncNow(attemptRemoteEvenIfUnreachable: attemptRemoteEvenIfUnreachable);
  }

  Map<String, String> get currentRequestHeaders => _currentRequestHeadersInternal;

  Map<String, String> get currentArtworkRequestHeaders {
    if (_currentMediaItem != null) {
      return _artRequestHeadersInternal;
    }

    return _artRequestHeadersFor(lastPlayedMiniPlayerSnapshot?.coverAsset);
  }

  Future<void> _updatePlaybackState() async {
    final lockMediaNotification = _ref
        .read(settingsManagerProvider.notifier)
        .getGlobalSetting<bool>(SettingKeys.lockMediaNotification);

    logger(
      'Updating playback state. Current media item: ${_currentMediaItem?.itemId}, queue length: ${queueList.length}, isTransitionLoading: $_queueTransitionLoading',
      tag: 'AudioHandler',
      level: InfoLevel.debug,
    );

    final isTransitionLoading =
        _queueTransitionLoading ||
        (!isReaderSpeech && _player.processingState == ProcessingState.completed && queueList.isNotEmpty);
    final hasPlaybackContext =
        _currentMediaItem != null || queueList.isNotEmpty || _queueTransitionLoading || _restoredMediaItem != null;
    final castActive = isCastControlActive;
    final controlState = castActive || isReaderSpeech ? playerControlState : _player.playerState;
    final playPauseControl = controlState.playing ? MediaControl.pause : MediaControl.play;
    final rawPosition = position;
    final updatePosition = _chapterNotificationEnabled
        ? _clampDuration(rawPosition - _chapterNotificationOffset, Duration.zero, _chapterNotificationDuration)
        : rawPosition;
    final effectiveSpeed = effectivePlaybackSpeed;
    final bufferedPosition = _notificationBufferedPosition(updatePosition);

    final List<MediaControl> controls = [];
    final List<int> compactActionIndices = [];

    if (hasPlaybackContext) {
      final currentPageActions = _currentNotificationPageIndex < _notificationPages.length
          ? _notificationPages[_currentNotificationPageIndex]
          : const <String>[];

      final chaptersExist =
          _currentMediaItem != null && _currentMediaItem!.chapters != null && _currentMediaItem!.chapters!.isNotEmpty;
      final queueExists = queueList.isNotEmpty;
      final hasChaptersOrQueue = chaptersExist || queueExists;

      final showSkipInsteadOfFastForward = _ref
          .read(settingsManagerProvider.notifier)
          .getGlobalSetting<bool>(SettingKeys.showSkipInsteadOfFastForward, defaultValue: false);

      for (final action in currentPageActions) {
        if (controls.length >= 4) {
          break;
        }

        var resolvedAction = action;

        if (showSkipInsteadOfFastForward && !hasChaptersOrQueue) {
          if (action == 'skipToPrevious') {
            resolvedAction = 'rewind';
          } else if (action == 'skipToNext') {
            resolvedAction = 'fastForward';
          }
        }

        if (castActive) {
          if (resolvedAction == 'speed' && !casting.features.value.contains(PlaybackFeature.speed)) {
            continue;
          }
        }

        switch (resolvedAction) {
          case 'rewind':
            controls.add(
              MediaControl.custom(
                androidIcon: _androidAutoIconReplay,
                label: currentAppLocalizations().playbackRewind,
                name: _androidAutoCustomActionRewind,
              ),
            );
            break;
          case 'fastForward':
            controls.add(
              MediaControl.custom(
                androidIcon: _androidAutoIconForwardMedia,
                label: currentAppLocalizations().playbackFastForward,
                name: _androidAutoCustomActionFastForward,
              ),
            );
            break;
          case 'speed':
            controls.add(
              MediaControl.custom(
                androidIcon: _androidAutoIconSpeed,
                label: currentAppLocalizations().playbackSpeed,
                name: _androidAutoCustomActionSpeed,
              ),
            );
            break;
          case 'stop':
            controls.add(
              MediaControl.custom(
                androidIcon: _androidAutoIconStop,
                label: currentAppLocalizations().playbackStop,
                name: _androidAutoCustomActionStop,
              ),
            );
            break;
          case 'skipToNext':
            controls.add(
              MediaControl.custom(
                androidIcon: 'drawable/widget_skip_next',
                label: currentAppLocalizations().playbackNextChapter,
                name: 'custom.skip_next',
              ),
            );
            break;
          case 'skipToPrevious':
            controls.add(
              MediaControl.custom(
                androidIcon: 'drawable/widget_skip_previous',
                label: currentAppLocalizations().playbackPreviousChapter,
                name: 'custom.skip_previous',
              ),
            );
            break;
          case 'switchPage':
            if (_notificationPages.length > 1) {
              controls.add(
                MediaControl.custom(
                  androidIcon: _androidAutoIconMoreVert,
                  label: currentAppLocalizations().paginationNextPage,
                  name: 'custom.switch_page',
                ),
              );
            }
            break;
        }
      }

      final hasSwitchPageAction = currentPageActions.contains('switchPage');

      if (_notificationPages.length > 1 && !hasSwitchPageAction) {
        final switchPageControl = MediaControl.custom(
          androidIcon: _androidAutoIconMoreVert,
          label: currentAppLocalizations().paginationNextPage,
          name: 'custom.switch_page',
        );

        if (controls.length < 4) {
          controls.add(switchPageControl);
        } else {
          controls[3] = switchPageControl;
        }
      }

      controls.add(playPauseControl);

      compactActionIndices.addAll(computeCompactActionIndices(controls: controls, playPauseControl: playPauseControl));
    }

    final Set<MediaAction> finalSystemActions;

    if (!hasPlaybackContext || lockMediaNotification) {
      finalSystemActions = const <MediaAction>{};
    } else if (!kIsWeb && (Platform.isIOS || Platform.isMacOS)) {
      final chaptersExist =
          _currentMediaItem != null && _currentMediaItem!.chapters != null && _currentMediaItem!.chapters!.isNotEmpty;
      final queueExists = queueList.isNotEmpty;
      final hasChaptersOrQueue = chaptersExist || queueExists;

      final showSkipInsteadOfFastForward = _ref
          .read(settingsManagerProvider.notifier)
          .getGlobalSetting<bool>(SettingKeys.showSkipInsteadOfFastForward, defaultValue: false);

      final useSkip = _seekWithMediaSkipControls || (showSkipInsteadOfFastForward && hasChaptersOrQueue);

      if (useSkip) {
        finalSystemActions = const {
          MediaAction.seek,
          MediaAction.play,
          MediaAction.pause,
          MediaAction.skipToNext,
          MediaAction.skipToPrevious,
        };
      } else {
        finalSystemActions = const {
          MediaAction.seek,
          MediaAction.play,
          MediaAction.pause,
          MediaAction.fastForward,
          MediaAction.rewind,
        };
      }
    } else {
      finalSystemActions = const {MediaAction.seek};
    }

    playbackState.add(
      PlaybackState(
        // Which buttons should appear in the notification now
        controls: controls,
        // Which other actions should be enabled in the notification
        systemActions: finalSystemActions,
        // Which controls to show in Android's compact view.
        androidCompactActionIndices: compactActionIndices,
        processingState: _notificationProcessingState(
          hasPlaybackContext: hasPlaybackContext,
          isTransitionLoading: isTransitionLoading,
          controlState: controlState,
        ),
        playing: hasPlaybackContext && (isTransitionLoading ? true : controlState.playing),
        // The current position as of this update. You should not broadcast
        // position changes continuously because listeners will be able to
        // project the current position after any elapsed time based on the
        // current speed and whether audio is playing and ready. Instead, only
        // broadcast position updates when they are different from expected (e.g.
        // buffering, or seeking).
        updatePosition: hasPlaybackContext ? updatePosition : Duration.zero,
        bufferedPosition: hasPlaybackContext ? bufferedPosition : Duration.zero,
        speed: hasPlaybackContext ? effectiveSpeed : 1.0,
        queueIndex: hasPlaybackContext ? _carQueueActiveIndex : null,
      ),
    );
    _updateLiveUpdateNotification();
  }

  void _loadNotificationPages() {
    final settingVal = _ref
        .read(settingsManagerProvider.notifier)
        .getGlobalSetting<String>(SettingKeys.mediaNotificationPages);

    try {
      final List<dynamic> outer = json.decode(settingVal);
      final List<List<String>> parsed = [];

      for (final page in outer) {
        if (page is List) {
          final List<String> parsedPage = page.map((e) => e.toString()).toList();

          while (parsedPage.length < 4) {
            parsedPage.add('');
          }

          parsed.add(parsedPage.take(4).toList());
        }
      }

      if (parsed.isNotEmpty) {
        _notificationPages = parsed.take(4).toList();
      } else {
        _notificationPages = const [
          ['rewind', 'fastForward', 'speed', 'stop'],
        ];
      }
    } catch (e) {
      logger('Failed to parse mediaNotificationPages setting: $e', tag: 'AudioHandler', level: InfoLevel.error);
      _notificationPages = const [
        ['rewind', 'fastForward', 'speed', 'stop'],
      ];
    }

    if (_currentNotificationPageIndex >= _notificationPages.length) {
      _currentNotificationPageIndex = 0;
    }
  }

  void _cycleNotificationPage() {
    if (_notificationPages.length <= 1) {
      return;
    }

    _currentNotificationPageIndex = (_currentNotificationPageIndex + 1) % _notificationPages.length;
    unawaited(_updatePlaybackState());
  }

  Future<void> dispose() async {
    _isDisposing = true;
    _serverQueueLifecycle.dispose();
    _serverQueueServiceSubscription.close();
    _serverQueueSyncTimer?.cancel();
    _queueIntentPersistenceTimer?.cancel();
    await _queueAccountTransition;
    await _persistQueueIntent();
    await _disposePlaybackKeepAlive();

    await _disposeReaderSpeech();
    await _speechPlaybackSubject.close();
    await _readerProgressSync.dispose();

    _readerNarrationRequestGeneration++;
    _androidAutoApiSubscription.close();
    _androidAutoServerReachabilitySubscription.close();
    _androidAutoMediaProgressSubscription.close();
    _aaosLibraryMutationSubscription?.close();
    await _aaosDownloadsSubscription?.cancel();
    await _aaosBrowseTasksSubscription?.cancel();

    _aaosBrowseActionRefreshTimer?.cancel();
    _aaosBrowseDownloads.clear();
    _aaosBrowseActiveDownloads.clear();
    _aaosBrowsePreparingDownloads.clear();
    _aaosContentRefreshTimer?.cancel();
    _aaosRetryTimer?.cancel();

    for (final signal in _aaosChildrenSignals.values) {
      await signal.close();
    }

    _aaosChildrenSignals.clear();
    _carBrowseRequests.clear();
    await _activeUserIdSubscription.cancel();
    await _showLastPlayedMiniPlayerSettingSubscription.cancel();
    await _mediaNotificationTypeSubscription.cancel();
    await _liveUpdatesSettingSubscription?.cancel();

    _liveUpdatesSleepTimerSubscription?.close();

    if (_liveUpdatesActive) {
      await AndroidLiveUpdates.clear();
    }

    await _mediaNotificationPagesSubscription.cancel();
    await _showSkipInsteadOfFastForwardSubscription.cancel();
    await _mediaSkipControlsSeekSubscription.cancel();
    await _chapterSubscription?.cancel();
    await _skipSilenceSubscription?.cancel();

    _skipSilenceSubscription = null;
    await _volumeBoostAvailabilitySubscription?.cancel();

    _volumeBoostAvailabilitySubscription = null;
    await _equalizerEnabledSubscription?.cancel();

    _equalizerEnabledSubscription = null;
    await _equalizerBandGainsSubscription?.cancel();

    _equalizerBandGainsSubscription = null;
    await _equalizerSessionSubscription?.cancel();

    _equalizerSessionSubscription = null;
    await _autoResumeOnBluetoothSubscription?.cancel();
    await _audioAnnouncementModeSubscription?.cancel();
    await _audioSessionConfigurationFuture;

    _autoResumeOnBluetoothSubscription = null;
    await _autoResumeBluetoothRestrictionSubscription?.cancel();

    _autoResumeBluetoothRestrictionSubscription = null;
    await _autoResumeBluetoothDeviceAddressesSubscription?.cancel();

    _autoResumeBluetoothDeviceAddressesSubscription = null;
    _resetStreamRecoveryState(clearWindow: true);
    _androidAutoMoreMenuTimer?.cancel();
    _androidAutoMoreMenuTimer = null;
    _androidAutoContinueRefreshDebounce?.cancel();
    _androidAutoContinueRefreshDebounce = null;
    _queueIntentPersistenceTimer?.cancel();
    _queueIntentPersistenceTimer = null;
    _clearAutoQueueState();
    await _errorSubscription?.cancel();

    _errorSubscription = null;
    await _playerStateSubscription?.cancel();

    _playerStateSubscription = null;
    await _playerCurrentIndexSubscription?.cancel();

    _playerCurrentIndexSubscription = null;
    await _castSessionSubscription?.cancel();

    _castSessionSubscription = null;
    await _castMediaStatusSubscription?.cancel();

    _castMediaStatusSubscription = null;
    await _castPositionSubscription?.cancel();

    _castPositionSubscription = null;
    await casting.dispose();
    await _syncService.dispose();
    await _player.dispose();

    final narrationDirectory = _readerNarrationDirectory;

    if (narrationDirectory != null && await narrationDirectory.exists()) {
      await narrationDirectory.delete(recursive: true);
    }

    await mediaItemStream.close();
    await _playerControlStateSubject.close();
    await _volumeSubject.close();
    await _volumeBoostAvailableSubject.close();
    await _castControlActiveSubject.close();
    await _queueLengthSubject.close();
    await _queueSnapshotSubject.close();
    await _queueTransitionLoadingSubject.close();
    await _showPlayerSubject.close();
    await _lastPlayedMiniPlayerSnapshotSubject.close();
  }

  Map<int, double> _parseEqualizerBandGains(String? jsonString) {
    if (jsonString == null || jsonString.isEmpty) {
      return const {};
    }

    try {
      final Map<String, dynamic> decoded = json.decode(jsonString);

      return decoded.map((key, value) => MapEntry(int.parse(key), (value as num).toDouble()));
    } catch (e) {
      return const {};
    }
  }
}

@visibleForTesting
List<int> computeCompactActionIndices({required List<MediaControl> controls, required MediaControl playPauseControl}) {
  if (controls.isEmpty) {
    return const <int>[];
  }

  final compactActionIndices = <int>[];
  final playPauseIndex = controls.indexOf(playPauseControl);

  if (playPauseIndex >= 0) {
    compactActionIndices.add(playPauseIndex);
  }

  for (int i = 0; i < controls.length; i++) {
    if (compactActionIndices.length >= 3) {
      break;
    }

    if (i == playPauseIndex) {
      continue;
    }

    compactActionIndices.add(i);
  }

  compactActionIndices.sort();

  return compactActionIndices;
}
