import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/expressive_dropdown.dart';
import 'package:yaabsa/ui/components/inputs/search_field.dart';
import 'package:yaabsa/util/l10n.dart';

class BackendServerLogsView extends StatefulWidget {
  const BackendServerLogsView({super.key, this.logControl, this.logsReader, this.accessService});

  final BackendLogControl? logControl;
  final BackendServerLogsReader? logsReader;
  final BackendLibraryAccess? accessService;

  @override
  State<BackendServerLogsView> createState() => _BackendServerLogsViewState();
}

class _BackendServerLogsViewState extends State<BackendServerLogsView> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  ServerLogLevel? _level;
  List<String> _loadedLines = const <String>[];
  List<String> _availableDates = const <String>[];
  String? _selectedDate;
  String? _activeDate;
  String _searchText = '';
  String _visibleLogText = '';
  bool _isLoading = true;
  bool _isUpdating = false;
  bool _isClearing = false;
  bool _allowed = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_handleSearchTextChanged);
    unawaited(_load());
  }

  @override
  void dispose() {
    _searchController.removeListener(_handleSearchTextChanged);
    _searchController.dispose();
    _scrollController.dispose();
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

  void _rebuildVisibleLogText() {
    final filteredLines = _searchText.isEmpty
        ? _loadedLines
        : _loadedLines.where((line) => line.toLowerCase().contains(_searchText));

    _visibleLogText = filteredLines.join('\n');
  }

  List<String> _dateOptions() {
    final dates = <String>[];
    final currentDate = _activeDate;
    if (currentDate != null && currentDate.isNotEmpty) {
      dates.add(currentDate);
    }

    for (final date in _availableDates) {
      if (!dates.contains(date)) {
        dates.add(date);
      }
    }

    return dates;
  }

  Future<void> _load({String? date}) async {
    final requestDate = date ?? _selectedDate;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _selectedDate = requestDate;
    });

    try {
      final accessService = widget.accessService;
      if (accessService != null) {
        final LibraryAccess access = await accessService.access();
        if (!mounted) {
          return;
        }

        if (!access.configure) {
          setState(() {
            _allowed = false;
            _isLoading = false;
          });
          return;
        }
      }

      final level = await widget.logControl?.logLevel();
      if (!mounted) {
        return;
      }

      final logsPage = await widget.logsReader?.fetchLogs(date: requestDate);
      if (!mounted) {
        return;
      }

      setState(() {
        _allowed = true;
        _level = level;
        if (logsPage != null) {
          _loadedLines = logsPage.lines;
          _availableDates = logsPage.availableDates;
          _activeDate = logsPage.date;
          _selectedDate = logsPage.date ?? requestDate;
          _rebuildVisibleLogText();
        }
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(context.l10n.operationLoadServerLogs, error.toString());
        _isLoading = false;
      });
    }
  }

  Future<void> _updateLevel(ServerLogLevel nextLevel) async {
    final control = widget.logControl;
    if (control == null || _isUpdating || _level == nextLevel) {
      return;
    }

    setState(() {
      _isUpdating = true;
      _errorMessage = null;
    });

    try {
      await control.setLogLevel(nextLevel);
      if (!mounted) {
        return;
      }

      setState(() {
        _level = nextLevel;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(context.l10n.operationUpdateServerLogLevel, error.toString());
      });
    } finally {
      if (mounted) {
        setState(() {
          _isUpdating = false;
        });
      }
    }
  }

  Future<void> _copyLogs() async {
    if (_visibleLogText.isEmpty) {
      return;
    }

    await Clipboard.setData(ClipboardData(text: _visibleLogText));
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusLogsCopied)));
  }

  Future<void> _confirmAndClearLogs() async {
    final logsReader = widget.logsReader;
    if (logsReader is! BackendServerLogsCleaner || _isClearing) {
      return;
    }

    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.actionClear),
          actions: [
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(l10n.actionClear)),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    setState(() {
      _isClearing = true;
      _errorMessage = null;
    });

    try {
      await (logsReader as BackendServerLogsCleaner).clearLogs();
      if (!mounted) {
        return;
      }

      await _load(date: _selectedDate);
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = l10n.errorOperationFailed(l10n.operationLoadServerLogs, error.toString());
      });
    } finally {
      if (mounted) {
        setState(() {
          _isClearing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (!_allowed) {
      return Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 0), child: Text(l10n.errorAdminRequired));
    }

    final logsReader = widget.logsReader;
    if (_isLoading && _level == null && _loadedLines.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: YaabsaCircularProgressIndicator()),
      );
    }

    final currentLevel = _level;
    final isBusy = _isLoading || _isUpdating || _isClearing;
    final dateOptions = _dateOptions();
    final dropdownDate = _selectedDate != null && dateOptions.contains(_selectedDate)
        ? _selectedDate!
        : (dateOptions.isNotEmpty ? dateOptions.first : null);
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final logsContainerHeight = (viewportHeight - 280).clamp(240.0, 1200.0);

    return ServerLogsPanel(
      searchController: _searchController,
      scrollController: _scrollController,
      showSearchBar: logsReader != null,
      headerTrailing: logsReader != null && dropdownDate != null
          ? SizedBox(
              width: 150,
              child: YaabsaExpressiveDropdownField<String>(
                value: dropdownDate,
                decoration: InputDecoration(labelText: l10n.fieldDate, isDense: true),
                options: dateOptions
                    .map((date) => YaabsaDropdownOption<String>(value: date, label: date))
                    .toList(growable: false),
                onChanged: isBusy
                    ? null
                    : (value) {
                        if (value != null && value != _selectedDate) {
                          unawaited(_load(date: value));
                        }
                      },
              ),
            )
          : null,
      toolbarChildren: [
        if (currentLevel == null) const Spacer(),
        if (currentLevel != null)
          Expanded(
            child: YaabsaExpressiveDropdownField<ServerLogLevel>(
              value: currentLevel,
              decoration: InputDecoration(labelText: l10n.fieldServerLogLevel, isDense: true),
              options: ServerLogLevel.values
                  .map(
                    (level) => YaabsaDropdownOption<ServerLogLevel>(value: level, label: l10n.logLevelName(level.name)),
                  )
                  .toList(growable: false),
              onChanged: isBusy
                  ? null
                  : (value) {
                      if (value != null) {
                        unawaited(_updateLevel(value));
                      }
                    },
            ),
          ),
        if (_isUpdating || _isClearing) ...[
          const SizedBox(width: 12),
          const SizedBox(height: 16, width: 16, child: YaabsaCircularProgressIndicator(strokeWidth: 2)),
        ],
        const SizedBox(width: 8),
        if (logsReader != null) ...[
          IconButton(
            tooltip: l10n.actionCopy,
            onPressed: _visibleLogText.isEmpty ? null : () => unawaited(_copyLogs()),
            icon: const Icon(Icons.copy_outlined),
          ),
          if (logsReader is BackendServerLogsCleaner)
            IconButton(
              tooltip: l10n.actionClear,
              onPressed: isBusy ? null : () => unawaited(_confirmAndClearLogs()),
              icon: const Icon(Icons.delete_outline),
            ),
        ],
        IconButton(
          tooltip: l10n.actionRefresh,
          onPressed: isBusy ? null : () => unawaited(_load()),
          icon: const Icon(Icons.refresh),
        ),
      ],
      errorMessage: _errorMessage,
      onRetry: currentLevel == null ? () => unawaited(_load()) : null,
      hasLogStream: logsReader != null,
      isLoading: _isLoading,
      isEmpty: _loadedLines.isEmpty,
      visibleLogText: _visibleLogText,
      logsContainerHeight: logsContainerHeight,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    );
  }
}

class ServerLogsPanel extends StatelessWidget {
  const ServerLogsPanel({
    super.key,
    required this.searchController,
    required this.scrollController,
    required this.toolbarChildren,
    required this.isLoading,
    required this.visibleLogText,
    required this.logsContainerHeight,
    this.showSearchBar = true,
    this.headerTrailing,
    this.errorMessage,
    this.onRetry,
    this.hasLogStream = true,
    this.isEmpty = false,
    this.padding = const EdgeInsets.fromLTRB(16, 8, 16, 16),
  });

  final TextEditingController searchController;
  final ScrollController scrollController;
  final List<Widget> toolbarChildren;
  final bool isLoading;
  final String visibleLogText;
  final double logsContainerHeight;
  final bool showSearchBar;
  final Widget? headerTrailing;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final bool hasLogStream;
  final bool isEmpty;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasError = errorMessage != null && errorMessage!.isNotEmpty;

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showSearchBar) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: YaabsaSearchField(controller: searchController, label: l10n.fieldSearchLogs, isDense: true),
                ),
                if (headerTrailing != null) ...[const SizedBox(width: 12), headerTrailing!],
              ],
            ),
            const SizedBox(height: 8),
          ],
          Row(children: toolbarChildren),
          if (hasError) ...[
            const SizedBox(height: 12),
            Text(errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            if (onRetry != null) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(onPressed: onRetry, child: Text(l10n.actionRetry)),
              ),
            ],
          ],
          const SizedBox(height: 12),
          if (hasLogStream)
            SizedBox(
              height: logsContainerHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.6)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: isLoading
                    ? const Center(child: YaabsaCircularProgressIndicator())
                    : isEmpty
                    ? Center(child: Text(l10n.statusNoLogsAvailable))
                    : visibleLogText.isEmpty
                    ? Center(child: Text(l10n.statusNoLogsMatchSearch))
                    : Scrollbar(
                        controller: scrollController,
                        child: SingleChildScrollView(
                          controller: scrollController,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          child: SelectableText(
                            visibleLogText,
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 11,
                              height: 1.3,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ),
              ),
            )
          else
            Text(l10n.messageServerLogStreamUnavailable, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
