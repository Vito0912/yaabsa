import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/features/settings/registry/settings_routes.dart';
import 'package:yaabsa/provider/account/account_features_providers.dart';
import 'package:yaabsa/screens/settings/account_tokens_dialogs.dart';
import 'package:yaabsa/screens/settings/settings_page_scaffold.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class AccountTokensScreen extends ConsumerWidget {
  const AccountTokensScreen({super.key});

  static const String routeName = SettingsRoutes.accountTokens;

  void _showError(BuildContext context, String operation, Object error) {
    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.errorOperationFailed(operation, error.toString())),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _createApiToken(BuildContext context, WidgetRef ref, BackendUserTokensService service) async {
    final l10n = context.l10n;
    final label = await promptTokenLabelDialog(
      context,
      title: l10n.headingCreateApiKey,
      fieldLabel: l10n.personalApiTokenLabelField,
    );
    if (label == null || label.isEmpty) {
      return;
    }

    try {
      final created = await service.createApiToken(label: label);
      ref.invalidate(personalApiTokensProvider);
      if (!context.mounted) {
        return;
      }

      await showSecretCopyDialog(
        context,
        title: l10n.headingCreateApiKey,
        notice: l10n.personalApiTokenCreatedNotice,
        secret: created.secret,
      );
    } catch (error) {
      if (context.mounted) {
        _showError(context, l10n.headingCreateApiKey, error);
      }
    }
  }

  Future<void> _createReaderToken(BuildContext context, WidgetRef ref, BackendUserTokensService service) async {
    final l10n = context.l10n;
    final name = await promptTokenLabelDialog(
      context,
      title: l10n.readerSyncTokenCreate,
      fieldLabel: l10n.fieldDeviceName,
    );
    if (name == null || name.isEmpty) {
      return;
    }

    try {
      final created = await service.createReaderToken(name: name);
      ref.invalidate(readerSyncTokensProvider);
      if (!context.mounted) {
        return;
      }

      await showSecretCopyDialog(
        context,
        title: l10n.readerSyncTokenCreate,
        notice: l10n.personalApiTokenCreatedNotice,
        secret: created.secret,
      );
    } catch (error) {
      if (context.mounted) {
        _showError(context, l10n.readerSyncTokenCreate, error);
      }
    }
  }

  String? _resolveServerUrl(String baseUrl, String? path) {
    final trimmedPath = path?.trim();
    if (trimmedPath == null || trimmedPath.isEmpty) {
      return null;
    }

    if (trimmedPath.startsWith('http://') || trimmedPath.startsWith('https://')) {
      return trimmedPath;
    }

    final normalizedBase = baseUrl.endsWith('/') ? baseUrl.substring(0, baseUrl.length - 1) : baseUrl;
    final normalizedPath = trimmedPath.startsWith('/') ? trimmedPath : '/$trimmedPath';
    return '$normalizedBase$normalizedPath';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final backend = ref.watch(activeBackendProvider);
    final caps = ref.watch(effectiveCapabilitiesProvider).backend.auth;
    final userTokens = backend?.userTokens;
    final accountSecurity = backend?.accountSecurity;

    return SettingsPageScaffold(
      title: l10n.settingsAccountTokens,
      embedded: true,
      showEmbeddedBackButton: true,
      children: [
        if (caps.supportsPersonalApiTokens && userTokens != null)
          _buildPersonalApiTokensSection(context, ref, userTokens),
        if (caps.supportsReaderSyncTokens && backend != null && userTokens != null)
          _buildReaderSyncSection(context, ref, backend.baseUrl, userTokens),
        if (caps.supportsRecoveryCodes && accountSecurity != null) _buildRecoveryCodeSection(context, accountSecurity),
      ],
    );
  }

  Widget _buildPersonalApiTokensSection(BuildContext context, WidgetRef ref, BackendUserTokensService service) {
    final l10n = context.l10n;
    final tokensAsync = ref.watch(personalApiTokensProvider);

    return _SectionCard(
      title: l10n.personalApiTokensTitle,
      trailing: FilledButton.tonalIcon(
        onPressed: () => unawaited(_createApiToken(context, ref, service)),
        icon: const Icon(Icons.add_rounded, size: 18),
        label: Text(l10n.headingCreateApiKey),
      ),
      child: tokensAsync.when(
        data: (tokens) {
          if (tokens.isEmpty) {
            return Text(
              l10n.personalApiTokensTitle,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            );
          }

          return Column(
            children: [
              for (final token in tokens)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.key_rounded),
                  title: Text(token.label),
                  subtitle: token.prefix == null ? null : Text(token.prefix!),
                  trailing: TextButton(
                    onPressed: () async {
                      try {
                        await service.revokeApiToken(token.id);
                        ref.invalidate(personalApiTokensProvider);
                      } catch (error) {
                        if (context.mounted) {
                          _showError(context, l10n.personalApiTokenRevoke, error);
                        }
                      }
                    },
                    child: Text(l10n.personalApiTokenRevoke),
                  ),
                ),
            ],
          );
        },
        loading: () => const Center(child: YaabsaCircularProgressIndicator()),
        error: (error, _) => Text(
          l10n.errorOperationFailed(l10n.personalApiTokensTitle, error.toString()),
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }

  Widget _buildReaderSyncSection(
    BuildContext context,
    WidgetRef ref,
    String baseUrl,
    BackendUserTokensService service,
  ) {
    final l10n = context.l10n;
    final overviewAsync = ref.watch(readerSyncTokensProvider);

    return _SectionCard(
      title: l10n.readerSyncTokensTitle,
      trailing: FilledButton.tonalIcon(
        onPressed: () => unawaited(_createReaderToken(context, ref, service)),
        icon: const Icon(Icons.add_rounded, size: 18),
        label: Text(l10n.readerSyncTokenCreate),
      ),
      child: overviewAsync.when(
        data: (overview) {
          if (overview == null) {
            return const SizedBox.shrink();
          }

          final kosyncUrl = _resolveServerUrl(baseUrl, overview.syncPath);
          final opdsUrl = _resolveServerUrl(baseUrl, overview.opdsPath);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (kosyncUrl != null)
                _CopyableUrlRow(
                  label: l10n.readerSyncKosyncUrl,
                  url: kosyncUrl,
                  onCopy: () => unawaited(copyTokenValue(context, kosyncUrl)),
                ),
              if (opdsUrl != null)
                _CopyableUrlRow(
                  label: l10n.readerSyncOpdsUrl,
                  url: opdsUrl,
                  onCopy: () => unawaited(copyTokenValue(context, opdsUrl)),
                ),
              if (overview.tokens.isNotEmpty) const Divider(height: 20),
              for (final token in overview.tokens)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.menu_book_rounded),
                  title: Text(token.name),
                  trailing: TextButton(
                    onPressed: () async {
                      try {
                        await service.revokeReaderToken(token.id);
                        ref.invalidate(readerSyncTokensProvider);
                      } catch (error) {
                        if (context.mounted) {
                          _showError(context, l10n.readerSyncTokenRevoke, error);
                        }
                      }
                    },
                    child: Text(l10n.readerSyncTokenRevoke),
                  ),
                ),
            ],
          );
        },
        loading: () => const Center(child: YaabsaCircularProgressIndicator()),
        error: (error, _) => Text(
          l10n.errorOperationFailed(l10n.readerSyncTokensTitle, error.toString()),
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }

  Widget _buildRecoveryCodeSection(BuildContext context, BackendAccountSecurityService service) {
    final l10n = context.l10n;

    return _SectionCard(
      title: l10n.recoveryCodeTitle,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          FilledButton.tonalIcon(
            onPressed: () async {
              try {
                final code = await service.generateRecoveryCode();
                if (!context.mounted) {
                  return;
                }

                await showSecretCopyDialog(
                  context,
                  title: l10n.recoveryCodeTitle,
                  notice: l10n.recoveryCodeCreatedNotice,
                  secret: code,
                );
              } catch (error) {
                if (context.mounted) {
                  _showError(context, l10n.recoveryCodeGenerate, error);
                }
              }
            },
            icon: const Icon(Icons.security_rounded, size: 18),
            label: Text(l10n.recoveryCodeGenerate),
          ),
          OutlinedButton.icon(
            onPressed: () async {
              try {
                await service.deleteRecoveryCode();
                if (!context.mounted) {
                  return;
                }

                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(l10n.recoveryCodeClear), behavior: SnackBarBehavior.floating));
              } catch (error) {
                if (context.mounted) {
                  _showError(context, l10n.recoveryCodeClear, error);
                }
              }
            },
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            label: Text(l10n.recoveryCodeClear),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child, this.trailing});

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                  ?trailing,
                ],
              ),
              const SizedBox(height: 12),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _CopyableUrlRow extends StatelessWidget {
  const _CopyableUrlRow({required this.label, required this.url, required this.onCopy});

  final String label;
  final String url;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: theme.textTheme.labelMedium),
      subtitle: SelectableText(url, style: theme.textTheme.bodySmall),
      trailing: IconButton(tooltip: context.l10n.actionCopy, icon: const Icon(Icons.copy_rounded), onPressed: onCopy),
    );
  }
}
