import 'dart:convert';

import 'package:flutter_quill/flutter_quill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/item/editor/library_item_description_codec.dart';

class LibraryItemDescriptionController extends ChangeNotifier {
  LibraryItemDescriptionController(String html) {
    source = TextEditingController(text: html);
    visual = QuillController(
      document: quillDocumentFromHtml(html),
      selection: const TextSelection.collapsed(offset: 0),
    );
    _visualSignature = _documentSignature();
    _visualHtml = html;
  }

  late final TextEditingController source;
  late final QuillController visual;
  late String _visualSignature;
  late String _visualHtml;
  bool _isHtml = false;

  bool get isHtml => _isHtml;

  String get html {
    if (_isHtml || _documentSignature() == _visualSignature) {
      return source.text;
    }

    return quillDocumentToHtml(visual.document);
  }

  void setHtmlMode(bool value) {
    if (value == _isHtml) {
      return;
    }

    if (value) {
      final currentHtml = html;
      if (source.text != currentHtml) {
        source.text = currentHtml;
      }

      _visualSignature = _documentSignature();
      _visualHtml = currentHtml;
    } else if (source.text != _visualHtml) {
      final document = quillDocumentFromHtml(source.text);
      visual.document = document;
      visual.updateSelection(const TextSelection.collapsed(offset: 0), ChangeSource.local);
      _visualSignature = _documentSignature();
      _visualHtml = source.text;
    }

    _isHtml = value;
    notifyListeners();
  }

  String _documentSignature() => jsonEncode(visual.document.toDelta().toJson());

  @override
  void dispose() {
    source.dispose();
    visual.dispose();
    super.dispose();
  }
}
