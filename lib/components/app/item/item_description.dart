import 'package:material_ui/material_ui.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/util/l10n.dart';

class ItemDescription extends StatefulWidget {
  const ItemDescription({
    super.key,
    required this.item,
    this.descriptionOverride,
    this.useCard = true,
    this.initiallyExpanded = false,
  });

  final LibraryItem item;
  final String? descriptionOverride;
  final bool useCard;
  final bool initiallyExpanded;

  @override
  State<ItemDescription> createState() => _ItemDescriptionState();
}

class _ItemDescriptionState extends State<ItemDescription> {
  static final RegExp _richHtmlPattern = RegExp(r'<(a|img|ul|ol|table)\b', caseSensitive: false);

  late bool _expanded = widget.initiallyExpanded;
  String? _cachedSourceDescription;
  bool _cachedIsPlainText = false;
  String _cachedPreview = '';
  bool _cachedHasRichHtml = false;

  double? _lastMeasuredWidth;
  TextScaler? _lastMeasuredTextScaler;
  double? _lastMeasuredFontSize;
  bool _lastDidExceedMaxLines = false;

  @override
  void initState() {
    super.initState();
    _syncDescriptionCache();
  }

  @override
  void didUpdateWidget(covariant ItemDescription oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncDescriptionCache();
  }

  void _syncDescriptionCache() {
    final description = widget.descriptionOverride ?? widget.item.media?.bookMedia?.metadata.description;
    final isPlainText = widget.descriptionOverride != null;
    if (description == _cachedSourceDescription && isPlainText == _cachedIsPlainText) {
      return;
    }

    _cachedSourceDescription = description;
    _cachedIsPlainText = isPlainText;
    if (description == null || description.trim().isEmpty) {
      _cachedPreview = '';
      _cachedHasRichHtml = false;
    } else {
      _cachedPreview = isPlainText ? description : _plainTextPreview(description);
      _cachedHasRichHtml = !isPlainText && _richHtmlPattern.hasMatch(description);
    }

    _lastMeasuredWidth = null;
    _lastMeasuredTextScaler = null;
    _lastMeasuredFontSize = null;
    _lastDidExceedMaxLines = false;
  }

  bool _didExceedMaxLines({
    required BuildContext context,
    required double maxWidth,
    required TextStyle? previewStyle,
    required TextScaler textScaler,
  }) {
    final fontSize = previewStyle?.fontSize;
    if (_lastMeasuredWidth == maxWidth && _lastMeasuredTextScaler == textScaler && _lastMeasuredFontSize == fontSize) {
      return _lastDidExceedMaxLines;
    }

    final painter = TextPainter(
      text: TextSpan(text: _cachedPreview, style: previewStyle),
      textDirection: Directionality.of(context),
      textScaler: textScaler,
      maxLines: 3,
    )..layout(maxWidth: maxWidth);
    final didExceed = painter.didExceedMaxLines;
    painter.dispose();

    _lastMeasuredWidth = maxWidth;
    _lastMeasuredTextScaler = textScaler;
    _lastMeasuredFontSize = fontSize;
    _lastDidExceedMaxLines = didExceed;
    return didExceed;
  }

  @override
  Widget build(BuildContext context) {
    final description = _cachedSourceDescription;

    if (description != null && description.trim().isNotEmpty) {
      final isPlainText = _cachedIsPlainText;
      final preview = _cachedPreview;

      final content = Padding(
        padding: const EdgeInsets.all(12),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final previewStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4);
            final textScaler = MediaQuery.textScalerOf(context);
            final canExpand = _expanded || _cachedHasRichHtml
                ? true
                : _didExceedMaxLines(
                    context: context,
                    maxWidth: constraints.maxWidth,
                    previewStyle: previewStyle,
                    textScaler: textScaler,
                  );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.headingAboutThisBook, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                if (_expanded && isPlainText)
                  SelectionArea(child: Text(description, style: previewStyle))
                else if (_expanded)
                  SelectionArea(
                    child: HtmlWidget(
                      description,
                      textStyle: TextStyle(
                        fontSize: Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      customStylesBuilder: (element) {
                        if (element.localName == 'p') {
                          return const <String, String>{'margin': '0 0 12px 0', 'padding': '0'};
                        }

                        return null;
                      },
                    ),
                  )
                else
                  Text(preview, maxLines: 3, overflow: TextOverflow.ellipsis, style: previewStyle),
                if (canExpand || _expanded) ...[
                  const SizedBox(height: 4),
                  TextButton.icon(
                    icon: Icon(_expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded),
                    onPressed: () {
                      setState(() {
                        _expanded = !_expanded;
                      });
                    },
                    label: Text(_expanded ? context.l10n.actionShowLess : context.l10n.actionReadMore),
                  ),
                ],
              ],
            );
          },
        ),
      );

      if (!widget.useCard) {
        return content;
      }

      return Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        clipBehavior: Clip.antiAlias,
        child: content,
      );
    }
    return const SizedBox.shrink();
  }
}

String _plainTextPreview(String htmlText) {
  final spacedHtml = htmlText.replaceAll(RegExp(r'</(p|div|li|h[1-6])>|<br\s*/?>', caseSensitive: false), ' ');
  final withoutTags = html_parser.parseFragment(spacedHtml).text ?? '';
  final normalizedSpaces = withoutTags.replaceAll(RegExp(r'\s+'), ' ').trim();
  return normalizedSpaces;
}
