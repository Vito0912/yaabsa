import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';
import 'package:yaabsa/components/app/library/library_facet_sheet.dart';
import 'package:yaabsa/components/settings/dynamic_shelves_settings_section.dart';
import 'package:yaabsa/features/library/library_facet_selection.dart';
import 'package:yaabsa/features/library/tools/book_tools.dart';
import 'package:yaabsa/features/library/tools/rule_condition.dart';
import 'package:yaabsa/features/library/tools/server_import.dart';
import 'package:yaabsa/features/library/tools/server_operations.dart';
import 'package:yaabsa/features/upload/widgets/library_upload_drop_zone.dart';
import 'package:yaabsa/features/upload/widgets/upload_workspace.dart';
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

    testWidgets('AlignmentActions golden $appearance', (tester) async {
      final backend = _FakeStorytellerToolsBackend();
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(460, 440),
        brightness: brightness,
        backend: backend,
        child: const SingleChildScrollView(child: AlignmentActions(id: 'book-1', canStart: true)),
      );

      await tester.pumpAndSettle();

      expect(find.text('Edit book metadata'), findsNothing);
      expect(find.text('Alignment report'), findsOneWidget);
      expect(find.text('Align read-aloud'), findsOneWidget);
      expect(find.text('Files'), findsNothing);
      expect(find.text('Review alignment decisions'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_tools_book_tools_$appearance.png'),
      );
    });

    testWidgets('ServerOperations golden $appearance', (tester) async {
      final backend = _FakeStorytellerToolsBackend();
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(540, 960),
        brightness: brightness,
        backend: backend,
        child: const SingleChildScrollView(child: ServerOperations()),
      );

      await tester.pumpAndSettle();

      await tester.tap(find.text('Processing jobs'));
      await tester.tap(find.text('Scan library'));
      await tester.tap(find.text('Automatic import rules'));
      await tester.pumpAndSettle();

      expect(find.text('Server operations'), findsOneWidget);
      expect(find.text('Dune (Readaloud Alignment)'), findsOneWidget);
      expect(find.text('18 / 42'), findsOneWidget);
      expect(find.text('Transcode all books'), findsOneWidget);
      expect(find.text('/library/incoming'), findsOneWidget);
      final sectionStorage = PageStorage.of(tester.element(find.byType(ServerOperations)));
      final scrollables = find.descendant(of: find.byType(ExpansionTile), matching: find.byType(ListView));
      expect(scrollables, findsWidgets);
      for (final element in scrollables.evaluate()) {
        expect(PageStorage.of(element), isNot(same(sectionStorage)));
      }
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_tools_server_operations_$appearance.png'),
      );
    });

    testWidgets('ServerImportAction golden $appearance', (tester) async {
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(320, 120),
        brightness: brightness,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(child: ServerImportAction(onPressed: _noop)),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Import from server'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_tools_server_import_action_$appearance.png'),
      );
    });

    testWidgets('DynamicShelvesSettingsSection golden $appearance', (tester) async {
      final backend = _FakeStorytellerToolsBackend();
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(560, 460),
        brightness: brightness,
        backend: backend,
        child: SingleChildScrollView(
          child: DynamicShelvesSettingsSection(service: backend.dynamicShelves!, library: backend.libraries),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Custom dynamic shelves'), findsOneWidget);
      expect(find.text('Sci-Fi Readalouds'), findsOneWidget);
      expect(find.text('Weekend Queue'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_tools_dynamic_shelves_settings_$appearance.png'),
      );
    });

    testWidgets('RuleConditionDialog golden $appearance', (tester) async {
      final facets = _FakeLibraryFacetsService();
      final ratings = _FakeRatingsService();
      final options = <RuleField, Set<RuleOperator>>{
        RuleField.author: <RuleOperator>{RuleOperator.includes, RuleOperator.excludes, RuleOperator.empty},
        RuleField.title: <RuleOperator>{RuleOperator.contains, RuleOperator.equals},
        RuleField.rating: <RuleOperator>{RuleOperator.atLeast, RuleOperator.between},
      };
      final initial = ShelfRuleNode.condition(
        field: RuleField.author,
        operator: RuleOperator.includes,
        value: const <String>['author-1'],
      ) as ShelfRuleCondition;

      final boundary = await _pumpGoldenDialog(
        tester,
        size: const Size(560, 620),
        brightness: brightness,
        openDialog: (context) => showDialog<void>(
          context: context,
          builder: (_) => RuleConditionDialog(options: options, facets: facets, ratings: ratings, initial: initial),
        ),
      );

      expect(find.byType(Dialog), findsOneWidget);
      expect(find.text('Condition'), findsOneWidget);
      expect(find.text('Frank Herbert'), findsOneWidget);
      expect(find.text('Ursula K. Le Guin'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_tools_rule_condition_dialog_$appearance.png'),
      );
    });

    testWidgets('UploadWorkspace golden $appearance', (tester) async {
      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(540, 350),
        brightness: brightness,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topCenter,
            child: UploadWorkspace(
              onClose: _noop,
              fileActions: LibraryUploadDropZone(
                supportsDragDrop: false,
                isDropHovering: false,
                enabled: true,
                onChooseFiles: _noop,
                serverImport: ServerImportAction(onPressed: _noop),
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Upload'), findsOneWidget);
      expect(find.text('Choose files'), findsOneWidget);
      expect(find.text('Choose folder'), findsNothing);
      expect(find.text('Import from server'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_tools_book_upload_actions_card_$appearance.png'),
      );
    });

    testWidgets('LibraryFacetSheet golden $appearance', (tester) async {
      final backend = _FakeStorytellerToolsBackend();
      final facets = _FakeLibraryFacetsService();
      final activeFilter = encodeLibraryFacets(const <LibraryFacetValue>[
        LibraryFacetValue(facet: LibraryFacet.formats, key: 'readaloud', name: 'Readaloud', bookCount: 14),
      ]);

      final boundary = await _pumpGoldenWidget(
        tester,
        size: const Size(440, 620),
        brightness: brightness,
        backend: backend,
        child: LibraryFacetSheet(
          service: facets,
          facets: const <LibraryFacet>{
            LibraryFacet.shelves,
            LibraryFacet.authors,
            LibraryFacet.series,
            LibraryFacet.tags,
            LibraryFacet.formats,
            LibraryFacet.alignmentGrades,
          },
          activeFilter: activeFilter,
          canSave: true,
          advanced: true,
        ),
      );

      await tester.pumpAndSettle();
      await tester.tap(find.text('Authors'));
      await tester.pumpAndSettle();

      expect(find.text('Authors'), findsOneWidget);
      expect(find.text('Formats · Readaloud'), findsOneWidget);
      expect(find.text('Frank Herbert'), findsOneWidget);
      expect(find.text('6'), findsOneWidget);
      expect(find.text('Save as shelf'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/storyteller_tools_library_facet_sheet_$appearance.png'),
      );
    });
  }
}

Future<GlobalKey> _pumpGoldenWidget(
  WidgetTester tester, {
  required Size size,
  required Brightness brightness,
  required Widget child,
  _FakeStorytellerToolsBackend? backend,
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
  final resolvedBackend = backend ?? _FakeStorytellerToolsBackend();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        activeBackendProvider.overrideWithValue(resolvedBackend),
        effectiveCapabilitiesProvider.overrideWithValue(
          EffectiveCapabilities(
            backend: resolvedBackend.capabilities,
            permissions: const AccountPermissions(
              isAdmin: true,
              canDownload: true,
              canUpdate: true,
              canDelete: true,
              canUpload: true,
            ),
            device: const AppDeviceCapabilities(
              isWeb: false,
              supportsCast: false,
              supportsCamera: false,
              supportsShakeActions: false,
              supportsCustomDownloadLocation: false,
            ),
          ),
        ),
      ],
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

class _FakeStorytellerToolsBackend with MediaBackendDefaults implements MediaBackend {
  _FakeStorytellerToolsBackend();

  final _library = _FakeToolsLibraryService();
  final _catalog = _FakeCatalogEntitiesService();
  final _dynamicShelves = _FakeDynamicShelvesService();
  final _mediaProcessing = _FakeMediaProcessingService();
  final _metadataProviders = _FakeMetadataProvidersService();
  final _bookFiles = _FakeBookFilesService();
  final _alignmentDecisions = _FakeAlignmentDecisionsService();
  final _ratings = _FakeRatingsService();

  @override
  BackendTypeId get typeId => BackendTypeId.storyteller;

  @override
  String get displayName => 'Storyteller';

  @override
  String get baseUrl => 'https://books.example.com';

  @override
  String? get serverVersion => '3.0.0';

  @override
  BackendCapabilities get capabilities => const BackendCapabilities(
    media: MediaCapabilities(
      supportedKinds: <MediaKind>{MediaKind.audiobook, MediaKind.ebook},
      supportsHybridItems: true,
      supportsReadAlong: true,
    ),
    browse: BrowseCapabilities(
      ruleFields: <RuleField>{RuleField.title, RuleField.author, RuleField.rating},
      supportedFacets: <LibraryFacet>{
        LibraryFacet.shelves,
        LibraryFacet.authors,
        LibraryFacet.series,
        LibraryFacet.tags,
        LibraryFacet.collections,
        LibraryFacet.formats,
        LibraryFacet.alignmentGrades,
      },
      supportsDynamicShelves: true,
    ),
    playback: PlaybackCapabilities(supportsRatingDimensions: true),
    management: ManagementCapabilities(
      supportsItemMetadataEdit: true,
      supportsBookFields: true,
      supportsServerImports: true,
      supportsImportRules: true,
      supportsAlignmentReports: true,
      supportsAlignmentDecisions: true,
      supportsProcessingJobs: true,
      supportsLibraryScan: true,
      supportsUploads: true,
      supportsMediaProcessing: true,
    ),
  );

  @override
  BackendAuthService get auth => _FakeAuthService();

  @override
  BackendLibraryService get libraries => _library;

  @override
  BackendPlaybackService get playback => _FakePlaybackService();

  @override
  BackendProgressSyncService get progress => _FakeProgressSyncService();

  @override
  BackendCatalogEntitiesService? get catalogEntities => _catalog;

  @override
  BackendMediaProcessingService? get mediaProcessing => _mediaProcessing;

  @override
  BackendDynamicShelvesService? get dynamicShelves => _dynamicShelves;

  @override
  BackendMetadataProvidersService? get metadataProviders => _metadataProviders;

  @override
  BackendBookFilesService? get bookFiles => _bookFiles;

  @override
  BackendAlignmentDecisionsService? get alignmentDecisions => _alignmentDecisions;

  @override
  BackendRatingsService? get ratings => _ratings;

  @override
  CoverAsset? resolveItemCover(String itemId, {String? coverToken, int? width, int? height, bool raw = false}) {
    return null;
  }

  @override
  void updateBaseUrl(String nextBaseUrl) {}

  @override
  void updateAuthToken(String? nextToken) {}

  @override
  Future<void> dispose() async {}
}

class _FakeAuthService implements BackendAuthService {
  @override
  Future<AuthResult> authenticate(AuthCredentials credentials) async {
    return const AuthResult(
      account: BackendAccountProfile(remoteUserId: 'user-1', backendType: 'storyteller', username: 'reader'),
      tokens: SessionTokenBundle(accessToken: 'token-1'),
    );
  }

  @override
  Future<BackendAccountProfile> fetchCurrentAccount() async {
    return const BackendAccountProfile(remoteUserId: 'user-1', backendType: 'storyteller', username: 'reader');
  }

  @override
  Future<void> logout({String? refreshToken}) async {}

  @override
  Future<bool> ping() async => true;

  @override
  Future<ServerProbeResult> probeServer() async {
    return const ServerProbeResult(
      backendType: 'storyteller',
      displayName: 'Storyteller',
      baseUrl: 'https://books.example.com',
    );
  }

  @override
  Future<AuthResult?> refreshSession({required String refreshToken}) async => null;
}

class _FakePlaybackService implements BackendPlaybackService {
  @override
  Map<String, String> get currentRequestHeaders => const <String, String>{};

  @override
  Future<void> closePlayback(PlaybackSessionHandle handle) async {}

  @override
  Future<PlaybackSessionHandle> startPlayback(PlaybackStartRequest request) async {
    return PlaybackSessionHandle(
      playback: ResolvedPlayback(itemId: request.itemId, playMethod: PlayMethod.directPlay),
    );
  }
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

class _FakeToolsLibraryService
    implements
        BackendLibraryService,
        BackendLibraryAccess,
        BackendBookFields,
        BackendAlignmentReports,
        BackendProcessingJobs,
        BackendScanControl,
        BackendImportRules {
  @override
  Future<LibraryAccess> access() async {
    return (process: true, configure: true, update: true, create: true);
  }

  @override
  Future<Map<BookField, String>> bookFields(String id) async {
    return const <BookField, String>{
      BookField.title: 'Dune',
      BookField.subtitle: 'Dune Chronicles, Book 1',
      BookField.language: 'en',
    };
  }

  @override
  Future<void> patchBook(String id, Map<BookField, String> changes) async {}

  @override
  Future<AlignmentReport?> report(String itemId) async {
    return const (
      current: (grade: 'A', score: 94.5, confidence: 91.2, sentences: 96.0, audio: 93.8),
      previous: null,
      created: '2026-10-12',
      unmatched: 12,
      total: 420,
      missingTracks: 0,
    );
  }

  @override
  Future<List<ProcessingJob>> jobs() async {
    return const <ProcessingJob>[
      (
        id: 'job-1',
        title: 'Dune (Readaloud Alignment)',
        stage: 'Aligning audio',
        status: ProcessingStatus.running,
        progress: 0.65,
        error: null,
      ),
      (
        id: 'job-2',
        title: 'Project Hail Mary',
        stage: 'Transcribing',
        status: ProcessingStatus.queued,
        progress: 0.0,
        error: null,
      ),
      (id: 'job-3', title: 'Piranesi', stage: 'Completed', status: ProcessingStatus.done, progress: 1.0, error: null),
    ];
  }

  @override
  Future<void> controlJob(String id, ProcessingAction action) async {}

  @override
  Future<ScanProgress> scanStatus() async {
    return (running: true, processed: 18, total: 42);
  }

  @override
  Future<void> setScanning(bool running) async {}

  @override
  Future<List<ImportRule>> importRules() async {
    return const <ImportRule>[
      (id: 'rule-1', path: '/library/incoming', ignore: false, mode: ImportMode.copy),
      (id: 'rule-2', path: '/library/samples', ignore: true, mode: null),
    ];
  }

  @override
  Future<void> saveImportRule(ImportRule rule) async {}

  @override
  Future<void> deleteImportRule(String id) async {}

  @override
  Future<MediaItem> getItemDetails(String itemId, {bool forceRefresh = false, Future<void>? cancelled}) async {
    return MediaItem(
      id: itemId,
      libraryId: 'lib-1',
      backendType: 'storyteller',
      kind: MediaKind.audiobook,
      title: 'Dune',
    );
  }

  @override
  Future<List<MediaLibrary>> listLibraries({bool forceRefresh = false, Future<void>? cancelled}) async {
    return const <MediaLibrary>[
      MediaLibrary(id: 'lib-1', backendType: 'storyteller', name: 'Books', primaryKind: MediaKind.audiobook),
    ];
  }

  @override
  Future<PagedResult<MediaItem>> listItems(LibraryItemsQuery query, {bool forceRefresh = false}) async {
    return const PagedResult<MediaItem>(items: <MediaItem>[], totalCount: 0, page: 0, hasMore: false);
  }

  @override
  Future<LibrarySearchResult> search({required String libraryId, required String query, int limit = 25}) async {
    return const LibrarySearchResult();
  }
}

class _FakeMediaProcessingService implements BackendMediaProcessingService {
  @override
  Future<void> cancelAlignment(String itemId) async {}

  @override
  Future<BatchTranscodeResult> enqueueBatchTranscode() async {
    return const BatchTranscodeResult(enqueuedCount: 4, skippedCount: 1);
  }

  @override
  Future<void> startAlignment({
    required String itemId,
    MediaProcessingRestartMode restartMode = MediaProcessingRestartMode.resume,
  }) async {}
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
    return const <MetadataSearchMatch>[];
  }
}

class _FakeBookFilesService implements BackendBookFilesService {
  @override
  Future<List<BookTranscodedFile>> listTranscodedFiles(String itemId) async {
    return const <BookTranscodedFile>[];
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
  Future<AlignmentDecisions> getDecisions(String itemId) async => const AlignmentDecisions();

  @override
  Future<void> saveDecisions({required String itemId, required AlignmentDecisions decisions}) async {}
}

class _FakeDynamicShelvesService implements BackendDynamicShelvesService, BackendRuleEditor {
  @override
  Future<DynamicShelf> createShelf(DynamicShelf shelf) async => shelf.copyWith(id: 'shelf-new');

  @override
  Future<void> deleteShelf(String shelfId) async {}

  @override
  Future<DynamicShelf?> getShelf(String shelfId) async => null;

  @override
  Future<List<DynamicShelf>> listShelves() async {
    return const <DynamicShelf>[
      DynamicShelf(
        id: 'shelf-1',
        name: 'Sci-Fi Readalouds',
        description: 'Aligned science fiction books ready for read-along',
        editableRules: true,
      ),
      DynamicShelf(id: 'shelf-2', name: 'Weekend Queue', description: 'Short standalone listens', editableRules: false),
    ];
  }

  @override
  Future<void> replaceShelfBooks(String shelfId, List<String> itemIds) async {}

  @override
  Future<DynamicShelf> updateShelf(DynamicShelf shelf) async => shelf;

  @override
  Future<void> updateShelfDetails(String shelfId, {required String name, String? description}) async {}

  @override
  Map<RuleField, Set<RuleOperator>> get operators => const <RuleField, Set<RuleOperator>>{
    RuleField.title: <RuleOperator>{RuleOperator.contains, RuleOperator.equals},
    RuleField.author: <RuleOperator>{RuleOperator.includes, RuleOperator.excludes},
  };

  @override
  Map<String, RuleField> get sortFields => const <String, RuleField>{'title': RuleField.title};

  @override
  Future<({int count, List<MediaItem> items})> preview(ShelfRuleNode rules) async {
    return (count: 0, items: const <MediaItem>[]);
  }

  @override
  Future<void> saveRules(DynamicShelf shelf) async {}
}

class _FakeLibraryFacetsService implements BackendLibraryFacetsService {
  @override
  Future<List<LibraryFacetValue>> listFacetValues(LibraryFacet facet) async {
    return switch (facet) {
      LibraryFacet.authors => const <LibraryFacetValue>[
        LibraryFacetValue(facet: LibraryFacet.authors, key: 'author-1', name: 'Frank Herbert', bookCount: 6),
        LibraryFacetValue(facet: LibraryFacet.authors, key: 'author-2', name: 'Ursula K. Le Guin', bookCount: 4),
        LibraryFacetValue(facet: LibraryFacet.authors, key: 'author-3', name: 'Becky Chambers', bookCount: 3),
      ],
      LibraryFacet.formats => const <LibraryFacetValue>[
        LibraryFacetValue(facet: LibraryFacet.formats, key: 'readaloud', name: 'Readaloud', bookCount: 14),
        LibraryFacetValue(facet: LibraryFacet.formats, key: 'audiobook', name: 'Audiobook', bookCount: 9),
      ],
      _ => const <LibraryFacetValue>[],
    };
  }

  @override
  Future<void> saveFilteredShelf(String name, List<LibraryFacetValue> facets, {String? description}) async {}
}

class _FakeCatalogEntitiesService extends _FakeLibraryFacetsService implements BackendCatalogEntitiesService {
  @override
  Future<LibraryFilterMetadata> fetchFilterData(String libraryId, {bool forceRefresh = false}) async {
    return const LibraryFilterMetadata();
  }

  @override
  Future<List<MediaItem>> getAuthorItems(String libraryId, String authorId, {bool forceRefresh = false}) async {
    return const <MediaItem>[];
  }

  @override
  Future<CatalogEntitySummary?> getSeriesById(String libraryId, String seriesId, {bool forceRefresh = false}) async {
    return null;
  }

  @override
  Future<List<MediaItem>> getSeriesItems(String libraryId, String seriesId, {bool forceRefresh = false}) async {
    return const <MediaItem>[];
  }

  @override
  Future<PagedResult<CatalogEntitySummary>> listAuthors(
    String libraryId, {
    int page = 0,
    int limit = 50,
    AuthorSortField? sort,
    bool descending = false,
    bool forceRefresh = false,
  }) async {
    return const PagedResult<CatalogEntitySummary>(
      items: <CatalogEntitySummary>[],
      totalCount: 0,
      page: 0,
      hasMore: false,
    );
  }

  @override
  Future<List<CatalogEntitySummary>> listNarrators(String libraryId, {bool forceRefresh = false}) async {
    return const <CatalogEntitySummary>[];
  }

  @override
  Future<PagedResult<CatalogEntitySummary>> listSeries(
    String libraryId, {
    int page = 0,
    int limit = 50,
    SeriesSortField? sort,
    bool descending = false,
    LibraryFilter? filter,
    bool forceRefresh = false,
  }) async {
    return const PagedResult<CatalogEntitySummary>(
      items: <CatalogEntitySummary>[],
      totalCount: 0,
      page: 0,
      hasMore: false,
    );
  }
}

class _FakeRatingsService implements BackendRatingsService, BackendDimensionRatings {
  @override
  Future<List<RatingAxis>> axes() async {
    return const <RatingAxis>[(id: 'story', label: 'Story'), (id: 'narration', label: 'Narration')];
  }

  @override
  Future<void> setAxes(List<RatingAxis> axes) async {}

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
  Future<void> deleteExternalRating({required String itemId, required String ratingId}) async {}

  @override
  Future<void> deleteRating(String itemId) async {}

  @override
  Future<ItemRating?> getRating(String itemId) async => null;

  @override
  Future<PagedResult<ItemRating>> listRatings({int page = 0, int limit = 50, String? cursor}) async {
    return const PagedResult<ItemRating>(items: <ItemRating>[], totalCount: 0, page: 0, hasMore: false);
  }

  @override
  Future<ItemRating> setRating({required String itemId, required int rating, String? note}) async {
    return ItemRating(itemId: itemId, rating: rating, note: note);
  }
}
