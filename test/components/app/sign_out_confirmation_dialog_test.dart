import 'package:backend_abs/api/me/user.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/sign_out_confirmation_dialog.dart';
import 'package:yaabsa/l10n/generated/app_localizations.dart';

User _makeUser() {
  return User.fromJson(<String, dynamic>{
    'id': 'user-1',
    'username': 'alice',
    'type': 'user',
    'permissions': <String, dynamic>{
      'download': true,
      'update': false,
      'delete': false,
      'upload': false,
      'accessAllLibraries': true,
      'accessAllTags': true,
      'accessExplicitContent': true,
    },
  });
}

Widget _wrap(Widget child) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('showSignOutConfirmationDialog returns false on cancel', (tester) async {
    bool? result;

    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (context) {
            return TextButton(
              onPressed: () async {
                result = await showSignOutConfirmationDialog(context: context, user: _makeUser());
              },
              child: const Text('Open'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Sign out'), findsNWidgets(2));
    expect(find.textContaining('alice'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(result, isFalse);
  });

  testWidgets('showSignOutConfirmationDialog returns true on sign out', (tester) async {
    bool? result;

    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (context) {
            return TextButton(
              onPressed: () async {
                result = await showSignOutConfirmationDialog(context: context, user: _makeUser());
              },
              child: const Text('Open'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
    await tester.pumpAndSettle();

    expect(result, isTrue);
  });
}
