import 'package:yaabsa/ui/theme/theme_selection.dart';
export 'package:yaabsa/ui/theme/theme_selection.dart';
import 'package:flutter/foundation.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/logger.dart';

class SettingKeys {
  static const String wearCoverBackground = 'wear_cover_background';
  static const String wearAmbientMetadata = 'wear_ambient_metadata';
  static const String wearItemProgress = 'wear_item_progress';
  static const String wearCoverGrid = 'wear_cover_grid';
  static const String wearFlatScrolling = 'wear_flat_scrolling';

  // Global Settings
  static const String changelogLastVersion = 'changelog_last_version';
  static const String changelogDisabled = 'changelog_disabled';
  static const String appThemeMode = 'app_theme_mode';
  static const String appThemePreset = 'app_theme_preset';
  static const String appThemeCustomRed = 'app_theme_custom_red';
  static const String appThemeCustomGreen = 'app_theme_custom_green';
  static const String appThemeCustomBlue = 'app_theme_custom_blue';
  static const String currentUserId = 'current_user_id';
  static const String appLogLevel = 'app_log_level';
  static const String desktopWindowState = 'desktop_window_state';
  static const String restartListeningSessionAtMidnight = 'restart_listening_session_at_midnight';
  static const String bufferSize = 'buffer_size';
  static const String keepScreenOn = 'keep_screen_on';
  static const String keepWebsocketConnectionInBackground = 'keep_websocket_connection_in_background';
  static const String lockMediaNotification = 'lock_media_notification';
  static const String mediaNotificationType = 'media_notification_type';
  static const String androidLiveUpdates = 'android_live_updates';
  static const String mediaNotificationPages = 'media_notification_pages';
  static const String showNotificationMoreButton = 'show_notification_more_button';
  static const String autoPlayLastPlayedOnLaunch = 'auto_play_last_played_on_launch';
  static const String showLastPlayedMiniPlayerAlways = 'show_last_played_mini_player_always';
  static const String language = 'language';
  static const String sidebarCollapsed = 'sidebar_collapsed';
  static const String mobileNavigationDrawer = 'mobile_navigation_drawer';
  static const String autoQueue = 'auto_queue';
  static const String autoQueueIncludeSeriesOutsideContext = 'auto_queue_include_series_outside_context';
  static const String queueIntent = 'queue_intent_v2';
  static const String sleepTimerExpireAction = 'sleep_timer_expire_action';
  static const String sleepTimerAutoRewindMinutes = 'sleep_timer_auto_rewind_minutes';
  static const String sleepTimerFadeOutEnabled = 'sleep_timer_fade_out_enabled';
  static const String sleepTimerAutoRestartEnabled = 'sleep_timer_auto_restart_enabled';
  static const String sleepTimerAutoRestartUseTimeRange = 'sleep_timer_auto_restart_use_time_range';
  static const String sleepTimerAutoRestartRangeStartMinutes = 'sleep_timer_auto_restart_range_start_minutes';
  static const String sleepTimerAutoRestartRangeEndMinutes = 'sleep_timer_auto_restart_range_end_minutes';
  static const String sleepTimerLastDurationMinutes = 'sleep_timer_last_duration_minutes';
  static const String sleepTimerAutoMode = 'sleep_timer_auto_mode';
  static const String sleepTimerAutoMinutes = 'sleep_timer_auto_minutes';
  static const String sleepTimerAutoChapters = 'sleep_timer_auto_chapters';
  static const String sleepTimerAutoRestartSuppressed = 'sleep_timer_auto_restart_suppressed';
  static const String sleepTimerShowMarker = 'sleep_timer_show_marker';
  static const String sleepTimerMarker = 'sleep_timer_marker';
  static const String smartRewindEnabled = 'smart_rewind_enabled';
  static const String smartRewindShortPauseThresholdSeconds = 'smart_rewind_short_pause_threshold_seconds';
  static const String smartRewindLongPauseThresholdSeconds = 'smart_rewind_long_pause_threshold_seconds';
  static const String smartRewindShortRewindSeconds = 'smart_rewind_short_rewind_seconds';
  static const String smartRewindMediumRewindSeconds = 'smart_rewind_medium_rewind_seconds';
  static const String smartRewindLongRewindSeconds = 'smart_rewind_long_rewind_seconds';
  static const String libraryGridScale = 'library_grid_scale';
  static const String refreshProgressOnAppResume = 'refresh_progress_on_app_resume';
  static const String autoResumeOnBluetoothConnection = 'auto_resume_on_bluetooth_connection';
  static const String audioAnnouncementMode = 'audio_announcement_mode';
  static const String restrictAutoResumeToSelectedBluetoothDevices =
      'restrict_auto_resume_to_selected_bluetooth_devices';
  static const String autoResumeBluetoothDeviceAddresses = 'auto_resume_bluetooth_device_addresses';
  static const String aaosOnDriveSyncProgress = 'aaos_on_drive_sync_progress';
  static const String aaosOnDriveRefreshProgress = 'aaos_on_drive_refresh_progress';
  static const String aaosOnDriveResumePlayback = 'aaos_on_drive_resume_playback';
  static const String aaosOnParkSyncProgress = 'aaos_on_park_sync_progress';
  static const String aaosOnParkPausePlayback = 'aaos_on_park_pause_playback';

  // User-Specific Settings
  static const String syncInterval = 'sync_interval';
  static const String startPlaybackFromLocalProgress = 'start_playback_from_local_progress';
  static const String syncOnlyOnWifi = 'sync_only_on_wifi';
  static const String sortSeriesAscending = 'sort_series_ascending';
  static const String collapseSeries = 'collapse_series';
  static const String rememberLibrarySort = 'remember_library_sort';
  static const String downloadPath = 'download_path';
  static const String homeBookViewPreferences = 'home_book_view_preferences';
  static const String homePodcastViewPreferences = 'home_podcast_view_preferences';
  static const String libraryViewSubtitlePreferences = 'library_view_subtitle_preferences';
  static const String seriesViewSubtitlePreferences = 'series_view_subtitle_preferences';
  static const String authorsViewSubtitlePreferences = 'authors_view_subtitle_preferences';
  static const String androidAutoLibrarySortDescending = 'android_auto_library_sort_descending';
  static const String androidAutoLibrarySortField = 'android_auto_library_sort_field';
  static const String androidAutoPodcastSortDescending = 'android_auto_podcast_sort_descending';
  static const String androidAutoPodcastSortField = 'android_auto_podcast_sort_field';
  static const String androidAutoGroupByLetters = 'android_auto_group_by_letters';
  static const String personalizedShelfShowPlayVisibleButton = 'personalized_shelf_show_play_visible_button';
  static const String showShuffleButton = 'show_shuffle_button';
  static const String personalizedShelfBookSectionsPreferences = 'personalized_shelf_book_sections_preferences';
  static const String personalizedShelfPodcastSectionsPreferences = 'personalized_shelf_podcast_sections_preferences';
  static const String pinnedShelfEntries = 'pinned_shelf_entries';
  static const String waitForSync = 'wait_for_sync';
  static const String progressPerChapter = 'progress_per_chapter';
  static const String serverManagementCollections = 'server_management_collections';
  static const String serverManagementDeleteItems = 'server_management_delete_items';
  static const String serverManagementEditItems = 'server_management_edit_items';
  static const String serverManagementEditChapters = 'server_management_edit_chapters';
  static const String serverManagementUploadItems = 'server_management_upload_items';
  static const String serverManagementAllowMatchesQuickMatches = 'server_management_allow_matches_quick_matches';
  static const String toolsRemoveAuthorsWithoutBooks = 'tools_remove_authors_without_books';
  static const String toolsForceMetadataRefresh = 'tools_force_metadata_refresh';
  static const String toolsMatchAudiobookChapters = 'tools_match_audiobook_chapters';
  static const String toolsSplitGenresTags = 'tools_split_genres_tags';
  static const String toolsRenameSeries = 'tools_rename_series';
  static const String toolsDeleteLongListeningSessions = 'tools_delete_long_listening_sessions';
  static const String externalWorkCompanionMode = 'external_work_companion_mode';
  static const String externalWorkCompanionBaseUrl = 'external_work_companion_base_url';
  static const String manualMatchLastConfiguration = 'manual_match_last_configuration';
  static const String shakeToResetSleepTimer = 'shake_to_reset_sleep_timer';
  static const String shakeToRewind = 'shake_to_rewind';
  static const String shakeSensitivity = 'shake_sensitivity';
  static const String shakeVibrate = 'shake_vibrate';

  static const String fastForwardInterval = 'fast_forward_interval';
  static const String rewindInterval = 'rewind_interval';

  static const String caching = 'caching';
  static const String boostLoading = 'boost_loading';
  static const String cacheRouteLibraries = 'cache_route_libraries';
  static const String cacheRouteLibraryById = 'cache_route_library_by_id';
  static const String cacheRouteLibraryItems = 'cache_route_library_items';
  static const String cacheRouteItemById = 'cache_route_item_by_id';
  static const String cacheRouteItemChild = 'cache_route_item_child';
  static const String cacheRouteLibraryFilterData = 'cache_route_library_filter_data';
  static const String cacheRouteLibrarySeries = 'cache_route_library_series';
  static const String cacheRoutePlaylists = 'cache_route_playlists';
  static const String cacheRouteCollections = 'cache_route_collections';
  static const String cacheRouteMe = 'cache_route_me';

  static const String playbackSpeed = 'playback_speed';
  static const String disableFdkAacDecoder = 'disable_fdk_aac_decoder';
  static const String enableIndexSeeking = 'enable_index_seeking';
  static const String playbackSpeedPerBook = 'playback_speed_per_book';
  static const String volume = 'volume';
  static const String skipSilence = 'skip_silence';
  static const String preventWordClipping = 'prevent_word_clipping';
  static const String equalizerEnabled = 'equalizer_enabled';
  static const String equalizerPreset = 'equalizer_preset';
  static const String equalizerBandGains = 'equalizer_band_gains';
  static const String playerSeekBarMode = 'player_seek_bar_mode';
  static const String playerSeekBarMarkerMode = 'player_seek_bar_marker_mode';
  static const String playerSeekBarShowChapterMarkers = 'player_seek_bar_show_chapter_markers';
  static const String playerLayoutConfig = 'player_layout_config';
  static const String playerLayoutMode = 'player_layout_mode';
  static const String playerLayoutModeExplicit = 'player_layout_mode_explicit';
  static const String playerAdaptivePreset = 'player_adaptive_preset';
  static const String playerCoverSize = 'player_cover_size';
  static const String playerImmersiveColors = 'player_immersive_colors';
  static const String fullPlayerTransportMode = 'full_player_transport_mode';
  static const String miniPlayerTransportMode = 'mini_player_transport_mode';
  static const String fullPlayerActions = 'full_player_actions';
  static const String mobilePlayerLeftAction = 'mobile_player_left_action';
  static const String mobilePlayerRightAction = 'mobile_player_right_action';
  static const String miniPlayerActions = 'mini_player_actions';
  static const String lastPlayedQueueItem = 'last_played_queue_item';
  static const String lastPlayedMiniPlayerSnapshot = 'last_played_mini_player_snapshot';
  static const String podcastEpisodeProgressFilter = 'podcast_episode_progress_filter';

  static const String subtitlesEnabled = 'subtitles_enabled';
  static const String subtitleSpeakerHighlighting = 'subtitle_speaker_highlighting';
  static const String subtitleReadAlong = 'subtitle_read_along';
  static const String checkForServerUpdates = 'check_for_server_updates';
  static const String dismissedUpdateServerVersion = 'dismissed_update_server_version';
  static const String latestServerVersion = 'latest_server_version';
  static const String nextServerVersionCheckAllowed = 'next_server_version_check_allowed';
  static const String playerShowRemainingTime = 'player_show_remaining_time';
  static const String playerScaleRemainingTime = 'player_scale_remaining_time';
  static const String playerScaleElapsedTime = 'player_scale_elapsed_time';
  static const String playerChapterTimelineAtBottom = 'player_chapter_timeline_at_bottom';
  static const String playerDragOnlySeeking = 'player_drag_only_seeking';
  static const String podcastEpisodeSortMode = 'podcast_episode_sort_mode';
  static const String readerElevenLabsModel = 'reader_elevenlabs_model';
  static const String readerElevenLabsLanguage = 'reader_elevenlabs_language';
  static const String readerElevenLabsVoiceId = 'reader_elevenlabs_voice_id';
  static const String readerElevenLabsKeyRevision = 'reader_elevenlabs_key_revision';
  static const String readerTtsEngine = 'reader_tts_engine';
  static const String readerFontFamily = 'reader_font_family';
  static const String readerTextAlignment = 'reader_text_alignment';
  static const String readerLetterSpacing = 'reader_letter_spacing';
  static const String readerTheme = 'reader_theme';
  static const String readerFontSizeMultiplier = 'reader_font_size_multiplier';
  static const String readerLineHeight = 'reader_line_height';
  static const String readerPageMargin = 'reader_page_margin';
  static const String readerPageWidth = 'reader_page_width';
  static const String readerLayout = 'reader_layout';
  static const String readerHideMiniPlayer = 'reader_hide_mini_player';
  static const String readerStartSession = 'reader_start_session';
  static const String readerPendingProgress = 'reader_pending_progress';
  static const String readerTtsRate = 'reader_tts_rate';
  static const String readerTtsVoice = 'reader_tts_voice';
  static const String readerTtsLanguage = 'reader_tts_language';
  static const String loopMode = 'loop_mode';
  static const String mixQueue = 'mix_queue';
  static const String showPlayerLoopShuffle = 'show_player_loop_shuffle';
  static const String showSkipInsteadOfFastForward = 'show_skip_instead_of_fast_forward';
  static const String desktopSkipControlsSeek = 'desktop_skip_controls_seek';
  static const String downloadAllAudioFiles = 'download_all_audio_files';
  static const String downloadTypePreference = 'download_type_preference';
  static const String downloadOnlyOnWifi = 'download_only_on_wifi';
  static const String downloadMaxParallel = 'download_max_parallel';

  static const String authReauthenticationReason = 'auth_reauthentication_reason';
  static const String defaultMediaLowercaseMigrated = 'default_media_lowercase_migrated_v1';
  static const String downloadRecoveryIgnored = 'download_recovery_ignored';
}

bool get _defaultEnableOnDesktop {
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
    case TargetPlatform.iOS:
      return false;
    case TargetPlatform.fuchsia:
    case TargetPlatform.linux:
    case TargetPlatform.macOS:
    case TargetPlatform.windows:
      return true;
  }
}

bool get _defaultEnableOnMobile => !_defaultEnableOnDesktop;

final defaultSettings = {
  SettingKeys.wearFlatScrolling: false,
  SettingKeys.appThemeMode: AppThemeMode.dark.toString(),
  SettingKeys.appThemePreset: AppThemePreset.yaabsa.toString(),
  SettingKeys.appThemeCustomRed: 15,
  SettingKeys.appThemeCustomGreen: 118,
  SettingKeys.appThemeCustomBlue: 110,
  SettingKeys.currentUserId: null,
  SettingKeys.appLogLevel: InfoLevel.warning.toString(),
  SettingKeys.desktopWindowState: '',
  SettingKeys.bufferSize: 5 * 1024 * 1024,
  SettingKeys.keepWebsocketConnectionInBackground: !_defaultEnableOnMobile,
  SettingKeys.lockMediaNotification: false,
  SettingKeys.mediaNotificationType: MediaNotificationType.full.name,
  SettingKeys.androidLiveUpdates: AndroidLiveUpdateMode.off.name,
  SettingKeys.mediaNotificationPages: '[["rewind", "fastForward", "speed", "stop"]]',
  SettingKeys.showNotificationMoreButton: false,
  SettingKeys.autoPlayLastPlayedOnLaunch: false,
  SettingKeys.showLastPlayedMiniPlayerAlways: false,
  SettingKeys.keepScreenOn: _defaultEnableOnDesktop,
  SettingKeys.language: 'system',
  SettingKeys.sidebarCollapsed: false,
  SettingKeys.mobileNavigationDrawer: false,
  SettingKeys.autoQueue: true,
  SettingKeys.autoQueueIncludeSeriesOutsideContext: false,
  SettingKeys.queueIntent: null,
  SettingKeys.sleepTimerExpireAction: SleepTimerExpireAction.pause.name,
  SettingKeys.sleepTimerAutoRewindMinutes: 0,
  SettingKeys.sleepTimerFadeOutEnabled: true,
  SettingKeys.sleepTimerAutoRestartEnabled: false,
  SettingKeys.sleepTimerAutoRestartUseTimeRange: false,
  SettingKeys.sleepTimerAutoRestartRangeStartMinutes: 21 * 60,
  SettingKeys.sleepTimerAutoRestartRangeEndMinutes: 7 * 60,
  SettingKeys.sleepTimerLastDurationMinutes: 30,
  SettingKeys.sleepTimerAutoMode: 'minutes',
  SettingKeys.sleepTimerAutoMinutes: 0,
  SettingKeys.sleepTimerAutoChapters: 1,
  SettingKeys.sleepTimerAutoRestartSuppressed: false,
  SettingKeys.sleepTimerShowMarker: false,
  SettingKeys.sleepTimerMarker: '',
  SettingKeys.smartRewindEnabled: false,
  SettingKeys.smartRewindShortPauseThresholdSeconds: 60,
  SettingKeys.smartRewindLongPauseThresholdSeconds: 900,
  SettingKeys.smartRewindShortRewindSeconds: 5,
  SettingKeys.smartRewindMediumRewindSeconds: 30,
  SettingKeys.smartRewindLongRewindSeconds: 60,
  SettingKeys.libraryGridScale: 1.0,
  SettingKeys.refreshProgressOnAppResume: false,
  SettingKeys.autoResumeOnBluetoothConnection: false,
  SettingKeys.audioAnnouncementMode: 'duck',
  SettingKeys.restrictAutoResumeToSelectedBluetoothDevices: false,
  SettingKeys.autoResumeBluetoothDeviceAddresses: '[]',
  SettingKeys.aaosOnDriveSyncProgress: false,
  SettingKeys.aaosOnDriveRefreshProgress: false,
  SettingKeys.aaosOnDriveResumePlayback: false,
  SettingKeys.aaosOnParkSyncProgress: false,
  SettingKeys.aaosOnParkPausePlayback: false,

  SettingKeys.syncInterval: 10,
  SettingKeys.startPlaybackFromLocalProgress: false,
  SettingKeys.restartListeningSessionAtMidnight: true,
  SettingKeys.syncOnlyOnWifi: false,
  SettingKeys.sortSeriesAscending: false,
  SettingKeys.collapseSeries: false,
  SettingKeys.rememberLibrarySort: false,
  SettingKeys.downloadPath: null,
  SettingKeys.homeBookViewPreferences: '{"default":"shelf","order":["shelf","library","collections","playlists","series","authors","narrators"],"hidden":[]}',
  SettingKeys.homePodcastViewPreferences:
      '{"default":"shelf","order":["shelf","latestEpisodes","library","collections","playlists"],"hidden":[]}',
  SettingKeys.libraryViewSubtitlePreferences: '{"mode":"sort","fields":[]}',
  SettingKeys.seriesViewSubtitlePreferences: '{"mode":"sort","fields":[]}',
  SettingKeys.authorsViewSubtitlePreferences: '{"mode":"sort","fields":[]}',
  SettingKeys.androidAutoLibrarySortDescending: false,
  SettingKeys.androidAutoLibrarySortField: 'title',
  SettingKeys.androidAutoPodcastSortDescending: true,
  SettingKeys.androidAutoPodcastSortField: 'added',
  SettingKeys.androidAutoGroupByLetters: true,
  SettingKeys.personalizedShelfShowPlayVisibleButton: false,
  SettingKeys.showShuffleButton: false,
  SettingKeys.personalizedShelfBookSectionsPreferences: '{"order":["pinned","continue-listening","continue-series","downloads","recently-added","discover","listen-again","recent-series","newest-authors"],"hidden":["pinned","newest-episodes"]}',
  SettingKeys.personalizedShelfPodcastSectionsPreferences: '{"order":["pinned","continue-listening","newest-episodes","downloads","listen-again","recently-added","discover"],"hidden":["pinned"]}',
  SettingKeys.pinnedShelfEntries: '{}',
  SettingKeys.waitForSync: true,
  SettingKeys.progressPerChapter: false,
  SettingKeys.serverManagementCollections: true,
  SettingKeys.serverManagementDeleteItems: false,
  SettingKeys.serverManagementEditItems: false,
  SettingKeys.serverManagementEditChapters: true,
  SettingKeys.serverManagementUploadItems: false,
  SettingKeys.serverManagementAllowMatchesQuickMatches: false,
  SettingKeys.toolsRemoveAuthorsWithoutBooks: false,
  SettingKeys.toolsForceMetadataRefresh: false,
  SettingKeys.toolsMatchAudiobookChapters: false,
  SettingKeys.toolsSplitGenresTags: false,
  SettingKeys.toolsRenameSeries: false,
  SettingKeys.toolsDeleteLongListeningSessions: false,
  SettingKeys.externalWorkCompanionMode: 'off',
  SettingKeys.externalWorkCompanionBaseUrl: 'https://meta.audiosilo.app',
  SettingKeys.manualMatchLastConfiguration: '',
  SettingKeys.shakeToResetSleepTimer: true,
  SettingKeys.shakeToRewind: false,
  SettingKeys.shakeSensitivity: 2.0,
  SettingKeys.shakeVibrate: true,
  SettingKeys.fastForwardInterval: 10,
  SettingKeys.rewindInterval: 10,

  SettingKeys.caching: true,
  SettingKeys.boostLoading: true,
  SettingKeys.cacheRouteLibraries: true,
  SettingKeys.cacheRouteLibraryById: true,
  SettingKeys.cacheRouteLibraryItems: true,
  SettingKeys.cacheRouteItemById: true,
  SettingKeys.cacheRouteItemChild: true,
  SettingKeys.cacheRouteLibraryFilterData: true,
  SettingKeys.cacheRouteLibrarySeries: true,
  SettingKeys.cacheRoutePlaylists: true,
  SettingKeys.cacheRouteCollections: true,
  SettingKeys.cacheRouteMe: false,

  SettingKeys.playbackSpeed: 1.0,
  SettingKeys.disableFdkAacDecoder: false,
  SettingKeys.enableIndexSeeking: false,
  SettingKeys.playbackSpeedPerBook: false,
  SettingKeys.volume: 1.0,
  SettingKeys.skipSilence: false,
  SettingKeys.preventWordClipping: 'off',
  SettingKeys.equalizerEnabled: false,
  SettingKeys.equalizerPreset: 'Flat',
  SettingKeys.equalizerBandGains: '{}',
  SettingKeys.playerSeekBarMode: PlayerSeekBarMode.full.name,
  SettingKeys.playerSeekBarMarkerMode: SeekBarMarkerMode.both.name,
  SettingKeys.playerSeekBarShowChapterMarkers: true,
  SettingKeys.playerLayoutConfig: '',
  SettingKeys.playerLayoutMode: '',
  SettingKeys.playerLayoutModeExplicit: false,
  SettingKeys.playerAdaptivePreset: 'full',
  SettingKeys.playerCoverSize: 'automatic',
  SettingKeys.playerImmersiveColors: true,
  SettingKeys.fullPlayerTransportMode: 'both',
  SettingKeys.miniPlayerTransportMode: 'both',
  SettingKeys.fullPlayerActions: 'speed,bookmarks,chapter,volume,sleepTimer,queue',
  SettingKeys.mobilePlayerLeftAction: 'speed',
  SettingKeys.mobilePlayerRightAction: 'sleepTimer',
  SettingKeys.miniPlayerActions: 'speed,sleepTimer',
  SettingKeys.podcastEpisodeProgressFilter: 'all',
  SettingKeys.subtitlesEnabled: false,
  SettingKeys.subtitleSpeakerHighlighting: true,
  SettingKeys.subtitleReadAlong: true,
  SettingKeys.checkForServerUpdates: false,
  SettingKeys.latestServerVersion: '',
  SettingKeys.nextServerVersionCheckAllowed: 0,
  SettingKeys.playerShowRemainingTime: false,
  SettingKeys.playerScaleRemainingTime: false,
  SettingKeys.playerScaleElapsedTime: false,
  SettingKeys.playerChapterTimelineAtBottom: false,
  SettingKeys.playerDragOnlySeeking: false,
  SettingKeys.readerElevenLabsModel: 'eleven_flash_v2_5',
  SettingKeys.readerElevenLabsLanguage: '',
  SettingKeys.readerElevenLabsVoiceId: '',
  SettingKeys.readerElevenLabsKeyRevision: 0,
  SettingKeys.readerTtsEngine: 'system',
  SettingKeys.readerFontFamily: 'publisher',
  SettingKeys.readerTextAlignment: 'publisher',
  SettingKeys.readerLetterSpacing: 0.0,
  SettingKeys.readerTheme: 'sepia',
  SettingKeys.readerFontSizeMultiplier: 1.0,
  SettingKeys.readerLineHeight: 1.5,
  SettingKeys.readerPageMargin: 32.0,
  SettingKeys.readerPageWidth: 720.0,
  SettingKeys.readerLayout: 'paginated_2',
  SettingKeys.readerHideMiniPlayer: false,
  SettingKeys.readerStartSession: false,
  SettingKeys.readerTtsRate: 1.0,
  SettingKeys.readerTtsVoice: '',
  SettingKeys.readerTtsLanguage: 'en-US',
  SettingKeys.loopMode: 'off',
  SettingKeys.mixQueue: false,
  SettingKeys.showPlayerLoopShuffle: 'music_only',
  SettingKeys.showSkipInsteadOfFastForward: false,
  SettingKeys.desktopSkipControlsSeek: false,
  SettingKeys.downloadAllAudioFiles: false,
  SettingKeys.downloadTypePreference: 'askEveryTime',
  SettingKeys.downloadOnlyOnWifi: true,
  SettingKeys.downloadMaxParallel: 3,
};

enum SleepTimerExpireAction {
  stop,
  pause;

  static SleepTimerExpireAction fromSettingValue(String? value) {
    if (value == null || value.trim().isEmpty) {
      return SleepTimerExpireAction.stop;
    }

    final normalized = value.trim().toLowerCase();

    for (final action in SleepTimerExpireAction.values) {
      if (action.name == normalized) {
        return action;
      }
    }

    if (normalized.startsWith('sleeptimerexpireaction.')) {
      final suffix = normalized.split('.').last;

      for (final action in SleepTimerExpireAction.values) {
        if (action.name == suffix) {
          return action;
        }
      }
    }

    return SleepTimerExpireAction.stop;
  }

  String get label {
    final l10n = currentAppLocalizations();
    switch (this) {
      case SleepTimerExpireAction.stop:
        return l10n.sleepTimerStopPlayback;
      case SleepTimerExpireAction.pause:
        return l10n.optionPausePlayback;
    }
  }
}

enum PlayerSeekBarMode {
  chapter,
  full,
  both;

  static PlayerSeekBarMode fromSettingValue(String? value) {
    if (value == null || value.trim().isEmpty) {
      return PlayerSeekBarMode.full;
    }

    final normalized = value.trim().toLowerCase();

    for (final mode in PlayerSeekBarMode.values) {
      if (mode.name == normalized) {
        return mode;
      }
    }

    if (normalized.startsWith('playerseekbarmode.')) {
      final suffix = normalized.split('.').last;

      for (final mode in PlayerSeekBarMode.values) {
        if (mode.name == suffix) {
          return mode;
        }
      }
    }

    for (final mode in PlayerSeekBarMode.values) {
      if (mode.label.toLowerCase() == normalized) {
        return mode;
      }
    }

    for (final mode in PlayerSeekBarMode.values) {
      if (mode.name == value) {
        return mode;
      }
    }

    return PlayerSeekBarMode.full;
  }

  String get label {
    final l10n = currentAppLocalizations();
    switch (this) {
      case PlayerSeekBarMode.chapter:
        return l10n.fieldChapter;
      case PlayerSeekBarMode.full:
        return l10n.playbackFullTimeline;
      case PlayerSeekBarMode.both:
        return l10n.optionBoth;
    }
  }
}

enum SeekBarMarkerMode {
  none,
  chapters,
  bookmarks,
  both;

  static SeekBarMarkerMode fromSettingValue(String? value) {
    if (value == null || value.trim().isEmpty) {
      return SeekBarMarkerMode.both;
    }

    final normalized = value.trim().toLowerCase();

    for (final mode in SeekBarMarkerMode.values) {
      if (mode.name == normalized) {
        return mode;
      }
    }

    if (normalized.startsWith('seekbarmarkermode.')) {
      final suffix = normalized.split('.').last;

      for (final mode in SeekBarMarkerMode.values) {
        if (mode.name == suffix) {
          return mode;
        }
      }
    }

    if (normalized == 'true') {
      return SeekBarMarkerMode.chapters;
    }
    if (normalized == 'false') {
      return SeekBarMarkerMode.none;
    }

    for (final mode in SeekBarMarkerMode.values) {
      if (mode.label.toLowerCase() == normalized) {
        return mode;
      }
    }

    return SeekBarMarkerMode.both;
  }

  bool get showChapterMarkers {
    return this == SeekBarMarkerMode.chapters || this == SeekBarMarkerMode.both;
  }

  bool get showBookmarks {
    return this == SeekBarMarkerMode.bookmarks || this == SeekBarMarkerMode.both;
  }

  String get label {
    final l10n = currentAppLocalizations();
    switch (this) {
      case SeekBarMarkerMode.none:
        return l10n.optionNone;
      case SeekBarMarkerMode.chapters:
        return l10n.seekBarMarkersChapters;
      case SeekBarMarkerMode.bookmarks:
        return l10n.seekBarMarkersBookmarks;
      case SeekBarMarkerMode.both:
        return l10n.seekBarMarkersBoth;
    }
  }
}

enum MediaNotificationType {
  full,
  chapter;

  static MediaNotificationType fromSettingValue(String? value) {
    if (value == null || value.trim().isEmpty) {
      return MediaNotificationType.full;
    }

    final normalized = value.trim().toLowerCase();

    for (final mode in MediaNotificationType.values) {
      if (mode.name == normalized) {
        return mode;
      }
    }

    if (normalized.startsWith('medianotificationtype.')) {
      final suffix = normalized.split('.').last;

      for (final mode in MediaNotificationType.values) {
        if (mode.name == suffix) {
          return mode;
        }
      }
    }

    for (final mode in MediaNotificationType.values) {
      if (mode.label.toLowerCase() == normalized) {
        return mode;
      }
    }

    for (final mode in MediaNotificationType.values) {
      if (mode.name == value) {
        return mode;
      }
    }

    return MediaNotificationType.full;
  }

  String get label {
    final l10n = currentAppLocalizations();
    switch (this) {
      case MediaNotificationType.full:
        return l10n.playbackFullTimeline;
      case MediaNotificationType.chapter:
        return l10n.fieldChapter;
    }
  }
}

enum AndroidLiveUpdateMode {
  off,
  currentTime,
  remainingTime,
  sleepTimer,
  progressPercentage;

  String get label {
    final l10n = currentAppLocalizations();
    switch (this) {
      case AndroidLiveUpdateMode.off:
        return l10n.statusOff;
      case AndroidLiveUpdateMode.currentTime:
        return l10n.liveUpdateCurrentTime;
      case AndroidLiveUpdateMode.remainingTime:
        return l10n.liveUpdateRemainingTime;
      case AndroidLiveUpdateMode.sleepTimer:
        return l10n.liveUpdateSleepTimer;
      case AndroidLiveUpdateMode.progressPercentage:
        return l10n.liveUpdateProgressPercentage;
    }
  }

  static AndroidLiveUpdateMode fromSettingValue(String? value) {
    return values.where((mode) => mode.name == value).firstOrNull ?? off;
  }
}
