import 'package:yaabsa/components/app/item/editor/library_item_editor_form.dart';
import 'package:yaabsa/components/app/item/item_media_file_section.dart';
import 'package:backend_abs/api/library_items/author.dart';
import 'package:backend_abs/api/library_items/book_media.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/media.dart';
import 'package:backend_abs/api/library_items/media_metadata.dart';
import 'package:backend_abs/api/library_items/series.dart';
import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';
import 'package:yaabsa/components/app/item/alignment_decisions_dialog.dart';
import 'package:yaabsa/components/app/item/book_file_actions.dart';
import 'package:yaabsa/components/app/item/item_rating_favourite_bar.dart';
import 'package:yaabsa/components/app/item/item_status_picker_sheet.dart';
import 'package:yaabsa/components/app/item/editor/metadata_match_tab.dart';
import 'package:yaabsa/components/app/item/next_item_card.dart';
import 'package:yaabsa/components/app/item/rating_axes.dart';
import 'package:yaabsa/components/app/item/work_companion_section.dart';
import 'package:yaabsa/components/app/library/bulk_tags_dialog.dart';
import 'package:yaabsa/components/app/library/merge_items_dialog.dart';
import 'package:yaabsa/components/settings/backend_server_config_view.dart';
import 'package:yaabsa/components/settings/server_layout_sync_section.dart';
import 'package:yaabsa/features/library/tools/server_admin_tools.dart';
import 'package:yaabsa/features/statistics/widgets/library_stats_summary_section.dart';
import 'package:yaabsa/provider/item/item_engagement_providers.dart';
import 'package:yaabsa/provider/library/item_statuses_provider.dart';
import 'package:yaabsa/screens/settings/account_ratings_screen.dart';
import 'package:yaabsa/ui/components/cards/surface_card.dart';
import 'package:yaabsa/ui/theme/app_theme.dart';
import 'package:yaabsa/ui/theme/theme_selection.dart';
import 'package:yaabsa/util/l10n.dart';

import 'load_sdk_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await loadSdkFonts();
  });

  for (final brightness in const <Brightness>[Brightness.light, Brightness.dark]) {
    final appearance = brightness.name;

    testWidgets('LibraryStatsSummarySection golden $appearance', (tester) async {
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(720, 400),
        brightness: brightness,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topCenter,
            child: LibraryStatsSummarySection(
              statsAsync: const AsyncData<LibraryStatsSummary?>(
                LibraryStatsSummary(
                  inProgressCount: 4,
                  finishedThisYearCount: 12,
                  totalItems: 84,
                  totalAuthors: 31,
                  totalTags: 19,
                ),
              ),
              onRefresh: _noop,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('84'), findsOneWidget);
      expect(find.text('31'), findsOneWidget);
      expect(find.text('19'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_library_stats_summary_$appearance.png'),
      );
    });

    testWidgets('ServerLayoutSyncSection golden $appearance', (tester) async {
      final service = _FakeLayoutSyncService();
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(560, 660),
        brightness: brightness,
        child: SingleChildScrollView(child: ServerLayoutSyncSection(service: service)),
      );

      await tester.pumpAndSettle();

      expect(find.text('Continue Listening'), findsOneWidget);
      expect(find.text('Recently added'), findsOneWidget);
      expect(find.text('recentlyAdded'), findsNothing);
      expect(find.text('Collections'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_server_layout_sync_$appearance.png'),
      );
    });

    testWidgets('BackendServerConfigView golden $appearance', (tester) async {
      final service = _FakeServerConfigService();
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(640, 960),
        brightness: brightness,
        child: BackendServerConfigView(configService: service),
      );

      await tester.pumpAndSettle();

      expect(find.text('Storyteller Main Library'), findsOneWidget);
      expect(find.text('https://books.example.com'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_backend_server_config_$appearance.png'),
      );
    });

    testWidgets('showBulkTagsDialog golden $appearance', (tester) async {
      final service = _FakeCatalogBulkService();
      final boundary = await _pumpGoldenDialog(
        tester,
        size: const Size(600, 440),
        brightness: brightness,
        openDialog: (context) =>
            showBulkTagsDialog(context, itemIds: const <String>['book-1', 'book-2'], service: service),
      );

      await tester.enterText(find.byType(TextField), 'sci-fi, audiobook');
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('sci-fi, audiobook'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_bulk_tags_dialog_$appearance.png'),
      );
    });

    testWidgets('Library files golden $appearance', (tester) async {
      final service = _FakeBookFilesService();
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(640, 560),
        brightness: brightness,
        child: SingleChildScrollView(
          child: ItemMediaFileSection(
            itemId: 'book-1',
            files: const [],
            title: 'Library files',
            fileActions: BookFileActions(
              itemId: 'book-1',
              service: service,
              canScan: true,
              canUpdate: true,
              hasEbook: true,
              onChanged: () {},
            ),
          ),
        ),
      );
      expect(find.text('chapter_01.m4b'), findsNothing);
      await tester.tap(find.text('Library files'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('chapter_01.m4b'), findsOneWidget);
      expect(find.text('full_book.mp3'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_book_files_management_dialog_$appearance.png'),
      );
    });

    testWidgets('showAlignmentDecisionsDialog golden $appearance', (tester) async {
      final service = _FakeAlignmentDecisionsService();
      final boundary = await _pumpGoldenDialog(
        tester,
        size: const Size(640, 560),
        brightness: brightness,
        openDialog: (context) => showAlignmentDecisionsDialog(context, itemId: 'book-1', service: service),
      );

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Chapter 1: The Arrival'), findsOneWidget);
      expect(find.text('Front Matter'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_alignment_decisions_dialog_$appearance.png'),
      );
    });

    testWidgets('Shared book editor golden $appearance', (tester) async {
      Map<BookField, String>? changes;
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(720, 840),
        brightness: brightness,
        child: LibraryItemEditorForm(
          item: const LibraryItem(id: 'preview-item', ino: 'preview-item', media: null, libraryFiles: null),
          isSaving: false,
          bookFields: const {
            BookField.title: 'Dune',
            BookField.subtitle: '',
            BookField.description: 'A journey to Arrakis.',
            BookField.language: 'English',
            BookField.tags: 'Adventure',
            BookField.pageCount: '412',
            BookField.publicationDate: '1965-08-01',
            BookField.releaseDate: '',
          },
          onSaveFields: (values) async {
            changes = values;
            return true;
          },
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('ISBN'), findsNothing);
      await expectLater(find.byKey(boundary), matchesGoldenFile('baselines/shared_book_editor_$appearance.png'));
      await tester.enterText(find.byType(TextField).first, 'Dune Messiah');
      await tester.tap(find.text('Save').first);
      await tester.pumpAndSettle();
      expect(changes, {BookField.title: 'Dune Messiah'});
    });
    testWidgets('Metadata match tab golden $appearance', (tester) async {
      final service = _FakeMetadataProvidersService();
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(680, 620),
        brightness: brightness,
        child: MetadataMatchTab(itemId: 'book-1', service: service, initialQuery: 'Dune', onMatched: () async {}),
      );
      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Dune (Deluxe Edition)'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_metadata_provider_search_dialog_$appearance.png'),
      );
    });

    testWidgets('ItemRatingFavouriteBar golden $appearance', (tester) async {
      const itemId = 'book-1';
      const rating = ItemRating(
        itemId: itemId,
        rating: 4.5,
        note: 'Atmospheric worldbuilding and sharp narration.',
        dimensions: <String, double>{'pacing': 4.5, 'narration': 4.5},
      );
      final capabilities = _storytellerCapabilities();
      final backend = _FakeStorytellerBackend(capabilities: capabilities.backend, ratings: _FakeRatingsService());

      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(520, 140),
        brightness: brightness,
        overrides: <Override>[
          itemRatingProvider(itemId).overrideWith(() => _FakeItemRatingNotifier(rating)),
          activeBackendProvider.overrideWithValue(backend),
          effectiveCapabilitiesProvider.overrideWithValue(capabilities),
        ],
        child: Builder(
          builder: (context) => Padding(
            padding: const EdgeInsets.all(16),
            child: YaabsaSurfaceCard(
              padding: EdgeInsets.zero,
              borderRadius: 24,
              color: Theme.of(context).colorScheme.surfaceContainerLow,
              child: const ItemRatingFavouriteBar(itemId: itemId),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Your rating'), findsOneWidget);
      expect(find.text('4.5 / 5'), findsOneWidget);
      expect(find.text('Atmospheric worldbuilding and sharp narration.'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_item_rating_favourite_bar_$appearance.png'),
      );
    });

    testWidgets('RatingScores golden $appearance', (tester) async {
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(480, 400),
        brightness: brightness,
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: RatingScores(
              axes: <RatingAxis>[
                (id: 'story', label: 'Story'),
                (id: 'narration', label: 'Narration'),
                (id: 'pacing', label: 'Pacing'),
              ],
              scores: <String, double>{'story': 4.5, 'narration': 5.0, 'pacing': 3.5},
              overall: 4.5,
              onChanged: _noopRatingChanged,
              onConfigure: _noop,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Average  4.33 / 5'), findsOneWidget);
      expect(find.text('Story'), findsOneWidget);
      expect(find.text('Narration'), findsOneWidget);
      expect(find.text('Pacing'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(find.byKey(boundary), matchesGoldenFile('baselines/storyteller_rating_scores_$appearance.png'));
    });

    testWidgets('AccountRatingsScreen golden $appearance', (tester) async {
      final backend = _FakeStorytellerBackend(
        capabilities: _storytellerCapabilities().backend,
        ratings: _FakeRatingsService(),
      );

      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(560, 620),
        brightness: brightness,
        overrides: <Override>[activeBackendProvider.overrideWithValue(backend)],
        child: const AccountRatingsScreen(),
      );

      await tester.pumpAndSettle();

      expect(find.text('My ratings'), findsOneWidget);
      expect(find.text('Dune'), findsOneWidget);
      expect(find.text('Project Hail Mary'), findsOneWidget);
      expect(find.text('Piranesi'), findsOneWidget);
      expect(find.text('Story: 5'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_account_ratings_screen_$appearance.png'),
      );
    });

    testWidgets('ItemStatusCard golden $appearance', (tester) async {
      const itemId = 'book-1';
      const currentStatus = ItemStatus(
        id: 'status-reading',
        name: 'reading',
        label: 'Currently Reading',
        isBuiltIn: true,
      );

      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(480, 120),
        brightness: brightness,
        overrides: <Override>[itemStatusProvider(itemId).overrideWith((ref) async => currentStatus)],
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: ItemStatusCard(itemId: itemId),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Reading status'), findsOneWidget);
      expect(find.text('Currently Reading'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_item_status_card_$appearance.png'),
      );
    });

    testWidgets('ItemStatusPickerSheet golden $appearance', (tester) async {
      const itemId = 'book-1';
      const currentStatus = ItemStatus(
        id: 'status-reading',
        name: 'reading',
        label: 'Currently Reading',
        isBuiltIn: true,
      );
      const statuses = <ItemStatus>[
        ItemStatus(id: 'status-to-read', name: 'to_read', label: 'To Read', isBuiltIn: true),
        currentStatus,
        ItemStatus(id: 'status-reread', name: 'rereading', label: 'Re-reading', isBuiltIn: false),
      ];

      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(480, 400),
        brightness: brightness,
        overrides: <Override>[
          itemStatusesProvider.overrideWith((ref) async => statuses),
          itemStatusProvider(itemId).overrideWith((ref) async => currentStatus),
        ],
        child: const Padding(
          padding: EdgeInsets.only(top: 16),
          child: ItemStatusPickerSheet(itemId: itemId),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Reading status'), findsOneWidget);
      expect(find.text('To Read'), findsOneWidget);
      expect(find.text('Currently Reading'), findsOneWidget);
      expect(find.text('Re-reading'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_item_status_picker_sheet_$appearance.png'),
      );
    });

    testWidgets('showMergeItemsDialog golden $appearance', (tester) async {
      final service = _FakeItemMergeService();
      const items = <LibraryItem>[
        LibraryItem(
          id: 'book-1',
          ino: 'ino-1',
          media: Media(
            bookMedia: BookMedia(
              id: 'bm-1',
              metadata: MediaMetadata(
                title: 'Dune (Audiobook)',
                subtitle: 'Dune Chronicles, Book 1',
                language: 'en',
                publishedDate: '1965-08-01',
                description: 'Set on the desert planet Arrakis.',
                authors: <Author>[Author(id: 'auth-1', name: 'Frank Herbert')],
                series: <Series>[Series(id: 'ser-1', name: 'Dune', sequence: '1')],
              ),
            ),
          ),
          libraryFiles: null,
        ),
        LibraryItem(
          id: 'book-2',
          ino: 'ino-2',
          media: Media(
            bookMedia: BookMedia(
              id: 'bm-2',
              metadata: MediaMetadata(
                title: 'Dune (Ebook)',
                authors: <Author>[Author(id: 'auth-1', name: 'Frank Herbert')],
              ),
            ),
          ),
          libraryFiles: null,
        ),
      ];

      final boundary = await _pumpGoldenDialog(
        tester,
        size: const Size(640, 760),
        brightness: brightness,
        openDialog: (context) => showMergeItemsDialog(context, items: items, service: service),
      );

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Merge 2 items'), findsOneWidget);
      expect(find.text('Dune (Audiobook)'), findsWidgets);
      expect(find.text('Dune (Ebook)'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_merge_items_dialog_$appearance.png'),
      );
    });

    testWidgets('ServerAdminTools golden $appearance', (tester) async {
      final capabilities = _storytellerCapabilities();
      final backend = _FakeStorytellerBackend(
        capabilities: capabilities.backend,
        libraries: _FakeLibraryServiceWithAccess(),
        serverAdminTools: _FakeServerAdminToolsService(),
      );

      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(600, 920),
        brightness: brightness,
        overrides: <Override>[
          activeBackendProvider.overrideWithValue(backend),
          effectiveCapabilitiesProvider.overrideWithValue(capabilities),
        ],
        child: const SingleChildScrollView(child: ServerAdminTools()),
      );

      await tester.pumpAndSettle();

      await tester.tap(find.text('Invites'));
      await tester.tap(find.text('Storage'));
      await tester.tap(find.text('Folders'));
      await tester.pumpAndSettle();

      expect(find.text('Admin server settings'), findsOneWidget);
      expect(find.text('reader@example.com'), findsOneWidget);
      expect(find.text('/media/books'), findsOneWidget);
      final sectionStorage = PageStorage.of(tester.element(find.byType(ServerAdminTools)));
      final scrollables = find.descendant(of: find.byType(ExpansionTile), matching: find.byType(EditableText));
      expect(scrollables, findsWidgets);
      for (final element in scrollables.evaluate()) {
        expect(PageStorage.of(element), isNot(same(sectionStorage)));
      }
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_server_admin_tools_$appearance.png'),
      );
    });

    testWidgets('NextItemCard golden $appearance', (tester) async {
      const itemId = 'book-1';
      final capabilities = _storytellerCapabilities();
      final backend = _FakeStorytellerBackend(capabilities: capabilities.backend);
      const recommendation = NextItemRecommendation(
        source: 'series',
        itemId: 'book-2',
        workTitle: 'Dune Messiah',
        seriesName: 'Dune',
        seriesPosition: '2',
        item: MediaItem(
          id: 'book-2',
          libraryId: 'lib-1',
          backendType: 'storyteller',
          kind: MediaKind.audiobook,
          title: 'Dune Messiah',
          creators: <PersonReference>[PersonReference(name: 'Frank Herbert')],
          cover: null,
        ),
      );

      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(540, 160),
        brightness: brightness,
        overrides: <Override>[
          effectiveCapabilitiesProvider.overrideWithValue(capabilities),
          activeBackendProvider.overrideWithValue(backend),
          itemNextRecommendationProvider(itemId).overrideWith((ref) async => recommendation),
        ],
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: NextItemCard(itemId: itemId),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Up next'), findsOneWidget);
      expect(find.text('Dune Messiah'), findsOneWidget);
      expect(find.text('Frank Herbert'), findsOneWidget);
      expect(find.text('Next in series'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_next_item_card_$appearance.png'),
      );
    });

    testWidgets('WorkCompanionSection golden $appearance', (tester) async {
      const itemId = 'book-1';
      const work = WorkCompanionMetadata(
        matched: true,
        characters: <WorkCharacter>[
          WorkCharacter(
            id: 'char-paul',
            name: 'Paul Atreides',
            aliases: <String>['Muad\'Dib', 'Usul'],
            role: 'protagonist',
            revealChapter: 1,
            description: 'Heir to House Atreides who adapts to life on Arrakis.',
          ),
          WorkCharacter(
            id: 'char-chani',
            name: 'Chani',
            role: 'supporting',
            revealChapter: 4,
            description: 'Fremen warrior and guide across the deep desert.',
          ),
        ],
        recaps: <WorkRecap>[WorkRecap(text: 'House Atreides arrives on Arrakis.', throughChapter: 2)],
        recapSummary: WorkRecapSummary(inShort: 'A desert epic of politics and survival.'),
        alternateRecordings: <AlternateRecording>[
          AlternateRecording(
            itemId: 'alt-1',
            title: 'Dune (Full Cast Edition)',
            narrator: 'Scott Brick, Orlagh Cassidy',
            durationSeconds: 75720,
            cover: null,
          ),
        ],
      );

      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(540, 440),
        brightness: brightness,
        overrides: <Override>[
          itemWorkCompanionProvider(itemId).overrideWith((ref) async => work),
          itemWorkCompanionProvider(itemId, hideSpoilers: false).overrideWith((ref) async => work),
        ],
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(child: WorkCompanionSection(itemId: itemId)),
        ),
      );

      await tester.pumpAndSettle();
      await tester.tap(find.text('Companion'));
      await tester.pumpAndSettle();

      expect(find.text('Companion'), findsOneWidget);
      expect(find.text('Characters'), findsOneWidget);
      expect(find.text('Paul Atreides'), findsOneWidget);
      expect(find.text('Chani'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_work_companion_section_$appearance.png'),
      );
    });
  }
}

Future<GlobalKey> _pumpGoldenWidget(
  WidgetTester tester, {
  required Size size,
  required Brightness brightness,
  required Widget child,
  List<Override> overrides = const <Override>[],
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final boundary = GlobalKey();
  final baseTheme = buildAppThemeData(
    brightness: brightness,
    preset: AppThemePreset.yaabsa,
    customSeedColor: const Color(0xFF0F766E),
    useAmoledDark: false,
  );
  final theme = baseTheme.copyWith(textTheme: baseTheme.textTheme.apply(fontFamily: 'Roboto'));

  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: RepaintBoundary(
        key: boundary,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: yaabsaLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          theme: theme,
          home: Scaffold(body: SafeArea(child: child)),
        ),
      ),
    ),
  );

  return boundary;
}

Future<GlobalKey> _pumpGoldenDialog(
  WidgetTester tester, {
  required Size size,
  required Brightness brightness,
  required Future<void> Function(BuildContext context) openDialog,
}) async {
  final boundary = await _pumpGoldenWidget(
    tester,
    size: size,
    brightness: brightness,
    child: Center(
      child: Builder(
        builder: (context) {
          return FilledButton(
            onPressed: () {
              openDialog(context);
            },
            child: const Text('Open'),
          );
        },
      ),
    ),
  );

  await tester.tap(find.byType(FilledButton));
  await tester.pumpAndSettle();

  return boundary;
}

void _noop() {}

void _noopRatingChanged(String? id, double? value) {}

EffectiveCapabilities _storytellerCapabilities() {
  return const EffectiveCapabilities(
    backend: BackendCapabilities(
      browse: BrowseCapabilities(supportsNextItemRecommendation: true, supportsWorkCompanionMetadata: true),
      playback: PlaybackCapabilities(supportsItemRatings: true, supportsRatingDimensions: true),
      management: ManagementCapabilities(
        supportsCustomItemStatuses: true,
        supportsMergeItems: true,
        supportsServerInvites: true,
        supportsServerMaintenance: true,
      ),
    ),
    permissions: AccountPermissions(
      isAdmin: true,
      canDownload: true,
      canUpdate: true,
      canDelete: true,
      canUpload: true,
    ),
    device: AppDeviceCapabilities(
      isWeb: false,
      supportsCast: false,
      supportsCamera: false,
      supportsShakeActions: false,
      supportsCustomDownloadLocation: false,
    ),
    isSignedIn: true,
  );
}

class _FakeItemRatingNotifier extends ItemRatingNotifier {
  _FakeItemRatingNotifier(this._rating);

  final ItemRating? _rating;

  @override
  Future<ItemRating?> build(String itemId) async => _rating;
}

class _FakeStorytellerBackend with MediaBackendDefaults {
  _FakeStorytellerBackend({
    required this.capabilities,
    BackendLibraryService? libraries,
    this.ratings,
    this.serverAdminTools,
  }) : libraries = libraries ?? _FakeLibraryService();

  @override
  BackendTypeId get typeId => BackendTypeId.storyteller;

  @override
  String get displayName => 'Storyteller';

  @override
  String get baseUrl => 'https://storyteller.example.test';

  @override
  String? get serverVersion => '2.0.0';

  @override
  final BackendCapabilities capabilities;

  @override
  final BackendAuthService auth = _FakeAuthService();

  @override
  final BackendLibraryService libraries;

  @override
  final BackendPlaybackService playback = _FakePlaybackService();

  @override
  final BackendProgressSyncService progress = _FakeProgressSyncService();

  @override
  final BackendRatingsService? ratings;

  @override
  final BackendServerAdminToolsService? serverAdminTools;

  @override
  CoverAsset? resolveItemCover(String itemId, {String? coverToken, int? width, int? height, bool raw = false}) => null;

  @override
  void updateBaseUrl(String nextBaseUrl) {}

  @override
  void updateAuthToken(String? nextToken) {}

  @override
  Future<void> dispose() async {}
}

class _FakeAuthService implements BackendAuthService {
  @override
  Future<AuthResult> authenticate(AuthCredentials credentials) => throw UnimplementedError();

  @override
  Future<BackendAccountProfile> fetchCurrentAccount() => throw UnimplementedError();

  @override
  Future<void> logout({String? refreshToken}) async {}

  @override
  Future<bool> ping() async => true;

  @override
  Future<ServerProbeResult> probeServer() => throw UnimplementedError();

  @override
  Future<AuthResult?> refreshSession({required String refreshToken}) async => null;
}

class _FakeLibraryService implements BackendLibraryService {
  @override
  Future<MediaItem> getItemDetails(String itemId, {bool forceRefresh = false, Future<void>? cancelled}) => throw UnimplementedError();

  @override
  Future<PagedResult<MediaItem>> listItems(LibraryItemsQuery query, {bool forceRefresh = false}) async {
    return const PagedResult<MediaItem>(items: <MediaItem>[], hasMore: false);
  }

  @override
  Future<List<MediaLibrary>> listLibraries({bool forceRefresh = false, Future<void>? cancelled}) async => const <MediaLibrary>[];

  @override
  Future<LibrarySearchResult> search({required String libraryId, required String query, int limit = 25}) async {
    return const LibrarySearchResult();
  }
}

class _FakeLibraryServiceWithAccess extends _FakeLibraryService implements BackendLibraryAccess {
  @override
  Future<LibraryAccess> access() async {
    return (process: true, configure: true, update: true, create: true);
  }
}

class _FakePlaybackService implements BackendPlaybackService {
  @override
  Future<void> closePlayback(PlaybackSessionHandle handle) async {}

  @override
  Map<String, String> get currentRequestHeaders => const <String, String>{};

  @override
  Future<PlaybackSessionHandle> startPlayback(PlaybackStartRequest request) => throw UnimplementedError();
}

class _FakeProgressSyncService implements BackendProgressSyncService {
  @override
  Future<List<MediaProgressRecord>> fetchAllProgress() async => const <MediaProgressRecord>[];

  @override
  Future<MediaProgressRecord?> fetchItemProgress({required String itemId, String? episodeId}) async => null;

  @override
  Future<void> pushProgress(ProgressUpdateRequest update) async {}

  @override
  Future<void> setFinished({required String itemId, String? episodeId, required bool isFinished}) async {}
}

class _FakeRatingsService implements BackendRatingsService, BackendDimensionRatings {
  static final int _march15 = DateTime(2026, 3, 15, 12).millisecondsSinceEpoch;
  static final int _march10 = DateTime(2026, 3, 10, 12).millisecondsSinceEpoch;
  static final int _march02 = DateTime(2026, 3, 2, 12).millisecondsSinceEpoch;

  @override
  Future<List<RatingAxis>> axes() async {
    return const <RatingAxis>[
      (id: 'story', label: 'Story'),
      (id: 'narration', label: 'Narration'),
      (id: 'pacing', label: 'Pacing'),
    ];
  }

  @override
  Future<void> deleteExternalRating({required String itemId, required String ratingId}) async {}

  @override
  Future<void> deleteRating(String itemId) async {}

  @override
  Future<ItemRating?> getRating(String itemId) async => null;

  @override
  Future<PagedResult<ItemRating>> listRatings({int page = 0, int limit = 50, String? cursor}) async {
    return PagedResult<ItemRating>(
      hasMore: false,
      items: <ItemRating>[
        ItemRating(
          itemId: 'book-1',
          rating: 4.5,
          note: 'Atmospheric worldbuilding and sharp narration.',
          dimensions: const <String, double>{'story': 5.0, 'narration': 4.5, 'pacing': 4.0},
          updatedAtEpochMs: _march15,
          item: const MediaItem(
            id: 'book-1',
            libraryId: 'lib-1',
            backendType: 'storyteller',
            kind: MediaKind.audiobook,
            title: 'Dune',
            creators: <PersonReference>[PersonReference(name: 'Frank Herbert')],
          ),
        ),
        ItemRating(
          itemId: 'book-2',
          rating: 5,
          note: 'Inventive problem-solving from start to finish.',
          updatedAtEpochMs: _march10,
          item: const MediaItem(
            id: 'book-2',
            libraryId: 'lib-1',
            backendType: 'storyteller',
            kind: MediaKind.audiobook,
            title: 'Project Hail Mary',
            creators: <PersonReference>[PersonReference(name: 'Andy Weir')],
          ),
        ),
        ItemRating(
          itemId: 'book-3',
          rating: null,
          note: 'Saved for a quiet reread.',
          createdAtEpochMs: _march02,
          item: const MediaItem(
            id: 'book-3',
            libraryId: 'lib-1',
            backendType: 'storyteller',
            kind: MediaKind.ebook,
            title: 'Piranesi',
            creators: <PersonReference>[PersonReference(name: 'Susanna Clarke')],
          ),
        ),
      ],
    );
  }

  @override
  Future<ItemRating> saveReview(
    String itemId, {
    double? overall,
    required Map<String, double> scores,
    String? review,
  }) async {
    return ItemRating(itemId: itemId, rating: overall, dimensions: scores, note: review);
  }

  @override
  Future<void> setAxes(List<RatingAxis> axes) async {}

  @override
  Future<ItemRating> setRating({required String itemId, required int rating, String? note}) async {
    return ItemRating(itemId: itemId, rating: rating, note: note);
  }
}

class _FakeItemMergeService implements BackendItemMergeService {
  @override
  Future<void> mergeItems(MergeItemsRequest request) async {}
}

class _FakeServerAdminToolsService implements BackendServerAdminToolsService {
  static final int _march10 = DateTime(2026, 3, 10, 12).millisecondsSinceEpoch;

  @override
  Future<ServerInvite> createInvite({required String email}) async {
    return ServerInvite(key: 'inv-new', email: email, status: 'pending', createdAtEpochMs: _march10);
  }

  @override
  Future<void> deleteInvite(String inviteKey) async {}

  @override
  Future<ServerPathInfo> getPathInfo() async {
    return const ServerPathInfo(anchor: '/media/books', currentDataDir: '/var/lib/storyteller');
  }

  @override
  Future<ServerStorageUsage> getStorageUsage() async {
    return const ServerStorageUsage(imageCacheBytes: 18874368, staleUploadsBytes: 4194304, logsBytes: 2621440);
  }

  @override
  Future<List<ServerInvite>> listInvites() async {
    return <ServerInvite>[
      ServerInvite(key: 'inv-9f4a', email: 'reader@example.com', status: 'pending', createdAtEpochMs: _march10),
      ServerInvite(key: 'inv-2b8c', email: 'editor@example.com', status: 'accepted', createdAtEpochMs: _march10),
    ];
  }

  @override
  Future<PathRewriteResult> rewritePaths({required String from, required String to, bool dryRun = true}) async {
    return PathRewriteResult(dryRun: dryRun, details: const <String, Object?>{'updated': 0});
  }
}

class _FakeLayoutSyncService implements BackendLayoutSyncService {
  @override
  Future<List<HomeLayoutSection>> listHomeSections() async {
    return const <HomeLayoutSection>[
      HomeLayoutSection(
        id: 'home-continue',
        kind: 'continue_listening',
        name: 'Continue Listening',
        enabled: true,
        position: 0,
      ),
      HomeLayoutSection(id: 'home-recent', kind: 'recentlyAdded', name: null, enabled: true, position: 1),
      HomeLayoutSection(
        id: 'home-scifi',
        kind: 'custom_shelf',
        name: 'Sci-Fi Picks',
        shelfId: 'shelf-1',
        enabled: false,
        position: 2,
      ),
    ];
  }

  @override
  Future<List<SidebarLayoutSection>> listSidebarSections() async {
    return const <SidebarLayoutSection>[
      SidebarLayoutSection(id: 'side-books', name: 'Books', kind: 'books', hidden: false, position: 0),
      SidebarLayoutSection(id: 'side-series', name: 'Series', kind: 'series', hidden: false, position: 1),
      SidebarLayoutSection(id: 'side-collections', name: 'Collections', kind: 'collections', hidden: true, position: 2),
    ];
  }

  @override
  Future<void> updateHomeSection(String sectionId, {bool? enabled, int? position}) async {}

  @override
  Future<void> updateSidebarSection(String sectionId, {bool? hidden, int? position}) async {}
}

class _FakeServerConfigService implements BackendServerConfigService {
  @override
  Future<ServerConfigSnapshot> getServerConfig() async {
    return const ServerConfigSnapshot(
      libraryName: 'Storyteller Main Library',
      webUrl: 'https://books.example.com',
      opdsEnabled: true,
      opdsPageSize: 50,
      epub2ImportStrategy: 'preserve',
      importMode: 'copy',
      scanCronExpression: '0 */6 * * *',
      parallelTranscodes: 2,
      disablePasswordLogin: false,
    );
  }

  @override
  Future<ServerOrphansSummary> getOrphans() async {
    return const ServerOrphansSummary(folderCount: 3, imageCount: 14, imageBytes: 4718592);
  }

  @override
  Future<void> updateServerConfig(Map<String, Object?> patch) async {}

  @override
  Future<void> cleanStaleUploads() async {}
}

class _FakeCatalogBulkService implements BackendCatalogBulkService {
  @override
  Future<void> bulkAddTags({required List<String> itemIds, required List<String> tags}) async {}

  @override
  Future<void> bulkDeleteItems(List<String> itemIds) async {}

  @override
  Future<void> bulkRemoveTags({required List<String> itemIds, required List<String> tags}) async {}

  @override
  Uri? buildBulkExportZipUri(List<String> itemIds) => null;
}

class _FakeBookFilesService implements BackendBookFilesService {
  @override
  Future<List<BookTranscodedFile>> listTranscodedFiles(String itemId) async {
    return const <BookTranscodedFile>[
      BookTranscodedFile(filename: 'chapter_01.m4b', durationSeconds: 1183),
      BookTranscodedFile(filename: 'chapter_02.m4b', sizeBytes: 39104512, format: 'm4b'),
      BookTranscodedFile(filename: 'full_book.mp3', present: false, sizeBytes: 128450560, format: 'mp3'),
    ];
  }

  @override
  Future<void> relocateBook(String itemId) async {}

  @override
  Future<void> rescanBook(String itemId) async {}

  @override
  Future<void> upgradeEpub(String itemId) async {}
}

class _FakeAlignmentDecisionsService implements BackendAlignmentDecisionsService {
  @override
  Future<AlignmentDecisions> getDecisions(String itemId) async {
    return const AlignmentDecisions(
      chapters: [
        AlignmentDecisionItem(id: 'ch-00', label: 'Front Matter', excluded: true, kind: 'frontmatter'),
        AlignmentDecisionItem(id: 'ch-01', label: 'Chapter 1: The Arrival', excluded: false, kind: 'chapter'),
        AlignmentDecisionItem(id: 'ch-02', label: 'Chapter 2: Into the Void', excluded: false, kind: 'chapter'),
        AlignmentDecisionItem(id: 'ch-03', label: 'Chapter 3: Echoes', excluded: false, kind: 'chapter'),
      ],
    );
  }

  @override
  Future<void> saveDecisions({required String itemId, required AlignmentDecisions decisions}) async {}
}

class _FakeMetadataProvidersService implements BackendMetadataProvidersService {
  @override
  Future<void> applyMetadata({
    required String itemId,
    required MetadataSearchMatch match,
    required Set<BookFieldSelection> fields,
  }) async {}

  @override
  Future<MetadataProviderConfig> getProvidersConfig() async {
    return const MetadataProviderConfig(available: true);
  }

  @override
  Future<List<MetadataSearchMatch>> searchMetadata({String? itemId,String? query,String? author,String? provider,bool podcast=false,bool fallbackTitleOnly=false}) async {
    return const <MetadataSearchMatch>[
      MetadataSearchMatch(
        provider: 'Audible',
        title: 'Dune',
        subtitle: 'Dune Chronicles, Book 1',
        description: 'Set on the desert planet Arrakis.',
        language: 'en',
        publicationDate: '1965-08-01',
        authors: <String>['Frank Herbert'],
        narrators: <String>['Scott Brick'],
        series: [SeriesReference(name:'Dune #1')],
      ),
      MetadataSearchMatch(
        provider: 'OpenLibrary',
        title: 'Dune (Deluxe Edition)',
        authors: <String>['Frank Herbert'],
        publicationDate: '1965',
      ),
    ];
  }
}
