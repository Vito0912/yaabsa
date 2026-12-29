import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/components/app/item/item_description.dart';
import 'package:yaabsa/l10n/generated/app_localizations.dart';

LibraryItem _makeItem({String? description}) {
  return LibraryItem.fromJson(<String, dynamic>{
    'id': 'item-1',
    'ino': '1',
    'mediaType': 'book',
    'media': <String, dynamic>{
      'id': 'media-1',
      'metadata': <String, dynamic>{'title': 'Test Book', 'description': ?description},
    },
  });
}

Widget _wrapWithApp(Widget child, {double width = 360}) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: width,
          child: SingleChildScrollView(child: child),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('renders plain text description and expands/collapses', (tester) async {
    const longText =
        'This is a deliberately long plain text description that should exceed three lines when constrained to a narrow mobile viewport width so that the read more button appears and toggles cleanly.';
    final item = _makeItem();

    await tester.pumpWidget(_wrapWithApp(ItemDescription(item: item, descriptionOverride: longText), width: 280));
    await tester.pumpAndSettle();

    expect(find.text('Read more'), findsOneWidget);

    await tester.tap(find.text('Read more'));
    await tester.pumpAndSettle();

    expect(find.text('Show less'), findsOneWidget);

    await tester.tap(find.text('Show less'));
    await tester.pumpAndSettle();

    expect(find.text('Read more'), findsOneWidget);
  });

  testWidgets('renders HTML description and handles width changes', (tester) async {
    const html = '<p>First paragraph with <a href="https://example.com">a link</a>.</p><p>Second paragraph.</p>';
    final item = _makeItem(description: html);

    await tester.pumpWidget(_wrapWithApp(ItemDescription(item: item), width: 320));
    await tester.pumpAndSettle();

    expect(find.text('Read more'), findsOneWidget);

    await tester.pumpWidget(_wrapWithApp(ItemDescription(item: item), width: 480));
    await tester.pumpAndSettle();

    expect(find.text('Read more'), findsOneWidget);

    await tester.tap(find.text('Read more'));
    await tester.pumpAndSettle();

    expect(find.text('Show less'), findsOneWidget);
  });
}
