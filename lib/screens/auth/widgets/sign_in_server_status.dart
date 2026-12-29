import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:backend_abs/api/me/status.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class SignInServerStatus extends StatelessWidget {
  const SignInServerStatus({
    super.key,
    required this.isLoading,
    required this.status,
    this.probeResult,
    required this.error,
  });

  final bool isLoading;
  final ServerStatus? status;
  final ServerProbeResult? probeResult;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    if (isLoading) {
      return Row(
        children: [
          SizedBox(
            height: 14,
            width: 14,
            child: YaabsaCircularProgressIndicator(strokeWidth: 2, color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(width: 8),
          Text(
            context.l10n.statusCheckingServer,
            style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ],
      );
    }

    if (status != null || probeResult != null) {
      final isUnsupported = probeResult != null && !probeResult!.isVersionSupported;
      final minVersion = probeResult?.minimumSupportedVersion?.trim();
      final label = isUnsupported && minVersion != null && minVersion.isNotEmpty
          ? '${_buildLabel()} · ${context.l10n.serverVersionRequired(minVersion)}'
          : _buildLabel();
      return Row(
        children: [
          Icon(
            isUnsupported ? Icons.cancel_rounded : Icons.check_circle_rounded,
            size: 16,
            color: isUnsupported ? colorScheme.error : colorScheme.primary,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: isUnsupported ? colorScheme.error : colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      );
    }

    if (error != null) {
      return Text(error!, style: textTheme.bodySmall?.copyWith(color: colorScheme.error));
    }

    return const SizedBox.shrink();
  }

  String _buildLabel() {
    if (probeResult != null) {
      final version = probeResult!.serverVersion?.trim();
      if (version != null && version.isNotEmpty) {
        return '${probeResult!.displayName} $version';
      }

      return probeResult!.displayName;
    }

    return status!.serverVersion;
  }
}
