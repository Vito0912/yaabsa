import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_registry.dart';

class BackendBrandIcon extends StatelessWidget {
  const BackendBrandIcon({
    super.key,
    this.descriptor,
    this.assetPath,
    this.size = 20,
    this.fallbackColor,
    this.showTooltip = false,
  });

  final BackendDescriptor? descriptor;
  final String? assetPath;
  final double size;
  final Color? fallbackColor;
  final bool showTooltip;

  @override
  Widget build(BuildContext context) {
    final resolvedPath = assetPath ?? descriptor?.iconAssetPath;
    final color = fallbackColor ?? Theme.of(context).colorScheme.onSurfaceVariant;

    Widget icon;
    if (resolvedPath == null || resolvedPath.isEmpty) {
      icon = Icon(Icons.dns_outlined, size: size, color: color);
    } else if (resolvedPath.toLowerCase().endsWith('.svg')) {
      icon = SvgPicture.asset(
        resolvedPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
        placeholderBuilder: (_) {
          return Icon(Icons.dns_outlined, size: size, color: color);
        },
      );
    } else {
      icon = Image.asset(
        resolvedPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) {
          return Icon(Icons.dns_outlined, size: size, color: color);
        },
      );
    }

    final tooltip = showTooltip ? descriptor?.displayName : null;
    if (tooltip != null && tooltip.isNotEmpty) {
      return Tooltip(message: tooltip, child: icon);
    }

    return icon;
  }
}
