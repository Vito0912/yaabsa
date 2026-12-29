import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/wear/wear_browse_provider.dart';
import 'package:yaabsa/provider/wear/wear_preferences_provider.dart';
import 'package:yaabsa/screens/wear/wear_browse_screen.dart';
import 'package:yaabsa/ui/theme/wear_theme.dart';
import 'package:yaabsa/util/browse/compact_browse_models.dart';
import 'package:yaabsa/util/l10n.dart';

import 'load_sdk_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await loadSdkFonts();
  });

  for (final brightness in Brightness.values) {
    for (final podcast in [false, true]) {
      final name = podcast ? 'podcasts_large_text' : 'library_round';
      testWidgets('wear navigation $name ${brightness.name}', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size.square(podcast ? 192 : 227);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        const channel = MethodChannel('wear');
        final messenger = tester.binding.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'getShape') {
            return podcast ? 'square' : 'round';
          }
          return false;
        });
        addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
        final query = compactBrowseQuery(CompactBrowseSection.library, libraryId: 'lib', podcast: podcast);
        final l10n = lookupAppLocalizations(Locale(podcast ? 'de' : 'en'));
        CompactBrowseEntry row(String title, CompactBrowseSection section) {
          return CompactBrowseEntry(
            title: title,
            destination: compactBrowseQuery(section, libraryId: 'lib', podcast: podcast),
          );
        }

        final page = CompactBrowsePage(
          entries: [
            if (!podcast) row(l10n.shelfRecentlyAdded, CompactBrowseSection.recent),
            row(podcast ? l10n.mediaTypePodcasts : l10n.filterAllAudiobooks, CompactBrowseSection.items),
            if (podcast) row(l10n.shelfLatestEpisodes, CompactBrowseSection.latestEpisodes),
            if (!podcast) row(l10n.navAuthors, CompactBrowseSection.authors),
            if (!podcast) row(l10n.navSeries, CompactBrowseSection.series),
          ],
        );
        final boundary = GlobalKey();
        final theme = buildWearTheme(ThemeData(brightness: brightness, useMaterial3: true, fontFamily: 'Roboto'));
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              currentUserProvider.overrideWith((_) => Stream.value(null)),
              wearBrowseProvider(query).overrideWith((_) async => page),
              wearPreferencesProvider.overrideWithValue(
                const WearPreferences(
                  speed: 1,
                  rewindSeconds: 15,
                  forwardSeconds: 30,
                  coverBackground: true,
                  ambientMetadata: true,
                  itemProgress: false,
                  coverGrid: false,
                  flatScrolling: false,
                ),
              ),
            ],
            child: MaterialApp(
              locale: Locale(podcast ? 'de' : 'en'),
              localizationsDelegates: yaabsaLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: theme,
              debugShowCheckedModeBanner: false,
              home: RepaintBoundary(
                key: boundary,
                child: Builder(
                  builder: (context) => MediaQuery(
                    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(podcast ? 1.3 : 1)),
                    child: WearBrowseScreen(
                      title: podcast ? 'Hörwelten' : 'Fiction',
                      query: query,
                      nowOverride: DateTime(2026, 1, 1, 10, 15),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text(page.entries.first.title), findsOneWidget);
        await expectLater(find.byKey(boundary), matchesGoldenFile('baselines/wear_${name}_${brightness.name}.png'));
      });
    }
  }
}
