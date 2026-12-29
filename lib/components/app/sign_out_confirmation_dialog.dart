import 'package:backend_abs/api/me/user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/core/user_scope_invalidation.dart';
import 'package:yaabsa/util/auth/account_removal.dart';
import 'package:yaabsa/util/l10n.dart';

Future<bool> showSignOutConfirmationDialog({required BuildContext context, required User user}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(context.l10n.actionSignOut),
        content: Text(context.l10n.settingsSignOutPrompt(user.username)),
        actions: <Widget>[
          TextButton(child: Text(context.l10n.actionCancel), onPressed: () => Navigator.of(dialogContext).pop(false)),
          TextButton(
            child: Text(context.l10n.actionSignOut, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      );
    },
  );

  return confirmed == true;
}

Future<bool> removeAccountAndUpdateActiveUser({
  required AppDatabase db,
  required WidgetRef ref,
  required User user,
}) async {
  final wasActiveUser = await removeStoredAccount(db: db, user: user);
  var hasRemainingUser = !wasActiveUser;

  if (wasActiveUser) {
    final remainingUsers = await db.getAllStoredUsers();
    if (remainingUsers.isNotEmpty) {
      await db.setActiveUserId(remainingUsers.first.id);
      hasRemainingUser = true;
    } else {
      await db.clearActiveUserId();
      hasRemainingUser = false;
    }
  }

  ref.invalidate(allStoredUsersProvider);
  ref.invalidate(currentUserProvider);
  invalidateUserScopedProviders(ref);

  return hasRemainingUser;
}
