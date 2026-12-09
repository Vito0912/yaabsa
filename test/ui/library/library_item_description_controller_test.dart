import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/item/editor/library_item_description_controller.dart';

void main() {
  const original = 'Text <i>before</i> a paragraph<p class="imported">More &amp; more.</p>';
  late LibraryItemDescriptionController controller;

  setUp(() {
    controller = LibraryItemDescriptionController(original);
  });

  tearDown(() {
    controller.dispose();
  });

  test('opening HTML exposes the original imported markup', () {
    controller.setHtmlMode(true);

    expect(controller.source.text, original);
    expect(controller.html, original);
  });

  test('mode changes preserve exact HTML without visual edits', () {
    controller.setHtmlMode(true);
    const repaired = '<section data-source="provider"><p>Text <i>before</i> a paragraph</p></section>';
    controller.source.text = repaired;
    controller.setHtmlMode(false);

    expect(controller.visual.document.toPlainText(), 'Text before a paragraph\n');
    expect(controller.html, repaired);

    controller.setHtmlMode(true);
    expect(controller.source.text, repaired);
  });

  test('markup-only edits are retained even when the visual document is identical', () {
    controller.setHtmlMode(true);
    final repaired = original.replaceFirst('class="imported"', 'class="repaired"');
    controller.source.text = repaired;
    controller.setHtmlMode(false);

    expect(controller.html, repaired);
  });

  test('visual edits are exported when switching to HTML', () {
    controller.visual.document.insert(0, 'New ');
    controller.setHtmlMode(true);

    expect(controller.html, startsWith('<p>New Text '));
    expect(controller.html, contains('<em>before</em>'));
  });

  test('visual undo preserves the original markup', () {
    controller.visual.replaceText(0, 0, 'New ', null);
    controller.visual.undo();

    expect(controller.html, original);
  });

  test('viewing source preserves visual selection and undo history', () {
    final originalText = controller.visual.document.toPlainText();
    controller.visual.replaceText(0, 0, 'New ', const TextSelection.collapsed(offset: 4));
    final document = controller.visual.document;
    final selection = controller.visual.selection;
    controller.setHtmlMode(true);
    controller.setHtmlMode(false);

    expect(controller.visual.document, same(document));
    expect(controller.visual.selection, selection);
    expect(controller.visual.hasUndo, isTrue);

    controller.visual.undo();
    expect(controller.visual.document.toPlainText(), originalText);
  });

  test('empty source can be saved and survives mode changes', () {
    controller.setHtmlMode(true);
    controller.source.clear();
    controller.setHtmlMode(false);

    expect(controller.html, '');
    expect(controller.visual.document.toPlainText(), '\n');
  });

  test('new visual formatting is exported after raw edits', () {
    controller.setHtmlMode(true);
    controller.source.text = '<p>Repaired</p>';
    controller.setHtmlMode(false);
    controller.visual.formatText(0, 8, Attribute.bold);

    expect(controller.html, '<p><strong>Repaired</strong></p>');
  });
}
