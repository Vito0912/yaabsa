import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/item/item_detail_components.dart';
import 'package:yaabsa/components/app/item/library_item_view_components.dart';
import 'package:yaabsa/l10n/generated/app_localizations.dart';

LibraryItem _makeItem() {
  return LibraryItem.fromJson(<String, dynamic>{
    'id': 'item-1',
    'ino': '1',
    'mediaType': 'book',
    'media': <String, dynamic>{
      'id': 'media-1',
      'metadata': <String, dynamic>{'title': 'Moby-Dick'},
    },
  });
}

Widget _buildHarness({
  required double width,
  required bool isLargeScreen,
  required bool isDesktop,
  List<ItemMetadataRowData> extraMetadataRows = const [],
}) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: width,
          child: SingleChildScrollView(
            child: LibraryItemTopContent(
              isLargeScreen: isLargeScreen,
              isDesktop: isDesktop,
              title: 'Moby-Dick',
              subtitle: null,
              cover: const ColoredBox(color: Colors.grey),
              actionButtons: const SizedBox(height: 40),
              metadataRows: [
                const ItemMetadataRowData(label: 'Authors', value: 'Herman Melville'),
                const ItemMetadataRowData(label: 'Language', value: 'en-US'),
                ...extraMetadataRows,
              ],
              item: _makeItem(),
              onBack: () {},
              mediaSections: const SizedBox(key: ValueKey('files'), height: 56),
              companion: const SizedBox.shrink(),
              extraSections: const [
                SizedBox(key: ValueKey('status'), height: 56),
                SizedBox(key: ValueKey('rating'), height: 56),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('desktop sidebar layout skips gap for zero-height companion section', (tester) async {
    await tester.pumpWidget(_buildHarness(width: 1120, isLargeScreen: true, isDesktop: true));
    await tester.pumpAndSettle();

    final filesRect = tester.getRect(find.byKey(const ValueKey('files')));
    final statusRect = tester.getRect(find.byKey(const ValueKey('status')));
    final ratingRect = tester.getRect(find.byKey(const ValueKey('rating')));

    expect(statusRect.top - filesRect.bottom, 12.0);
    expect(ratingRect.top - statusRect.bottom, 12.0);
  });

  testWidgets('desktop sidebar layout re-latches when sidebar grows taller', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_buildHarness(width: 1120, isLargeScreen: true, isDesktop: true));
    await tester.pumpAndSettle();

    final initialFilesWidth = tester.getRect(find.byKey(const ValueKey('files'))).width;

    await tester.pumpWidget(
      _buildHarness(
        width: 1120,
        isLargeScreen: true,
        isDesktop: true,
        extraMetadataRows: const [
          ItemMetadataRowData(label: 'Publisher', value: 'Test Publisher'),
          ItemMetadataRowData(label: 'Genres', value: 'Fiction'),
          ItemMetadataRowData(label: 'Duration', value: '5 hr 40 min'),
          ItemMetadataRowData(label: 'Community content license', value: 'CC BY-SA 4.0'),
        ],
      ),
    );
    await tester.pumpAndSettle();

    final updatedFilesWidth = tester.getRect(find.byKey(const ValueKey('files'))).width;
    expect(updatedFilesWidth, lessThan(initialFilesWidth));
  });

  testWidgets('mobile single-column layout skips gap for zero-height companion section', (tester) async {
    await tester.pumpWidget(_buildHarness(width: 400, isLargeScreen: false, isDesktop: false));
    await tester.pumpAndSettle();

    final filesRect = tester.getRect(find.byKey(const ValueKey('files')));
    final statusRect = tester.getRect(find.byKey(const ValueKey('status')));
    final ratingRect = tester.getRect(find.byKey(const ValueKey('rating')));

    expect(statusRect.top - filesRect.bottom, 12.0);
    expect(ratingRect.top - statusRect.bottom, 12.0);
  });
}
