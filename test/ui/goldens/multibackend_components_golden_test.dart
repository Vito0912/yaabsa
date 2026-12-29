import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/backend_registry.dart';
import 'package:yaabsa/components/app/item/item_detail_components.dart';
import 'package:yaabsa/components/app/item/send_to_ereader_dialog.dart';
import 'package:yaabsa/components/app/item/work_companion_attribution.dart';
import 'package:yaabsa/components/app/library/household_listening_shelf.dart';
import 'package:yaabsa/components/app/library/upcoming_calendar_feed_dialog.dart';
import 'package:yaabsa/components/app/library/upcoming_releases_shelf.dart';
import 'package:yaabsa/components/common/backend_brand_icon.dart';
import 'package:yaabsa/components/common/pinned_scroll_header.dart';
import 'package:yaabsa/components/common/top_edge_fade.dart';
import 'package:yaabsa/components/settings/admin_users/device_pairing_dialog.dart';
import 'package:yaabsa/components/settings/backend_server_logs_view.dart';
import 'package:yaabsa/provider/account/account_features_providers.dart';
import 'package:yaabsa/provider/common/stats_provider.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';
import 'package:yaabsa/screens/auth/widgets/sign_in_pairing_code_section.dart';
import 'package:yaabsa/screens/main/stats/listening_goal_card.dart';
import 'package:yaabsa/screens/settings/account_tokens_dialogs.dart';
import 'package:yaabsa/screens/settings/connected_devices_screen.dart';
import 'package:yaabsa/screens/settings/household_member_dialog.dart';
import 'package:yaabsa/ui/previews/preview_theme.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart' show PreviewManagedLogs, PreviewReadOnlyLogs;
import 'package:yaabsa/util/l10n.dart';

import 'load_sdk_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await loadSdkFonts(includeLogFont: true);
  });

  final descriptors = BackendRegistry.defaultDescriptors();

  for (final appearance in ['light', 'dark']) {
    for (final editable in [false, true]) {
      final mode = editable ? 'managed' : 'read_only';
      testWidgets('server logs $mode $appearance', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(450, 600);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final boundary = GlobalKey();
        final reader = editable ? PreviewManagedLogs() : PreviewReadOnlyLogs();
        await tester.pumpWidget(
          _GoldenTestShell(
            appearance: appearance,
            boundaryKey: boundary,
            child: BackendServerLogsView(logsReader: reader, logControl: reader is PreviewManagedLogs ? reader : null),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byTooltip('Refresh'), findsOneWidget);
        expect(find.byTooltip('Clear'), editable ? findsOneWidget : findsNothing);
        expect(find.text('Server log level'), editable ? findsOneWidget : findsNothing);
        expect(find.textContaining('Scan complete'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await expectLater(find.byKey(boundary), matchesGoldenFile('baselines/server_logs_${mode}_$appearance.png'));

        await tester.enterText(find.byType(TextField), 'scan');
        await tester.pumpAndSettle();
        expect(find.textContaining('Scan complete'), findsOneWidget);
        expect(find.textContaining('Server ready'), findsNothing);
      });
    }

    testWidgets('backend brand icons side by side $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(500, 140);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenTestShell(
          appearance: appearance,
          boundaryKey: boundary,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final descriptor in descriptors)
                    _BrandIconTile(
                      label: descriptor.displayName,
                      icon: BackendBrandIcon(descriptor: descriptor, size: 32, showTooltip: true),
                    ),
                  const _BrandIconTile(label: 'Fallback', icon: BackendBrandIcon(size: 32)),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle();

      expect(find.byType(BackendBrandIcon), findsNWidgets(descriptors.length + 1));
      expect(find.byType(SvgPicture), findsNWidgets(2));
      final rawImage = tester.widget<RawImage>(find.byType(RawImage));
      expect(rawImage.image, isNotNull, reason: 'The Storyteller PNG asset must decode in the golden.');
      expect(tester.takeException(), isNull);
      await expectLater(find.byKey(boundary), matchesGoldenFile('baselines/multibackend_brand_icons_$appearance.png'));
    });

    testWidgets('work companion attribution card $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(600, 260);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const work = WorkCompanionMetadata(
        matched: true,
        description: 'Core work description.',
        communityDescription: 'A reader travels through the mountains.',
        communityDescriptionLicense: 'CC-BY-SA-4.0',
        attributionCredit: 'AudioSilo Meta community contributors',
        sourceUrl: 'https://meta.example.test/work',
      );

      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenTestShell(
          appearance: appearance,
          boundaryKey: boundary,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Builder(
              builder: (context) {
                return ItemMetadataCard(
                  inlineValues: true,
                  rows: [coreDescriptionLicenseRow(context), ?communityContentLicenseRow(context, work)],
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Description license'), findsOneWidget);
      expect(find.text('CC0 1.0'), findsOneWidget);
      expect(find.text('Community content license'), findsOneWidget);
      expect(find.text('CC BY-SA 4.0'), findsOneWidget);
      expect(find.text('AudioSilo Meta community contributors'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_work_companion_attribution_$appearance.png'),
      );
    });

    testWidgets('pinned scroll header $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(420, 280);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final scrollController = ScrollController(initialScrollOffset: 36);
      addTearDown(scrollController.dispose);

      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenTestShell(
          appearance: appearance,
          boundaryKey: boundary,
          child: Builder(
            builder: (context) {
              final colorScheme = Theme.of(context).colorScheme;
              return CustomScrollView(
                controller: scrollController,
                slivers: [
                  PinnedScrollHeader(
                    child: Container(
                      color: colorScheme.surface.withValues(alpha: 0.92),
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                      child: Row(
                        children: [
                          FilterChip(selected: true, label: const Text('Audiobooks'), onSelected: (_) {}),
                          const SizedBox(width: 8),
                          ActionChip(
                            avatar: const Icon(Icons.sort_rounded, size: 18),
                            label: const Text('Title'),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    sliver: SliverList.separated(
                      itemCount: 6,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        return Card(
                          margin: EdgeInsets.zero,
                          elevation: 0,
                          color: colorScheme.surfaceContainerLow,
                          child: ListTile(
                            leading: const Icon(Icons.menu_book_rounded),
                            title: Text('Catalog entry ${index + 1}'),
                            subtitle: const Text('Pinned header scrolls over list content'),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final headerRect = tester.getRect(
        find.descendant(of: find.byType(PinnedScrollHeader), matching: find.byType(Row)).first,
      );
      expect(headerRect.top, inInclusiveRange(0, 24));
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_pinned_scroll_header_$appearance.png'),
      );
    });

    testWidgets('top edge fade $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(380, 110);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenTestShell(
          appearance: appearance,
          boundaryKey: boundary,
          child: Builder(
            builder: (context) {
              final theme = Theme.of(context);
              final colorScheme = theme.colorScheme;
              return Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox.expand(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ColoredBox(
                          color: colorScheme.primaryContainer,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            child: Text(
                              'Content meeting the top edge beneath TopEdgeFade',
                              style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onPrimaryContainer),
                            ),
                          ),
                        ),
                      ),
                      const TopEdgeFade(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(TopEdgeFade), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_top_edge_fade_$appearance.png'),
      );
    });

    testWidgets('secret copy dialog $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(540, 420);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const secret = 'as_tok_preview_9f8a7b6c5d4e3f2a1b0c';
      final boundary = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: boundary,
          child: YaabsaPreviewApp(
            brightness: appearance == 'light' ? Brightness.light : Brightness.dark,
            child: Builder(
              builder: (context) {
                final theme = Theme.of(context);
                return Theme(
                  data: theme.copyWith(textTheme: theme.textTheme.apply(fontFamily: 'Roboto')),
                  child: Center(
                    child: FilledButton(
                      onPressed: () {
                        unawaited(
                          showSecretCopyDialog(
                            context,
                            title: context.l10n.headingCreateApiKey,
                            notice: context.l10n.personalApiTokenCreatedNotice,
                            secret: secret,
                          ),
                        );
                      },
                      child: const Text('Show secret'),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Show secret'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text(secret), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_secret_copy_dialog_$appearance.png'),
      );
    });

    testWidgets('listening goal card $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(540, 220);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final boundary = GlobalKey();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [listeningGoalProvider.overrideWith(_FakeListeningGoalNotifier.new)],
          child: _GoldenTestShell(
            appearance: appearance,
            boundaryKey: boundary,
            child: const Padding(padding: EdgeInsets.all(16), child: ListeningGoalCard()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ListeningGoalCard), findsOneWidget);
      expect(find.text('63%'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_listening_goal_card_$appearance.png'),
      );
    });

    testWidgets('device pairing dialog $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(540, 560);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final service = _FakeDevicePairingService();
      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenDialogShell(
          appearance: appearance,
          boundaryKey: boundary,
          onOpen: (context) {
            unawaited(
              showDevicePairingDialogForService(
                context,
                pairingService: service,
                serverUrl: 'https://books.example.test',
              ),
            );
          },
        ),
      );
      await tester.pump();

      await tester.tap(find.text('Open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('9:45'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_device_pairing_dialog_$appearance.png'),
      );

      await tester.tap(find.text('Close'));
      await tester.pump(const Duration(milliseconds: 200));
    });

    testWidgets('send to ereader dialog $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(520, 380);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final service = _FakeEreaderDeliveryService();
      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenDialogShell(
          appearance: appearance,
          boundaryKey: boundary,
          onOpen: (context) {
            unawaited(showSendToEreaderDialog(context, service: service, itemId: 'item-1'));
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Kindle Paperwhite'), findsOneWidget);
      expect(find.text('Kobo Libra'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_send_to_ereader_dialog_$appearance.png'),
      );
    });

    testWidgets('upcoming calendar feed dialog $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(560, 580);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final backend = _FakeGoldenMediaBackend();
      final boundary = GlobalKey();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            upcomingCalendarFeedProvider.overrideWith(_FakeUpcomingCalendarFeed.new),
            activeBackendProvider.overrideWithValue(backend),
          ],
          child: _GoldenDialogShell(
            appearance: appearance,
            boundaryKey: boundary,
            onOpen: (context) {
              unawaited(showUpcomingCalendarFeedDialog(context));
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(
        find.text('https://books.example.test/api/upcoming/calendar.ics?token=preview-feed-token'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_upcoming_calendar_feed_dialog_$appearance.png'),
      );
    });

    testWidgets('upcoming releases shelf $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(640, 220);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const libraryId = 'lib-1';
      final boundary = GlobalKey();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            upcomingReleasesProvider(libraryId).overrideWith(
              (ref) async => const <UpcomingRelease>[
                UpcomingRelease(
                  id: 'rel-1',
                  kind: 'audiobook',
                  title: 'Children of Memory',
                  authors: <String>['Adrian Tchaikovsky'],
                  seriesName: 'Children of Time',
                  seriesPosition: '3',
                  releaseDate: '2026-06-15',
                  cover: null,
                  libraryId: libraryId,
                ),
                UpcomingRelease(
                  id: 'rel-2',
                  kind: 'audiobook',
                  title: 'The Mercy of Gods',
                  authors: <String>['James S. A. Corey'],
                  seriesName: 'The Captive’s War',
                  seriesPosition: '2',
                  releaseDate: '2026-08-04',
                  cover: null,
                  libraryId: libraryId,
                ),
              ],
            ),
          ],
          child: _GoldenTestShell(
            appearance: appearance,
            boundaryKey: boundary,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: UpcomingReleasesShelf(libraryId: libraryId),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(UpcomingReleasesShelf), findsOneWidget);
      expect(find.text('Children of Memory'), findsOneWidget);
      expect(find.text('The Mercy of Gods'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_upcoming_releases_shelf_$appearance.png'),
      );
    });

    testWidgets('household listening shelf $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(620, 200);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final boundary = GlobalKey();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            householdListeningProvider.overrideWith(
              (ref) async => const HouseholdListeningOverview(
                sharing: true,
                entries: <HouseholdListeningEntry>[
                  HouseholdListeningEntry(
                    userId: 'user-1',
                    username: 'Alex',
                    itemId: 'item-1',
                    title: 'Project Hail Mary',
                    author: 'Andy Weir',
                    state: 'playing',
                    positionSeconds: 18400,
                    durationSeconds: 57900,
                    cover: null,
                  ),
                  HouseholdListeningEntry(
                    userId: 'user-2',
                    username: 'Sam',
                    itemId: 'item-2',
                    title: 'The Hobbit',
                    author: 'J.R.R. Tolkien',
                    state: 'paused',
                    positionSeconds: 9200,
                    durationSeconds: 39600,
                    cover: null,
                  ),
                ],
              ),
            ),
          ],
          child: _GoldenTestShell(
            appearance: appearance,
            boundaryKey: boundary,
            child: const Padding(padding: EdgeInsets.all(16), child: HouseholdListeningShelf()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(HouseholdListeningShelf), findsOneWidget);
      expect(find.text('Project Hail Mary'), findsOneWidget);
      expect(find.text('Alex'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_household_listening_shelf_$appearance.png'),
      );
    });

    testWidgets('create household member dialog $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(520, 440);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final backend = _FakeGoldenMediaBackend();
      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenDialogShell(
          appearance: appearance,
          boundaryKey: boundary,
          onOpen: (context) {
            unawaited(showCreateHouseholdMemberDialog(context, backend: backend));
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.byType(SegmentedButton<String>), findsNWidgets(2));
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_create_household_member_dialog_$appearance.png'),
      );
    });

    testWidgets('prompt token label dialog $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(480, 320);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenDialogShell(
          appearance: appearance,
          boundaryKey: boundary,
          onOpen: (context) {
            unawaited(
              promptTokenLabelDialog(
                context,
                title: context.l10n.headingCreateApiKey,
                fieldLabel: context.l10n.personalApiTokenLabelField,
              ),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Create API key'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_prompt_token_label_dialog_$appearance.png'),
      );
    });

    testWidgets('connected devices screen $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(600, 480);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final backend = _FakeGoldenMediaBackend(connectedDevices: _FakeConnectedDevicesService());
      final boundary = GlobalKey();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeBackendProvider.overrideWithValue(backend),
            connectedDevicesProvider.overrideWith(
              (ref) async => <ConnectedDevice>[
                ConnectedDevice(
                  id: 'dev-1',
                  kind: 'mobile',
                  name: 'Pixel 9 Pro',
                  clientName: 'yaabsa Android',
                  lastSeenEpochMs: DateTime.utc(2026, 3, 15, 12, 0).millisecondsSinceEpoch,
                  lastIp: '192.168.1.42',
                  isCurrent: true,
                  memberSignIns: const <ConnectedDeviceMemberSignIn>[
                    ConnectedDeviceMemberSignIn(memberId: 'member-1', memberName: 'Maya'),
                  ],
                ),
                ConnectedDevice(
                  id: 'dev-2',
                  kind: 'desktop',
                  name: 'Linux Workstation',
                  clientName: 'yaabsa Linux',
                  lastSeenEpochMs: DateTime.utc(2026, 3, 14, 12, 0).millisecondsSinceEpoch,
                  lastIp: '192.168.1.18',
                ),
              ],
            ),
          ],
          child: _GoldenTestShell(appearance: appearance, boundaryKey: boundary, child: const ConnectedDevicesScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ConnectedDevicesScreen), findsOneWidget);
      expect(find.text('Pixel 9 Pro'), findsOneWidget);
      expect(find.text('Linux Workstation'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_connected_devices_screen_$appearance.png'),
      );
    });

    testWidgets('sign in pairing code section $appearance', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(480, 260);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final controller = TextEditingController(text: '7B2N-K8QP-4X6M-9CWT');
      addTearDown(controller.dispose);

      final boundary = GlobalKey();
      await tester.pumpWidget(
        _GoldenTestShell(
          appearance: appearance,
          boundaryKey: boundary,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SignInPairingCodeSection(controller: controller, isLoading: false, onSubmit: _noop),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(SignInPairingCodeSection), findsOneWidget);
      expect(find.text('7B2N-K8QP-4X6M-9CWT'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(boundary),
        matchesGoldenFile('baselines/multibackend_sign_in_pairing_code_section_$appearance.png'),
      );
    });
  }
}

class _GoldenTestShell extends StatelessWidget {
  const _GoldenTestShell({required this.appearance, required this.boundaryKey, required this.child});

  final String appearance;
  final GlobalKey boundaryKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return YaabsaPreviewApp(
      brightness: appearance == 'light' ? Brightness.light : Brightness.dark,
      child: RepaintBoundary(
        key: boundaryKey,
        child: Builder(
          builder: (context) {
            final theme = Theme.of(context);
            return Theme(
              data: theme.copyWith(textTheme: theme.textTheme.apply(fontFamily: 'Roboto')),
              child: Material(color: theme.scaffoldBackgroundColor, child: child),
            );
          },
        ),
      ),
    );
  }
}

class _BrandIconTile extends StatelessWidget {
  const _BrandIconTile({required this.label, required this.icon});

  final String label;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(height: 8),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}

class _GoldenDialogShell extends StatelessWidget {
  const _GoldenDialogShell({required this.appearance, required this.boundaryKey, required this.onOpen});

  final String appearance;
  final GlobalKey boundaryKey;
  final void Function(BuildContext context) onOpen;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: boundaryKey,
      child: YaabsaPreviewApp(
        brightness: appearance == 'light' ? Brightness.light : Brightness.dark,
        child: Builder(
          builder: (context) {
            final theme = Theme.of(context);
            return Theme(
              data: theme.copyWith(textTheme: theme.textTheme.apply(fontFamily: 'Roboto')),
              child: Center(
                child: FilledButton(onPressed: () => onOpen(context), child: const Text('Open')),
              ),
            );
          },
        ),
      ),
    );
  }
}

void _noop() {}

class _FakeListeningGoalNotifier extends ListeningGoalNotifier {
  @override
  Future<ListeningGoalStatus?> build() async {
    return const ListeningGoalStatus(
      year: 2026,
      targetBooksPerYear: 24,
      finishedCount: 15,
      updatedAtEpochMs: 1773576000000,
    );
  }
}

class _FakeUpcomingCalendarFeed extends UpcomingCalendarFeed {
  @override
  Future<CalendarFeedStatus?> build() async {
    return const CalendarFeedStatus(
      active: true,
      createdAtEpochMs: 1773576000000,
      feedPath: '/api/upcoming/calendar.ics?token=preview-feed-token',
    );
  }
}

class _FakeDevicePairingService implements BackendDevicePairingService {
  @override
  Future<PairingTicket> createPairingTicket({int? ttlSeconds}) async {
    return PairingTicket(
      pairingToken: '9M4K-P2TQ-WX7V-3RHD',
      deepLink: 'yaabsa://pair?token=9M4K-P2TQ-WX7V-3RHD',
      baseUrl: 'https://books.example.test',
      serverName: 'Preview Server',
      expiresAtEpochMs: DateTime.now()
          .add(const Duration(minutes: 9, seconds: 45, milliseconds: 800))
          .millisecondsSinceEpoch,
    );
  }

  @override
  Future<String> redeemPairingCode({required String code}) => throw UnimplementedError();

  @override
  Future<AuthResult> exchangePairingToken({required String pairingToken, String? deviceName}) =>
      throw UnimplementedError();

  @override
  Future<AuthResult> redeemAndExchangePairingCode({required String code, String? deviceName}) =>
      throw UnimplementedError();

  @override
  Future<AuthResult> createDemoSession({String? deviceName}) => throw UnimplementedError();

  @override
  Future<DeviceAuthorizationSession> startDeviceAuthorization() => throw UnimplementedError();

  @override
  Future<DeviceAuthorizationStatus> checkDeviceAuthorizationStatus(String deviceCode) => throw UnimplementedError();

  @override
  Future<DeviceAuthorizationPollResult> pollDeviceAuthorizationToken(String deviceCode) => throw UnimplementedError();
}

class _FakeEreaderDeliveryService implements BackendEreaderDeliveryService {
  static const List<EreaderDevice> _devices = <EreaderDevice>[
    EreaderDevice(id: 'ereader-1', name: 'Kindle Paperwhite', email: 'reader@kindle.example.test', isDefault: true),
    EreaderDevice(id: 'ereader-2', name: 'Kobo Libra', email: 'kobo@example.test'),
  ];

  @override
  Future<EreaderDeliveryStatus> fetchStatus() async {
    return const EreaderDeliveryStatus(isConfigured: true, devices: _devices);
  }

  @override
  Future<List<EreaderDevice>> listDevices() async => _devices;

  @override
  Future<EreaderDeliveryResult> sendToDevice({required List<String> itemIds, String? deviceIdentifier}) async {
    return EreaderDeliveryResult(sentCount: itemIds.length);
  }
}

class _FakeConnectedDevicesService implements BackendConnectedDevicesService {
  @override
  Future<List<ConnectedDevice>> listDevices() async => const <ConnectedDevice>[];

  @override
  Future<void> revokeDevice(String deviceId, {bool alsoMembers = false}) async {}
}

class _FakeLibrariesService implements BackendLibraryService {
  @override
  Future<List<MediaLibrary>> listLibraries({bool forceRefresh = false, Future<void>? cancelled}) async {
    return const <MediaLibrary>[
      MediaLibrary(id: 'lib-1', backendType: 'abs', name: 'Audiobooks', primaryKind: MediaKind.audiobook),
    ];
  }

  @override
  Future<PagedResult<MediaItem>> listItems(LibraryItemsQuery query, {bool forceRefresh = false}) =>
      throw UnimplementedError();

  @override
  Future<MediaItem> getItemDetails(String itemId, {bool forceRefresh = false, Future<void>? cancelled}) => throw UnimplementedError();

  @override
  Future<LibrarySearchResult> search({required String libraryId, required String query, int limit = 25}) =>
      throw UnimplementedError();
}

class _FakeCollectionsService implements BackendCollectionsService {
  @override
  Future<PagedResult<MediaCollection>> listCollections(
    String libraryId, {
    int page = 0,
    int limit = 50,
    bool forceRefresh = false,
  }) async {
    return const PagedResult<MediaCollection>(
      items: <MediaCollection>[
        MediaCollection(id: 'col-1', name: 'Family Favorites', libraryId: 'lib-1'),
        MediaCollection(id: 'col-2', name: 'Bedtime Stories', libraryId: 'lib-1'),
      ],
      totalCount: 2,
      page: 0,
      hasMore: false,
    );
  }

  @override
  Future<MediaCollection?> getCollection(String collectionId, {bool forceRefresh = false, Future<void>? cancelled}) =>
      throw UnimplementedError();

  @override
  Future<List<MediaItem>> getCollectionItems(String collectionId, {bool forceRefresh = false}) =>
      throw UnimplementedError();

  @override
  void invalidateCollection(String collectionId) {}
}

class _FakeAuthService implements BackendAuthService {
  @override
  Future<bool> ping() async => true;

  @override
  Future<ServerProbeResult> probeServer() => throw UnimplementedError();

  @override
  Future<AuthResult> authenticate(AuthCredentials credentials) => throw UnimplementedError();

  @override
  Future<BackendAccountProfile> fetchCurrentAccount() => throw UnimplementedError();

  @override
  Future<AuthResult?> refreshSession({required String refreshToken}) => throw UnimplementedError();

  @override
  Future<void> logout({String? refreshToken}) async {}
}

class _FakePlaybackService implements BackendPlaybackService {
  @override
  Map<String, String> get currentRequestHeaders => const <String, String>{};

  @override
  Future<PlaybackSessionHandle> startPlayback(PlaybackStartRequest request) => throw UnimplementedError();

  @override
  Future<void> closePlayback(PlaybackSessionHandle handle) async {}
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

class _FakeGoldenMediaBackend with MediaBackendDefaults {
  _FakeGoldenMediaBackend({this.connectedDevices});

  @override
  final BackendConnectedDevicesService? connectedDevices;
  final BackendAuthService _auth = _FakeAuthService();
  final BackendLibraryService _libraries = _FakeLibrariesService();
  final BackendCollectionsService _collections = _FakeCollectionsService();
  final BackendPlaybackService _playback = _FakePlaybackService();
  final BackendProgressSyncService _progress = _FakeProgressSyncService();

  @override
  BackendTypeId get typeId => BackendTypeId.abs;

  @override
  String get displayName => 'Preview Server';

  @override
  String get baseUrl => 'https://books.example.test';

  @override
  String? get serverVersion => '1.0.0';

  @override
  BackendCapabilities get capabilities => const BackendCapabilities();

  @override
  BackendAuthService get auth => _auth;

  @override
  BackendLibraryService get libraries => _libraries;

  @override
  BackendCollectionsService? get collections => _collections;

  @override
  BackendPlaybackService get playback => _playback;

  @override
  BackendProgressSyncService get progress => _progress;

  @override
  CoverAsset? resolveItemCover(String itemId, {String? coverToken, int? width, int? height, bool raw = false}) => null;

  @override
  void updateBaseUrl(String nextBaseUrl) {}

  @override
  void updateAuthToken(String? nextToken) {}

  @override
  Future<void> dispose() async {}
}
