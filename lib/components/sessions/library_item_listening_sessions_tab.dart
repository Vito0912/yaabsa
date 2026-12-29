import 'dart:async';

import 'package:backend_abs/api/library/stats/listening_sessions_page.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:backend_core/backend_core.dart' show BackendListeningHistoryService;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:yaabsa/components/sessions/listening_session_editor_dialog.dart';
import 'package:yaabsa/components/sessions/listening_session_list.dart';
import 'package:yaabsa/components/sessions/listening_session_utils.dart';
import 'package:yaabsa/components/sessions/listening_sessions_pagination_controls.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/item/podcast/podcast_episode_utils.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/expressive_dropdown.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/logger.dart';

class LibraryItemListeningSessionsTab extends ConsumerStatefulWidget {
  const LibraryItemListeningSessionsTab({super.key, required this.item, this.initialEpisodeId});

  final LibraryItem item;
  final String? initialEpisodeId;

  @override
  ConsumerState<LibraryItemListeningSessionsTab> createState() => _LibraryItemListeningSessionsTabState();
}

class _LibraryItemListeningSessionsTabState extends ConsumerState<LibraryItemListeningSessionsTab> {
  static const int _defaultItemsPerPage = 20;
  static const List<int> _pageSizeOptions = <int>[20, 50, 100];

  String? _activeUserId;
  String? _selectedEpisodeId;
  bool _isLoading = true;
  bool _isBulkDeleting = false;
  String? _errorMessage;

  int _currentPage = 0;
  int _numPages = 1;
  int _totalSessions = 0;
  int _itemsPerPage = _defaultItemsPerPage;
  List<String?> _pageCursors = <String?>[null];

  List<PlaybackSession> _sessions = <PlaybackSession>[];
  final Set<String> _selectedSessionIds = <String>{};

  @override
  void initState() {
    super.initState();
    final initialEpisode = widget.initialEpisodeId;
    final hasInitialEpisode =
        initialEpisode != null &&
        (widget.item.media?.podcastMedia?.episodes?.any((episode) => episode.id == initialEpisode) ?? false);
    _selectedEpisodeId = hasInitialEpisode ? initialEpisode : null;
  }

  List<Episode> get _episodes => widget.item.media?.podcastMedia?.episodes ?? const <Episode>[];

  bool get _showEpisodeFilter => _episodes.isNotEmpty;

  ABSApi? _api() => ref.read(absApiProvider);

  BackendListeningHistoryService? _historyService() => ref.read(activeBackendProvider)?.listeningHistory;

  bool get _supportsDelete => ref.read(effectiveCapabilitiesProvider).backend.playback.supportsDeleteListeningSession;

  Future<void> _refresh() async {
    _pageCursors = <String?>[null];
    if (_api() == null) {
      _currentPage = 0;
    }
    await _loadSessions();
  }

  Future<void> _loadSessions() async {
    final api = _api();
    final historyService = _historyService();
    final currentUser = ref.read(currentUserProvider).value;

    if (currentUser == null || (api == null && historyService == null)) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      if (api != null) {
        final response = await api.getMeApi().getMeItemListeningSessions(
          widget.item.id,
          episodeId: _selectedEpisodeId,
          page: _currentPage,
          itemsPerPage: _itemsPerPage,
          extra: const <String, dynamic>{'doNotCache': true},
        );
        final pageData = response.data ?? const ListeningSessionsPage();
        if (!mounted) {
          return;
        }

        setState(() {
          _sessions = pageData.sessions;
          _selectedSessionIds.removeWhere((sessionId) => !_sessions.any((session) => session.id == sessionId));
          _totalSessions = pageData.total ?? pageData.sessions.length;
          _numPages = (pageData.numPages ?? 1) <= 0 ? 1 : pageData.numPages!;
          _currentPage = pageData.page ?? _currentPage;
        });
      } else {
        final cursor = _currentPage < _pageCursors.length ? _pageCursors[_currentPage] : null;
        final paged = await historyService!.fetchItemListeningSessions(
          widget.item.id,
          page: _currentPage,
          limit: _itemsPerPage,
          cursor: cursor,
        );
        if (!mounted) {
          return;
        }

        final mapped = paged.items
            .map((record) => playbackSessionFromRecord(record, userId: currentUser.id))
            .toList(growable: false);
        if (paged.hasMore) {
          storeNextSessionCursor(_pageCursors, currentPage: _currentPage, nextCursor: paged.nextCursor);
        }

        final computedTotal = paged.totalCount ?? ((_currentPage * _itemsPerPage) + mapped.length);
        final computedPages = paged.hasMore ? _currentPage + 2 : (_currentPage + 1);

        setState(() {
          _sessions = mapped;
          _selectedSessionIds.removeWhere((sessionId) => !_sessions.any((session) => session.id == sessionId));
          _totalSessions = computedTotal;
          _numPages = computedPages < 1 ? 1 : computedPages;
        });
      }
    } catch (error, stackTrace) {
      logger(
        'Failed to load item listening sessions for item=${widget.item.id} episode=$_selectedEpisodeId: '
        '$error\n$stackTrace',
        tag: 'LibraryItemListeningSessionsTab',
        level: InfoLevel.error,
      );
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = error.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _goToPreviousPage() async {
    if (_currentPage <= 0 || _isLoading) {
      return;
    }

    setState(() {
      _currentPage -= 1;
    });
    await _loadSessions();
  }

  Future<void> _goToNextPage() async {
    final lastPage = _numPages <= 0 ? 0 : _numPages - 1;
    if (_currentPage >= lastPage || _isLoading) {
      return;
    }

    setState(() {
      _currentPage += 1;
    });
    await _loadSessions();
  }

  Future<void> _changeEpisodeFilter(String? episodeId) async {
    setState(() {
      _selectedEpisodeId = episodeId;
      _currentPage = 0;
      _pageCursors = <String?>[null];
      _errorMessage = null;
      _selectedSessionIds.clear();
    });

    await _loadSessions();
  }

  Future<void> _changeItemsPerPage(int itemsPerPage) async {
    if (itemsPerPage == _itemsPerPage) {
      return;
    }

    setState(() {
      _itemsPerPage = itemsPerPage;
      _currentPage = 0;
      _pageCursors = <String?>[null];
      _errorMessage = null;
      _selectedSessionIds.clear();
    });

    await _loadSessions();
  }

  void _onSessionSelectionChanged(PlaybackSession session, bool selected) {
    setState(() {
      if (selected) {
        _selectedSessionIds.add(session.id);
      } else {
        _selectedSessionIds.remove(session.id);
      }
    });
  }

  bool _canDeleteSession(User currentUser, PlaybackSession session) {
    if (!_supportsDelete) {
      return false;
    }
    if (_api() != null) {
      return currentUser.permissions.delete || session.userId == currentUser.id;
    }
    return _historyService() != null;
  }

  bool _canDeleteSelectedSessions(User currentUser) {
    if (!_supportsDelete || _selectedSessionIds.isEmpty) {
      return false;
    }

    if (_api() == null) {
      return _historyService() != null;
    }

    if (currentUser.permissions.delete) {
      return true;
    }

    return _sessions
        .where((session) => _selectedSessionIds.contains(session.id))
        .every((session) => session.userId == currentUser.id);
  }

  Future<bool> _deleteSessionById(String sessionId) async {
    final api = _api();
    if (api != null) {
      return api.getSessionApi().deleteSessionById(sessionId);
    }

    final historyService = _historyService();
    if (historyService == null || !_supportsDelete) {
      return false;
    }

    await historyService.deleteListeningSession(sessionId);
    return true;
  }

  Future<void> _bulkDeleteSelectedSessions(User currentUser) async {
    if (_isBulkDeleting || !_canDeleteSelectedSessions(currentUser)) {
      return;
    }

    final selectedSessions = _sessions.where((session) => _selectedSessionIds.contains(session.id)).toList();
    if (selectedSessions.isEmpty) {
      return;
    }

    if (!await confirmBulkDeleteSessions(context, selectedSessions.length) || !mounted) {
      return;
    }

    setState(() {
      _isBulkDeleting = true;
      _errorMessage = null;
    });

    var deletedCount = 0;
    final failedSessionIds = <String>[];

    for (final session in selectedSessions) {
      try {
        final deleted = await _deleteSessionById(session.id);
        if (deleted) {
          deletedCount += 1;
        } else {
          failedSessionIds.add(session.id);
        }
      } catch (error, stackTrace) {
        logger(
          'Failed deleting item session ${session.id}: $error\n$stackTrace',
          tag: 'LibraryItemListeningSessionsTab',
          level: InfoLevel.error,
        );
        failedSessionIds.add(session.id);
      }
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _selectedSessionIds.clear();
      _isBulkDeleting = false;
    });

    await _loadSessions();

    if (!mounted) {
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    if (deletedCount > 0) {
      messenger.showSnackBar(SnackBar(content: Text(context.l10n.sessionDeleteSuccess(deletedCount))));
    }
    if (failedSessionIds.isNotEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(context.l10n.sessionDeleteFailure(failedSessionIds.length))));
    }
  }

  Future<void> _openSessionDialog(PlaybackSession session, User currentUser) async {
    final api = _api();
    final canEdit = api != null && session.userId == currentUser.id;
    final canDelete = _canDeleteSession(currentUser, session);

    final changed = await showListeningSessionEditorDialog(
      context,
      session: session,
      canEdit: canEdit,
      canDelete: canDelete,
      onSave: canEdit
          ? (updatedSession) async {
              await api.getSessionApi().syncLocalSession(updatedSession, deleteFirst: true);
              return true;
            }
          : null,
      onDelete: canDelete ? () => _deleteSessionById(session.id) : null,
    );

    if (changed == true && mounted) {
      await _loadSessions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUserAsync = ref.watch(currentUserProvider);
    final supportsDelete = ref.watch(effectiveCapabilitiesProvider).backend.playback.supportsDeleteListeningSession;

    return currentUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return Center(child: Text(context.l10n.errorNoActiveUser));
        }

        if (_activeUserId != currentUser.id) {
          _activeUserId = currentUser.id;
          _currentPage = 0;
          _pageCursors = <String?>[null];
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              return;
            }
            unawaited(_loadSessions());
          });
        }

        if (_isLoading && _sessions.isEmpty) {
          return const Center(child: YaabsaCircularProgressIndicator());
        }

        return ScreenRefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            children: <Widget>[
              if (_showEpisodeFilter)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: YaabsaExpressiveDropdownField<String?>(
                    value: _selectedEpisodeId,
                    decoration: InputDecoration(labelText: context.l10n.sessionFilterEpisode, isDense: true),
                    options: <YaabsaDropdownOption<String?>>[
                      YaabsaDropdownOption<String?>(value: null, label: context.l10n.sessionAllEpisodes),
                      ..._episodes.map(
                        (episode) => YaabsaDropdownOption<String?>(
                          value: episode.id,
                          label: podcastEpisodeTitle(episode) ?? context.l10n.untitledEpisode,
                        ),
                      ),
                    ],
                    onChanged: _isLoading
                        ? null
                        : (value) {
                            unawaited(_changeEpisodeFilter(value));
                          },
                  ),
                ),
              if (_errorMessage != null && _errorMessage!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    color: Theme.of(context).colorScheme.errorContainer.withValues(alpha: 0.45),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer),
                      ),
                    ),
                  ),
                ),
              ListeningSessionsPaginationControls(
                page: _currentPage,
                numPages: _numPages,
                total: _totalSessions,
                itemsPerPage: _itemsPerPage,
                pageSizeOptions: _pageSizeOptions,
                isLoading: _isLoading,
                onItemsPerPageChanged: (value) {
                  unawaited(_changeItemsPerPage(value));
                },
                onPrevious: _currentPage > 0 ? _goToPreviousPage : null,
                onNext: _currentPage < (_numPages - 1) ? _goToNextPage : null,
              ),
              if (_isLoading)
                const Padding(padding: EdgeInsets.only(bottom: 8), child: YaabsaLinearProgressIndicator(minHeight: 2)),
              if (supportsDelete && _selectedSessionIds.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: <Widget>[
                      Text(context.l10n.selectedCount(_selectedSessionIds.length)),
                      const Spacer(),
                      FilledButton.icon(
                        onPressed: (_isBulkDeleting || !_canDeleteSelectedSessions(currentUser))
                            ? null
                            : () {
                                unawaited(_bulkDeleteSelectedSessions(currentUser));
                              },
                        icon: _isBulkDeleting
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: YaabsaCircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.delete_outline_rounded),
                        label: Text(context.l10n.actionDeleteSelected),
                      ),
                    ],
                  ),
                ),
              ListeningSessionTable(
                sessions: _sessions,
                showSelection: supportsDelete,
                selectedSessionIds: _selectedSessionIds,
                onSelectionChanged: supportsDelete ? _onSessionSelectionChanged : null,
                onSessionTap: (session) async {
                  await _openSessionDialog(session, currentUser);
                },
              ),
            ],
          ),
        );
      },
      loading: () => const Center(child: YaabsaCircularProgressIndicator()),
      error: (error, _) => Center(child: Text(context.l10n.errorCouldNotLoadUser)),
    );
  }
}
