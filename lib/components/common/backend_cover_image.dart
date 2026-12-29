import 'package:backend_core/backend_core.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/cover_loading_placeholder.dart';
import 'package:yaabsa/components/common/cover_placeholder.dart';
import 'package:yaabsa/components/common/local_cover_image.dart';

class BackendCoverImage extends StatelessWidget {
  const BackendCoverImage({
    super.key,
    this.cover,
    this.localCoverPath,
    this.cacheKey,
    this.width,
    this.height,
    this.requestWidth,
    this.requestHeight,
    this.raw = false,
    this.borderRadius = 14,
    this.fit = BoxFit.cover,
    this.failurePlaceholder,
  });

  final CoverAsset? cover;
  final String? localCoverPath;
  final String? cacheKey;
  final double? width;
  final double? height;
  final int? requestWidth;
  final int? requestHeight;
  final bool raw;
  final double borderRadius;
  final BoxFit fit;
  final Widget? failurePlaceholder;

  @override
  Widget build(BuildContext context) {
    Widget buildFailurePlaceholder() => failurePlaceholder ?? CoverPlaceholder(borderRadius: borderRadius);

    final trimmedLocalPath = localCoverPath?.trim();
    if (trimmedLocalPath != null && trimmedLocalPath.isNotEmpty) {
      final image = LocalCoverImage(
        coverPath: trimmedLocalPath,
        cacheKey: cacheKey ?? trimmedLocalPath,
        placeholder: buildFailurePlaceholder(),
        width: width,
        height: height,
        cacheWidth: requestWidth,
        cacheHeight: requestHeight,
        fit: fit,
      );
      if (borderRadius <= 0) {
        return image;
      }

      return ClipRRect(borderRadius: BorderRadius.circular(borderRadius), child: image);
    }

    final resolvedUri = cover?.resolvedUri(width: requestWidth, height: requestHeight, raw: raw);
    if (resolvedUri == null) {
      return buildFailurePlaceholder();
    }

    final image = CachedNetworkImage(
      imageUrl: resolvedUri.toString(),
      cacheKey: cacheKey ?? cover?.cacheKey,
      httpHeaders: cover?.headers.isEmpty == true ? null : cover?.headers,
      width: width,
      height: height,
      memCacheWidth: requestWidth,
      memCacheHeight: requestHeight,
      fit: fit,
      placeholder: (context, url) => CoverLoadingPlaceholder(borderRadius: borderRadius),
      errorBuilder: (context, url, error) => buildFailurePlaceholder(),
    );
    if (borderRadius <= 0) {
      return image;
    }

    return ClipRRect(borderRadius: BorderRadius.circular(borderRadius), child: image);
  }
}
