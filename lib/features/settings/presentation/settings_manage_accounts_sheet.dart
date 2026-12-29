import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/me/user.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/backend_registry.dart';
import 'package:yaabsa/components/app/sign_out_confirmation_dialog.dart';
import 'package:yaabsa/components/common/backend_brand_icon.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/core/user_scope_invalidation.dart';
import 'package:yaabsa/ui/components/buttons/action_icon_button.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/util/logger.dart';

Future<void> showManageAccountsSheet({
  required BuildContext context,
  required WidgetRef ref,
  required User? currentUser,
  required List<User> otherUsers,
  Map<String, String> backendTypesByUserId = const <String, String>{},
}) async {
  await showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (BuildContext bottomSheetContext) {
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        builder: (_, scrollController) {
          return _ManageAccountsSheetContent(
            parentContext: context,
            bottomSheetContext: bottomSheetContext,
            scrollController: scrollController,
            ref: ref,
            currentUser: currentUser,
            otherUsers: otherUsers,
            backendTypesByUserId: backendTypesByUserId,
          );
        },
      );
    },
  );
}

class _ManageAccountsSheetContent extends StatelessWidget {
  const _ManageAccountsSheetContent({
    required this.parentContext,
    required this.bottomSheetContext,
    required this.scrollController,
    required this.ref,
    required this.currentUser,
    required this.otherUsers,
    required this.backendTypesByUserId,
  });

  final BuildContext parentContext;
  final BuildContext bottomSheetContext;
  final ScrollController scrollController;
  final WidgetRef ref;
  final User? currentUser;
  final List<User> otherUsers;
  final Map<String, String> backendTypesByUserId;

  BackendDescriptor? _descriptorFor(String userId) {
    final rawType = backendTypesByUserId[userId] ?? BackendTypeId.abs.value;
    return ref.read(backendRegistryProvider).descriptorFor(BackendTypeId(rawType));
  }

  Future<void> _deleteUser(User user) async {
    final db = ref.read(appDatabaseProvider);

    try {
      await removeAccountAndUpdateActiveUser(db: db, ref: ref, user: user);

      if (!parentContext.mounted) {
        return;
      }

      ScaffoldMessenger.of(parentContext)
          .showSnackBar(SnackBar(content: Text(parentContext.l10n.settingsAccountRemoved(user.username))));
    } catch (_) {
      if (!parentContext.mounted) {
        return;
      }

      ScaffoldMessenger.of(parentContext)
          .showSnackBar(SnackBar(content: Text(parentContext.l10n.settingsAccountRemovalFailed(user.username))));
    }
  }

  Future<void> _switchActiveUser(User user) async {
    final db = ref.read(appDatabaseProvider);

    await db.setActiveUserId(user.id);
    ref.invalidate(currentUserProvider);
    ref.invalidate(allStoredUsersProvider);
    invalidateUserScopedProviders(ref);

    try {
      await db
          .watchGlobalSetting('activeUserId')
          .map((setting) => setting?.value)
          .firstWhere((activeUserId) => activeUserId == user.id)
          .timeout(const Duration(seconds: 2));
    } on TimeoutException {
      logger(
        'Timed out waiting for activeUserId to publish ${user.id} after account switch.',
        tag: 'SettingsAccountHeader',
        level: InfoLevel.debug,
      );
    }

    if (!parentContext.mounted) {
      return;
    }

    ScaffoldMessenger.of(parentContext)
        .showSnackBar(SnackBar(content: Text(parentContext.l10n.settingsAccountSwitched(user.username))));
  }

  void _showDeleteConfirmation(User user) {
    showDialog<void>(
      context: parentContext,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(parentContext.l10n.settingsRemoveAccountTitle),
          content: Text(parentContext.l10n.settingsRemoveAccountPrompt(user.username)),
          actions: <Widget>[
            TextButton(
              child: Text(parentContext.l10n.actionCancel),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              child: Text(
                parentContext.l10n.actionRemove,
                style: TextStyle(color: Theme.of(parentContext).colorScheme.error),
              ),
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                await _deleteUser(user);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _showSignOutConfirmation(User user) async {
    final confirmed = await showSignOutConfirmationDialog(context: parentContext, user: user);
    if (!confirmed) {
      return;
    }

    await _deleteUser(user);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final activeUser = currentUser;

    final allUsers = <User>[?activeUser, ...otherUsers];
    final showBackendIcons =
        allUsers.map((user) => backendTypesByUserId[user.id] ?? BackendTypeId.abs.value).toSet().length >= 2;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(context.l10n.settingsManageAccounts, style: theme.textTheme.titleLarge),
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                children: [
                  if (activeUser != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                      child: Text(context.l10n.settingsCurrentAccount, style: theme.textTheme.labelLarge),
                    ),
                  if (activeUser != null)
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colorScheme.primaryContainer,
                        child: Text(activeUser.username.substring(0, 1).toUpperCase()),
                      ),
                      title: Text(activeUser.username),
                      subtitle: Row(
                        children: [
                          if (showBackendIcons) ...[
                            BackendBrandIcon(descriptor: _descriptorFor(activeUser.id), size: 16, showTooltip: true),
                            const SizedBox(width: 6),
                          ],
                          Expanded(
                            child: Text(
                              activeUser.server?.url ?? context.l10n.errorConnectionUnavailable,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.logout_rounded, color: colorScheme.error),
                        tooltip: context.l10n.actionSignOut,
                        onPressed: () {
                          Navigator.pop(bottomSheetContext);
                          _showSignOutConfirmation(activeUser);
                        },
                      ),
                    ),
                  if (activeUser != null) const Divider(height: 1),
                  if (otherUsers.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                      child: Text(context.l10n.settingsOtherAccounts, style: theme.textTheme.labelLarge),
                    ),
                  if (otherUsers.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text(
                        context.l10n.settingsNoOtherAccounts,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ...otherUsers.map((user) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colorScheme.secondaryContainer,
                        child: Text(user.username.substring(0, 1).toUpperCase()),
                      ),
                      title: Text(user.username),
                      subtitle: Row(
                        children: [
                          if (showBackendIcons) ...[
                            BackendBrandIcon(descriptor: _descriptorFor(user.id), size: 16, showTooltip: true),
                            const SizedBox(width: 6),
                          ],
                          Expanded(
                            child: Text(
                              user.server?.url ?? context.l10n.errorConnectionUnavailable,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.swap_horiz_rounded, color: colorScheme.primary),
                            tooltip: context.l10n.settingsSwitchToUser,
                            onPressed: () async {
                              Navigator.pop(bottomSheetContext);
                              await _switchActiveUser(user);
                            },
                          ),
                          YaabsaDeleteIconButton(
                            tooltip: context.l10n.actionRemove,
                            onPressed: () {
                              Navigator.pop(bottomSheetContext);
                              _showDeleteConfirmation(user);
                            },
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
