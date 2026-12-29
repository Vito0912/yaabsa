import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class UserSwitcherAvatar extends StatelessWidget {
  const UserSwitcherAvatar({
    super.key,
    required this.username,
    required this.compact,
    required this.serverReachable,
    this.loading = false,
  });

  final String? username;
  final bool compact;
  final bool? serverReachable;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final avatarRadius = compact ? 13.0 : 14.0;
    final indicatorSize = compact ? 9.0 : 10.0;
    final displayInitial = username != null && username!.isNotEmpty ? username![0].toUpperCase() : null;

    final Widget avatarContent;
    if (loading) {
      avatarContent = YaabsaLoadingIndicator(
        size: avatarRadius * 2 - 8,
        color: colorScheme.onPrimary,
        semanticLabel: context.l10n.operationLoadUser,
      );
    } else if (displayInitial == null) {
      avatarContent = Icon(Icons.person_rounded, color: colorScheme.onPrimary, size: compact ? 18 : 20);
    } else {
      avatarContent = Text(
        displayInitial,
        style: TextStyle(color: colorScheme.onPrimary, fontSize: compact ? 10 : 11, fontWeight: FontWeight.w600),
      );
    }

    Color indicatorColor;
    String indicatorTooltip;
    if (serverReachable == true) {
      indicatorColor = const Color(0xFF2E7D32);
      indicatorTooltip = context.l10n.statusServerReachable;
    } else if (serverReachable == false) {
      indicatorColor = colorScheme.error;
      indicatorTooltip = context.l10n.statusServerUnreachable;
    } else {
      indicatorColor = colorScheme.outline;
      indicatorTooltip = context.l10n.statusCheckingServer;
    }

    return Tooltip(
      message: loading ? context.l10n.operationLoadUser : indicatorTooltip,
      waitDuration: const Duration(milliseconds: 450),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(radius: avatarRadius, backgroundColor: colorScheme.primary, child: avatarContent),
          if (!loading)
            Positioned(
              right: -1,
              bottom: -1,
              child: Container(
                width: indicatorSize,
                height: indicatorSize,
                decoration: BoxDecoration(
                  color: indicatorColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: colorScheme.surfaceContainerHigh, width: 1.2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
