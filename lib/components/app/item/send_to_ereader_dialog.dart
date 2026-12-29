import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> showSendToEreaderDialog(
  BuildContext context, {
  required BackendEreaderDeliveryService service,
  required String itemId,
}) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => _SendToEreaderDialog(service: service, itemId: itemId),
  );
}

class _SendToEreaderDialog extends StatefulWidget {
  const _SendToEreaderDialog({required this.service, required this.itemId});

  final BackendEreaderDeliveryService service;
  final String itemId;

  @override
  State<_SendToEreaderDialog> createState() => _SendToEreaderDialogState();
}

class _SendToEreaderDialogState extends State<_SendToEreaderDialog> {
  final TextEditingController _emailController = TextEditingController();
  List<EreaderDevice> _devices = const <EreaderDevice>[];
  String? _selectedDeviceId;
  bool _loading = true;
  bool _sending = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_loadDevices());
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadDevices() async {
    try {
      final devices = await widget.service.listDevices();
      if (!mounted) {
        return;
      }

      setState(() {
        _devices = devices;
        _selectedDeviceId = devices.isNotEmpty ? devices.first.id : null;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() => _loading = false);
    }
  }

  Future<void> _send() async {
    final deviceIdentifier = _devices.isNotEmpty ? _selectedDeviceId : _emailController.text.trim();
    setState(() {
      _sending = true;
      _error = null;
    });

    try {
      final result = await widget.service.sendToDevice(
        itemIds: <String>[widget.itemId],
        deviceIdentifier: deviceIdentifier != null && deviceIdentifier.isNotEmpty ? deviceIdentifier : null,
      );
      if (!mounted) {
        return;
      }

      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.ereaderSendSuccess(result.sentCount))));
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error.toString();
          _sending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(l10n.actionSendToEreader),
      content: _loading
          ? const SizedBox(height: 72, child: Center(child: CircularProgressIndicator()))
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
                  ),
                if (_devices.isNotEmpty)
                  for (final device in _devices)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        _selectedDeviceId == device.id
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_off_rounded,
                        color: _selectedDeviceId == device.id
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                      title: Text(device.name),
                      subtitle: Text(device.email),
                      onTap: () => setState(() => _selectedDeviceId = device.id),
                    )
                else
                  StyledTextField(
                    controller: _emailController,
                    label: l10n.ereaderEmailOptionalLabel,
                    hintText: l10n.ereaderEmailOptionalHint,
                    keyboardType: TextInputType.emailAddress,
                  ),
              ],
            ),
      actions: [
        TextButton(onPressed: _sending ? null : () => Navigator.of(context).pop(), child: Text(l10n.actionCancel)),
        FilledButton.icon(
          onPressed: (_loading || _sending) ? null : () => unawaited(_send()),
          icon: const Icon(Icons.send_rounded, size: 18),
          label: Text(l10n.actionSend),
        ),
      ],
    );
  }
}
