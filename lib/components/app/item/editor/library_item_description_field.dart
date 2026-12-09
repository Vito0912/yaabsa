import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/item/editor/library_item_description_controller.dart';
import 'package:yaabsa/components/common/inputs/rich_text_quill_field.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

class LibraryItemDescriptionField extends StatelessWidget {
  const LibraryItemDescriptionField({
    super.key,
    required this.controller,
    required this.editorHeight,
    this.enabled = true,
  });

  final LibraryItemDescriptionController controller;
  final double editorHeight;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        return RichTextQuillField(
          label: context.l10n.fieldDescription,
          controller: controller.visual,
          editorHeight: editorHeight,
          placeholder: context.l10n.fieldDescriptionHint,
          enabled: enabled,
          showFormattingToolbar: !controller.isHtml,
          toolbarTrailing: IconButton(
            key: const ValueKey('description-editor-mode'),
            tooltip: controller.isHtml ? context.l10n.descriptionEditorVisual : context.l10n.descriptionEditorHtml,
            isSelected: controller.isHtml,
            icon: const Icon(Icons.code_rounded),
            selectedIcon: const Icon(Icons.code_off_rounded),
            onPressed: enabled ? () => controller.setHtmlMode(!controller.isHtml) : null,
          ),
          editor: controller.isHtml
              ? Padding(
                  padding: const EdgeInsets.all(8),
                  child: StyledTextField(
                    controller: controller.source,
                    enabled: enabled,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    keyboardType: TextInputType.multiline,
                    autocorrect: false,
                    smartDashesType: SmartDashesType.disabled,
                    smartQuotesType: SmartQuotesType.disabled,
                    enableSuggestions: false,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: 'monospace'),
                  ),
                )
              : null,
        );
      },
    );
  }
}
