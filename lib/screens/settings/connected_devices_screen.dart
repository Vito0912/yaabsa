import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/features/settings/registry/settings_routes.dart';
import 'package:yaabsa/provider/account/account_features_providers.dart';
import 'package:yaabsa/screens/settings/settings_page_scaffold.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class ConnectedDevicesScreen extends ConsumerWidget {
  const ConnectedDevicesScreen({super.key});

  static const String routeName = SettingsRoutes.connectedDevices;

  Future<void> _confirmAndRevoke(
    BuildContext context,
    WidgetRef ref,
    BackendConnectedDevicesService service,
    ConnectedDevice device,
  ) async {
    final result = await showDialog<({bool confirmed, bool alsoMembers})>(
      context: context,
      builder: (_) => _RevokeDeviceDialog(device: device),
    );
    if (result == null || !result.confirmed) {
      return;
    }

    try {
      await service.revokeDevice(device.id, alsoMembers: result.alsoMembers);
      ref.invalidate(connectedDevicesProvider);
    } catch (error) {
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.errorOperationFailed(context.l10n.connectedDeviceRevoke, error.toString())),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final devicesAsync = ref.watch(connectedDevicesProvider);
    final service = ref.watch(activeBackendProvider)?.connectedDevices;

    return SettingsPageScaffold(
      title: l10n.settingsConnectedDevices,
      embedded: true,
      showEmbeddedBackButton: true,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              tooltip: l10n.actionRefresh,
              icon: const Icon(Icons.refresh_rounded),
              onPressed: () => ref.invalidate(connectedDevicesProvider),
            ),
          ),
        ),
        devicesAsync.when(
          data: (devices) {
            if (devices.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
                child: Center(
                  child: Text(
                    l10n.connectedDevicesEmpty,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                  ),
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  for (final device in devices)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ConnectedDeviceCard(
                        device: device,
                        onRevoke: service == null
                            ? null
                            : () => unawaited(_confirmAndRevoke(context, ref, service, device)),
                      ),
                    ),
                ],
              ),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: YaabsaCircularProgressIndicator()),
          ),
          error: (error, _) => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  l10n.errorOperationFailed(l10n.settingsConnectedDevices, error.toString()),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: () => ref.invalidate(connectedDevicesProvider),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(l10n.actionRetry),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ConnectedDeviceCard extends StatelessWidget {
  const _ConnectedDeviceCard({required this.device, required this.onRevoke});

  final ConnectedDevice device;
  final VoidCallback? onRevoke;

  String _formatMetadata(BuildContext context) {
    final parts = <String>[];
    final clientName = device.clientName?.trim();
    if (clientName != null && clientName.isNotEmpty) {
      parts.add(clientName);
    }

    final ip = device.lastIp?.trim();
    if (ip != null && ip.isNotEmpty) {
      parts.add(ip);
    }

    final lastSeenMs = device.lastSeenEpochMs;
    if (lastSeenMs != null) {
      final date = DateTime.fromMillisecondsSinceEpoch(lastSeenMs).toLocal();
      final formatted = MaterialLocalizations.of(context).formatShortDate(date);
      parts.add(formatted);
    }

    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final metadata = _formatMetadata(context);

    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  device.kind.toLowerCase().contains('mobile') ? Icons.smartphone_rounded : Icons.devices_rounded,
                  color: device.isCurrent ? colorScheme.primary : colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(device.name, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                          if (device.isCurrent)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                l10n.connectedDeviceCurrent,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                      if (metadata.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(metadata, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                      ],
                    ],
                  ),
                ),
                if (onRevoke != null) TextButton(onPressed: onRevoke, child: Text(l10n.connectedDeviceRevoke)),
              ],
            ),
            if (device.memberSignIns.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final member in device.memberSignIns)
                    Chip(label: Text(member.memberName), visualDensity: VisualDensity.compact),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RevokeDeviceDialog extends StatefulWidget {
  const _RevokeDeviceDialog({required this.device});

  final ConnectedDevice device;

  @override
  State<_RevokeDeviceDialog> createState() => _RevokeDeviceDialogState();
}

class _RevokeDeviceDialogState extends State<_RevokeDeviceDialog> {
  bool _alsoMembers = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(l10n.connectedDeviceRevokeConfirm(widget.device.name)),
      content: widget.device.memberSignIns.isEmpty
          ? null
          : CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _alsoMembers,
              onChanged: (value) {
                setState(() {
                  _alsoMembers = value ?? false;
                });
              },
              title: Text(l10n.connectedDeviceRevokeAlsoMembers),
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop((confirmed: false, alsoMembers: false)),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop((confirmed: true, alsoMembers: _alsoMembers)),
          child: Text(l10n.connectedDeviceRevoke),
        ),
      ],
    );
  }
}
