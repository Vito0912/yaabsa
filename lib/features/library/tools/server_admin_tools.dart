import 'dart:async';
import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/features/library/tools/tool_controls.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/util/l10n.dart';

class ServerAdminTools extends ConsumerWidget {
  const ServerAdminTools({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backend = ref.watch(activeBackendProvider);
    final service = backend?.serverAdminTools;
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    if (!capabilities.hasServerAdminTools) {
      return const SizedBox.shrink();
    }

    final management = capabilities.backend.management;
    final supportsInvites = management.supportsServerInvites;
    final supportsMaintenance = management.supportsServerMaintenance;

    if (service == null || (!supportsInvites && !supportsMaintenance)) {
      return const SizedBox.shrink();
    }

    final libraries = backend?.libraries;
    final libraryAccess = libraries is BackendLibraryAccess ? libraries as BackendLibraryAccess : null;

    return _ServerAdminToolsPanel(
      key: ObjectKey(service),
      service: service,
      libraryAccess: libraryAccess,
      supportsInvites: supportsInvites,
      supportsMaintenance: supportsMaintenance,
    );
  }
}

class _ServerAdminToolsPanel extends StatefulWidget {
  const _ServerAdminToolsPanel({
    super.key,
    required this.service,
    required this.libraryAccess,
    required this.supportsInvites,
    required this.supportsMaintenance,
  });

  final BackendServerAdminToolsService service;
  final BackendLibraryAccess? libraryAccess;
  final bool supportsInvites;
  final bool supportsMaintenance;

  @override
  State<_ServerAdminToolsPanel> createState() => _ServerAdminToolsPanelState();
}

class _ServerAdminToolsPanelState extends State<_ServerAdminToolsPanel> {
  Future<LibraryAccess>? _accessFuture;
  final TextEditingController _inviteEmailController = TextEditingController();
  final TextEditingController _fromPathController = TextEditingController();
  final TextEditingController _toPathController = TextEditingController();

  bool _busy = false;
  String? _errorMessage;
  String? _inviteEmailError;
  PathRewriteResult? _rewriteResult;
  int _revision = 0;

  @override
  void initState() {
    super.initState();
    _accessFuture = widget.libraryAccess?.access();
  }

  @override
  void dispose() {
    _inviteEmailController.dispose();
    _fromPathController.dispose();
    _toPathController.dispose();
    super.dispose();
  }

  void _refreshAll() {
    setState(() {
      _errorMessage = null;
      _revision++;
    });
  }

  void _retryAccess() {
    final libraryAccess = widget.libraryAccess;
    if (libraryAccess == null) {
      return;
    }

    setState(() {
      _accessFuture = libraryAccess.access();
    });
  }

  bool _looksLikeEmail(String value) {
    final trimmed = value.trim();
    final atIndex = trimmed.indexOf('@');
    if (atIndex <= 0 || atIndex == trimmed.length - 1) {
      return false;
    }

    final domain = trimmed.substring(atIndex + 1);
    return domain.contains('.') && !trimmed.contains(' ');
  }

  Future<void> _execute(
    Future<void> Function() work, {
    required String operationLabel,
    String? confirmationPrompt,
    bool refreshAfter = true,
  }) async {
    if (_busy) {
      return;
    }

    if (confirmationPrompt != null) {
      final confirmed = await confirmTool(context, confirmationPrompt);
      if (!confirmed || !mounted) {
        return;
      }
    }

    setState(() {
      _busy = true;
      _errorMessage = null;
    });

    try {
      await work();
      if (!mounted) {
        return;
      }

      if (refreshAfter) {
        setState(() {
          _revision++;
        });
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(operationLabel, error.toString());
      });
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _createInvite() async {
    final l10n = context.l10n;
    final email = _inviteEmailController.text.trim();

    if (!_looksLikeEmail(email)) {
      setState(() {
        _inviteEmailError = l10n.errorEmailInvalid;
      });
      return;
    }

    setState(() {
      _inviteEmailError = null;
    });

    await _execute(() async {
      await widget.service.createInvite(email: email);
      if (mounted) {
        _inviteEmailController.clear();
      }
    }, operationLabel: l10n.actionCreate);
  }

  Future<void> _deleteInvite(ServerInvite invite) async {
    final l10n = context.l10n;
    await _execute(
      () => widget.service.deleteInvite(invite.key),
      operationLabel: l10n.actionDelete,
      confirmationPrompt: '${l10n.actionDelete} · ${invite.email}',
    );
  }

  Future<void> _rewritePaths({required bool dryRun}) async {
    final l10n = context.l10n;
    final from = _fromPathController.text.trim();
    final to = _toPathController.text.trim();
    if (from.isEmpty || to.isEmpty) {
      return;
    }

    await _execute(
      () async {
        final result = await widget.service.rewritePaths(from: from, to: to, dryRun: dryRun);
        if (!mounted) {
          return;
        }

        setState(() {
          _rewriteResult = result;
        });
      },
      operationLabel: dryRun ? l10n.actionPreview : l10n.actionApply,
      confirmationPrompt: dryRun ? null : '$from → $to',
      refreshAfter: !dryRun,
    );
  }

  String _formatDetailValue(Object? value) {
    if (value == null) {
      return '–';
    }

    if (value is String || value is num || value is bool) {
      return value.toString();
    }

    if (value is Iterable<Object?>) {
      return value.map(_formatDetailValue).join(', ');
    }

    try {
      return jsonEncode(value);
    } catch (_) {
      return value.toString();
    }
  }

  Widget _buildSection<T>({
    required String storageKey,
    required String title,
    required IconData icon,
    required Future<T> Function() load,
    required Widget Function(BuildContext context, T data) content,
  }) {
    return ExpansionTile(
      key: PageStorageKey<String>(storageKey),
      leading: Icon(icon),
      title: Text(title),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      children: [_AdminSectionData<T>(key: ValueKey<int>(_revision), load: load, content: content)],
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final sections = <Widget>[
      if (widget.supportsInvites) _buildInvitesSection(context),
      if (widget.supportsMaintenance) _buildStorageSection(context),
      if (widget.supportsMaintenance) _buildPathsSection(context),
    ];

    if (sections.isEmpty) {
      return const SizedBox.shrink();
    }

    return AbsorbPointer(
      absorbing: _busy,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            title: Text(l10n.headingAdminServerSettings, style: theme.textTheme.titleMedium),
            trailing: IconButton(
              tooltip: l10n.actionRefresh,
              onPressed: _refreshAll,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ),
          if (_busy) const YaabsaLinearProgressIndicator(),
          if (_errorMessage != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(_errorMessage!, style: TextStyle(color: theme.colorScheme.error)),
            ),
          ...sections,
        ],
      ),
    );
  }

  Widget _buildInvitesSection(BuildContext context) {
    final l10n = context.l10n;

    return _buildSection<List<ServerInvite>>(
      storageKey: 'server_admin_invites',
      title: l10n.serverInvitesTitle,
      icon: Icons.mail_outline_rounded,
      load: widget.service.listInvites,
      content: (context, invites) {
        final theme = Theme.of(context);
        final localizations = MaterialLocalizations.of(context);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: StyledTextField(
                    controller: _inviteEmailController,
                    label: l10n.fieldEmail,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    errorText: _inviteEmailError,
                    onChanged: (_) {
                      if (_inviteEmailError != null) {
                        setState(() {
                          _inviteEmailError = null;
                        });
                      }
                    },
                    onSubmitted: (_) => unawaited(_createInvite()),
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: FilledButton.tonalIcon(
                    onPressed: _busy ? null : () => unawaited(_createInvite()),
                    icon: const Icon(Icons.person_add_outlined, size: 18),
                    label: Text(l10n.actionCreate),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (invites.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  l10n.toolsNoEntries,
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              )
            else
              for (final invite in invites)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(invite.email),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectableText(
                        invite.key,
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                      if (invite.status != null && invite.status!.trim().isNotEmpty)
                        Text('${l10n.fieldStatus}: ${invite.status!}', style: theme.textTheme.bodySmall),
                      if (invite.createdAtEpochMs != null)
                        Text(
                          '${l10n.fieldCreated}: '
                          '${localizations.formatShortDate(DateTime.fromMillisecondsSinceEpoch(invite.createdAtEpochMs!).toLocal())}',
                          style: theme.textTheme.bodySmall,
                        ),
                    ],
                  ),
                  trailing: IconButton(
                    tooltip: l10n.actionDelete,
                    icon: const Icon(Icons.delete_outline_rounded),
                    onPressed: _busy ? null : () => unawaited(_deleteInvite(invite)),
                  ),
                ),
          ],
        );
      },
    );
  }

  Widget _buildStorageSection(BuildContext context) {
    final l10n = context.l10n;

    return _buildSection<ServerStorageUsage>(
      storageKey: 'server_admin_storage',
      title: l10n.headingStorage,
      icon: Icons.storage_rounded,
      load: widget.service.getStorageUsage,
      content: (context, usage) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _StorageUsageRow(
              label: l10n.serverStorageImageCache,
              value: formatBytes(usage.imageCacheBytes, localizations: l10n),
            ),
            _StorageUsageRow(
              label: l10n.serverStorageStaleUploads,
              value: formatBytes(usage.staleUploadsBytes, localizations: l10n),
            ),
            _StorageUsageRow(
              label: l10n.settingsCategoryLogs,
              value: formatBytes(usage.logsBytes, localizations: l10n),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPathsSection(BuildContext context) {
    final l10n = context.l10n;

    return _buildSection<ServerPathInfo>(
      storageKey: 'server_admin_paths',
      title: l10n.headingFolders,
      icon: Icons.folder_open_outlined,
      load: widget.service.getPathInfo,
      content: (context, pathInfo) {
        final theme = Theme.of(context);
        final canSubmit = _fromPathController.text.trim().isNotEmpty && _toPathController.text.trim().isNotEmpty;
        final rewriteResult = _rewriteResult;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (pathInfo.anchor != null && pathInfo.anchor!.trim().isNotEmpty)
              _PathInfoRow(label: l10n.serverPathAnchor, value: pathInfo.anchor!),
            if (pathInfo.currentDataDir != null && pathInfo.currentDataDir!.trim().isNotEmpty)
              _PathInfoRow(label: l10n.serverPathDataDir, value: pathInfo.currentDataDir!),
            const SizedBox(height: 12),
            StyledTextField(
              controller: _fromPathController,
              label: l10n.serverPathRewriteFrom,
              textInputAction: TextInputAction.next,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 10),
            StyledTextField(
              controller: _toPathController,
              label: l10n.serverPathRewriteTo,
              textInputAction: TextInputAction.done,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: !_busy && canSubmit ? () => unawaited(_rewritePaths(dryRun: true)) : null,
                  icon: const Icon(Icons.preview_outlined, size: 18),
                  label: Text(l10n.actionPreview),
                ),
                FilledButton.icon(
                  onPressed: !_busy && canSubmit ? () => unawaited(_rewritePaths(dryRun: false)) : null,
                  icon: const Icon(Icons.check_rounded, size: 18),
                  label: Text(l10n.actionApply),
                ),
              ],
            ),
            if (rewriteResult != null) ...[
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                color: theme.colorScheme.surfaceContainerLow,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        rewriteResult.dryRun ? l10n.headingPreviewChanges : l10n.toolsDone,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      if (rewriteResult.details.isEmpty)
                        Text(
                          l10n.toolsNoEntries,
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        )
                      else
                        for (final entry in rewriteResult.details.entries)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    entry.key,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Flexible(
                                  child: SelectableText(
                                    _formatDetailValue(entry.value),
                                    style: theme.textTheme.bodySmall,
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ],
                            ),
                          ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final accessFuture = _accessFuture;
    if (accessFuture == null) {
      return _buildBody(context);
    }

    final l10n = context.l10n;
    return FutureBuilder<LibraryAccess>(
      future: accessFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: _retryAccess,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l10n.actionRetry),
            ),
          );
        }

        final access = snapshot.data;
        if (access == null) {
          return const SizedBox.shrink();
        }

        if (!access.configure) {
          return ListTile(
            leading: const Icon(Icons.admin_panel_settings_outlined),
            title: Text(l10n.errorAdminRequired),
          );
        }

        return _buildBody(context);
      },
    );
  }
}

class _AdminSectionData<T> extends StatefulWidget {
  const _AdminSectionData({super.key, required this.load, required this.content});

  final Future<T> Function() load;
  final Widget Function(BuildContext context, T data) content;

  @override
  State<_AdminSectionData<T>> createState() => _AdminSectionDataState<T>();
}

class _AdminSectionDataState<T> extends State<_AdminSectionData<T>> {
  final _contentStorage = PageStorageBucket();
  late Future<T> _future = widget.load();

  void _retry() {
    setState(() {
      _future = widget.load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: _retry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(context.l10n.actionRetry),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: YaabsaCircularProgressIndicator()),
          );
        }

        return PageStorage(
          bucket: _contentStorage,
          child: widget.content(context, snapshot.requireData),
        );
      },
    );
  }
}

class _StorageUsageRow extends StatelessWidget {
  const _StorageUsageRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: theme.textTheme.bodyMedium),
      trailing: Text(value, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
    );
  }
}

class _PathInfoRow extends StatelessWidget {
  const _PathInfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 2),
          SelectableText(value, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
