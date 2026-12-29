import 'dart:async';

import 'package:backend_core/backend_core.dart'
    show BackendLibraryAccess, BackendServerConfigService, ServerConfigSnapshot, ServerOrphansSummary;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/cards/surface_card.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/ui/components/settings/yaabsa_switch_tile.dart';
import 'package:yaabsa/util/l10n.dart';

class BackendServerConfigView extends StatefulWidget {
  const BackendServerConfigView({super.key, required this.configService, this.accessService});

  final BackendServerConfigService configService;
  final BackendLibraryAccess? accessService;

  @override
  State<BackendServerConfigView> createState() => _BackendServerConfigViewState();
}

class _BackendServerConfigViewState extends State<BackendServerConfigView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _libraryNameController = TextEditingController();
  final TextEditingController _webUrlController = TextEditingController();
  final TextEditingController _opdsPageSizeController = TextEditingController();
  final TextEditingController _epub2StrategyController = TextEditingController();
  final TextEditingController _importModeController = TextEditingController();
  final TextEditingController _scanCronController = TextEditingController();
  final TextEditingController _parallelTranscodesController = TextEditingController();

  bool _opdsEnabled = false;
  bool _disablePasswordLogin = false;

  ServerOrphansSummary? _orphans;
  bool _canConfigure = true;
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isCleaningUploads = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(covariant BackendServerConfigView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.configService != widget.configService || oldWidget.accessService != widget.accessService) {
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _libraryNameController.dispose();
    _webUrlController.dispose();
    _opdsPageSizeController.dispose();
    _epub2StrategyController.dispose();
    _importModeController.dispose();
    _scanCronController.dispose();
    _parallelTranscodesController.dispose();
    super.dispose();
  }

  void _applyConfig(ServerConfigSnapshot config) {
    _libraryNameController.text = config.libraryName;
    _webUrlController.text = config.webUrl;
    _opdsPageSizeController.text = config.opdsPageSize.toString();
    _epub2StrategyController.text = config.epub2ImportStrategy;
    _importModeController.text = config.importMode;
    _scanCronController.text = config.scanCronExpression;
    _parallelTranscodesController.text = config.parallelTranscodes.toString();
    _opdsEnabled = config.opdsEnabled;
    _disablePasswordLogin = config.disablePasswordLogin;
  }

  void _showMessage(String message) {
    if (!mounted) {
      return;
    }

    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) {
      return;
    }

    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    }

    final kilobytes = bytes / 1024;
    if (kilobytes < 1024) {
      return '${kilobytes.toStringAsFixed(1)} KB';
    }

    final megabytes = kilobytes / 1024;
    if (megabytes < 1024) {
      return '${megabytes.toStringAsFixed(1)} MB';
    }

    final gigabytes = megabytes / 1024;
    return '${gigabytes.toStringAsFixed(2)} GB';
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      var canConfigure = true;
      final accessService = widget.accessService;
      if (accessService != null) {
        final access = await accessService.access();
        canConfigure = access.configure;
      }

      if (!mounted) {
        return;
      }

      if (!canConfigure) {
        setState(() {
          _canConfigure = false;
          _isLoading = false;
        });
        return;
      }

      final configFuture = widget.configService.getServerConfig();
      final orphansFuture = widget.configService.getOrphans();
      final config = await configFuture;
      final orphans = await orphansFuture;

      if (!mounted) {
        return;
      }

      setState(() {
        _canConfigure = true;
        _applyConfig(config);
        _orphans = orphans;
        _isLoading = false;
        _errorMessage = null;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = error.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _save() async {
    if (_isSaving || !_canConfigure) {
      return;
    }

    final formState = _formKey.currentState;
    if (formState != null && !formState.validate()) {
      return;
    }

    final l10n = context.l10n;
    final opdsPageSize = int.tryParse(_opdsPageSizeController.text.trim()) ?? 50;
    final parallelTranscodes = int.tryParse(_parallelTranscodesController.text.trim()) ?? 1;

    final patch = <String, Object?>{
      'libraryName': _libraryNameController.text.trim(),
      'webUrl': _webUrlController.text.trim(),
      'opdsEnabled': _opdsEnabled,
      'opdsPageSize': opdsPageSize,
      'epub2ImportStrategy': _epub2StrategyController.text.trim(),
      'importMode': _importModeController.text.trim(),
      'scanCronExpression': _scanCronController.text.trim(),
      'parallelTranscodes': parallelTranscodes,
      'disablePasswordLogin': _disablePasswordLogin,
    };

    setState(() {
      _isSaving = true;
    });

    try {
      await widget.configService.updateServerConfig(patch);
      if (!mounted) {
        return;
      }

      _showMessage(l10n.statusServerSettingsSaved);
      await _load();
    } catch (error) {
      if (!mounted) {
        return;
      }

      _showMessage(l10n.toolsFailed);
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Future<void> _cleanStaleUploads() async {
    if (_isCleaningUploads || !_canConfigure) {
      return;
    }

    final l10n = context.l10n;
    setState(() {
      _isCleaningUploads = true;
    });

    try {
      await widget.configService.cleanStaleUploads();
      final orphans = await widget.configService.getOrphans();
      if (!mounted) {
        return;
      }

      setState(() {
        _orphans = orphans;
      });
      _showMessage(l10n.statusSaved);
    } catch (error) {
      if (!mounted) {
        return;
      }

      _showMessage(l10n.toolsFailed);
    } finally {
      if (mounted) {
        setState(() {
          _isCleaningUploads = false;
        });
      }
    }
  }

  Widget _buildErrorCard(BuildContext context, String message) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: colorScheme.errorContainer.withValues(alpha: 0.45),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
        child: Row(
          children: [
            Icon(Icons.error_outline_rounded, color: colorScheme.error),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
            const SizedBox(width: 10),
            TextButton(onPressed: _isLoading ? null : () => unawaited(_load()), child: Text(context.l10n.actionRetry)),
          ],
        ),
      ),
    );
  }

  Widget _buildOrphansCard(BuildContext context) {
    final l10n = context.l10n;
    final orphans = _orphans;
    final summaryText = orphans == null
        ? ''
        : '${l10n.fieldLibraryFolder}: ${orphans.folderCount} · ${l10n.fieldCoverImage}: ${orphans.imageCount} (${_formatBytes(orphans.imageBytes)})';

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.serverStorageStaleUploads, style: Theme.of(context).textTheme.titleMedium),
            if (summaryText.isNotEmpty) ...[const SizedBox(height: 8), Text(summaryText)],
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _isCleaningUploads || _isLoading ? null : () => unawaited(_cleanStaleUploads()),
                  icon: _isCleaningUploads
                      ? const SizedBox(width: 16, height: 16, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.cleaning_services_outlined),
                  label: Text(l10n.actionClear),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveFields(List<Widget> fields) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final twoColumns = constraints.maxWidth >= 680;
        final width = twoColumns ? (constraints.maxWidth - 12) / 2 : constraints.maxWidth;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [for (final field in fields) SizedBox(width: width, child: field)],
        );
      },
    );
  }

  Widget _buildSectionCard(BuildContext context, {required String title, required List<Widget> children}) {
    final theme = Theme.of(context);
    return YaabsaSurfaceCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary)),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controlsDisabled = _isLoading || _isSaving || _isCleaningUploads;

    if (_isLoading) {
      return const Center(
        child: Padding(padding: EdgeInsets.all(24), child: YaabsaCircularProgressIndicator()),
      );
    }

    if (!_canConfigure) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l10n.errorAdminRequired, textAlign: TextAlign.center),
        ),
      );
    }

    final errorMessage = _errorMessage;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (errorMessage != null && errorMessage.isNotEmpty) ...[
            _buildErrorCard(context, errorMessage),
            const SizedBox(height: 12),
          ],
          _buildSectionCard(
            context,
            title: l10n.fieldLibrary,
            children: [
              _buildResponsiveFields([
                StyledTextFormField(
                  controller: _libraryNameController,
                  label: l10n.fieldLibrary,
                  enabled: !controlsDisabled,
                ),
                StyledTextFormField(
                  controller: _webUrlController,
                  label: l10n.fieldUrl,
                  keyboardType: TextInputType.url,
                  enabled: !controlsDisabled,
                ),
              ]),
            ],
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: l10n.toolsImports,
            children: [
              _buildResponsiveFields([
                StyledTextFormField(
                  controller: _epub2StrategyController,
                  label: l10n.toolsEpub,
                  enabled: !controlsDisabled,
                ),
                StyledTextFormField(
                  controller: _importModeController,
                  label: l10n.toolsMode,
                  enabled: !controlsDisabled,
                ),
                StyledTextFormField(
                  controller: _scanCronController,
                  label: l10n.fieldCronExpression,
                  enabled: !controlsDisabled,
                ),
                StyledTextFormField(
                  controller: _parallelTranscodesController,
                  label: l10n.toolsBatchTranscode,
                  keyboardType: TextInputType.number,
                  inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                  enabled: !controlsDisabled,
                  validator: (value) {
                    final parsed = int.tryParse((value ?? '').trim());
                    if (parsed == null || parsed <= 0) {
                      return l10n.toolsInvalid;
                    }
                    return null;
                  },
                ),
              ]),
            ],
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            context,
            title: l10n.readerSyncOpdsUrl,
            children: [
              StyledTextFormField(
                controller: _opdsPageSizeController,
                label: l10n.readerSyncOpdsUrl,
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                enabled: !controlsDisabled,
                validator: (value) {
                  final parsed = int.tryParse((value ?? '').trim());
                  if (parsed == null || parsed <= 0) {
                    return l10n.toolsInvalid;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              YaabsaSwitchTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.readerSyncOpdsUrl),
                value: _opdsEnabled,
                onChanged: controlsDisabled
                    ? null
                    : (value) {
                        setState(() {
                          _opdsEnabled = value;
                        });
                      },
              ),
              YaabsaSwitchTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.fieldPassword),
                value: _disablePasswordLogin,
                onChanged: controlsDisabled
                    ? null
                    : (value) {
                        setState(() {
                          _disablePasswordLogin = value;
                        });
                      },
              ),
            ],
          ),
          const SizedBox(height: 12),
          OverflowBar(
            spacing: 8,
            overflowSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: controlsDisabled ? null : () => unawaited(_save()),
                icon: _isSaving
                    ? const SizedBox(width: 16, height: 16, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.save_outlined),
                label: Text(l10n.actionSave),
              ),
              OutlinedButton.icon(
                onPressed: controlsDisabled ? null : () => unawaited(_load()),
                icon: const Icon(Icons.refresh_rounded),
                label: Text(l10n.actionRefresh),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildOrphansCard(context),
        ],
      ),
    );
  }
}
