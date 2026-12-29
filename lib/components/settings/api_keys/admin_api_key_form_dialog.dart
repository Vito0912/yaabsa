import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/ui/components/settings/yaabsa_switch_tile.dart';
import 'package:flutter/services.dart';
import 'package:backend_abs/api/admin/admin_api_key.dart';
import 'package:backend_abs/api/admin/create_admin_api_key_request.dart';
import 'package:backend_abs/api/admin/session_user_summary.dart';
import 'package:backend_abs/api/admin/update_admin_api_key_request.dart';
import 'package:yaabsa/ui/components/inputs/expressive_dropdown.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/screens/main/stats/stats_formatters.dart';
import 'package:yaabsa/ui/components/dialogs/dialog_actions.dart';
import 'package:yaabsa/util/l10n.dart';

Future<CreateAdminApiKeyRequest?> showCreateAdminApiKeyDialog(
  BuildContext context, {
  required List<SessionUserSummary> users,
  required String initialUserId,
}) {
  return showDialog<CreateAdminApiKeyRequest>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _CreateAdminApiKeyDialog(users: users, initialUserId: initialUserId),
  );
}

Future<UpdateAdminApiKeyRequest?> showUpdateAdminApiKeyDialog(
  BuildContext context, {
  required AdminApiKey apiKey,
  required List<SessionUserSummary> users,
}) {
  return showDialog<UpdateAdminApiKeyRequest>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _UpdateAdminApiKeyDialog(apiKey: apiKey, users: users),
  );
}

class _CreateAdminApiKeyDialog extends StatefulWidget {
  const _CreateAdminApiKeyDialog({required this.users, required this.initialUserId});

  final List<SessionUserSummary> users;
  final String initialUserId;

  @override
  State<_CreateAdminApiKeyDialog> createState() => _CreateAdminApiKeyDialogState();
}

class _CreateAdminApiKeyDialogState extends State<_CreateAdminApiKeyDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _expiresDaysController;

  late String? _selectedUserId;
  bool _isActive = true;
  bool _neverExpires = true;

  String? _nameError;
  String? _userError;
  String? _expiresInError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _expiresDaysController = TextEditingController();

    final hasInitialUser = widget.users.any((user) => user.id == widget.initialUserId);
    _selectedUserId = hasInitialUser
        ? widget.initialUserId
        : widget.users.isNotEmpty
        ? widget.users.first.id
        : null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _expiresDaysController.dispose();
    super.dispose();
  }

  List<YaabsaDropdownOption<String>> _userOptions() {
    final sortedUsers = List<SessionUserSummary>.from(widget.users)
      ..sort((left, right) {
        final byName = left.username.toLowerCase().compareTo(right.username.toLowerCase());
        if (byName != 0) {
          return byName;
        }
        return left.id.compareTo(right.id);
      });

    return sortedUsers
        .map(
          (user) => YaabsaDropdownOption<String>(
            value: user.id,
            label: user.username,
            labelWidget: _buildUserLabelWidget(context, user),
          ),
        )
        .toList(growable: false);
  }

  Widget _buildUserLabelWidget(BuildContext context, SessionUserSummary user) {
    return Text(user.username, overflow: TextOverflow.ellipsis);
  }

  String? _validateName(String value) {
    if (value.trim().isEmpty) {
      return currentAppLocalizations().errorNameRequired;
    }
    return null;
  }

  String? _validateSelectedUser(String? userId) {
    if (userId == null || userId.trim().isEmpty) {
      return currentAppLocalizations().errorOwnerRequired;
    }
    return null;
  }

  String? _validateExpiresInDays(String value) {
    final l10n = currentAppLocalizations();
    if (_neverExpires) {
      return null;
    }

    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return l10n.errorExpirationDaysRequired;
    }

    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed < 1 || parsed > 36500) {
      return l10n.errorWholeNumberRange(1, 36500);
    }

    return null;
  }

  void _submit() {
    final nameError = _validateName(_nameController.text);
    final userError = _validateSelectedUser(_selectedUserId);
    final expiresInError = _validateExpiresInDays(_expiresDaysController.text);

    if (nameError != null || userError != null || expiresInError != null) {
      setState(() {
        _nameError = nameError;
        _userError = userError;
        _expiresInError = expiresInError;
      });
      return;
    }

    final expiresInDays = int.tryParse(_expiresDaysController.text.trim());
    final expiresInSeconds = _neverExpires ? null : expiresInDays! * 24 * 60 * 60;

    Navigator.of(context).pop(
      CreateAdminApiKeyRequest(
        name: _nameController.text.trim(),
        userId: _selectedUserId!,
        expiresIn: expiresInSeconds,
        isActive: _isActive,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final userOptions = _userOptions();

    return AlertDialog(
      title: Text(l10n.headingCreateApiKey),
      content: SizedBox(
        width: 540,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StyledTextField(
                label: l10n.fieldName,
                controller: _nameController,
                onChanged: (_) {
                  if (_nameError == null) {
                    return;
                  }
                  setState(() {
                    _nameError = _validateName(_nameController.text);
                  });
                },
                hintText: l10n.hintExampleApiKeyName,
                errorText: _nameError,
              ),
              const SizedBox(height: 12),
              YaabsaExpressiveDropdownField<String>(
                value: _selectedUserId,
                options: userOptions,
                onChanged: (value) {
                  setState(() {
                    _selectedUserId = value;
                    _userError = _validateSelectedUser(value);
                  });
                },
                decoration: yaabsaFieldDecoration(
                  context,
                  label: l10n.fieldOwner,
                  hintText: l10n.hintSelectApiKeyOwner,
                ).copyWith(errorText: _userError),
              ),
              const SizedBox(height: 4),
              YaabsaSwitchTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.settingApiKeyActive),
                subtitle: Text(l10n.settingApiKeyActiveDescription),
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
              ),
              YaabsaSwitchTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.statusNeverExpires),
                subtitle: Text(l10n.settingApiKeyNeverExpiresDescription),
                value: _neverExpires,
                onChanged: (value) {
                  setState(() {
                    _neverExpires = value;
                    if (_neverExpires) {
                      _expiresInError = null;
                    }
                  });
                },
              ),
              if (!_neverExpires)
                StyledTextField(
                  label: l10n.fieldExpirationDays,
                  controller: _expiresDaysController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  hintText: l10n.hintExampleExpirationDays,
                  errorText: _expiresInError,
                  onChanged: (_) {
                    if (_expiresInError == null) {
                      return;
                    }
                    setState(() {
                      _expiresInError = _validateExpiresInDays(_expiresDaysController.text);
                    });
                  },
                ),
            ],
          ),
        ),
      ),
      actions: [
        YaabsaDialogActions(
          actionLabel: l10n.actionCreate,
          actionIcon: Icons.key_rounded,
          onAction: _submit,
          onCancel: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

class _UpdateAdminApiKeyDialog extends StatefulWidget {
  const _UpdateAdminApiKeyDialog({required this.apiKey, required this.users});

  final AdminApiKey apiKey;
  final List<SessionUserSummary> users;

  @override
  State<_UpdateAdminApiKeyDialog> createState() => _UpdateAdminApiKeyDialogState();
}

class _UpdateAdminApiKeyDialogState extends State<_UpdateAdminApiKeyDialog> {
  late String? _selectedUserId;
  late bool _isActive;
  String? _validationError;

  List<YaabsaDropdownOption<String>> _userOptions() {
    final sortedUsers = List<SessionUserSummary>.from(widget.users)
      ..sort((left, right) {
        final byName = left.username.toLowerCase().compareTo(right.username.toLowerCase());
        if (byName != 0) {
          return byName;
        }
        return left.id.compareTo(right.id);
      });

    return sortedUsers
        .map(
          (user) => YaabsaDropdownOption<String>(
            value: user.id,
            label: user.username,
            labelWidget: _buildUserLabelWidget(context, user),
          ),
        )
        .toList(growable: false);
  }

  Widget _buildUserLabelWidget(BuildContext context, SessionUserSummary user) {
    return Text(user.username, overflow: TextOverflow.ellipsis);
  }

  @override
  void initState() {
    super.initState();
    _selectedUserId = widget.apiKey.userId;
    _isActive = widget.apiKey.isActive;
  }

  bool get _hasChanges {
    return _selectedUserId != widget.apiKey.userId || _isActive != widget.apiKey.isActive;
  }

  void _submit() {
    if (_selectedUserId == null || _selectedUserId!.trim().isEmpty) {
      setState(() {
        _validationError = currentAppLocalizations().errorOwnerRequired;
      });
      return;
    }

    Navigator.of(context).pop(UpdateAdminApiKeyRequest(userId: _selectedUserId, isActive: _isActive));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentOwner = widget.apiKey.user?.username ?? widget.apiKey.userId;

    return AlertDialog(
      title: Text(l10n.headingEditApiKey),
      content: SizedBox(
        width: 540,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(widget.apiKey.name, style: Theme.of(context).textTheme.titleMedium),
                subtitle: Text(l10n.apiKeyCurrentOwner(currentOwner)),
              ),
              const SizedBox(height: 6),
              YaabsaExpressiveDropdownField<String>(
                value: _selectedUserId,
                options: _userOptions(),
                onChanged: (value) {
                  setState(() {
                    _selectedUserId = value;
                    _validationError = null;
                  });
                },
                decoration: yaabsaFieldDecoration(
                  context,
                  label: l10n.fieldOwner,
                  hintText: l10n.hintSelectApiKeyOwner,
                ),
              ),
              const SizedBox(height: 8),
              YaabsaSwitchTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.settingApiKeyActive),
                subtitle: Text(l10n.settingApiKeyActiveDescription),
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
              ),
              const SizedBox(height: 4),
              Text(
                widget.apiKey.expiresAt == null
                    ? l10n.apiKeyExpiresAt(l10n.statusNeverExpires)
                    : l10n.apiKeyExpiresAt(formatDateTimeLabel(widget.apiKey.expiresAt)),
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
              if (_validationError != null && _validationError!.trim().isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(_validationError!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        YaabsaDialogActions(
          actionLabel: l10n.actionSave,
          actionIcon: Icons.save_outlined,
          onAction: _hasChanges ? _submit : null,
          onCancel: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
