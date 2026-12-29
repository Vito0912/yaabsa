import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/components/app/item/editor/library_item_edit_models.dart';
import 'package:yaabsa/components/app/item/editor/library_item_editor_form.dart';
import 'package:yaabsa/ui/previews/preview_theme.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';
import 'package:yaabsa/components/app/item/editor/library_item_description_field.dart';
import 'package:yaabsa/components/app/item/editor/library_item_description_controller.dart';

void main() {
  final modeButton = find.byKey(const ValueKey('description-editor-mode'));

  for (final width in [320.0, 800.0]) {
    testWidgets('description modes fit at width $width with enlarged text', (tester) async {
      final controller = LibraryItemDescriptionController(previewDescriptionHtml);
      addTearDown(controller.dispose);
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        YaabsaPreviewApp(
          child: MediaQuery(
            data: MediaQueryData(size: Size(width, 900), textScaler: const TextScaler.linear(2)),
            child: ListView(children: [LibraryItemDescriptionField(controller: controller, editorHeight: 250)]),
          ),
        ),
      );

      expect(find.byType(ChoiceChip), findsNothing);
      expect(find.byType(Switch), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.tap(modeButton);
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(modeButton);
      await tester.pumpAndSettle();
      expect(controller.html, previewDescriptionHtml);
      expect(tester.takeException(), isNull);
    });
  }

  for (final returnToVisual in [false, true]) {
    testWidgets('raw HTML changes save with return to visual mode: $returnToVisual', (tester) async {
      LibraryItemEditorDiff? savedDiff;
      await tester.pumpWidget(
        YaabsaPreviewApp(
          child: LibraryItemEditorForm(
            item: previewDescriptionLibraryItem,
            isSaving: false,
            onSave: (diff) async {
              savedDiff = diff;
            },
          ),
        ),
      );

      final formScroll = find.descendant(of: find.byType(ListView).first, matching: find.byType(Scrollable)).first;
      await tester.scrollUntilVisible(modeButton, 300, scrollable: formScroll);
      await tester.pumpAndSettle();
      await tester.tap(modeButton);
      await tester.pumpAndSettle();

      final repaired = previewDescriptionHtml.replaceFirst('class="imported"', 'class="repaired"');
      final source = find.descendant(of: find.byType(LibraryItemDescriptionField), matching: find.byType(TextField));
      await tester.enterText(source, repaired);
      if (returnToVisual) {
        await tester.tap(modeButton);
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text('Save').first);
      await tester.pumpAndSettle();

      expect(savedDiff?.request.metadata?.description, repaired);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('metadata fields save controller values without parent change callbacks', (tester) async {
    LibraryItemEditorDiff? savedDiff;

    await tester.pumpWidget(
      YaabsaPreviewApp(
        child: Scaffold(
          body: LibraryItemEditorForm(
            item: const LibraryItem(id: 'preview-item', ino: 'preview-item', media: null, libraryFiles: null),
            isSaving: false,
            onSave: (diff) async {
              savedDiff = diff;
            },
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField).first, 'A new title');
    await tester.tap(find.text('Save').first);
    await tester.pumpAndSettle();

    expect(savedDiff, isNotNull);
    expect(savedDiff!.hasChanges, isTrue);
    expect(savedDiff!.request.metadata?.title, 'A new title');
    expect(tester.takeException(), isNull);
  });
}
