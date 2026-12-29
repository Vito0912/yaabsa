import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:yaabsa/components/app/downloads/download_list_tile.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/provider/common/stored_downloads_provider.dart';
import 'package:yaabsa/components/app/downloads/download_files_sheet.dart';
import 'package:yaabsa/models/internal_download.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/downloads/download_recovery_screen.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/router.dart' show clearOfflineDownloadsBypass, isOfflineAuthBypassActive;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class Downloads extends ConsumerStatefulWidget {
  const Downloads({super.key});

  @override
  ConsumerState<Downloads> createState() => _DownloadsState();
}

class _DownloadsState extends ConsumerState<Downloads> {
  final Set<String> _selectedDownloadKeys = <String>{};
  bool _selectionMode = false;
  bool _isDeleting = false;
  _DownloadFilter _filter = _DownloadFilter.all;
  List<InternalDownload>? _cachedDownloads;
  final Set<String> _completeDownloadKeys = <String>{};

  String? _downloadKeyFor(InternalDownload download) {
    final itemId = download.item?.id ?? download.episode?.libraryItemId;
    if (itemId == null) {
      return null;
    }
    final episodeId = download.episode?.id ?? '';
    return '$itemId::$episodeId';
  }

  bool _isSelected(InternalDownload download) {
    final key = _downloadKeyFor(download);
    if (key == null) {
      return false;
    }
    return _selectedDownloadKeys.contains(key);
  }

  void _setSelectionMode(bool enabled) {
    if (_selectionMode == enabled) {
      return;
    }

    setState(() {
      _selectionMode = enabled;
      if (!enabled) {
        _selectedDownloadKeys.clear();
      }
    });
  }

  void _toggleSelection(InternalDownload download) {
    final key = _downloadKeyFor(download);
    if (key == null) {
      return;
    }

    setState(() {
      _selectionMode = true;
      if (_selectedDownloadKeys.contains(key)) {
        _selectedDownloadKeys.remove(key);
      } else {
        _selectedDownloadKeys.add(key);
      }

      if (_selectedDownloadKeys.isEmpty) {
        _selectionMode = false;
      }
    });
  }

  Future<bool> _confirmDelete(int count) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.actionDeleteDownload),
        content: Text(context.l10n.downloadDeletePrompt(count)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.l10n.actionCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(context.l10n.actionDelete)),
        ],
      ),
    );

    return confirmed ?? false;
  }

  Future<void> _deleteDownloads({required String userId, required List<InternalDownload> downloads}) async {
    if (_isDeleting || downloads.isEmpty) {
      return;
    }

    final confirmed = await _confirmDelete(downloads.length);
    if (!confirmed) {
      return;
    }

    setState(() {
      _isDeleting = true;
    });

    var deletedItems = 0;
    var deletedFiles = 0;
    var failedFiles = 0;
    var failedItems = 0;

    for (final download in downloads) {
      try {
        final result = await downloadHandler.deleteDownloadedItem(download, userId: userId);
        deletedItems++;
        deletedFiles += result.deletedFiles;
        failedFiles += result.failedFiles;
      } catch (_) {
        failedItems++;
      }
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _isDeleting = false;
      _selectionMode = false;
      _selectedDownloadKeys.clear();
    });

    final messages = <String>[context.l10n.downloadDeleteSummary(deletedItems, deletedFiles)];
    if (failedFiles > 0) {
      messages.add(context.l10n.downloadDeleteFilesFailed(failedFiles));
    }
    if (failedItems > 0) {
      messages.add(context.l10n.downloadDeleteItemsFailed(failedItems));
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(messages.join('\n'))));
  }

  Widget _buildOfflineBanner(BuildContext context, {required double horizontalPadding}) {
    if (!isOfflineAuthBypassActive) {
      return const SizedBox.shrink();
    }

    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 4),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(color: colors.secondaryContainer, borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                Icon(Icons.cloud_off_rounded, color: colors.onSecondaryContainer, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(l10n.downloadRecoveryOfflineBanner, style: TextStyle(color: colors.onSecondaryContainer)),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () {
                    clearOfflineDownloadsBypass();
                    context.go('/add-user?reauthenticate=1');
                  },
                  child: Text(l10n.actionSignIn),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(currentUserProvider);
    final horizontalPadding = context.isMobile ? 12.0 : 24.0;

    return currentUser.when(
      data: (user) {
        if (user == null) {
          return Center(child: Text(context.l10n.errorNoActiveUser));
        }

        return ref
            .watch(storedDownloadsProvider)
            .when(
              skipLoadingOnReload: true,
              loading: () => const Center(child: YaabsaCircularProgressIndicator()),
              error: (error, _) =>
                  ConnectionIssueView.requestFailed(error: error, title: context.l10n.errorUnableToLoadContent),
              data: (downloads) {
                if (!identical(_cachedDownloads, downloads)) {
                  _cachedDownloads = downloads;
                  _completeDownloadKeys.clear();
                  for (final download in downloads) {
                    final key = _downloadKeyFor(download);
                    if (key != null &&
                        download.numberOfFiles > 0 &&
                        download.numberOfDownloadedFiles >= download.numberOfFiles) {
                      _completeDownloadKeys.add(key);
                    }
                  }
                }
                final visibleDownloads = switch (_filter) {
                  _DownloadFilter.all => downloads,
                  _DownloadFilter.partial =>
                    downloads
                        .where((download) => !_completeDownloadKeys.contains(_downloadKeyFor(download)))
                        .toList(growable: false),
                  _DownloadFilter.offline =>
                    downloads
                        .where((download) => _completeDownloadKeys.contains(_downloadKeyFor(download)))
                        .toList(growable: false),
                };
                if (downloads.isEmpty) {
                  return Column(
                    children: [
                      _buildOfflineBanner(context, horizontalPadding: horizontalPadding),
                      Expanded(
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.download_for_offline_outlined, size: 48),
                              const SizedBox(height: 16),
                              Text(context.l10n.offlineLibraryEmptyTitle),
                              const SizedBox(height: 8),
                              Text(context.l10n.offlineLibraryEmptyMessage),
                              if (!kIsWeb) ...[
                                const SizedBox(height: 16),
                                OutlinedButton.icon(
                                  onPressed: () => context.push(DownloadRecoveryScreen.routeName),
                                  icon: const Icon(Icons.restore_rounded),
                                  label: Text(context.l10n.actionRecoverDownloads),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }

                final validKeys = downloads.map(_downloadKeyFor).whereType<String>().toSet();
                if (_selectedDownloadKeys.any((key) => !validKeys.contains(key))) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted) {
                      return;
                    }
                    setState(() {
                      _selectedDownloadKeys.removeWhere((key) => !validKeys.contains(key));
                      if (_selectedDownloadKeys.isEmpty) {
                        _selectionMode = false;
                      }
                    });
                  });
                }

                final selectedDownloads = downloads.where(_isSelected).toList(growable: false);

                return Column(
                  children: [
                    if (_isDeleting) const YaabsaLinearProgressIndicator(minHeight: 2),
                    _buildOfflineBanner(context, horizontalPadding: horizontalPadding),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1120),
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 6),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _selectionMode
                                      ? context.l10n.selectedCount(_selectedDownloadKeys.length)
                                      : context.l10n.itemCount(downloads.length),
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                              ),
                              if (!_selectionMode && !kIsWeb)
                                IconButton(
                                  tooltip: context.l10n.actionRecoverDownloads,
                                  onPressed: _isDeleting ? null : () => context.push(DownloadRecoveryScreen.routeName),
                                  icon: const Icon(Icons.restore_rounded),
                                ),
                              if (!_selectionMode)
                                TextButton.icon(
                                  onPressed: _isDeleting ? null : () => _setSelectionMode(true),
                                  icon: const Icon(Icons.checklist_rtl),
                                  label: Text(context.l10n.actionSelect),
                                ),
                              if (_selectionMode)
                                TextButton(
                                  onPressed: _isDeleting ? null : () => _setSelectionMode(false),
                                  child: Text(context.l10n.actionCancel),
                                ),
                              if (_selectionMode) const SizedBox(width: 8),
                              if (_selectionMode)
                                FilledButton.icon(
                                  onPressed: _isDeleting || selectedDownloads.isEmpty
                                      ? null
                                      : () => _deleteDownloads(userId: user.id, downloads: selectedDownloads),
                                  icon: const Icon(Icons.delete_outline),
                                  label: Text(context.l10n.actionDelete),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (!_selectionMode)
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1120),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(horizontalPadding, 4, horizontalPadding, 12),
                            child: SizedBox(
                              width: double.infinity,
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final filter in _DownloadFilter.values)
                                    FilterChip(
                                      selected: _filter == filter,
                                      label: Text(switch (filter) {
                                        _DownloadFilter.all => context.l10n.filterAll,
                                        _DownloadFilter.partial => context.l10n.statusPartialDownloads(
                                          downloads.length - _completeDownloadKeys.length,
                                        ),
                                        _DownloadFilter.offline => context.l10n.statusOfflineDownloads(
                                          _completeDownloadKeys.length,
                                        ),
                                      }),
                                      onSelected: (_) => setState(() => _filter = filter),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    Expanded(
                      child: visibleDownloads.isEmpty
                          ? Center(child: Text(context.l10n.statusNoDownloadsInView))
                          : ListView.builder(
                              addAutomaticKeepAlives: false,
                              padding: EdgeInsets.fromLTRB(
                                horizontalPadding,
                                4,
                                horizontalPadding,
                                32 + MediaQuery.paddingOf(context).bottom,
                              ),
                              itemCount: visibleDownloads.length,
                              itemBuilder: (context, index) {
                                final download = visibleDownloads[index];
                                final targetItemId = download.item?.id ?? download.episode?.libraryItemId;

                                return Center(
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(maxWidth: 1120),
                                    child: Padding(
                                      padding: EdgeInsets.only(bottom: context.isMobile ? 8 : 10),
                                      child: DownloadListTile(
                                        key: ValueKey(_downloadKeyFor(download)),
                                        onFiles: () =>
                                            showDownloadFiles(context, targetItemId!, episodeId: download.episode?.id),
                                        download: download,
                                        selectionMode: _selectionMode,
                                        isDeleting: _isDeleting,
                                        isSelected: _isSelected(download),
                                        onToggleSelection: () => _toggleSelection(download),
                                        onDelete: () => _deleteDownloads(userId: user.id, downloads: [download]),
                                        onOpen: targetItemId == null
                                            ? null
                                            : () => context.push(
                                                Uri(
                                                  path: '/item/$targetItemId',
                                                  queryParameters: download.episode == null
                                                      ? null
                                                      : <String, String>{'episodeId': download.episode!.id},
                                                ).toString(),
                                              ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                );
              },
            );
      },
      loading: () => const Center(child: YaabsaCircularProgressIndicator()),
      error: (error, _) =>
          ConnectionIssueView.requestFailed(error: error, title: context.l10n.errorUnableToLoadContent),
    );
  }
}

enum _DownloadFilter { all, partial, offline }
