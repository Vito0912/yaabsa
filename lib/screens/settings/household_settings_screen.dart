import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/settings/admin_users/device_pairing_dialog.dart';
import 'package:yaabsa/features/settings/registry/settings_routes.dart';
import 'package:yaabsa/provider/account/account_features_providers.dart';
import 'package:yaabsa/screens/settings/household_member_dialog.dart';
import 'package:yaabsa/screens/settings/settings_page_scaffold.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class HouseholdSettingsScreen extends ConsumerWidget {
  const HouseholdSettingsScreen({super.key});

  static const String routeName = SettingsRoutes.household;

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

  Future<void> _createMember(BuildContext context, WidgetRef ref, MediaBackend backend) async {
    final service = backend.household;
    if (service == null) {
      return;
    }

    final result = await showCreateHouseholdMemberDialog(context, backend: backend);
    if (result == null) {
      return;
    }

    try {
      await service.createMember(
        name: result.name,
        kind: result.kind,
        access: result.access,
        sharedCollectionIds: result.collectionIds,
      );
      ref.invalidate(householdMembersProvider);
    } catch (error) {
      if (context.mounted) {
        _showError(context, context.l10n.householdMemberAdd, error);
      }
    }
  }

  Future<void> _deleteMember(
    BuildContext context,
    WidgetRef ref,
    BackendHouseholdService service,
    HouseholdMember member,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.householdMemberDeleteConfirm(member.name)),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.actionCancel)),
          FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(l10n.actionDelete)),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }

    try {
      await service.deleteMember(member.id);
      ref.invalidate(householdMembersProvider);
    } catch (error) {
      if (context.mounted) {
        _showError(context, l10n.actionDelete, error);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final backend = ref.watch(activeBackendProvider);
    final caps = ref.watch(effectiveCapabilitiesProvider).backend.account;
    final service = backend?.household;

    return SettingsPageScaffold(
      title: l10n.settingsHousehold,
      embedded: true,
      showEmbeddedBackButton: true,
      children: [
        if (caps.supportsHouseholdSharing && service != null) ...[
          _buildSharingCard(context, ref, service),
          _buildListeningNowCard(context, ref),
        ],
        if (caps.supportsHouseholdMembers && backend != null && service != null)
          _buildMembersCard(context, ref, backend, service),
      ],
    );
  }

  Widget _buildSharingCard(BuildContext context, WidgetRef ref, BackendHouseholdService service) {
    final l10n = context.l10n;
    final settingsAsync = ref.watch(householdSettingsProvider);

    return _HouseholdCard(
      child: settingsAsync.when(
        data: (settings) {
          final isSharing = settings?.shareListening ?? false;
          return SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: isSharing,
            title: Text(l10n.householdShareListeningTitle),
            subtitle: Text(l10n.householdShareListeningDesc),
            onChanged: (nextValue) async {
              try {
                await service.setShareListening(shareListening: nextValue);
                ref.invalidate(householdSettingsProvider);
                ref.invalidate(householdListeningProvider);
              } catch (error) {
                if (context.mounted) {
                  _showError(context, l10n.householdShareListeningTitle, error);
                }
              }
            },
          );
        },
        loading: () => const Center(child: YaabsaCircularProgressIndicator()),
        error: (error, _) => Text(
          l10n.errorOperationFailed(l10n.householdShareListeningTitle, error.toString()),
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }

  Widget _buildListeningNowCard(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final listeningAsync = ref.watch(householdListeningProvider);

    return _HouseholdCard(
      title: l10n.householdListeningNowTitle,
      trailing: IconButton(
        tooltip: l10n.actionRefresh,
        icon: const Icon(Icons.refresh_rounded),
        onPressed: () => ref.invalidate(householdListeningProvider),
      ),
      child: listeningAsync.when(
        data: (overview) {
          final entries = overview?.entries ?? const <HouseholdListeningEntry>[];
          if (entries.isEmpty) {
            return Text(
              l10n.householdListeningEmpty,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            );
          }

          return Column(
            children: [
              for (final entry in entries)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    child: Text(entry.username.isEmpty ? '?' : entry.username.substring(0, 1).toUpperCase()),
                  ),
                  title: Text(entry.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text(
                    [entry.username, if (entry.author != null && entry.author!.isNotEmpty) entry.author!].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          );
        },
        loading: () => const Center(child: YaabsaCircularProgressIndicator()),
        error: (error, _) => Text(
          l10n.errorOperationFailed(l10n.householdListeningNowTitle, error.toString()),
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }

  Widget _buildMembersCard(BuildContext context, WidgetRef ref, MediaBackend backend, BackendHouseholdService service) {
    final l10n = context.l10n;
    final membersAsync = ref.watch(householdMembersProvider);

    return _HouseholdCard(
      title: l10n.householdMembersTitle,
      trailing: FilledButton.tonalIcon(
        onPressed: () => unawaited(_createMember(context, ref, backend)),
        icon: const Icon(Icons.person_add_alt_1_outlined, size: 18),
        label: Text(l10n.householdMemberAdd),
      ),
      child: membersAsync.when(
        data: (overview) {
          final members = overview?.members ?? const <HouseholdMember>[];
          if (members.isEmpty) {
            return Text(
              l10n.householdMembersTitle,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            );
          }

          return Column(
            children: [
              for (final member in members)
                _MemberTile(
                  member: member,
                  service: service,
                  serverUrl: backend.baseUrl,
                  onDelete: () => unawaited(_deleteMember(context, ref, service, member)),
                ),
            ],
          );
        },
        loading: () => const Center(child: YaabsaCircularProgressIndicator()),
        error: (error, _) => Text(
          l10n.errorOperationFailed(l10n.householdMembersTitle, error.toString()),
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }
}

class _HouseholdCard extends StatelessWidget {
  const _HouseholdCard({required this.child, this.title, this.trailing});

  final Widget child;
  final String? title;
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
              if (title != null) ...[
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Text(title!, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    ?trailing,
                  ],
                ),
                const SizedBox(height: 12),
              ],
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _MemberTile extends ConsumerWidget {
  const _MemberTile({required this.member, required this.service, required this.serverUrl, required this.onDelete});

  final HouseholdMember member;
  final BackendHouseholdService service;
  final String serverUrl;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final kindLabel = member.kind.toLowerCase() == 'kid' ? l10n.householdMemberKindKid : l10n.householdMemberKindAdult;
    final accessLabel = member.access.toLowerCase() == 'all'
        ? l10n.householdMemberAccessAll
        : l10n.householdMemberAccessCollections;
    final subtitleParts = <String>[kindLabel, accessLabel, if (member.disabled) l10n.statusDisabled];

    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      leading: CircleAvatar(child: Text(member.name.isEmpty ? '?' : member.name.substring(0, 1).toUpperCase())),
      title: Text(member.name),
      subtitle: Text(subtitleParts.join(' · ')),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: l10n.householdMemberPairDevice,
            icon: const Icon(Icons.qr_code_2_rounded),
            onPressed: () {
              unawaited(
                showDevicePairingDialog(
                  context,
                  createTicket: () => service.createMemberPairingTicket(member.id),
                  serverUrl: serverUrl,
                  title: '${l10n.householdMemberPairDevice}: ${member.name}',
                ),
              );
            },
          ),
          IconButton(tooltip: l10n.actionDelete, icon: const Icon(Icons.delete_outline_rounded), onPressed: onDelete),
        ],
      ),
      children: [
        HouseholdMemberDevicesList(memberId: member.id, service: service),
        _MemberReaderTokensList(memberId: member.id, service: service),
      ],
    );
  }
}

class _MemberReaderTokensList extends ConsumerWidget {
  const _MemberReaderTokensList({required this.memberId, required this.service});

  final String memberId;
  final BackendHouseholdService service;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final tokensAsync = ref.watch(householdMemberReaderTokensProvider(memberId));

    return tokensAsync.when(
      data: (tokens) {
        if (tokens.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(
                l10n.readerSyncTokensTitle,
                style: Theme.of(context).textTheme.labelMedium
                    ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
            ),
            for (final token in tokens)
              ListTile(
                dense: true,
                contentPadding: const EdgeInsets.only(left: 16, right: 0),
                leading: const Icon(Icons.menu_book_outlined, size: 18),
                title: Text(token.name),
                trailing: TextButton(
                  onPressed: () async {
                    try {
                      await service.revokeMemberReaderToken(memberId, token.id);
                      ref.invalidate(householdMemberReaderTokensProvider(memberId));
                    } catch (error) {
                      if (!context.mounted) {
                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.errorOperationFailed(l10n.readerSyncTokenRevoke, error.toString())),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  child: Text(l10n.readerSyncTokenRevoke),
                ),
              ),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (error, _) => Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
        child: Text(l10n.errorOperationFailed(l10n.readerSyncTokensTitle, error.toString())),
      ),
    );
  }
}
