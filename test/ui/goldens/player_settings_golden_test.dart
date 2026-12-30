import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/features/settings/model/settings_availability.dart';
import 'package:yaabsa/features/settings/registry/player_settings_spec.dart';
import 'package:yaabsa/ui/components/settings/settings_switch_presentation.dart';
import 'package:yaabsa/ui/previews/preview_theme.dart';
import 'package:yaabsa/util/l10n.dart';

import 'load_sdk_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadSdkFonts);

  for (final brightness in Brightness.values) {
    testWidgets('Desktop sleep setting ${brightness.name}', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(380, 200);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);

      final entry = buildPlayerSettingsPages()
          .expand((page) => page.sections)
          .expand((section) => section.entries)
          .singleWhere((entry) => entry.id == 'keep_screen_on');

      await tester.pumpWidget(YaabsaPreviewApp(
        brightness: brightness,
        child: Builder(builder: (context) {
          final settings = SettingsContext.fromEnvironment(
            l10n: context.l10n,
            isAaos: false,
            currentUser: null,
            readRawGlobal: (_) => null,
            readRawUser: (_, _) => null,
          );

          return MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.3)),
            child: SettingsSwitchPresentation(
              label: entry.title(settings),
              description: entry.description?.call(settings),
              value: true,
              onChanged: (_) {},
            ),
          );
        }),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Prevent sleep'), findsOneWidget);
      await expectLater(find.byType(Scaffold), matchesGoldenFile('baselines/player_settings_sleep_${brightness.name}.png'));
    }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
  }
}
