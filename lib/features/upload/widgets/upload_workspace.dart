import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/util/l10n.dart';

class UploadWorkspace extends StatelessWidget {
  const UploadWorkspace({
    super.key,
    required this.onClose,
    required this.fileActions,
    this.title,
    this.destinationOptions,
    this.queue = const [],
  });

  final VoidCallback? onClose;
  final String? title;
  final Widget? destinationOptions;
  final Widget fileActions;
  final List<Widget> queue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final embedded = onClose == null;

    return Material(
      color: embedded ? Colors.transparent : theme.colorScheme.surface,
      child: SingleChildScrollView(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Padding(
              padding: embedded ? EdgeInsets.zero : const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!embedded) ...[
                    Row(
                      children: [
                        IconButton(
                          tooltip: context.l10n.actionBack,
                          onPressed: onClose,
                          icon: const Icon(Icons.arrow_back_rounded),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            title ?? context.l10n.actionUpload,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (destinationOptions != null) ...[destinationOptions!, const SizedBox(height: 10)],
                  fileActions,
                  ...queue,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
