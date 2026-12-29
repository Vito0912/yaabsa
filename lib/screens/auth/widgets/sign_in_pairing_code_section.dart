import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

class SignInPairingCodeSection extends StatelessWidget {
  const SignInPairingCodeSection({
    super.key,
    required this.controller,
    required this.isLoading,
    required this.onSubmit,
    this.onQrScanned,
  });

  final TextEditingController controller;
  final bool isLoading;
  final VoidCallback onSubmit;
  final ValueChanged<String>? onQrScanned;

  bool get _supportsCameraScanner => !kIsWeb && (Platform.isAndroid || Platform.isIOS || Platform.isMacOS);

  Future<void> _openScanner(BuildContext context) async {
    final scanned = await showDialog<String>(context: context, builder: (_) => const _PairingQrScannerDialog());
    if (scanned == null || scanned.trim().isEmpty) {
      return;
    }

    final callback = onQrScanned;
    if (callback != null) {
      callback(scanned.trim());
    } else {
      controller.text = scanned.trim();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: theme.colorScheme.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(context.l10n.authPairingCodeTitle, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                StyledTextField(
                  controller: controller,
                  enabled: !isLoading,
                  label: context.l10n.authPairingCodeLabel,
                  hintText: '9M4K-P2TQ-WX7V-3RHD',
                  textCapitalization: TextCapitalization.characters,
                  autocorrect: false,
                  enableSuggestions: false,
                  prefixIcon: const Icon(Icons.qr_code_2_outlined),
                  onSubmitted: (_) {
                    if (!isLoading) {
                      onSubmit();
                    }
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.tonalIcon(
                        onPressed: isLoading ? null : onSubmit,
                        icon: const Icon(Icons.link),
                        label: Text(context.l10n.authPairWithCode),
                      ),
                    ),
                    if (_supportsCameraScanner && onQrScanned != null) ...[
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: isLoading ? null : () => _openScanner(context),
                        icon: const Icon(Icons.qr_code_scanner_rounded),
                        label: Text(context.l10n.authScanQr),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PairingQrScannerDialog extends StatefulWidget {
  const _PairingQrScannerDialog();

  @override
  State<_PairingQrScannerDialog> createState() => _PairingQrScannerDialogState();
}

class _PairingQrScannerDialogState extends State<_PairingQrScannerDialog> {
  final MobileScannerController _controller = MobileScannerController();
  bool _handled = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.authScanPairingQrTitle),
      content: SizedBox(
        width: 300,
        height: 300,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: MobileScanner(
            controller: _controller,
            onDetect: (capture) {
              if (_handled) {
                return;
              }
              for (final barcode in capture.barcodes) {
                final raw = barcode.rawValue?.trim();
                if (raw != null && raw.isNotEmpty) {
                  _handled = true;
                  Navigator.of(context).pop(raw);
                  return;
                }
              }
            },
          ),
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.l10n.actionCancel))],
    );
  }
}
