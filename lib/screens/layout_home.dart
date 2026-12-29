import 'package:yaabsa/features/upload/upload_page.dart';
import 'package:yaabsa/features/library/library_facet_selection.dart';
import 'package:yaabsa/features/library/tools/shelf_icons.dart';
import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';

import 'dart:async';

import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';

import 'package:yaabsa/components/common/desktop_page_shortcuts.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/screens/automotive/aaos_settings_scaffold.dart';
import 'package:yaabsa/screens/main/downloads.dart';
import 'package:yaabsa/components/common/loading_view.dart';
import 'package:yaabsa/components/common/top_edge_fade.dart';
import 'package:yaabsa/screens/main/collection_view.dart';
import 'package:yaabsa/screens/main/folders_view.dart';
import 'package:yaabsa/screens/main/authors_view.dart';
import 'package:yaabsa/screens/layout_home/layout_home_app_bars.dart';
import 'package:yaabsa/screens/layout_home/layout_home_mobile_nav_bar.dart';
import 'package:yaabsa/screens/layout_home/layout_home_sidebar.dart';
import 'package:yaabsa/screens/layout_home/navigation_item_config.dart';
import 'package:yaabsa/screens/main/library_view.dart';
import 'package:yaabsa/screens/main/latest_episodes_view.dart';
import 'package:yaabsa/screens/main/narrators_view.dart';
import 'package:yaabsa/screens/main/personalized_view.dart';
import 'package:yaabsa/screens/main/playlist_view.dart';
import 'package:yaabsa/screens/main/podcast_add_view.dart';
import 'package:yaabsa/screens/main/search_view.dart';
import 'package:yaabsa/screens/main/series_view.dart';
import 'package:yaabsa/screens/main/stats_view.dart';
import 'package:yaabsa/screens/player/play_bar.dart';
import 'package:yaabsa/screens/settings/settings_screen.dart';
import 'package:yaabsa/components/common/server_update_warning.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/multi_select_app_bar_provider.dart';
import 'package:yaabsa/provider/core/server_update_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/home_navigation_preferences.dart';
import 'package:yaabsa/util/server_management_preferences.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:yaabsa/util/aaos_service.dart';
import 'package:yaabsa/util/library_shortcuts.dart';
import 'package:yaabsa/util/router.dart';

enum _PageSource { internal, child }

class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(title, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
      ),
    );
  }
}

class LayoutHome extends ConsumerStatefulWidget {
  const LayoutHome({super.key, this.child});

  static const String openUploadQueryKey = 'openUpload';
  static const String openUploadQueryValue = '1';
  static const String uploadIntentQueryKey = 'uploadIntent';

  final Widget? child;

  static String uploadModeLocation({String tab = 'settings'}) {
    final intent = DateTime.now().microsecondsSinceEpoch.toString();
    return Uri(
      path: '/',
      queryParameters: {
        'tab': tab,
        'intent': intent,
        openUploadQueryKey: openUploadQueryValue,
        uploadIntentQueryKey: intent,
      },
    ).toString();
  }

  @override
  ConsumerState<LayoutHome> createState() => _LayoutHomeState();
}

class _LayoutHomeState extends ConsumerState<LayoutHome> {
  int _selectedIndex = -1;
  String? _lastSelectedLabel;
  String? _lastConsumedTabIntent;
  String? _lastConsumedUploadIntent;
  _PageSource _currentlyDisplayedPageSource = _PageSource.internal;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode(debugLabel: 'library-search');
  final GlobalKey<ScaffoldState> _mobileScaffoldKey = GlobalKey<ScaffoldState>();
  Timer? _searchDebounce;
  int _searchFocusRevision = 0;
  String _searchQuery = '';
  int? _searchLimit = 5;
  bool _isMobileSearchExpanded = false;
  bool _isSidebarCollapsed = false;
  bool _isUploadPageVisible = false;
  bool _isUploadInProgress = false;
  bool _didRequestAaosMediaCenterLaunch = false;
  bool _aaosMediaCenterLaunchFailed = false;

  // expose the current home without duplicating search or upload state
  @override
  void initState() {
    super.initState();
    libraryShortcuts.attachHome(this, (canLeave: _canOpenLibraryShortcut, reset: _resetForLibraryShortcut));
    _currentlyDisplayedPageSource = _pageSourceFor(widget.child);

    final settings = containerRef.read(settingsManagerProvider.notifier);
    _isSidebarCollapsed = settings.getGlobalSetting<bool>(SettingKeys.sidebarCollapsed);
  }

  // only detach the home that registered these callbacks
  @override
  void dispose() {
    libraryShortcuts.detachHome(this);
    _searchDebounce?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(LayoutHome oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.child != oldWidget.child) {
      _currentlyDisplayedPageSource = _pageSourceFor(widget.child);
    }
  }

  _PageSource _pageSourceFor(Widget? child) => child == null ? _PageSource.internal : _PageSource.child;

  List<NavigationItemConfig> _visibleAdvancedMenuItems() {
    final l10n = context.l10n;
    final capabilities = ref.read(effectiveCapabilitiesProvider);

    return [
      NavigationItemConfig(icon: Icons.download, label: l10n.navDownloads, page: const Downloads()),
      if (capabilities.canOpenStats)
        NavigationItemConfig(icon: Icons.bar_chart_rounded, label: l10n.navStats, page: StatsView()),
      NavigationItemConfig(icon: Icons.settings, label: l10n.navSettings, page: MainSettingsScreen()),
    ];
  }

  HomeNavigationPreferences _resolvePrimaryPreferences({required String? userId, required String? libraryMediaType}) {
    final mediaType = HomeLibraryMediaType.fromLibraryMediaType(libraryMediaType);
    if (userId == null) {
      return HomeNavigationPreferencesCodec.defaultsFor(mediaType);
    }

    final settingKey = HomeNavigationPreferencesCodec.settingKeyFor(mediaType);
    final encodedDefault = HomeNavigationPreferencesCodec.defaultEncodedFor(mediaType);

    final rawSettingValue = ref
        .read(settingsManagerProvider.notifier)
        .getUserSetting<String>(userId, settingKey, defaultValue: encodedDefault);

    return HomeNavigationPreferencesCodec.decode(rawSettingValue, mediaType);
  }

  bool _isPrimaryViewAllowed(HomePrimaryView view, EffectiveCapabilities capabilities, {required bool isAdminUser}) {
    switch (view) {
      case HomePrimaryView.shelf:
        return capabilities.canShowPersonalizedShelves;
      case HomePrimaryView.library:
        return capabilities.canBrowseLibrary;
      case HomePrimaryView.latestEpisodes:
        return capabilities.canShowLatestEpisodes;
      case HomePrimaryView.podcastAdd:
        return isAdminUser && capabilities.canAddPodcasts;
      case HomePrimaryView.collections:
        return capabilities.canShowCollections;
      case HomePrimaryView.playlists:
        return capabilities.canShowPlaylists;
      case HomePrimaryView.series:
        return capabilities.canShowSeries;
      case HomePrimaryView.authors:
        return capabilities.canShowAuthors;
      case HomePrimaryView.narrators:
        return capabilities.canShowNarrators;
      case HomePrimaryView.folders:
        return capabilities.featureGate(BackendFeature.filesystemBrowse).isAllowed;
    }
  }

  List<NavigationItemConfig> _visiblePrimaryItems({
    required HomeNavigationPreferences preferences,
    required bool isAdminUser,
  }) {
    final l10n = context.l10n;
    final capabilities = ref.read(effectiveCapabilitiesProvider);
    final views = <HomePrimaryView>[];
    for (final view in preferences.visibleViews) {
      if (!_isPrimaryViewAllowed(view, capabilities, isAdminUser: isAdminUser)) {
        continue;
      }
      views.add(view);
    }

    if (views.isEmpty) {
      views.add(HomePrimaryView.library);
    }

    final items = views.map(_navigationItemForPrimaryView).toList();
    final selectedLibrary = ref.read(selectedLibraryProvider);
    final canFilterIssues = capabilities.backend.browse.supportsIssuesFilter;
    final issueCount = (selectedLibrary == null || !canFilterIssues)
        ? 0
        : ref.read(libraryFilterDataProvider(selectedLibrary.id)).value?.numIssues ?? 0;
    if (canFilterIssues && (issueCount > 0 || (_lastSelectedLabel == l10n.navIssues && selectedLibrary != null))) {
      items.add(
        NavigationItemConfig(
          icon: Icons.warning_amber_rounded,
          label: l10n.navIssues,
          badgeCount: issueCount,
          page: const LibraryView(key: ValueKey('issues'), initialFilter: 'issues'),
        ),
      );
    }

    return items;
  }

  NavigationItemConfig _navigationItemForPrimaryView(HomePrimaryView view) {
    return NavigationItemConfig(icon: view.icon, label: view.label, page: _pageForPrimaryView(view));
  }

  Widget _pageForPrimaryView(HomePrimaryView view) {
    switch (view) {
      case HomePrimaryView.shelf:
        return const PersonalizedView();
      case HomePrimaryView.latestEpisodes:
        return const LatestEpisodesView();
      case HomePrimaryView.library:
        return const LibraryView(usePrimaryQuery: true);
      case HomePrimaryView.podcastAdd:
        return const PodcastAddView();
      case HomePrimaryView.collections:
        return const CollectionView();
      case HomePrimaryView.playlists:
        return const PlaylistView();
      case HomePrimaryView.series:
        return const SeriesView();
      case HomePrimaryView.authors:
        return const AuthorsView();
      case HomePrimaryView.narrators:
        return const NarratorsView();
      case HomePrimaryView.folders:
        return const FoldersView();
    }
  }

  int _defaultPrimaryIndex(List<NavigationItemConfig> primaryItems, HomeNavigationPreferences primaryPreferences) {
    final mappedDefaultIndex = primaryItems.indexWhere((item) => item.label == primaryPreferences.defaultView.label);
    if (mappedDefaultIndex >= 0) {
      return mappedDefaultIndex;
    }

    if (primaryItems.isNotEmpty) {
      return 0;
    }

    return -1;
  }

  Widget _resolveCurrentContent(
    int selectedIndex,
    List<NavigationItemConfig> primaryItems,
    List<NavigationItemConfig> advancedMenuItems,
  ) {
    if (_currentlyDisplayedPageSource == _PageSource.child && widget.child != null) {
      return widget.child!;
    }
    if (_searchQuery.isNotEmpty) {
      return SearchView(query: _searchQuery, limit: _searchLimit);
    }
    if (selectedIndex < primaryItems.length) {
      return primaryItems[selectedIndex].page;
    }

    final advancedIndex = selectedIndex - primaryItems.length;
    if (advancedIndex >= 0 && advancedIndex < advancedMenuItems.length) {
      return advancedMenuItems[advancedIndex].page;
    }

    return primaryItems.first.page;
  }

  bool _supportsFloatingMobileBar(Widget content, Uri uri) {
    if (identical(content, widget.child)) {
      return switch (uri.pathSegments) {
        [
          'shelf' ||
              'library' ||
              'collections' ||
              'playlists' ||
              'series' ||
              'authors' ||
              'narrators' ||
              'latest-episodes' ||
              'downloads' ||
              'stats' ||
              'search' ||
              'sessions',
        ] =>
          true,
        ['item' || 'author' || 'narrator' || 'collection' || 'playlist' || 'series', _] => true,
        ['downloads', 'recover'] => true,
        _ => false,
      };
    }

    return switch (content) {
      PersonalizedView() ||
      LibraryView() ||
      CollectionView() ||
      PlaylistView() ||
      SeriesView() ||
      AuthorsView() ||
      NarratorsView() ||
      FoldersView() ||
      LatestEpisodesView() ||
      Downloads() ||
      StatsView() ||
      SearchView() ||
      PodcastAddView() ||
      MainSettingsScreen() => true,
      _ => false,
    };
  }

  bool _isAdminType(String? userType) {
    final normalized = (userType ?? '').trim().toLowerCase();
    return normalized == 'admin' || normalized == 'root';
  }

  bool _hasPinnedBrowseHeader(Widget content, Uri uri) {
    if (identical(content, widget.child)) {
      return switch (uri.pathSegments) {
        ['library' || 'collections' || 'playlists' || 'series' || 'authors'] => true,
        _ => false,
      };
    }

    return switch (content) {
      LibraryView(toolbarTitle: null) || CollectionView() || PlaylistView() || SeriesView() || AuthorsView() => true,
      _ => false,
    };
  }

  SidebarVariant _sidebarVariantFor({required bool isTablet, required bool isCollapsed}) {
    if (isCollapsed) {
      return SidebarVariant.collapsed;
    }
    return isTablet ? SidebarVariant.tabletExpanded : SidebarVariant.desktopExpanded;
  }

  void _onAppBarItemTapped(int index) {
    unawaited(_onAppBarItemTappedAsync(index));
  }

  Future<void> _onAppBarItemTappedAsync(int index) async {
    final canLeaveUploadPage = await _confirmLeaveUploadPageIfNeeded();
    if (!canLeaveUploadPage) {
      return;
    }

    final selectedLibrary = ref.read(selectedLibraryProvider);
    final currentUser = ref.read(currentUserProvider).value;
    final primaryPreferences = _resolvePrimaryPreferences(
      userId: currentUser?.id,
      libraryMediaType: selectedLibrary?.legacyMediaType,
    );
    final primaryItems = _visiblePrimaryItems(
      preferences: primaryPreferences,
      isAdminUser: _isAdminType(currentUser?.type),
    );
    final advancedItems = _visibleAdvancedMenuItems();
    final combined = <NavigationItemConfig>[...primaryItems, ...advancedItems];

    if (index < 0 || index >= combined.length) {
      return;
    }

    final label = combined[index].label;

    final tabIntent = index < primaryItems.length
        ? (HomePrimaryView.fromLabel(label)?.tabIntent ?? _tabIntentForLabel(label))
        : _tabIntentForLabel(label);

    _selectHomeTab(tabIntent, index: index, label: label);
  }

  Future<void> _openShelf(String shelfId) async {
    final canLeave = await _confirmLeaveUploadPageIfNeeded();
    if (!mounted || !canLeave) {
      return;
    }

    _selectHomeTab(HomePrimaryView.library.tabIntent, shelfId: shelfId);
  }

  void _selectHomeTab(String tabIntent, {int? index, String? label, String? shelfId}) {
    _searchDebounce?.cancel();
    setState(() {
      _selectedIndex = index ?? -1;
      _lastSelectedLabel = label;
      _currentlyDisplayedPageSource = _PageSource.internal;
      _searchQuery = '';
      _searchLimit = 5;
      _searchController.clear();
      _isMobileSearchExpanded = false;
      _isUploadPageVisible = false;
      _isUploadInProgress = false;
    });

    _syncRouteToTab(tabIntent, shelfId: shelfId);
  }

  String _tabIntentForLabel(String label) {
    final l10n = context.l10n;
    final mappedPrimaryView = HomePrimaryView.fromLabel(label);
    if (mappedPrimaryView != null) {
      return mappedPrimaryView.tabIntent;
    }

    return switch (label) {
      _ when label == l10n.navDownloads => 'downloads',
      _ when label == l10n.navStats => 'stats',
      _ when label == l10n.navSettings => 'settings',
      _ when label == l10n.navIssues => 'issues',
      _ => 'shelf',
    };
  }

  void _syncRouteToTab(String tabIntent, {String? shelfId}) {
    final uri = GoRouterState.of(context).uri;
    final currentTab = uri.queryParameters['tab'] ?? 'shelf';
    final isOnRootRoute = uri.path == '/';

    if (isOnRootRoute && currentTab == tabIntent && uri.queryParameters['shelfId'] == shelfId) {
      return;
    }

    final destination = Uri(
      path: '/',
      queryParameters: {
        'tab': tabIntent,
        'shelfId': ?shelfId,
        'intent': DateTime.now().microsecondsSinceEpoch.toString(),
      },
    );
    context.go(destination.toString());
  }

  void _submitSearch(String value) {
    unawaited(_submitSearchAsync(value));
  }

  Future<void> _submitSearchAsync(String value) async {
    if (_isUploadPageVisible) {
      final canLeaveUploadPage = await _confirmLeaveUploadPageIfNeeded();
      if (!canLeaveUploadPage) {
        return;
      }
    }

    final query = value.trim();
    _searchDebounce?.cancel();
    setState(() {
      _currentlyDisplayedPageSource = _PageSource.internal;
      _searchQuery = query;
      _searchLimit = null;
      _isUploadPageVisible = false;
      _isUploadInProgress = false;
    });
  }

  void _onSearchChanged(String value) {
    if (_isUploadPageVisible) {
      return;
    }

    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) {
        return;
      }
      setState(() {
        _currentlyDisplayedPageSource = _PageSource.internal;
        _searchQuery = value.trim();
        _searchLimit = 5;
      });
    });
  }

  void _expandMobileSearch() {
    setState(() {
      _isMobileSearchExpanded = true;
    });
  }

  void _collapseMobileSearch() {
    setState(() {
      _isMobileSearchExpanded = false;
    });
  }

  void _clearSearch() {
    _searchDebounce?.cancel();
    setState(() {
      _searchQuery = '';
      _searchLimit = 5;
      _searchController.clear();
    });
  }

  // ignore queued focus requests after a shortcut resets home
  void _focusLibrarySearch() {
    final selection = ref.read(multiSelectAppBarProvider);
    // don't interrupt an in-flight multi-select action
    if (selection?.isBusy ?? false) return;
    selection?.onClearSelection();
    // expand the mobile search field before focusing it
    if (context.isMobile) _expandMobileSearch();
    final revision = _searchFocusRevision;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // ignore focus from the previous home view
      if (!mounted || revision != _searchFocusRevision) return;
      _searchFocusNode.requestFocus();
      _searchController.selection = TextSelection(baseOffset: 0, extentOffset: _searchController.text.length);
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  // a launcher tap cannot dismiss an active upload
  bool _canOpenLibraryShortcut() => !_isUploadPageVisible || !_isUploadInProgress;

  // reset to the normal start page without changing preferences or route parameters
  void _resetForLibraryShortcut() {
    _searchFocusRevision++;
    _clearSearch();
    _searchFocusNode.unfocus();
    setState(() {
      _isMobileSearchExpanded = false;
      _selectedIndex = -1;
      _lastSelectedLabel = null;
      _lastConsumedTabIntent = null;
      _currentlyDisplayedPageSource = _pageSourceFor(widget.child);
      _isUploadPageVisible = false;
      _isUploadInProgress = false;
    });
  }

  bool _dismissSearchOrSelection() {
    final selection = ref.read(multiSelectAppBarProvider);
    if (selection != null) {
      if (!selection.isBusy) selection.onClearSelection();
      return true;
    }
    if (_searchFocusNode.hasFocus || _isMobileSearchExpanded) {
      _clearSearch();
      _searchFocusNode.unfocus();
      if (_isMobileSearchExpanded) _collapseMobileSearch();
      return true;
    }
    return false;
  }

  void _setSidebarCollapsed(bool isCollapsed) {
    setState(() {
      _isSidebarCollapsed = isCollapsed;
    });

    unawaited(
      containerRef
          .read(settingsManagerProvider.notifier)
          .setGlobalSetting<bool>(SettingKeys.sidebarCollapsed, isCollapsed),
    );
  }

  void _onUploadProgressChanged(bool isUploading) {
    if (!mounted || _isUploadInProgress == isUploading) {
      return;
    }

    setState(() {
      _isUploadInProgress = isUploading;
    });
  }

  Future<bool> _confirmLeaveUploadPageIfNeeded() async {
    if (!_isUploadPageVisible || !_isUploadInProgress) {
      return true;
    }

    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (context) {
        final l10n = context.l10n;
        return AlertDialog(
          title: Text(l10n.headingLeaveUploadPage),
          content: Text(l10n.promptLeaveUploadPageDuringUpload),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.actionStayHere)),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.actionLeavePage)),
          ],
        );
      },
    );

    return shouldLeave == true;
  }

  void _openOrCloseUploadPage() {
    unawaited(_openOrCloseUploadPageAsync());
  }

  Future<void> _openOrCloseUploadPageAsync() async {
    if (_isUploadPageVisible) {
      final canLeave = await _confirmLeaveUploadPageIfNeeded();
      if (!canLeave || !mounted) {
        return;
      }

      setState(() {
        _isUploadPageVisible = false;
        _isUploadInProgress = false;
      });
      return;
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _isUploadPageVisible = true;
      _currentlyDisplayedPageSource = _PageSource.internal;
      _searchQuery = '';
      _searchLimit = 5;
      _searchController.clear();
      _isMobileSearchExpanded = false;
    });
  }

  Widget _wrapWithUploadPageBackHandling(Widget child) {
    final content = PopScope(
      canPop: !_isUploadPageVisible,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || !_isUploadPageVisible) {
          return;
        }

        final canLeave = await _confirmLeaveUploadPageIfNeeded();
        if (!canLeave || !mounted) {
          return;
        }

        setState(() {
          _isUploadPageVisible = false;
          _isUploadInProgress = false;
        });
      },
      child: child,
    );
    return DesktopPageShortcuts(
      onSearch: _isUploadPageVisible ? null : _focusLibrarySearch,
      onDismiss: _dismissSearchOrSelection,
      child: content,
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<String?>>(activeUserIdProvider, (previous, next) {
      final previousUserId = previous?.value;
      final nextUserId = next.value;
      if (previousUserId == null || nextUserId == null || previousUserId == nextUserId || !mounted) {
        return;
      }

      final uri = GoRouterState.of(context).uri;
      final l10n = context.l10n;
      final isPreservedInternalTab =
          uri.path == '/' &&
          !uri.queryParameters.containsKey('shelfId') &&
          !_isUploadPageVisible &&
          _searchQuery.isEmpty &&
          _currentlyDisplayedPageSource == _PageSource.internal &&
          (_lastSelectedLabel == l10n.navSettings ||
              _lastSelectedLabel == l10n.navStats ||
              _lastSelectedLabel == l10n.navDownloads);

      if (shouldPreserveRouteOnAccountSwitch(uri) || isPreservedInternalTab) {
        return;
      }

      _searchDebounce?.cancel();
      _searchController.clear();
      _searchFocusNode.unfocus();

      setState(() {
        _selectedIndex = -1;
        _lastSelectedLabel = null;
        _lastConsumedTabIntent = null;
        _lastConsumedUploadIntent = null;
        _currentlyDisplayedPageSource = _PageSource.internal;
        _searchQuery = '';
        _searchLimit = 5;
        _isMobileSearchExpanded = false;
        _isUploadPageVisible = false;
        _isUploadInProgress = false;
      });
    });

    final currentUser = ref.watch(currentUserProvider).value;
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    final updateInfo = ref.watch(serverUpdateStateProvider).value;
    final showUpdate = updateInfo != null && updateInfo.isUpdateAvailable && !updateInfo.isDismissed;

    if (AaosService.instance.currentState.isAutomotiveDevice) {
      final aaosQuery = GoRouterState.of(context).uri.queryParameters;
      final isSettingsRoute = aaosQuery['tab'] == 'settings';

      if (widget.child != null) {
        return AaosSettingsScaffold(backTarget: AaosSettingsBackTarget.settingsHome, child: widget.child!);
      }

      if (isSettingsRoute) {
        return const AaosSettingsScaffold(backTarget: AaosSettingsBackTarget.mediaCenter, child: MainSettingsScreen());
      }

      if (currentUser != null && !_didRequestAaosMediaCenterLaunch) {
        _didRequestAaosMediaCenterLaunch = true;
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          if (!mounted) {
            return;
          }

          final launched = await AaosService.instance.launchMediaCenter(finishActivity: true);
          if (!mounted || launched) {
            return;
          }
          setState(() {
            _aaosMediaCenterLaunchFailed = true;
          });
          if (!context.mounted) {
            return;
          }
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(context.l10n.errorUnableToOpenMediaCenter)));
        });
      }

      if (currentUser != null && !_aaosMediaCenterLaunchFailed) {
        return const _LayoutHomeStartupScreen();
      }

      return const AaosSettingsScaffold(backTarget: AaosSettingsBackTarget.mediaCenter, child: MainSettingsScreen());
    }

    final bool isMobile = context.isMobile;
    final bool isTablet = context.isTablet;
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    ref.watch(userSettingsWatcherProvider);
    final serverManagementPreferences = readServerManagementPreferences(ref, currentUser?.id);
    final uploadPage = serverManagementPreferences.uploadItemsEnabled && currentUser != null && selectedLibrary != null
        ? resolveUploadPage(
            ref: ref,
            accountId: currentUser.id,
            library: selectedLibrary,
            onClose: _openOrCloseUploadPage,
            onUploadingChanged: _onUploadProgressChanged,
          )
        : null;
    final canUpload = uploadPage != null;

    if (!canUpload && _isUploadPageVisible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        setState(() {
          _isUploadPageVisible = false;
          _isUploadInProgress = false;
        });
      });
    }

    final primaryPreferences = _resolvePrimaryPreferences(
      userId: currentUser?.id,
      libraryMediaType: selectedLibrary?.legacyMediaType,
    );
    if (selectedLibrary != null && ref.read(effectiveCapabilitiesProvider).backend.browse.supportsIssuesFilter) {
      ref.watch(libraryFilterDataProvider(selectedLibrary.id));
    }

    final primaryItems = _visiblePrimaryItems(
      preferences: primaryPreferences,
      isAdminUser: _isAdminType(currentUser?.type),
    );
    final advancedMenuItems = _visibleAdvancedMenuItems();

    final l10n = context.l10n;
    final uri = GoRouterState.of(context).uri;
    final queryParameters = uri.queryParameters;
    final tabIntent = queryParameters['tab'] ?? (uri.path == '/' ? primaryPreferences.defaultView.tabIntent : null);
    final intentKey = queryParameters['intent'] ?? tabIntent;
    if (tabIntent != null && intentKey != null && intentKey != _lastConsumedTabIntent) {
      final targetPrimaryView = HomePrimaryView.fromTabIntent(tabIntent);
      final targetLabel =
          targetPrimaryView?.label ??
          switch (tabIntent) {
            'downloads' => l10n.navDownloads,
            'stats' => l10n.navStats,
            'settings' => l10n.navSettings,
            'issues' => l10n.navIssues,
            _ => primaryPreferences.defaultView.label,
          };

      final navigationItems = <NavigationItemConfig>[...primaryItems, ...advancedMenuItems];
      final targetIndex = navigationItems.indexWhere((item) => item.label == targetLabel);
      final fallbackIndex = _defaultPrimaryIndex(primaryItems, primaryPreferences);
      _lastConsumedTabIntent = intentKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _selectedIndex = targetIndex >= 0 ? targetIndex : (fallbackIndex >= 0 ? fallbackIndex : 0);
          _currentlyDisplayedPageSource = _PageSource.internal;
          _isUploadPageVisible = false;
          _isUploadInProgress = false;
          _lastSelectedLabel = navigationItems.isNotEmpty
              ? (targetIndex >= 0
                    ? navigationItems[targetIndex].label
                    : (fallbackIndex >= 0 ? navigationItems[fallbackIndex].label : navigationItems.first.label))
              : _lastSelectedLabel;
        });
      });
    }

    final shouldOpenUploadMode = queryParameters[LayoutHome.openUploadQueryKey] == LayoutHome.openUploadQueryValue;
    final uploadIntent = queryParameters[LayoutHome.uploadIntentQueryKey];
    if (shouldOpenUploadMode && uploadIntent != null && uploadIntent != _lastConsumedUploadIntent) {
      _lastConsumedUploadIntent = uploadIntent;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !canUpload) {
          return;
        }

        setState(() {
          _isUploadPageVisible = true;
          _currentlyDisplayedPageSource = _PageSource.internal;
          _searchQuery = '';
          _searchLimit = 5;
          _searchController.clear();
          _isMobileSearchExpanded = false;
        });
      });
    }

    final combinedItems = <NavigationItemConfig>[...primaryItems, ...advancedMenuItems];
    final maxIndex = combinedItems.length - 1;

    int computeSafeSelectedIndex() {
      if (_selectedIndex >= 0 && _selectedIndex <= maxIndex) {
        final matchesTrackedLabel =
            _lastSelectedLabel == null || combinedItems[_selectedIndex].label == _lastSelectedLabel;
        if (matchesTrackedLabel) {
          return _selectedIndex;
        }
      }

      if (_lastSelectedLabel != null) {
        final mapped = combinedItems.indexWhere((it) => it.label == _lastSelectedLabel);
        if (mapped >= 0) return mapped;
      }

      final fallbackPrimaryIndex = _defaultPrimaryIndex(primaryItems, primaryPreferences);
      if (fallbackPrimaryIndex >= 0) {
        return fallbackPrimaryIndex;
      }

      return maxIndex >= 0 ? 0 : 0;
    }

    final safeSelectedIndex = computeSafeSelectedIndex();

    if (_selectedIndex != safeSelectedIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _selectedIndex = safeSelectedIndex;
          _lastSelectedLabel = combinedItems.isNotEmpty ? combinedItems[safeSelectedIndex].label : _lastSelectedLabel;
        });
      });
    }

    ref.watch(settingsManagerProvider);
    final useMobileDrawer = ref
        .read(settingsManagerProvider.notifier)
        .getGlobalSetting<bool>(SettingKeys.mobileNavigationDrawer);
    final bool canExpandSidebar = !isMobile;
    final bool isSidebarCollapsed = !canExpandSidebar || _isSidebarCollapsed;
    final SidebarVariant sidebarVariant = _sidebarVariantFor(isTablet: isTablet, isCollapsed: isSidebarCollapsed);
    final shelfId = queryParameters['shelfId'];
    final shelves = !isMobile || useMobileDrawer || shelfId != null ? ref.watch(navigationShelvesProvider).value : null;
    final shelfItems = <String, NavigationItemConfig>{
      for (final shelf in shelves ?? const <DynamicShelf>[])
        shelf.id: NavigationItemConfig(
          icon: shelfIconData(shelf.icon) ?? Icons.bookmarks_outlined,
          label: shelf.name,
          page: LibraryView(
            key: ValueKey(shelf.id),
            initialFilter: encodeLibraryFacets([
              LibraryFacetValue(facet: LibraryFacet.shelves, key: shelf.id, name: shelf.name),
            ]),
          ),
        ),
    };
    final activeShelf = _currentlyDisplayedPageSource == _PageSource.internal && _searchQuery.isEmpty
        ? shelfItems[shelfId]
        : null;
    final resolvedContent =
        activeShelf?.page ?? _resolveCurrentContent(safeSelectedIndex, primaryItems, advancedMenuItems);
    final librarySupported = selectedLibrary == null || capabilities.mediaGate(selectedLibrary.primaryKind).isAllowed;
    final Widget currentContent;
    if (!librarySupported && safeSelectedIndex < primaryItems.length) {
      currentContent = Center(child: Text(context.l10n.errorBookLibrariesOnly));
    } else if (uploadPage != null && _isUploadPageVisible) {
      currentContent = uploadPage;
    } else {
      currentContent = resolvedContent;
    }

    final multiSelectAppBarState = ref.watch(multiSelectAppBarProvider);
    final playBar = PlayBar(includeBottomSafeArea: isMobile, attachedToBottom: true);
    final pageContent = Stack(
      fit: StackFit.expand,
      children: [currentContent, if (!_hasPinnedBrowseHeader(currentContent, uri)) const TopEdgeFade()],
    );

    if (isMobile) {
      final supportsFloatingBar = _supportsFloatingMobileBar(currentContent, uri);
      final extendBody =
          !useMobileDrawer && supportsFloatingBar && !showUpdate && MediaQuery.viewInsetsOf(context).bottom == 0;
      final mobileNavigation = useMobileDrawer
          ? null
          : StreamBuilder<bool>(
              stream: audioHandler.shouldShowPlayer,
              initialData: audioHandler.shouldShowPlayerNow,
              builder: (context, snapshot) {
                final showPlayer = snapshot.data == true;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: LayoutHomeMobileNavBar.horizontalMargin),
                  child: SafeArea(
                    top: false,
                    left: false,
                    right: false,
                    bottom: !showPlayer,
                    minimum: EdgeInsets.only(
                      bottom: showPlayer
                          ? LayoutHomeMobileNavBar.miniPlayerGap
                          : LayoutHomeMobileNavBar.floatingBottomMargin,
                    ),
                    child: LayoutHomeMobileNavBar(
                      items: primaryItems,
                      selectedIndex: safeSelectedIndex,
                      onItemTap: _onAppBarItemTapped,
                    ),
                  ),
                );
              },
            );
      final mobileDrawer = useMobileDrawer
          ? Drawer(
              child: SafeArea(
                child: LayoutHomeSidebar(
                  variant: SidebarVariant.desktopExpanded,
                  expandWidth: true,
                  showUpdateWarning: false,
                  selectedIndex: activeShelf != null ? -1 : safeSelectedIndex,
                  primaryItems: primaryItems,
                  shelfItems: shelfItems,
                  selectedShelfId: activeShelf != null ? shelfId : null,
                  onShelfTap: (id) {
                    Navigator.of(context).pop();
                    _openShelf(id);
                  },
                  secondaryItems: advancedMenuItems,
                  onItemTap: (idx) {
                    Navigator.of(context).pop();
                    _onAppBarItemTapped(idx);
                  },
                ),
              ),
            )
          : null;

      return _wrapWithUploadPageBackHandling(
        Scaffold(
          key: _mobileScaffoldKey,
          drawer: mobileDrawer,
          extendBody: extendBody,
          bottomNavigationBar: extendBody
              ? Column(mainAxisSize: MainAxisSize.min, children: [?mobileNavigation, playBar])
              : null,
          body: Column(
            children: [
              if (multiSelectAppBarState != null)
                LayoutHomeMultiSelectAppBar(state: multiSelectAppBarState)
              else
                LayoutHomeMobileAppBar(
                  isSearchExpanded: _isMobileSearchExpanded,
                  searchController: _searchController,
                  searchFocusNode: _searchFocusNode,
                  searchQuery: _searchQuery,
                  advancedMenuItems: advancedMenuItems,
                  advancedMenuStartIndex: primaryItems.length,
                  onSearchChanged: _onSearchChanged,
                  onSearchSubmitted: _submitSearch,
                  onExpandSearch: _expandMobileSearch,
                  onCollapseSearch: _collapseMobileSearch,
                  onClearSearch: _clearSearch,
                  onAdvancedItemSelected: _onAppBarItemTapped,
                  showUploadAction: canUpload,
                  onUploadSelected: canUpload ? _openOrCloseUploadPage : null,
                  onOpenDrawer: useMobileDrawer ? () => _mobileScaffoldKey.currentState?.openDrawer() : null,
                ),

              Expanded(
                child: extendBody || !supportsFloatingBar
                    ? pageContent
                    : MediaQuery.removePadding(context: context, removeBottom: true, child: pageContent),
              ),
              if (showUpdate)
                ServerUpdateWarning(
                  variant: ServerUpdateWarningVariant.mobile,
                  latestVersion: updateInfo.latestVersion,
                ),
              if (!extendBody) ...[?mobileNavigation, playBar],
            ],
          ),
        ),
      );
    }

    return _wrapWithUploadPageBackHandling(
      Scaffold(
        body: Row(
          children: [
            SafeArea(
              top: true,
              bottom: true,
              left: true,
              right: false,
              child: LayoutHomeSidebar(
                variant: sidebarVariant,
                selectedIndex: activeShelf == null ? safeSelectedIndex : -1,
                shelfItems: shelfItems,
                selectedShelfId: activeShelf == null ? null : shelfId,
                onShelfTap: _openShelf,
                primaryItems: primaryItems,
                secondaryItems: advancedMenuItems,
                onItemTap: _onAppBarItemTapped,
              ),
            ),
            Expanded(
              child: SafeArea(
                top: false,
                bottom: true,
                left: false,
                right: true,
                child: Column(
                  children: [
                    if (multiSelectAppBarState != null)
                      LayoutHomeMultiSelectAppBar(
                        state: multiSelectAppBarState,
                        showSidebarToggle: true,
                        isSidebarCollapsed: isSidebarCollapsed,
                        onSidebarToggle: () => _setSidebarCollapsed(!isSidebarCollapsed),
                      )
                    else
                      LayoutHomeNonMobileAppBar(
                        isTablet: isTablet,
                        isSidebarCollapsed: isSidebarCollapsed,
                        searchController: _searchController,
                        searchFocusNode: _searchFocusNode,
                        searchQuery: _searchQuery,
                        onSearchChanged: _onSearchChanged,
                        onSearchSubmitted: _submitSearch,
                        onClearSearch: _clearSearch,
                        onSidebarToggle: () => _setSidebarCollapsed(!isSidebarCollapsed),
                        showUploadButton: canUpload,
                        onUploadPressed: canUpload ? _openOrCloseUploadPage : null,
                      ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: pageContent),
                          playBar,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LayoutHomeStartupScreen extends StatelessWidget {
  const _LayoutHomeStartupScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: LoadingView(showDownloadsShortcut: false)));
  }
}
