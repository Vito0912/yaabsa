import 'dart:async';
import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

Future<void> showDevicePairingDialog(
  BuildContext context, {
  required Future<PairingTicket> Function() createTicket,
  required String serverUrl,
  String? title,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => _DevicePairingDialog(createTicket: createTicket, serverUrl: serverUrl, title: title),
  );
}

Future<void> showDevicePairingDialogForService(
  BuildContext context, {
  required BackendDevicePairingService pairingService,
  required String serverUrl,
  String? title,
}) {
  return showDevicePairingDialog(
    context,
    createTicket: pairingService.createPairingTicket,
    serverUrl: serverUrl,
    title: title,
  );
}

class _DevicePairingDialog extends StatefulWidget {
  const _DevicePairingDialog({required this.createTicket, required this.serverUrl, this.title});

  final Future<PairingTicket> Function() createTicket;
  final String serverUrl;
  final String? title;

  @override
  State<_DevicePairingDialog> createState() => _DevicePairingDialogState();
}

class _DevicePairingDialogState extends State<_DevicePairingDialog> {
  bool _loading = true;
  String? _error;
  String? _pairingToken;
  String? _qrData;
  DateTime? _expiresAt;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    unawaited(_generate());
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> _generate() async {
    _countdownTimer?.cancel();
    setState(() {
      _loading = true;
      _error = null;
      _pairingToken = null;
      _qrData = null;
      _expiresAt = null;
    });

    try {
      final ticket = await widget.createTicket();
      if (!mounted) {
        return;
      }

      final token = ticket.pairingToken.trim();
      final deepLink = ticket.deepLink?.trim();
      final resolvedBaseUrl = ticket.baseUrl?.trim();
      final baseUrl = (resolvedBaseUrl != null && resolvedBaseUrl.isNotEmpty) ? resolvedBaseUrl : widget.serverUrl;
      final serverName = ticket.serverName?.trim();
      final expiresEpochMs = ticket.expiresAtEpochMs;
      final expiresAt = expiresEpochMs != null
          ? DateTime.fromMillisecondsSinceEpoch(expiresEpochMs)
          : DateTime.now().add(const Duration(minutes: 10));

      final qrData = (deepLink != null && deepLink.isNotEmpty)
          ? deepLink
          : jsonEncode(<String, Object?>{
              'base_url': baseUrl,
              'pairing_token': token,
              if (serverName != null && serverName.isNotEmpty) 'server_name': serverName,
            });

      setState(() {
        _loading = false;
        _pairingToken = token;
        _qrData = qrData;
        _expiresAt = expiresAt;
      });

      _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) {
          _countdownTimer?.cancel();
          return;
        }
        setState(() {});
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _error = error.toString();
      });
    }
  }

  String _formatRemaining(BuildContext context) {
    final expiresAt = _expiresAt;
    if (expiresAt == null) {
      return '';
    }

    final remaining = expiresAt.difference(DateTime.now());
    if (remaining.isNegative || remaining.inSeconds <= 0) {
      return context.l10n.pairingTokenExpired;
    }

    final minutes = remaining.inMinutes;
    final seconds = remaining.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final remainingLabel = _formatRemaining(context);
    final isExpired = remainingLabel == context.l10n.pairingTokenExpired;

    return AlertDialog(
      title: Text(widget.title ?? context.l10n.pairingDialogTitle),
      content: SizedBox(
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (_loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: SizedBox(width: 40, height: 40, child: YaabsaCircularProgressIndicator()),
              )
            else if (_error != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(color: colorScheme.error),
                ),
              )
            else if (_qrData != null) ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: QrImageView(data: _qrData!, version: QrVersions.auto, size: 220, backgroundColor: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                context.l10n.pairingScanInstructions,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              if (remainingLabel.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  remainingLabel,
                  style: textTheme.labelMedium?.copyWith(
                    color: isExpired ? colorScheme.error : colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
      actions: [
        if (_pairingToken != null && _pairingToken!.isNotEmpty)
          TextButton.icon(
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: Text(context.l10n.pairingCopyToken),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: _pairingToken!));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.pairingTokenCopied)));
              }
            },
          ),
        TextButton.icon(
          icon: const Icon(Icons.refresh_rounded, size: 18),
          label: Text(context.l10n.actionRefresh),
          onPressed: _loading ? null : _generate,
        ),
        FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.l10n.actionClose)),
      ],
    );
  }
}
