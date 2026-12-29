import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/library/item_statuses_provider.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

String _statusDisplayLabel(ItemStatus status) {
  final label = status.label?.trim();
  if (label != null && label.isNotEmpty) {
    return label;
  }

  return status.name;
}

Future<void> showItemStatusPickerSheet(BuildContext context, {required String itemId}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => ItemStatusPickerSheet(itemId: itemId),
  );
}

Future<bool> showBulkItemStatusPickerSheet(BuildContext context, {required List<String> itemIds}) async {
  final applied = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => BulkItemStatusPickerSheet(itemIds: itemIds),
  );

  return applied == true;
}

class ItemStatusCard extends ConsumerWidget {
  const ItemStatusCard({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final statusAsync = ref.watch(itemStatusProvider(itemId));
    final currentStatus = statusAsync.value;
    final displayLabel = currentStatus == null ? l10n.statusNoneSelected : _statusDisplayLabel(currentStatus);

    final theme = Theme.of(context);
    final trailingLabel = statusAsync.isLoading ? l10n.statusLoading : displayLabel;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        title: Text(l10n.fieldReadingStatus),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(trailingLabel, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded, color: theme.colorScheme.onSurfaceVariant),
          ],
        ),
        onTap: () => unawaited(showItemStatusPickerSheet(context, itemId: itemId)),
      ),
    );
  }
}

class ItemStatusPickerSheet extends ConsumerStatefulWidget {
  const ItemStatusPickerSheet({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ItemStatusPickerSheet> createState() => _ItemStatusPickerSheetState();
}

class _ItemStatusPickerSheetState extends ConsumerState<ItemStatusPickerSheet> {
  final TextEditingController _newStatusController = TextEditingController();
  bool _isBusy = false;
  bool _showCreateField = false;
  String? _errorMessage;

  @override
  void dispose() {
    _newStatusController.dispose();
    super.dispose();
  }

  Future<void> _selectStatus(String statusId) async {
    final service = ref.read(activeBackendProvider)?.itemStatuses;
    if (service == null || _isBusy) {
      return;
    }

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      await service.setItemStatus(itemId: widget.itemId, statusId: statusId);
      ref.invalidate(itemStatusProvider(widget.itemId));
      ref.invalidate(libraryItemProvider(widget.itemId));

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(context.l10n.operationUpdateReadingStatus, error.toString());
        _isBusy = false;
      });
    }
  }

  Future<void> _createStatus() async {
    final service = ref.read(activeBackendProvider)?.itemStatuses;
    final name = _newStatusController.text.trim();
    if (service == null || name.isEmpty || _isBusy) {
      return;
    }

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      final created = await service.createStatus(name: name);
      ref.invalidate(itemStatusesProvider);
      _newStatusController.clear();

      await service.setItemStatus(itemId: widget.itemId, statusId: created.id);
      ref.invalidate(itemStatusProvider(widget.itemId));
      ref.invalidate(libraryItemProvider(widget.itemId));

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(context.l10n.operationCreateReadingStatus, error.toString());
        _isBusy = false;
      });
    }
  }

  Future<void> _promptRenameStatus(ItemStatus status) async {
    final service = ref.read(activeBackendProvider)?.itemStatuses;
    if (service == null || _isBusy) {
      return;
    }

    final initialLabel = _statusDisplayLabel(status);
    final nextName = await showDialog<String>(
      context: context,
      builder: (_) => _RenameStatusDialog(initialName: initialLabel),
    );
    if (!mounted || nextName == null || nextName == initialLabel) {
      return;
    }

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      await service.renameStatus(statusId: status.id, name: nextName, label: nextName);
      ref.invalidate(itemStatusesProvider);
      ref.invalidate(itemStatusProvider(widget.itemId));
      ref.invalidate(libraryItemProvider(widget.itemId));

      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(context.l10n.operationUpdateReadingStatus, error.toString());
        _isBusy = false;
      });
    }
  }

  Future<void> _promptDeleteStatus(ItemStatus status) async {
    final service = ref.read(activeBackendProvider)?.itemStatuses;
    if (service == null || _isBusy) {
      return;
    }

    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.actionDelete),
          content: Text(_statusDisplayLabel(status)),
          actions: [
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.actionCancel)),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(dialogContext).colorScheme.error,
                foregroundColor: Theme.of(dialogContext).colorScheme.onError,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.actionDelete),
            ),
          ],
        );
      },
    );
    if (!mounted || confirmed != true) {
      return;
    }

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      await service.deleteStatus(status.id);
      ref.invalidate(itemStatusesProvider);
      ref.invalidate(itemStatusProvider(widget.itemId));
      ref.invalidate(libraryItemProvider(widget.itemId));

      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(context.l10n.operationUpdateReadingStatus, error.toString());
        _isBusy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final statusesAsync = ref.watch(itemStatusesProvider);
    final currentStatus = ref.watch(itemStatusProvider(widget.itemId)).value;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.fieldReadingStatus, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            if (_isBusy) const YaabsaLinearProgressIndicator(),
            if (_errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(_errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
            Flexible(
              child: statusesAsync.when(
                data: (statuses) {
                  if (statuses.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(l10n.statusNoStatusesAvailable),
                    );
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: statuses.length,
                    itemBuilder: (_, index) {
                      final status = statuses[index];
                      final label = _statusDisplayLabel(status);
                      final isSelected = currentStatus?.id == status.id;

                      return ListTile(
                        title: Text(label),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (!status.isBuiltIn) ...[
                              IconButton(
                                tooltip: l10n.actionEdit,
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: _isBusy ? null : () => unawaited(_promptRenameStatus(status)),
                              ),
                              IconButton(
                                tooltip: l10n.actionDelete,
                                icon: const Icon(Icons.delete_outline_rounded),
                                onPressed: _isBusy ? null : () => unawaited(_promptDeleteStatus(status)),
                              ),
                            ],
                            if (isSelected) const Icon(Icons.check_rounded),
                          ],
                        ),
                        enabled: !_isBusy,
                        onTap: () => unawaited(_selectStatus(status.id)),
                      );
                    },
                  );
                },
                loading: () => const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(heightFactor: 1, child: YaabsaCircularProgressIndicator()),
                ),
                error: (error, _) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.errorOperationFailed(l10n.operationLoadReadingStatuses, error.toString()),
                        style: TextStyle(color: Theme.of(context).colorScheme.error),
                      ),
                      const SizedBox(height: 8),
                      TextButton(onPressed: () => ref.invalidate(itemStatusesProvider), child: Text(l10n.actionRetry)),
                    ],
                  ),
                ),
              ),
            ),
            const Divider(),
            if (_showCreateField) ...[
              StyledTextField(
                controller: _newStatusController,
                label: l10n.fieldNewReadingStatus,
                enabled: !_isBusy,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => unawaited(_createStatus()),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isBusy
                        ? null
                        : () {
                            setState(() {
                              _showCreateField = false;
                              _newStatusController.clear();
                            });
                          },
                    child: Text(l10n.actionCancel),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _isBusy ? null : () => unawaited(_createStatus()),
                    child: Text(l10n.actionCreate),
                  ),
                ],
              ),
            ] else
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _isBusy
                      ? null
                      : () {
                          setState(() {
                            _showCreateField = true;
                          });
                        },
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.actionCreateReadingStatus),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class BulkItemStatusPickerSheet extends ConsumerStatefulWidget {
  const BulkItemStatusPickerSheet({super.key, required this.itemIds});

  final List<String> itemIds;

  @override
  ConsumerState<BulkItemStatusPickerSheet> createState() => _BulkItemStatusPickerSheetState();
}

class _BulkItemStatusPickerSheetState extends ConsumerState<BulkItemStatusPickerSheet> {
  bool _isBusy = false;
  String? _errorMessage;

  Future<void> _selectStatus(String statusId) async {
    final service = ref.read(activeBackendProvider)?.itemStatuses;
    if (service == null || _isBusy) {
      return;
    }

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      await service.setItemsStatus(itemIds: widget.itemIds, statusId: statusId);
      for (final itemId in widget.itemIds) {
        ref.invalidate(itemStatusProvider(itemId));
        ref.invalidate(libraryItemProvider(itemId));
      }

      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = context.l10n.errorOperationFailed(context.l10n.operationUpdateReadingStatus, error.toString());
        _isBusy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final statusesAsync = ref.watch(itemStatusesProvider);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.fieldReadingStatus, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            if (_isBusy) const YaabsaLinearProgressIndicator(),
            if (_errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(_errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
            Flexible(
              child: statusesAsync.when(
                data: (statuses) {
                  if (statuses.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(l10n.statusNoStatusesAvailable),
                    );
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: statuses.length,
                    itemBuilder: (_, index) {
                      final status = statuses[index];
                      return ListTile(
                        title: Text(_statusDisplayLabel(status)),
                        enabled: !_isBusy,
                        onTap: () => unawaited(_selectStatus(status.id)),
                      );
                    },
                  );
                },
                loading: () => const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(heightFactor: 1, child: YaabsaCircularProgressIndicator()),
                ),
                error: (error, _) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.errorOperationFailed(l10n.operationLoadReadingStatuses, error.toString()),
                        style: TextStyle(color: Theme.of(context).colorScheme.error),
                      ),
                      const SizedBox(height: 8),
                      TextButton(onPressed: () => ref.invalidate(itemStatusesProvider), child: Text(l10n.actionRetry)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RenameStatusDialog extends StatefulWidget {
  const _RenameStatusDialog({required this.initialName});

  final String initialName;

  @override
  State<_RenameStatusDialog> createState() => _RenameStatusDialogState();
}

class _RenameStatusDialogState extends State<_RenameStatusDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final trimmed = _controller.text.trim();
    if (trimmed.isEmpty) {
      return;
    }

    Navigator.of(context).pop(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(l10n.actionEdit),
      content: StyledTextField(
        controller: _controller,
        label: l10n.fieldReadingStatus,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.actionCancel)),
        FilledButton(onPressed: _submit, child: Text(l10n.actionSave)),
      ],
    );
  }
}
