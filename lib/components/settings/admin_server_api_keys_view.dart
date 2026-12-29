import 'dart:async';

import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:backend_abs/api/admin/admin_api_key.dart';
import 'package:backend_abs/api/admin/session_user_summary.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/components/common/list_management_dialogs.dart';
import 'package:yaabsa/components/settings/api_keys/admin_api_key_form_dialog.dart';
import 'package:yaabsa/components/settings/api_keys/admin_api_key_table.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class AdminServerApiKeysView extends ConsumerStatefulWidget {
  const AdminServerApiKeysView({super.key});

  @override
  ConsumerState<AdminServerApiKeysView> createState() => _AdminServerApiKeysViewState();
}

class _AdminServerApiKeysViewState extends ConsumerState<AdminServerApiKeysView> {
  String? _activeUserId;
  bool _isLoading = true;
  bool _isCreating = false;
  String _searchQuery = '';
  String? _errorMessage;

  bool _isBulkDeleting = false;
  final Set<String> _selectedApiKeyIds = <String>{};
  final Set<String> _busyApiKeyIds = <String>{};

  List<AdminApiKey> _apiKeys = const <AdminApiKey>[];
  List<SessionUserSummary> _users = const <SessionUserSummary>[];

  bool _isAdminType(String? userType) {
    final normalized = (userType ?? '').trim().toLowerCase();
    return normalized == 'admin' || normalized == 'root';
  }

  bool _isRootType(String? userType) {
    return (userType ?? '').trim().toLowerCase() == 'root';
  }

  List<AdminApiKey> _sortedApiKeys(List<AdminApiKey> values) {
    final sorted = List<AdminApiKey>.from(values);
    sorted.sort((left, right) {
      final leftCreatedAt = left.createdAt;
      final rightCreatedAt = right.createdAt;
      if (leftCreatedAt != null && rightCreatedAt != null) {
        final byDate = rightCreatedAt.compareTo(leftCreatedAt);
        if (byDate != 0) {
          return byDate;
        }
      }

      final byName = left.name.toLowerCase().compareTo(right.name.toLowerCase());
      if (byName != 0) {
        return byName;
      }

      return left.id.compareTo(right.id);
    });
    return sorted;
  }

  List<SessionUserSummary> _sortedUsers(List<SessionUserSummary> values) {
    final sorted = List<SessionUserSummary>.from(values);
    sorted.sort((left, right) {
      final byName = left.username.toLowerCase().compareTo(right.username.toLowerCase());
      if (byName != 0) {
        return byName;
      }
      return left.id.compareTo(right.id);
    });
    return sorted;
  }

  List<SessionUserSummary> _availableOwners({required bool isRootUser}) {
    if (isRootUser) {
      return _users;
    }

    return _users.where((user) => (user.type ?? '').trim().toLowerCase() != 'root').toList(growable: false);
  }

  void _showMessage(String message) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) {
      return;
    }

    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  void _upsertApiKey(AdminApiKey apiKey) {
    final next = [..._apiKeys];
    final index = next.indexWhere((entry) => entry.id == apiKey.id);
    if (index >= 0) {
      next[index] = apiKey;
    } else {
      next.add(apiKey);
    }

    setState(() {
      _apiKeys = _sortedApiKeys(next);
    });
  }

  void _removeApiKey(String id) {
    setState(() {
      _apiKeys = _apiKeys.where((entry) => entry.id != id).toList(growable: false);
    });
  }

  void _setBusyRow(String id, bool busy) {
    setState(() {
      if (busy) {
        _busyApiKeyIds.add(id);
      } else {
        _busyApiKeyIds.remove(id);
      }
    });
  }

  List<AdminApiKey> _filteredApiKeys() {
    final normalizedQuery = _searchQuery.trim().toLowerCase();
    if (normalizedQuery.isEmpty) {
      return _apiKeys;
    }

    return _apiKeys
        .where((apiKey) {
          final ownerUsername = apiKey.user?.username ?? '';
          final ownerType = apiKey.user?.type ?? '';
          final searchable = '${apiKey.name} ${apiKey.description ?? ''} $ownerUsername $ownerType'.toLowerCase();
          return searchable.contains(normalizedQuery);
        })
        .toList(growable: false);
  }

  Future<void> _loadApiKeysData({bool showLoading = true}) async {
    final l10n = currentAppLocalizations();
    final api = ref.read(absApiProvider);
    if (api == null) {
      setState(() {
        _isLoading = false;
        _errorMessage = l10n.errorNoActiveApiClient;
      });
      return;
    }

    if (showLoading) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final apiKeysResponse = await api.getAdminApi().getApiKeys();
      final usersResponse = await api.getAdminApi().getUsers();

      if (!mounted) {
        return;
      }

      setState(() {
        _apiKeys = _sortedApiKeys(apiKeysResponse.data?.apiKeys ?? const <AdminApiKey>[]);
        _users = _sortedUsers(usersResponse.data?.users ?? const <SessionUserSummary>[]);
        _errorMessage = null;
        _selectedApiKeyIds.removeWhere((id) => !_apiKeys.any((key) => key.id == id));
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = l10n.errorLoadApiKeys;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _showCreatedKeyDialog(AdminApiKey apiKey) async {
    final createdToken = apiKey.apiKey?.trim();
    if (createdToken == null || createdToken.isEmpty || !mounted) {
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (context) {
        final l10n = context.l10n;
        return AlertDialog(
          title: Text(l10n.headingApiKeyCreated),
          content: SizedBox(
            width: 560,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.messageApiKeyShownOnce),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.34)),
                  ),
                  child: SelectableText(
                    createdToken,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.actionClose)),
            FilledButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: createdToken));
                if (!context.mounted) {
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.statusApiKeyCopied)));
              },
              icon: const Icon(Icons.copy_rounded),
              label: Text(l10n.actionCopy),
            ),
          ],
        );
      },
    );
  }

  Future<void> _createApiKey({required String currentUserId, required bool isRootUser}) async {
    final l10n = currentAppLocalizations();
    if (_isCreating) {
      return;
    }

    final owners = _availableOwners(isRootUser: isRootUser);
    if (owners.isEmpty) {
      _showMessage(l10n.errorNoEligibleApiKeyOwners);
      return;
    }

    final hasCurrentUser = owners.any((user) => user.id == currentUserId);
    final initialOwnerId = hasCurrentUser ? currentUserId : owners.first.id;

    final payload = await showCreateAdminApiKeyDialog(context, users: owners, initialUserId: initialOwnerId);
    if (payload == null) {
      return;
    }

    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    setState(() {
      _isCreating = true;
    });

    try {
      final response = await api.getAdminApi().createApiKey(payload: payload);
      final createdApiKey = response.data?.apiKey;

      if (createdApiKey == null) {
        await _loadApiKeysData(showLoading: false);
      } else {
        _upsertApiKey(createdApiKey);
      }

      _showMessage(l10n.statusApiKeyCreated);
      if (createdApiKey != null) {
        await _showCreatedKeyDialog(createdApiKey);
      }
    } catch (error) {
      final message = listManagementErrorMessage(error, fallback: l10n.errorCreateApiKey);
      _showMessage(message);
    } finally {
      if (mounted) {
        setState(() {
          _isCreating = false;
        });
      }
    }
  }

  Future<void> _editApiKey(AdminApiKey apiKey, {required bool isRootUser}) async {
    final l10n = currentAppLocalizations();
    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    final owners = _availableOwners(isRootUser: isRootUser);
    if (owners.isEmpty) {
      _showMessage(l10n.errorNoEligibleApiKeyOwners);
      return;
    }

    final isRootOwnedKey = (apiKey.user?.type ?? '').trim().toLowerCase() == 'root';
    if (!isRootUser && isRootOwnedKey) {
      _showMessage(l10n.errorRootOwnedApiKeyEditRestricted);
      return;
    }

    _setBusyRow(apiKey.id, true);
    try {
      final payload = await showUpdateAdminApiKeyDialog(context, apiKey: apiKey, users: owners);
      if (payload == null) {
        return;
      }

      final response = await api.getAdminApi().updateApiKey(apiKeyId: apiKey.id, payload: payload);
      final updatedApiKey = response.data?.apiKey;
      if (updatedApiKey == null) {
        await _loadApiKeysData(showLoading: false);
      } else {
        _upsertApiKey(updatedApiKey);
      }

      _showMessage(l10n.statusApiKeyUpdated);
    } catch (error) {
      final message = listManagementErrorMessage(error, fallback: l10n.errorUpdateApiKey);
      _showMessage(message);
    } finally {
      _setBusyRow(apiKey.id, false);
    }
  }

  Future<void> _deleteApiKey(AdminApiKey apiKey) async {
    final l10n = currentAppLocalizations();
    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    final confirmed = await showListManagementDeleteDialog(
      context: context,
      title: l10n.headingDeleteApiKey,
      message: l10n.promptDeleteApiKey(apiKey.name),
    );

    if (!confirmed) {
      return;
    }

    _setBusyRow(apiKey.id, true);
    try {
      final deleted = await api.getAdminApi().deleteApiKey(apiKey.id);
      if (!deleted) {
        _showMessage(l10n.errorDeleteApiKey);
        return;
      }

      _removeApiKey(apiKey.id);
      _showMessage(l10n.statusApiKeysDeleted(1));
    } catch (error) {
      final message = listManagementErrorMessage(error, fallback: l10n.errorDeleteApiKey);
      _showMessage(message);
    } finally {
      _setBusyRow(apiKey.id, false);
    }
  }

  void _onSelectionChanged(AdminApiKey apiKey, bool selected) {
    setState(() {
      if (selected) {
        _selectedApiKeyIds.add(apiKey.id);
      } else {
        _selectedApiKeyIds.remove(apiKey.id);
      }
    });
  }

  Future<void> _bulkDeleteSelectedApiKeys() async {
    final l10n = currentAppLocalizations();
    final api = ref.read(absApiProvider);
    if (api == null || _isBulkDeleting || _selectedApiKeyIds.isEmpty) {
      return;
    }

    final selectedKeys = _apiKeys.where((key) => _selectedApiKeyIds.contains(key.id)).toList(growable: false);
    if (selectedKeys.isEmpty) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final l10n = context.l10n;
        return AlertDialog(
          title: Text(l10n.headingDeleteSelectedApiKeys),
          content: Text(l10n.promptDeleteSelectedApiKeys(selectedKeys.length)),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.actionDelete)),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    setState(() {
      _isBulkDeleting = true;
      _errorMessage = null;
    });

    var deletedCount = 0;
    final failedIds = <String>[];

    for (final key in selectedKeys) {
      try {
        final deleted = await api.getAdminApi().deleteApiKey(key.id);
        if (deleted) {
          deletedCount += 1;
        } else {
          failedIds.add(key.id);
        }
      } catch (error) {
        failedIds.add(key.id);
      }
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _selectedApiKeyIds.clear();
      _isBulkDeleting = false;
    });

    await _loadApiKeysData(showLoading: false);

    if (!mounted) {
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    if (deletedCount > 0) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.statusApiKeysDeleted(deletedCount))));
    }
    if (failedIds.isNotEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorDeleteApiKeysFailed(failedIds.length))));
    }
  }

  Widget _buildToolbar({
    required bool compact,
    required String currentUserId,
    required bool isRootUser,
    required bool canCreate,
  }) {
    final l10n = context.l10n;
    final addButtonEnabled = !_isLoading && !_isCreating && canCreate;

    if (compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StyledTextField(
            label: l10n.searchApiKeys,
            hintText: l10n.filterApiKeysByNameOrOwner,
            prefixIcon: const Icon(Icons.search_rounded),
            enabled: !_isLoading,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton.filledTonal(
                tooltip: l10n.actionRefresh,
                onPressed: _isLoading ? null : () => unawaited(_loadApiKeysData(showLoading: true)),
                icon: const Icon(Icons.refresh_rounded),
              ),
              const SizedBox(width: 6),
              IconButton.filled(
                tooltip: l10n.actionAddApiKey,
                onPressed: addButtonEnabled
                    ? () => _createApiKey(currentUserId: currentUserId, isRootUser: isRootUser)
                    : null,
                icon: _isCreating
                    ? const SizedBox(width: 14, height: 14, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.vpn_key_rounded),
              ),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: StyledTextField(
            label: l10n.searchApiKeys,
            hintText: l10n.filterApiKeysByNameOwnerOrStatus,
            prefixIcon: const Icon(Icons.search_rounded),
            enabled: !_isLoading,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
        ),
        const SizedBox(width: 10),
        OutlinedButton.icon(
          onPressed: _isLoading ? null : () => unawaited(_loadApiKeysData(showLoading: true)),
          icon: const Icon(Icons.refresh_rounded),
          label: Text(l10n.actionRefresh),
        ),
        const SizedBox(width: 10),
        FilledButton.icon(
          onPressed: addButtonEnabled
              ? () => _createApiKey(currentUserId: currentUserId, isRootUser: isRootUser)
              : null,
          icon: _isCreating
              ? const SizedBox(width: 14, height: 14, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.add_rounded),
          label: Text(l10n.actionAddApiKey),
        ),
      ],
    );
  }

  Widget _buildErrorCard() {
    final l10n = context.l10n;
    final message = _errorMessage;
    if (message == null || message.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      color: Theme.of(context).colorScheme.errorContainer.withValues(alpha: 0.45),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
        child: Row(
          children: [
            Icon(Icons.error_outline_rounded, color: Theme.of(context).colorScheme.error),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
            const SizedBox(width: 10),
            TextButton(onPressed: () => unawaited(_loadApiKeysData(showLoading: true)), child: Text(l10n.actionRetry)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentUserAsync = ref.watch(currentUserProvider);

    return currentUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return Padding(padding: EdgeInsets.fromLTRB(20, 8, 20, 0), child: Text(l10n.promptSignInForAdminAccess));
        }

        if (!_isAdminType(currentUser.type)) {
          return Padding(padding: EdgeInsets.fromLTRB(20, 8, 20, 0), child: Text(l10n.errorAdminRequired));
        }

        if (_activeUserId != currentUser.id) {
          _activeUserId = currentUser.id;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              return;
            }
            unawaited(_loadApiKeysData(showLoading: true));
          });
        }

        final filteredApiKeys = _filteredApiKeys();
        final compact = context.isMobile;
        final isRootUser = _isRootType(currentUser.type);
        final availableOwners = _availableOwners(isRootUser: isRootUser);

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_isLoading && _apiKeys.isNotEmpty) ...[
                const SizedBox(height: 8),
                const YaabsaLinearProgressIndicator(minHeight: 2),
              ],
              const SizedBox(height: 10),
              _buildErrorCard(),
              if (_errorMessage?.isNotEmpty == true) const SizedBox(height: 10),
              if (availableOwners.isEmpty && !_isLoading)
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Text(isRootUser ? l10n.statusNoServerUsers : l10n.errorNoEligibleApiKeyOwners),
                  ),
                ),
              if (_selectedApiKeyIds.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      Text(l10n.selectedCount(_selectedApiKeyIds.length)),
                      const Spacer(),
                      FilledButton.icon(
                        onPressed: _isBulkDeleting
                            ? null
                            : () {
                                unawaited(_bulkDeleteSelectedApiKeys());
                              },
                        icon: _isBulkDeleting
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: YaabsaCircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.delete_outline_rounded),
                        label: Text(l10n.actionDeleteSelected),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: ScreenRefreshIndicator(
                  onRefresh: () => _loadApiKeysData(showLoading: false),
                  child: AdminApiKeyTable(
                    apiKeys: filteredApiKeys,
                    busyApiKeyIds: _busyApiKeyIds,
                    showSelection: true,
                    selectedApiKeyIds: _selectedApiKeyIds,
                    onSelectionChanged: _onSelectionChanged,
                    onEdit: (apiKey) => _editApiKey(apiKey, isRootUser: isRootUser),
                    onDelete: _deleteApiKey,
                    loading: _isLoading,
                    topActions: _buildToolbar(
                      compact: compact,
                      currentUserId: currentUser.id,
                      isRootUser: isRootUser,
                      canCreate: availableOwners.isNotEmpty,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: YaabsaCircularProgressIndicator()),
      ),
      error: (error, _) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
        child: Text(
          l10n.errorOperationFailed(l10n.operationLoadUser, l10n.errorUnknown),
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }
}
