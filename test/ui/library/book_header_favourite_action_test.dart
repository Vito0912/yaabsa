import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/item/item_more_actions_button.dart';
import 'package:yaabsa/components/app/item/library_item_view_components.dart';
import 'package:yaabsa/ui/previews/preview_theme.dart';

void main() {
  testWidgets('favourite moves from the item menu to the action bar at tablet width', (tester) async {
    tester.view.physicalSize = const Size(799, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    var inlineSelections = 0;
    ItemMoreAction? menuSelection;
    await tester.pumpWidget(
      YaabsaPreviewApp(
        child: Center(
          child: buildItemActionButtons(
            hasAudio: true,
            hasBook: false,
            canDownload: false,
            downloadItemId: 'book-1',
            isDownloaded: false,
            isQueued: false,
            isCurrentItem: false,
            isPlayingCurrentItem: false,
            isLoadingCurrentItem: false,
            prominentPlayback: true,
            playbackLabel: 'Play',
            showFavourite: true,
            isFavourite: true,
            onFavouriteToggle: () => inlineSelections++,
            onMoreActionSelected: (action) async {
              menuSelection = action;
            },
            onPlay: () {},
            onPause: () {},
            onQueueToggle: () {},
            onRead: () {},
            onDownload: () {},
            onDeleteDownload: () {},
          ),
        ),
      ),
    );

    const favouriteLabel = 'Remove from favourites';
    expect(find.byTooltip(favouriteLabel), findsNothing);
    await tester.tap(find.byTooltip('More actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(favouriteLabel));
    await tester.pumpAndSettle();
    expect(menuSelection, ItemMoreAction.toggleFavourite);

    tester.view.physicalSize = const Size(800, 800);
    await tester.pumpAndSettle();

    final favouriteButton = find.byTooltip(favouriteLabel);
    expect(favouriteButton, findsOneWidget);
    expect(find.byWidgetPredicate((widget) => widget is ItemMoreActionsButton && widget.showFavouriteAction), findsNothing);
    await tester.tap(favouriteButton);
    expect(inlineSelections, 1);
    expect(tester.takeException(), isNull);
  });
}
