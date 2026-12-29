import 'package:backend_core/backend_core.dart'
    show BackendPodcastDirectoryService, MediaBackend, PodcastDiscoveryResult, PodcastShowSummary;
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/ui/components/inputs/search_field.dart';

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library/library.dart';
import 'package:backend_abs/api/podcast/library_podcast_title.dart';
import 'package:backend_abs/api/podcast/podcast_search_result.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/components/app/podcast_add/podcast_add_results_expressive_table.dart';
import 'package:yaabsa/components/app/podcast_add/podcast_create_dialog.dart';
import 'package:yaabsa/components/common/loading_snackbar.dart';
import 'package:yaabsa/components/common/textbox_button.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class PodcastAddView extends ConsumerStatefulWidget {
  const PodcastAddView({super.key});

  @override
  ConsumerState<PodcastAddView> createState() => _PodcastAddViewState();
}

class _PodcastAddViewState extends ConsumerState<PodcastAddView> {
  final TextEditingController _searchController = TextEditingController();

  List<PodcastSearchResult> _searchResults = const <PodcastSearchResult>[];
  List<LibraryPodcastTitle> _libraryPodcastTitles = const <LibraryPodcastTitle>[];

  bool _isSearching = false;
  bool _isResolvingFeed = false;
  bool _isLoadingLibraryTitles = false;

  String? _searchError;
  String? _titlesLibraryId;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _isAdminType(String? userType) {
    final normalized = (userType ?? '').trim().toLowerCase();
    return normalized == 'admin' || normalized == 'root';
  }

  bool _looksLikeRssUrl(String value) {
    final parsed = Uri.tryParse(value);
    if (parsed == null || (parsed.scheme != 'http' && parsed.scheme != 'https')) {
      return false;
    }
    return parsed.host.trim().isNotEmpty;
  }

  String _searchRegionForLibrary(Library library) {
    final region = library.settings.podcastSearchRegion?.trim();
    if (region == null || region.isEmpty) {
      return 'us';
    }
    return region;
  }

  void _ensureLibraryTitlesLoaded({required ABSApi api, required Library library}) {
    if (_titlesLibraryId == library.id || _isLoadingLibraryTitles) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      unawaited(_loadLibraryPodcastTitles(api: api, libraryId: library.id));
    });
  }

  Future<void> _loadLibraryPodcastTitles({required ABSApi api, required String libraryId}) async {
    setState(() {
      _isLoadingLibraryTitles = true;
      _titlesLibraryId = libraryId;
    });

    try {
      final titles = await api.getPodcastApi().getLibraryPodcastTitles(libraryId: libraryId);
      if (!mounted) {
        return;
      }

      setState(() {
        _libraryPodcastTitles = titles;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _libraryPodcastTitles = const <LibraryPodcastTitle>[];
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingLibraryTitles = false;
        });
      }
    }
  }

  LibraryPodcastTitle? _matchingPodcastForResult(PodcastSearchResult result) {
    final normalizedId = result.id?.trim().toLowerCase();
    if (normalizedId != null && normalizedId.isNotEmpty) {
      for (final title in _libraryPodcastTitles) {
        final existingId = title.itunesId?.trim().toLowerCase();
        if (existingId != null && existingId.isNotEmpty && existingId == normalizedId) {
          return title;
        }
      }
    }

    final normalizedTitle = result.title?.trim().toLowerCase();
    if (normalizedTitle != null && normalizedTitle.isNotEmpty) {
      for (final title in _libraryPodcastTitles) {
        final existingTitle = title.title.trim().toLowerCase();
        if (existingTitle.isNotEmpty && existingTitle == normalizedTitle) {
          return title;
        }
      }
    }

    return null;
  }

  String _resultRowId(PodcastSearchResult result, int index) {
    final id = result.id?.trim();
    if (id != null && id.isNotEmpty) {
      return '$id::$index';
    }

    final feedUrl = result.feedUrl?.trim();
    if (feedUrl != null && feedUrl.isNotEmpty) {
      return '$feedUrl::$index';
    }

    final title = result.title?.trim();
    if (title != null && title.isNotEmpty) {
      return '$title::$index';
    }

    return 'podcast_result::$index';
  }

  Future<void> _handleSearch({required ABSApi api, required Library library}) async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      return;
    }

    if (_looksLikeRssUrl(query)) {
      await _startCreatePodcastFlow(api: api, library: library, rssFeed: query);
      return;
    }

    setState(() {
      _isSearching = true;
      _searchError = null;
    });

    try {
      final results = await api.getPodcastApi().searchPodcasts(term: query, country: _searchRegionForLibrary(library));
      if (!mounted) {
        return;
      }

      setState(() {
        _searchResults = results;
      });
    } catch (e) {
      if (!mounted) {
        return;
      }

      setState(() {
        _searchError = context.l10n.errorPodcastSearchFailed;
        _searchResults = const <PodcastSearchResult>[];
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSearching = false;
        });
      }
    }
  }

  Future<void> _onResultTap({
    required ABSApi api,
    required Library library,
    required PodcastSearchResult result,
    required LibraryPodcastTitle? existing,
  }) async {
    if (existing != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastAlreadyInLibrary)));
      return;
    }

    final feedUrl = result.feedUrl?.trim();
    if (feedUrl == null || feedUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastFeedUrlMissing)));
      return;
    }

    await _startCreatePodcastFlow(api: api, library: library, rssFeed: feedUrl, searchResult: result);
  }

  Future<void> _startCreatePodcastFlow({
    required ABSApi api,
    required Library library,
    required String rssFeed,
    PodcastSearchResult? searchResult,
  }) async {
    setState(() {
      _isResolvingFeed = true;
    });

    try {
      final feedResponse = await api.getPodcastApi().getPodcastFeed(rssFeed: rssFeed);
      final feed = feedResponse.data?.podcast;
      if (feed == null) {
        if (!mounted) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastFeedUnreadable)));
        return;
      }

      if (!mounted) {
        return;
      }

      final createRequest = await showPodcastCreateDialog(
        context: context,
        library: library,
        feed: feed,
        searchResult: searchResult,
        rssFeedOverride: rssFeed,
      );

      if (!mounted || createRequest == null) {
        return;
      }

      await runWithLoadingSnackBar<void>(
        context: context,
        message: context.l10n.statusCreatingPodcast,
        action: () => api.getPodcastApi().createPodcast(request: createRequest),
      );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.statusPodcastAdded(library.name))));

      await _loadLibraryPodcastTitles(api: api, libraryId: library.id);
      setState(() {
        _searchError = null;
      });
    } on DioException catch (e) {
      if (!mounted) {
        return;
      }

      if (e.response?.statusCode == 400) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastAlreadyInLibrary)));
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastCreateFailed)));
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastCreateFailed)));
    } finally {
      if (mounted) {
        setState(() {
          _isResolvingFeed = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final api = ref.watch(absApiProvider);
    final currentUser = ref.watch(currentUserProvider).value;
    final selectedLibrary = ref.watch(selectedAbsLibraryProvider);

    if (api == null) {
      final backend = ref.watch(activeBackendProvider);
      final capabilities = ref.watch(effectiveCapabilitiesProvider);
      final canDiscover = capabilities.backend.playback.supportsPodcastDiscovery;
      final canSubscribe = capabilities.backend.playback.supportsPodcastSubscription;
      final directory = backend?.podcastDirectory;
      if (backend != null && directory != null && (canDiscover || canSubscribe)) {
        final activeLibrary = ref.watch(selectedLibraryProvider);
        return _BackendPodcastAddView(
          backend: backend,
          directory: directory,
          libraryId: activeLibrary?.id,
          libraryName: activeLibrary?.name ?? '',
          canDiscover: canDiscover,
          canSubscribe: canSubscribe,
        );
      }

      return const Center(child: YaabsaCircularProgressIndicator());
    }

    if (currentUser == null) {
      return const Center(child: YaabsaCircularProgressIndicator());
    }

    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    if (selectedLibrary.mediaType != 'podcast') {
      return Center(child: Text(context.l10n.errorPodcastLibraryRequired));
    }

    if (!_isAdminType(currentUser.type)) {
      return Center(child: Text(context.l10n.errorAdminAccountRequired));
    }

    _ensureLibraryTitlesLoaded(api: api, library: selectedLibrary);

    final isBusy = _isSearching || _isResolvingFeed;
    final hasFolders = (selectedLibrary.folders ?? const []).isNotEmpty;
    final useCompactSearchLayout = context.isMobile;
    final keyboardVisible = MediaQuery.viewInsetsOf(context).bottom > 0;
    final showCompactTitle = !(useCompactSearchLayout && keyboardVisible);
    final resultEntries = _searchResults
        .asMap()
        .entries
        .map((entry) {
          final result = entry.value;
          final existing = _matchingPodcastForResult(result);

          return PodcastAddResultEntry(
            id: _resultRowId(result, entry.key),
            result: result,
            existing: existing,
            untitledLabel: context.l10n.statusUntitledPodcast,
          );
        })
        .toList(growable: false);

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 980),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.isMobile ? 12 : 20,
            context.isMobile ? 0 : 12,
            context.isMobile ? 12 : 20,
            context.isMobile ? 0 : 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showCompactTitle)
                Text(context.l10n.podcastAddTitle, style: Theme.of(context).textTheme.headlineSmall),
              SizedBox(height: showCompactTitle ? (context.isMobile ? 8 : 12) : 4),
              if (useCompactSearchLayout)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    YaabsaSearchField(
                      controller: _searchController,
                      onSubmitted: (_) {
                        if (!hasFolders || isBusy) {
                          return;
                        }
                        unawaited(_handleSearch(api: api, library: selectedLibrary));
                      },
                      onChanged: (_) => setState(() {}),
                      hintText: context.l10n.podcastSearchHint,
                      suffixIcon: _searchController.text.trim().isEmpty
                          ? null
                          : IconButton(
                              tooltip: context.l10n.actionClear,
                              onPressed: () {
                                setState(() {
                                  _searchController.clear();
                                  _searchResults = const <PodcastSearchResult>[];
                                  _searchError = null;
                                });
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                    if (!keyboardVisible) ...[
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: TextboxButton(
                          label: context.l10n.actionSearch,
                          icon: Icons.search_rounded,
                          isLoading: isBusy,
                          onPressed: (!hasFolders || isBusy)
                              ? null
                              : () {
                                  unawaited(_handleSearch(api: api, library: selectedLibrary));
                                },
                        ),
                      ),
                    ],
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: YaabsaSearchField(
                        controller: _searchController,
                        onSubmitted: (_) {
                          if (!hasFolders || isBusy) {
                            return;
                          }
                          unawaited(_handleSearch(api: api, library: selectedLibrary));
                        },
                        onChanged: (_) => setState(() {}),
                        hintText: context.l10n.podcastSearchHint,
                        suffixIcon: _searchController.text.trim().isEmpty
                            ? null
                            : IconButton(
                                tooltip: context.l10n.actionClear,
                                onPressed: () {
                                  setState(() {
                                    _searchController.clear();
                                    _searchResults = const <PodcastSearchResult>[];
                                    _searchError = null;
                                  });
                                },
                                icon: const Icon(Icons.close_rounded),
                              ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    TextboxButton(
                      label: context.l10n.actionSearch,
                      icon: Icons.search_rounded,
                      isLoading: isBusy,
                      onPressed: (!hasFolders || isBusy)
                          ? null
                          : () {
                              unawaited(_handleSearch(api: api, library: selectedLibrary));
                            },
                    ),
                  ],
                ),
              if (!hasFolders) ...[
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(context.l10n.statusPodcastLibraryNoFolders),
                  ),
                ),
              ],
              if (_searchError != null) ...[
                const SizedBox(height: 12),
                Card(
                  color: Theme.of(context).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(_searchError!, style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer)),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Expanded(
                child: _searchResults.isEmpty
                    ? _EmptyPodcastAddState(isBusy: isBusy)
                    : PodcastAddResultsExpressiveTable(
                        entries: resultEntries,
                        enabled: hasFolders && !isBusy,
                        onSelect: (entry) {
                          return _onResultTap(
                            api: api,
                            library: selectedLibrary,
                            result: entry.result,
                            existing: entry.existing,
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyPodcastAddState extends StatelessWidget {
  const _EmptyPodcastAddState({required this.isBusy});

  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    if (isBusy) {
      return const Center(child: YaabsaCircularProgressIndicator());
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.podcasts_rounded, size: 32, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 10),
            Text(context.l10n.statusNoSearchResultsYet, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(context.l10n.podcastSearchEmptyPrompt, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _BackendPodcastAddView extends StatefulWidget {
  const _BackendPodcastAddView({
    required this.backend,
    required this.directory,
    required this.libraryId,
    required this.libraryName,
    required this.canDiscover,
    required this.canSubscribe,
  });

  final MediaBackend backend;
  final BackendPodcastDirectoryService directory;
  final String? libraryId;
  final String libraryName;
  final bool canDiscover;
  final bool canSubscribe;

  @override
  State<_BackendPodcastAddView> createState() => _BackendPodcastAddViewState();
}

class _BackendPodcastAddViewState extends State<_BackendPodcastAddView> {
  final TextEditingController _searchController = TextEditingController();
  List<PodcastDiscoveryResult> _results = const <PodcastDiscoveryResult>[];
  List<PodcastShowSummary> _followed = const <PodcastShowSummary>[];
  bool _isSearching = false;
  bool _isLoadingFollowed = false;
  bool _isMutating = false;
  String? _searchError;

  @override
  void initState() {
    super.initState();
    if (widget.canSubscribe) {
      unawaited(_loadFollowed());
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _looksLikeRssUrl(String value) {
    final parsed = Uri.tryParse(value);
    if (parsed == null || (parsed.scheme != 'http' && parsed.scheme != 'https')) {
      return false;
    }

    return parsed.host.trim().isNotEmpty;
  }

  bool _isAlreadyFollowed(PodcastDiscoveryResult result) {
    final feed = result.feedUrl.trim().toLowerCase();
    for (final show in _followed) {
      final showFeed = show.feedUrl?.trim().toLowerCase();
      if (showFeed != null && showFeed.isNotEmpty && showFeed == feed) {
        return true;
      }
    }

    return false;
  }

  Future<void> _loadFollowed() async {
    setState(() {
      _isLoadingFollowed = true;
    });

    try {
      final shows = await widget.directory.listMyPodcasts();
      if (!mounted) {
        return;
      }

      setState(() {
        _followed = shows;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _followed = const <PodcastShowSummary>[];
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingFollowed = false;
        });
      }
    }
  }

  Future<void> _handleSearch() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      return;
    }

    if (widget.canSubscribe && _looksLikeRssUrl(query)) {
      await _followFeed(query);
      return;
    }

    if (!widget.canDiscover) {
      return;
    }

    setState(() {
      _isSearching = true;
      _searchError = null;
    });

    try {
      final found = await widget.directory.searchPodcasts(query);
      if (!mounted) {
        return;
      }

      setState(() {
        _results = found;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _searchError = context.l10n.errorPodcastSearchFailed;
        _results = const <PodcastDiscoveryResult>[];
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSearching = false;
        });
      }
    }
  }

  Future<void> _followFeed(String feedUrl) async {
    if (!widget.canSubscribe || _isMutating) {
      return;
    }

    setState(() {
      _isMutating = true;
      _searchError = null;
    });

    try {
      await widget.directory.followPodcast(feedUrl: feedUrl, libraryId: widget.libraryId);
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.statusPodcastAdded(widget.libraryName))));
      await _loadFollowed();
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorPodcastCreateFailed)));
    } finally {
      if (mounted) {
        setState(() {
          _isMutating = false;
        });
      }
    }
  }

  Future<void> _unfollowShow(PodcastShowSummary show) async {
    if (!widget.canSubscribe || _isMutating) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(show.title),
        content: Text(context.l10n.deleteNamedEntityMessage(show.title)),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(context.l10n.actionCancel)),
          FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(context.l10n.actionRemove)),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }

    setState(() {
      _isMutating = true;
    });

    try {
      await widget.directory.unfollowPodcast(show.id);
      if (!mounted) {
        return;
      }

      await _loadFollowed();
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorUnableToLoadContent)));
    } finally {
      if (mounted) {
        setState(() {
          _isMutating = false;
        });
      }
    }
  }

  Widget? _buildSearchResultTrailing({
    required ColorScheme colorScheme,
    required PodcastDiscoveryResult result,
    required bool isBusy,
  }) {
    if (!widget.canSubscribe) {
      return null;
    }

    if (_isAlreadyFollowed(result)) {
      return Icon(Icons.check_rounded, color: colorScheme.primary);
    }

    return FilledButton.tonalIcon(
      onPressed: isBusy
          ? null
          : () {
              unawaited(_followFeed(result.feedUrl));
            },
      icon: const Icon(Icons.add_rounded, size: 18),
      label: Text(context.l10n.actionAdd),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isBusy = _isSearching || _isMutating;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 980),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.isMobile ? 12 : 20,
            context.isMobile ? 8 : 12,
            context.isMobile ? 12 : 20,
            16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.podcastAddTitle, style: textTheme.headlineSmall),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: YaabsaSearchField(
                      controller: _searchController,
                      hintText: context.l10n.podcastSearchHint,
                      onChanged: (_) => setState(() {}),
                      onSubmitted: (_) {
                        if (!isBusy) {
                          unawaited(_handleSearch());
                        }
                      },
                      suffixIcon: _searchController.text.trim().isEmpty
                          ? null
                          : IconButton(
                              tooltip: context.l10n.actionClear,
                              onPressed: () {
                                setState(() {
                                  _searchController.clear();
                                  _results = const <PodcastDiscoveryResult>[];
                                  _searchError = null;
                                });
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextboxButton(
                    label: widget.canDiscover ? context.l10n.actionSearch : context.l10n.actionAdd,
                    icon: widget.canDiscover ? Icons.search_rounded : Icons.add_rounded,
                    isLoading: isBusy,
                    onPressed: isBusy
                        ? null
                        : () {
                            unawaited(_handleSearch());
                          },
                  ),
                ],
              ),
              if (_searchError != null) ...[
                const SizedBox(height: 12),
                Card(
                  color: colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(_searchError!, style: TextStyle(color: colorScheme.onErrorContainer)),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  children: [
                    if (_results.isNotEmpty) ...[
                      for (final result in _results)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Card(
                            margin: EdgeInsets.zero,
                            elevation: 0,
                            color: colorScheme.surfaceContainerLow,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: SizedBox(
                                  width: 48,
                                  height: 48,
                                  child: result.artworkUrl != null && result.artworkUrl!.trim().isNotEmpty
                                      ? Image.network(
                                          result.artworkUrl!,
                                          width: 48,
                                          height: 48,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, _, _) =>
                                              Icon(Icons.podcasts_rounded, color: colorScheme.primary),
                                        )
                                      : Icon(Icons.podcasts_rounded, color: colorScheme.primary),
                                ),
                              ),
                              title: Text(
                                result.title.trim().isNotEmpty ? result.title : context.l10n.statusUntitledPodcast,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              subtitle: result.author != null && result.author!.trim().isNotEmpty
                                  ? Text(result.author!, maxLines: 1, overflow: TextOverflow.ellipsis)
                                  : null,
                              trailing: _buildSearchResultTrailing(
                                colorScheme: colorScheme,
                                result: result,
                                isBusy: isBusy,
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 16),
                    ] else if (_isSearching) ...[
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 28),
                        child: Center(child: YaabsaCircularProgressIndicator()),
                      ),
                    ] else if (_followed.isEmpty && !_isLoadingFollowed) ...[
                      _EmptyPodcastAddState(isBusy: false),
                    ],
                    if (widget.canSubscribe && (_isLoadingFollowed || _followed.isNotEmpty)) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(context.l10n.navPodcastLibrary, style: textTheme.titleMedium),
                      ),
                      if (_isLoadingFollowed && _followed.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Center(child: YaabsaCircularProgressIndicator()),
                        )
                      else
                        for (final show in _followed)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Card(
                              margin: EdgeInsets.zero,
                              elevation: 0,
                              color: colorScheme.surfaceContainerLow,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              child: ListTile(
                                leading: SizedBox(
                                  width: 48,
                                  height: 48,
                                  child: BackendCoverImage(
                                    cover: show.cover ?? widget.backend.resolveItemCover(show.id, width: 96),
                                    width: 48,
                                    height: 48,
                                    requestWidth: 96,
                                    requestHeight: 96,
                                    borderRadius: 8,
                                    failurePlaceholder: ColoredBox(
                                      color: colorScheme.secondaryContainer,
                                      child: Icon(Icons.podcasts_rounded, color: colorScheme.onSecondaryContainer),
                                    ),
                                  ),
                                ),
                                title: Text(show.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                                subtitle: show.author != null && show.author!.trim().isNotEmpty
                                    ? Text(show.author!, maxLines: 1, overflow: TextOverflow.ellipsis)
                                    : null,
                                trailing: IconButton(
                                  tooltip: context.l10n.actionRemove,
                                  onPressed: isBusy
                                      ? null
                                      : () {
                                          unawaited(_unfollowShow(show));
                                        },
                                  icon: const Icon(Icons.delete_outline_rounded),
                                ),
                              ),
                            ),
                          ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
