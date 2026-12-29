import 'dart:async';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:backend_abs/api/admin/server_log_entry.dart';
import 'package:backend_abs/api/me/server_settings.dart';
import 'package:backend_core/backend_core.dart'
    show
        BackendLibraryAccess,
        BackendLogControl,
        BackendRealtimeEvent,
        BackendRealtimeLogSubscription,
        BackendRealtimeService,
        BackendServerLogsReader,
        ServerLogEvent;
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/settings/backend_server_logs_view.dart';
import 'package:yaabsa/ui/components/inputs/expressive_dropdown.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class AdminServerLogsView extends ConsumerStatefulWidget {
  const AdminServerLogsView({super.key});

  @override
  ConsumerState<AdminServerLogsView> createState() => _AdminServerLogsViewState();
}

class _AdminServerLogsViewState extends ConsumerState<AdminServerLogsView> {
  static const int _maxLogLines = 1000;

  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ServerLogEntry> _loadedLogs = <ServerLogEntry>[];

  BackendRealtimeService? _realtimeService;
  StreamSubscription<BackendRealtimeEvent>? _realtimeSubscription;
  String? _activeUserId;
  String _searchText = '';
  String _visibleLogText = '';
  bool _isLoading = true;
  bool _isUpdatingLogLevel = false;
  bool _autoScroll = true;
  String? _errorMessage;
  LogLevel _listenerLogLevel = LogLevel.info;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_handleSearchTextChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_handleSearchTextChanged);
    _searchController.dispose();
    _scrollController.dispose();
    _detachSocketListener();
    _loadedLogs.clear();
    super.dispose();
  }

  void _handleSearchTextChanged() {
    final nextSearchText = _searchController.text.trim().toLowerCase();
    if (nextSearchText == _searchText) {
      return;
    }

    setState(() {
      _searchText = nextSearchText;
      _rebuildVisibleLogText();
    });
  }

  bool _isAdminType(String? userType) {
    final normalizedType = (userType ?? '').trim().toLowerCase();
    return normalizedType == 'admin' || normalizedType == 'root';
  }

  Future<void> _initializeForCurrentUser() async {
    final l10n = context.l10n;
    _detachSocketListener();

    setState(() {
      _errorMessage = null;
      _isLoading = true;
      _loadedLogs.clear();
      _visibleLogText = '';
    });

    try {
      final api = ref.read(absApiProvider);
      final currentUser = ref.read(currentUserProvider).value;
      if (api == null) {
        throw StateError(l10n.errorNoActiveApiClient);
      }
      if (currentUser == null) {
        throw StateError(l10n.errorNoActiveUser);
      }

      final loggerResponse = await api.getAdminApi().getLoggerData();
      final authResponse = await api.getMeApi().checkLogin();

      final resolvedServerLogLevel = authResponse.data?.serverSettings.logLevel;
      if (resolvedServerLogLevel == null) {
        throw StateError(l10n.errorServerLogLevelUnavailable);
      }

      final loadedLogs = loggerResponse.data?.currentDailyLogs ?? const <ServerLogEntry>[];
      final trimmedLogs = loadedLogs.length > _maxLogLines
          ? loadedLogs.sublist(loadedLogs.length - _maxLogLines)
          : loadedLogs;

      if (!mounted) {
        return;
      }

      setState(() {
        _listenerLogLevel = resolvedServerLogLevel;
        _loadedLogs
          ..clear()
          ..addAll(trimmedLogs);
        _rebuildVisibleLogText();
      });

      _attachSocketListener();
      _scheduleScrollToBottom(animated: false);
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        final details = error is StateError ? error.message.toString() : error.toString();
        _errorMessage = l10n.errorOperationFailed(l10n.operationLoadServerLogs, details);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _attachSocketListener() {
    if (_realtimeSubscription != null) {
      return;
    }

    final realtime = ref.read(activeBackendProvider)?.realtime;
    if (realtime == null) {
      return;
    }

    _realtimeService = realtime;
    if (realtime is BackendRealtimeLogSubscription) {
      unawaited((realtime as BackendRealtimeLogSubscription).setLogLevel(_listenerLogLevel.value));
    }

    _realtimeSubscription = realtime.events.listen((event) {
      if (event is! ServerLogEvent || !mounted) {
        return;
      }

      final entry = ServerLogEntry(
        timestamp: DateTime.fromMillisecondsSinceEpoch(event.timestampEpochMs).toIso8601String(),
        source: event.source,
        message: event.message,
        levelName: _levelNameFor(event.level),
        level: event.level,
      );

      setState(() {
        _loadedLogs.add(entry);
        if (_loadedLogs.length > _maxLogLines) {
          _loadedLogs.removeRange(0, _loadedLogs.length - _maxLogLines);
        }
        _rebuildVisibleLogText();
      });

      if (_autoScroll) {
        _scheduleScrollToBottom();
      }
    });
  }

  void _detachSocketListener() {
    final realtime = _realtimeService;
    if (realtime is BackendRealtimeLogSubscription) {
      unawaited((realtime as BackendRealtimeLogSubscription).setLogLevel(null));
    }

    unawaited(_realtimeSubscription?.cancel());
    _realtimeSubscription = null;
    _realtimeService = null;
  }

  String _levelNameFor(int level) {
    switch (level) {
      case 0:
        return 'DEBUG';
      case 1:
        return 'INFO';
      case 2:
        return 'WARN';
      case 3:
        return 'ERROR';
      case 4:
        return 'FATAL';
      default:
        return 'LOG';
    }
  }

  Future<void> _updateServerLogLevel(LogLevel nextLogLevel) async {
    final l10n = context.l10n;
    if (_listenerLogLevel == nextLogLevel || _isUpdatingLogLevel) {
      return;
    }

    setState(() {
      _isUpdatingLogLevel = true;
      _errorMessage = null;
    });

    try {
      final api = ref.read(absApiProvider);
      if (api == null) {
        throw StateError(l10n.errorNoActiveApiClient);
      }

      await api.getAdminApi().updateServerSettings(
        settingsUpdate: ServerSettings(id: "server-settings", logLevel: nextLogLevel),
      );

      if (!mounted) {
        return;
      }

      await _initializeForCurrentUser();
    } on DioException catch (error) {
      if (!mounted) {
        return;
      }

      final responseError = error.response?.data;
      final serverMessage = responseError is String ? responseError : null;

      setState(() {
        final details = serverMessage == null || serverMessage.isEmpty
            ? error.message ?? error.runtimeType.toString()
            : serverMessage;
        _errorMessage = l10n.errorOperationFailed(l10n.operationUpdateServerLogLevel, details);
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        final details = error is StateError ? error.message.toString() : error.toString();
        _errorMessage = l10n.errorOperationFailed(l10n.operationUpdateServerLogLevel, details);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isUpdatingLogLevel = false;
        });
      }
    }
  }

  void _scheduleScrollToBottom({bool animated = true}) {
    if (!_autoScroll) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) {
        return;
      }

      final maxScroll = _scrollController.position.maxScrollExtent;
      if (animated) {
        _scrollController.animateTo(maxScroll, duration: const Duration(milliseconds: 120), curve: Curves.easeOut);
      } else {
        _scrollController.jumpTo(maxScroll);
      }
    });
  }

  String _formatLogLine(ServerLogEntry log) {
    final source = (log.source ?? '').trim();
    final sourcePart = source.isEmpty ? '' : ' $source';
    return '[${log.timestamp}] ${log.levelName}$sourcePart ${log.message}';
  }

  void _rebuildVisibleLogText() {
    final levelFilteredLogs = _loadedLogs.where((log) => log.level >= _listenerLogLevel.value);

    final searchableLogs = _searchText.isEmpty
        ? levelFilteredLogs
        : levelFilteredLogs.where((log) {
            final searchable = '${log.timestamp} ${log.levelName} ${log.source ?? ''} ${log.message}'.toLowerCase();
            return searchable.contains(_searchText);
          });

    final buffer = StringBuffer();
    var isFirst = true;
    for (final log in searchableLogs) {
      if (!isFirst) {
        buffer.writeln();
      }
      isFirst = false;
      buffer.write(_formatLogLine(log));
    }

    _visibleLogText = buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final api = ref.watch(absApiProvider);
    final backend = ref.watch(activeBackendProvider);
    final capabilities = ref.watch(effectiveCapabilitiesProvider);

    if (api == null) {
      _detachSocketListener();
      final libraries = backend?.libraries;
      final management = capabilities.backend.management;
      final reader = management.supportsServerLogs && libraries is BackendServerLogsReader
          ? libraries as BackendServerLogsReader
          : null;
      final control = management.supportsLogLevel && libraries is BackendLogControl
          ? libraries as BackendLogControl
          : null;
      if (capabilities.canOpenServerLogs && (reader != null || control != null)) {
        return BackendServerLogsView(
          key: ObjectKey(libraries),
          logControl: control,
          logsReader: reader,
          accessService: libraries is BackendLibraryAccess ? libraries as BackendLibraryAccess : null,
        );
      }

      return Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 0), child: Text(l10n.errorNoActiveApiClient));
    }

    final currentUserAsync = ref.watch(currentUserProvider);

    return currentUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          _detachSocketListener();
          return Padding(padding: EdgeInsets.fromLTRB(20, 8, 20, 0), child: Text(l10n.promptSignInForAdminAccess));
        }

        if (!_isAdminType(currentUser.type)) {
          _detachSocketListener();
          return Padding(padding: EdgeInsets.fromLTRB(20, 8, 20, 0), child: Text(l10n.errorAdminRequired));
        }

        if (_activeUserId != currentUser.id) {
          _activeUserId = currentUser.id;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              return;
            }
            unawaited(_initializeForCurrentUser());
          });
        }

        final viewportHeight = MediaQuery.sizeOf(context).height;
        final logsContainerHeight = (viewportHeight - 260).clamp(240.0, 1200.0);

        return ServerLogsPanel(
          searchController: _searchController,
          scrollController: _scrollController,
          headerTrailing: SizedBox(
            width: 170,
            child: YaabsaExpressiveDropdownField<int>(
              value: _listenerLogLevel.value,
              decoration: InputDecoration(labelText: l10n.fieldServerLogLevel, isDense: true),
              options: LogLevel.values
                  .map((level) => YaabsaDropdownOption<int>(value: level.value, label: l10n.logLevelName(level.name)))
                  .toList(growable: false),
              onChanged: _isUpdatingLogLevel
                  ? null
                  : (value) {
                      if (value != null) {
                        unawaited(_updateServerLogLevel(LogLevel.values.firstWhere((level) => level.value == value)));
                      }
                    },
            ),
          ),
          toolbarChildren: [
            Checkbox(
              value: _autoScroll,
              onChanged: (value) {
                setState(() {
                  _autoScroll = value ?? true;
                });
                if (_autoScroll) {
                  _scheduleScrollToBottom(animated: false);
                }
              },
            ),
            Text(l10n.settingLogAutoScroll),
            const Spacer(),
            if (_isUpdatingLogLevel)
              const SizedBox(width: 16, height: 16, child: YaabsaCircularProgressIndicator(strokeWidth: 2)),
          ],
          errorMessage: _errorMessage,
          isLoading: _isLoading,
          visibleLogText: _visibleLogText,
          logsContainerHeight: logsContainerHeight,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: YaabsaCircularProgressIndicator()),
      ),
      error: (error, stackTrace) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
        child: Text(
          l10n.errorOperationFailed(l10n.operationLoadUser, error.toString()),
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }
}
