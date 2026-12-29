import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/expressive_list_tile.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/common/stored_downloads_provider.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/download_recovery/download_recovery_scanner.dart';
import 'package:yaabsa/util/download_recovery/download_recovery_service.dart';
import 'package:yaabsa/util/globals.dart' show BreakpointContextX, containerRef, downloadHandler;
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/router.dart' show clearOfflineDownloadsBypass;
import 'package:yaabsa/util/storage_migration.dart';

class DownloadRecoveryScreen extends ConsumerStatefulWidget {
  const DownloadRecoveryScreen({super.key});

  static const String routeName = '/downloads/recover';

  @override
  ConsumerState<DownloadRecoveryScreen> createState() => _DownloadRecoveryScreenState();
}

class _DownloadRecoveryScreenState extends ConsumerState<DownloadRecoveryScreen> {
  final DownloadRecoveryScanner _scanner = DownloadRecoveryScanner();
  final DownloadRecoveryService _service = DownloadRecoveryService();

  bool _isScanning = false;
  DownloadRecoveryScanReport? _report;
  Object? _error;
  final Set<String> _busyKeys = <String>{};
  bool _showIgnored = false;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          unawaited(_scan());
        }
      });
    }
  }

  Future<void> _scan() async {
    if (kIsWeb || _isScanning) {
      return;
    }

    setState(() {
      _isScanning = true;
      _error = null;
    });

    try {
      final db = ref.read(appDatabaseProvider);
      await StorageMigration.ensureDefaultMediaMigration(db);
      final report = await _scanner.scan(db: db, activeTasks: downloadHandler.taskQueueSnapshot);
      if (!mounted) {
        return;
      }
      setState(() {
        _isScanning = false;
        _report = report;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isScanning = false;
        _error = error;
      });
    }
  }

  Future<void> _runBusyAction(String key, Future<void> Function() action) async {
    if (_busyKeys.contains(key)) {
      return;
    }

    setState(() {
      _busyKeys.add(key);
    });
    try {
      await action();
    } finally {
      if (mounted) {
        setState(() {
          _busyKeys.remove(key);
        });
      }
    }
  }

  Future<void> _scanServer(DownloadRecoveryCandidate candidate) async {
    await _runBusyAction(candidate.candidateKey, () async {
      final l10n = context.l10n;
      final report = _report;
      if (report == null) {
        return;
      }

      final db = ref.read(appDatabaseProvider);
      final result = await _service.resolveUnverifiedUuidCandidate(
        db: db,
        container: containerRef,
        report: report,
        candidateKey: candidate.candidateKey,
      );
      if (!mounted) {
        return;
      }

      if (result.matched) {
        setState(() {
          _report = result.report;
        });
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.matched
                ? l10n.downloadRecoveryScanServerMatchedSnackbar
                : l10n.downloadRecoveryScanServerNotFoundSnackbar,
          ),
        ),
      );
    });
  }

  Future<void> _restore(DownloadRecoveryCandidate candidate) async {
    await _runBusyAction(candidate.candidateKey, () async {
      final l10n = context.l10n;
      final db = ref.read(appDatabaseProvider);
      final restored = await _service.restoreCandidate(db: db, container: containerRef, candidate: candidate);
      if (restored) {
        ref.invalidate(storedDownloadsProvider);
        ref.invalidate(downloadAvailabilityProvider);
        await _scan();
      }
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            restored
                ? l10n.downloadRecoveryRestoredSnackbar(candidate.title)
                : l10n.downloadRecoveryRestoreFailedSnackbar(candidate.title),
          ),
        ),
      );
    });
  }

  Future<void> _setIgnored(DownloadRecoveryCandidate candidate, {required bool ignored}) async {
    final db = ref.read(appDatabaseProvider);
    await _service.setCandidateIgnored(db, candidate.candidateKey, ignored: ignored);
    final report = _report;
    if (!mounted || report == null) {
      return;
    }

    setState(() {
      _report = DownloadRecoveryScanReport(
        candidates: report.candidates
            .map((item) => item.candidateKey == candidate.candidateKey ? item.copyWith(isIgnored: ignored) : item)
            .toList(growable: false),
        scannedRoots: report.scannedRoots,
        inaccessibleRoots: report.inaccessibleRoots,
      );
    });
  }

  Future<void> _delete(DownloadRecoveryCandidate candidate) async {
    final l10n = context.l10n;
    final formattedSize = formatBytes(candidate.totalBytes, localizations: l10n);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.downloadRecoveryDeleteConfirmTitle),
        content: Text(l10n.downloadRecoveryDeleteConfirmBody(candidate.files.length, formattedSize)),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.actionCancel)),
          FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(l10n.actionDelete)),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      return;
    }

    await _runBusyAction(candidate.candidateKey, () async {
      final db = ref.read(appDatabaseProvider);
      final result = await _service.deleteCandidate(
        db: db,
        candidate: candidate,
        activeTasks: downloadHandler.taskQueueSnapshot,
        scannedRoots: _report?.scannedRoots ?? const <String>[],
      );
      await _scan();
      if (!mounted) {
        return;
      }
      final message = result.failedFiles > 0
          ? l10n.downloadRecoveryDeleteFailedSnackbar(result.deletedFiles, result.failedFiles)
          : l10n.downloadRecoveryDeletedSnackbar(result.deletedFiles);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    });
  }

  String _statusLabel(AppLocalizations l10n, DownloadRecoveryOwnership ownership) {
    switch (ownership) {
      case DownloadRecoveryOwnership.recoverable:
        return l10n.downloadRecoveryStatusRecoverable;
      case DownloadRecoveryOwnership.reauthenticationRequired:
        return l10n.downloadRecoveryStatusReauthRequired;
      case DownloadRecoveryOwnership.missingAccount:
        return l10n.downloadRecoveryStatusMissingAccount;
      case DownloadRecoveryOwnership.unverified:
        return l10n.downloadRecoveryStatusUnverified;
    }
  }

  void _handleBack() {
    if (context.canPop()) {
      context.pop();
      return;
    }

    context.go('/?tab=downloads');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final horizontalPadding = context.isMobile ? 12.0 : 24.0;

    if (kIsWeb) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: l10n.actionBack,
            onPressed: _handleBack,
            icon: const Icon(Icons.arrow_back_rounded),
          ),
          title: Text(l10n.downloadRecoveryTitle),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(l10n.downloadRecoveryWebUnsupported, textAlign: TextAlign.center),
          ),
        ),
      );
    }

    final report = _report;
    final allCandidates = report?.candidates ?? const <DownloadRecoveryCandidate>[];
    final hasIgnored = allCandidates.any((candidate) => candidate.isIgnored);
    final visible = allCandidates.where((candidate) => _showIgnored || !candidate.isIgnored).toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.actionBack,
          onPressed: _handleBack,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.downloadRecoveryTitle),
        actions: [
          IconButton(
            tooltip: l10n.downloadRecoveryScanAgain,
            onPressed: _isScanning ? null : () => unawaited(_scan()),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_isScanning) const YaabsaLinearProgressIndicator(minHeight: 2),
          if (report != null && report.inaccessibleRoots.isNotEmpty)
            _CenteredContent(
              padding: EdgeInsets.fromLTRB(horizontalPadding, 10, horizontalPadding, 4),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: colors.errorContainer, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    Icon(Icons.folder_off_outlined, color: colors.onErrorContainer),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.downloadRecoveryInaccessibleRoots(report.inaccessibleRoots.length),
                        style: TextStyle(color: colors.onErrorContainer),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (hasIgnored || _showIgnored)
            _CenteredContent(
              padding: EdgeInsets.fromLTRB(horizontalPadding, 10, horizontalPadding, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FilterChip(
                  selected: _showIgnored,
                  label: Text(l10n.downloadRecoveryFilterIgnored),
                  onSelected: (value) => setState(() => _showIgnored = value),
                ),
              ),
            ),
          Expanded(
            child: _isScanning && report == null
                ? const Center(child: YaabsaCircularProgressIndicator())
                : _error != null && report == null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(l10n.errorOperationFailed(l10n.downloadRecoveryTitle, _error.toString())),
                          const SizedBox(height: 12),
                          FilledButton(onPressed: () => unawaited(_scan()), child: Text(l10n.actionRetry)),
                        ],
                      ),
                    ),
                  )
                : visible.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.inventory_2_outlined, size: 48, color: colors.onSurfaceVariant),
                          const SizedBox(height: 12),
                          Text(l10n.downloadRecoveryEmptyTitle, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 6),
                          Text(
                            l10n.downloadRecoveryEmptySubtitle,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          FilledButton.tonalIcon(
                            onPressed: _isScanning ? null : () => unawaited(_scan()),
                            icon: const Icon(Icons.refresh_rounded),
                            label: Text(l10n.downloadRecoveryScanAgain),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      8,
                      horizontalPadding,
                      28 + MediaQuery.paddingOf(context).bottom,
                    ),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final candidate = visible[index];
                      final isBusy = _busyKeys.contains(candidate.candidateKey);
                      final formattedSize = formatBytes(candidate.totalBytes, localizations: l10n);
                      final fileSummary = '${l10n.fileCount(candidate.files.length)} · $formattedSize';

                      return _CenteredContent(
                        padding: EdgeInsets.only(bottom: context.isMobile ? 8 : 10),
                        child: ExpressiveListTile(
                          borderRadius: BorderRadius.circular(context.isMobile ? 20 : 24),
                          contentPadding: const EdgeInsets.all(16),
                          title: Text(
                            candidate.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  candidate.serverLabel != null
                                      ? '$fileSummary · ${candidate.serverLabel}'
                                      : fileSummary,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: colors.onSurfaceVariant),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _statusLabel(l10n, candidate.ownership),
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: candidate.ownership == DownloadRecoveryOwnership.recoverable
                                        ? colors.primary
                                        : colors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    if (candidate.ownership == DownloadRecoveryOwnership.recoverable)
                                      FilledButton.tonalIcon(
                                        onPressed: isBusy ? null : () => unawaited(_restore(candidate)),
                                        icon: isBusy
                                            ? const SizedBox(
                                                width: 16,
                                                height: 16,
                                                child: YaabsaCircularProgressIndicator(strokeWidth: 2),
                                              )
                                            : const Icon(Icons.restore_rounded, size: 18),
                                        label: Text(l10n.actionRestore),
                                      ),
                                    if (_service.canScanServer(candidate))
                                      FilledButton.tonalIcon(
                                        onPressed: isBusy ? null : () => unawaited(_scanServer(candidate)),
                                        icon: isBusy
                                            ? const SizedBox(
                                                width: 16,
                                                height: 16,
                                                child: YaabsaCircularProgressIndicator(strokeWidth: 2),
                                              )
                                            : const Icon(Icons.cloud_sync_rounded, size: 18),
                                        label: Text(l10n.downloadRecoveryActionScanServer),
                                      ),
                                    if (candidate.ownership == DownloadRecoveryOwnership.reauthenticationRequired)
                                      FilledButton.tonalIcon(
                                        onPressed: isBusy
                                            ? null
                                            : () {
                                                clearOfflineDownloadsBypass();
                                                context.go('/add-user?reauthenticate=1');
                                              },
                                        icon: const Icon(Icons.login_rounded, size: 18),
                                        label: Text(l10n.actionSignIn),
                                      ),
                                    OutlinedButton(
                                      onPressed: isBusy
                                          ? null
                                          : () => unawaited(_setIgnored(candidate, ignored: !candidate.isIgnored)),
                                      child: Text(
                                        candidate.isIgnored
                                            ? l10n.downloadRecoveryActionUnignore
                                            : l10n.downloadRecoveryActionIgnore,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: isBusy ? null : () => unawaited(_delete(candidate)),
                                      style: TextButton.styleFrom(foregroundColor: colors.error),
                                      child: Text(l10n.actionDelete),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _CenteredContent extends StatelessWidget {
  const _CenteredContent({required this.padding, required this.child});

  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
