import 'package:backend_core/backend_core.dart' show CoverAsset;
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/features/library/widgets/library_entity_list_card.dart';
import 'package:yaabsa/util/globals.dart';

class AuthorCard extends StatelessWidget {
  const AuthorCard({
    super.key,
    required this.name,
    this.image,
    this.subtitle,
    this.description,
    this.compact = false,
    this.onTap,
  });

  final String name;
  final CoverAsset? image;
  final String? subtitle;
  final String? description;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final imageSize = compact ? (context.isMobile ? 54.0 : 58.0) : (context.isMobile ? 64.0 : 72.0);
    final titleStyle = compact ? Theme.of(context).textTheme.bodyLarge : Theme.of(context).textTheme.titleMedium;
    return LibraryEntityListCard(
      leading: AuthorImage(image: image, width: imageSize, height: imageSize, borderRadius: 12),
      title: name,
      subtitle: subtitle,
      description: description,
      titleStyle: titleStyle,
      compact: compact,
      onTap: onTap,
    );
  }
}

class AuthorImage extends StatelessWidget {
  const AuthorImage({super.key, this.image, required this.width, required this.height, this.borderRadius = 14});

  final CoverAsset? image;
  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    if (image == null) {
      return _AuthorImagePlaceholder(width: width, height: height, borderRadius: borderRadius);
    }

    return BackendCoverImage(
      cover: image,
      width: width,
      height: height,
      requestWidth: width > 0 ? width.round() : null,
      borderRadius: borderRadius,
      failurePlaceholder: _AuthorImagePlaceholder(width: width, height: height, borderRadius: 0),
    );
  }
}

class _AuthorImagePlaceholder extends StatelessWidget {
  const _AuthorImagePlaceholder({required this.width, required this.height, required this.borderRadius});

  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colorScheme.surfaceContainerHighest, colorScheme.surfaceContainer],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Icon(Icons.person_outline_rounded, size: width * 0.45, color: colorScheme.onSurfaceVariant),
      ),
    );
  }
}
