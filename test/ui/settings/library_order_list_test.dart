import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/features/library/widgets/library_order_list.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';
import 'package:yaabsa/ui/previews/preview_theme.dart';

void main() {
  for (final width in [320.0, 360.0, 700.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('library controls fit at width $width and text scale $scale', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 1200);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(
          YaabsaPreviewApp(
            child: MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(scale)),
              child: SingleChildScrollView(
                child: LibraryOrderList(
                  libraries: previewShortcutLibraries(),
                  musicLibraryIds: const {'music'},
                  shortcutIds: const {'books', 'podcasts', 'music'},
                  onToggleMusic: (_) {},
                  onToggleShortcut: (_) {},
                  onReorder: (_, _) {},
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(ReorderableDragStartListener), findsNWidgets(4));
        expect(tester.getSize(find.text('Audiobooks')).height, lessThan(60 * scale));
        final limitButton = tester.widget<IconButton>(find.byWidgetPredicate(
          (widget) => widget is IconButton && widget.tooltip == 'Three shortcuts selected',
        ));
        expect(limitButton.onPressed, isNull);
        expect(find.byTooltip('Remove app shortcut'), findsNWidgets(3));
      });
    }
  }

  testWidgets('unpinning frees a slot while music and reorder controls remain available', (tester) async {
    final selected = {'books', 'podcasts', 'music'};
    var musicChanges = 0;
    await tester.pumpWidget(
      YaabsaPreviewApp(
        child: StatefulBuilder(
          builder: (context, setState) {
            return SingleChildScrollView(
              child: LibraryOrderList(
                libraries: previewShortcutLibraries(),
                musicLibraryIds: const {},
                shortcutIds: selected,
                onToggleMusic: (_) {
                  musicChanges++;
                },
                onToggleShortcut: (id) {
                  setState(() {
                    if (!selected.remove(id)) {
                      selected.add(id);
                    }
                  });
                },
                onReorder: (_, _) {},
              ),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove app shortcut').first);
    await tester.pumpAndSettle();
    expect(selected, {'podcasts', 'music'});
    expect(find.byTooltip('Add app shortcut'), findsNWidgets(2));
    await tester.tap(find.byTooltip('Add app shortcut').last);
    await tester.pumpAndSettle();
    expect(selected, {'podcasts', 'music', 'stories'});
    await tester.tap(find.byIcon(Icons.music_note_outlined).first);
    expect(musicChanges, 1);
  });
}
