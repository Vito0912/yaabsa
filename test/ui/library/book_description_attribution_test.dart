import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/item/item_detail_components.dart';
import 'package:yaabsa/components/app/item/library_item_view_components.dart';
import 'package:yaabsa/components/app/item/work_companion_attribution.dart';
import 'package:yaabsa/components/app/item/work_companion_section.dart';
import 'package:yaabsa/components/common/expressive_expandable_card.dart';
import 'package:yaabsa/provider/item/item_engagement_providers.dart';
import 'package:yaabsa/ui/previews/preview_theme.dart';

void main() {
  testWidgets('community About uses the normal description and links from Book information', (tester) async {
    const work = WorkCompanionMetadata(
      communityDescription: 'A reader travels through the mountains.',
      communityDescriptionLicense: 'CC-BY-SA-4.0',
      attributionCredit: 'AudioSilo Meta community contributors',
    );

    await tester.pumpWidget(
      YaabsaPreviewApp(
        child: Builder(
          builder: (context) => SingleChildScrollView(
            child: LibraryItemTopContent(
              isLargeScreen: false,
              title: 'The mountains',
              subtitle: null,
              cover: const ColoredBox(color: Colors.teal),
              actionButtons: const SizedBox.shrink(),
              metadataRows: [?communityContentLicenseRow(context, work)],
              item: const LibraryItem(id: 'book-1', ino: 'book-1', media: null, libraryFiles: null),
              onBack: () {},
              descriptionOverride: work.communityDescription,
              mediaSections: const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );

    expect(find.text(work.communityDescription!), findsOneWidget);
    expect(find.text('Book information'), findsOneWidget);
    expect(find.text('CC BY-SA 4.0'), findsOneWidget);

    final repository = find.text('Metadata repository');
    await tester.ensureVisible(repository);
    await tester.tap(repository);
    await tester.pumpAndSettle();
    expect(find.text('Open external link?'), findsOneWidget);
    expect(find.textContaining('yaabsa does not control'), findsOneWidget);
  });
  testWidgets('Book information distinguishes a community recap from a core description', (tester) async {
    const work = WorkCompanionMetadata(
      description: 'Core description',
      attributionLicense: 'CC BY-SA 4.0',
      recapSummary: WorkRecapSummary(inShort: 'Community recap'),
    );

    await tester.pumpWidget(
      YaabsaPreviewApp(
        child: Builder(
          builder: (context) => ItemMetadataCard(
            rows: [
              coreDescriptionLicenseRow(context),
              ?communityContentLicenseRow(context, work),
              ?communityContentLicenseRow(context, work.copyWith(generatedRecapSummary: true)),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Description license'), findsOneWidget);
    expect(find.text('CC0 1.0'), findsOneWidget);
    expect(find.text('Community content license'), findsOneWidget);
    expect(find.text('CC BY-SA 4.0'), findsOneWidget);
  });

  testWidgets('community license does not list the titles of earlier books', (tester) async {
    const work = WorkCompanionMetadata(
      previousWorks: [
        WorkCompanionMetadata(
          title: 'The previous book',
          sourceUrl: 'https://meta.example.test/previous',
          recapSummary: WorkRecapSummary(inShort: 'A previous adventure.'),
          attributionCredit: 'Community contributors',
          attributionLicense: 'CC BY-SA 4.0',
        ),
      ],
    );

    await tester.pumpWidget(
      YaabsaPreviewApp(
        child: Builder(
          builder: (context) => ItemMetadataCard(
            rows: [?communityContentLicenseRow(context, work)],
          ),
        ),
      ),
    );

    expect(find.text('CC BY-SA 4.0'), findsOneWidget);
    expect(find.text('Community contributors'), findsOneWidget);
    expect(find.text('Metadata repository'), findsOneWidget);
    expect(find.text('The previous book'), findsNothing);
  });

  testWidgets('companion keeps spoiler controls beside the tabs and recaps collapsed', (tester) async {
    const itemId = 'book-1';
    const work = WorkCompanionMetadata(
      matched: true,
      characters: [
        WorkCharacter(
          id: 'lead',
          name: 'A reader',
          role: 'protagonist',
          aliases: ['The wanderer', 'The visitor'],
          revealChapter: 1,
        ),
        WorkCharacter(id: 'friend', name: 'A friend', role: 'supporting', revealChapter: 3),
      ],
      recaps: [WorkRecap(text: 'The reader begins the journey.', throughChapter: 1)],
      recapSummary: WorkRecapSummary(ending: 'The reader arrives home.'),
      attributionCredit: 'AudioSilo Meta community contributors',
      attributionLicense: 'CC BY-SA 4.0',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemWorkCompanionProvider(itemId).overrideWith((ref) async => work),
          itemWorkCompanionProvider(itemId, hideSpoilers: false).overrideWith((ref) async => work),
        ],
        child: const YaabsaPreviewApp(
          child: SingleChildScrollView(child: WorkCompanionSection(itemId: itemId)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final card = tester.widget<ExpressiveExpandableCard>(find.byType(ExpressiveExpandableCard));
    expect(card.icon, isNull);
    expect(card.shape, isNull);
    expect(card.initiallyExpanded, isFalse);

    await tester.tap(find.text('Companion'));
    await tester.pumpAndSettle();
    final spoilerToggle = find.byTooltip('Show spoilers');
    expect(tester.getCenter(spoilerToggle).dx, greaterThan(tester.getCenter(find.text('Recaps')).dx));
    expect(find.byIcon(Icons.star_outline_rounded), findsOneWidget);
    expect(find.byIcon(Icons.group_outlined), findsOneWidget);
    expect(find.byTooltip('protagonist'), findsOneWidget);
    expect(find.byTooltip('supporting'), findsOneWidget);
    expect(find.text('protagonist'), findsNothing);
    expect(find.text('supporting'), findsNothing);
    expect(find.text('The wanderer · The visitor'), findsOneWidget);
    expect(find.text('Chapter 1'), findsNothing);
    expect(find.text('Chapter 3'), findsOneWidget);

    await tester.tap(spoilerToggle);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hide spoilers'), findsOneWidget);
    await tester.tap(find.text('Recaps'));
    await tester.pumpAndSettle();

    expect(find.text(work.attributionCredit!), findsNothing);
    expect(find.text(work.attributionLicense!), findsNothing);
    expect(find.text(work.recaps.first.text), findsNothing);
    expect(find.text(work.recapSummary!.ending!), findsNothing);
    await tester.tap(find.text('Reveal ending spoiler'));
    await tester.pumpAndSettle();
    expect(find.text(work.recapSummary!.ending!), findsOneWidget);
  });
}
