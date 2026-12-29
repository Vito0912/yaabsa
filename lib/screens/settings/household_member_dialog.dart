import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/provider/account/account_features_providers.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/l10n.dart';

typedef NewHouseholdMemberInput = ({String name, String kind, String access, List<String> collectionIds});

Future<NewHouseholdMemberInput?> showCreateHouseholdMemberDialog(
  BuildContext context, {
  required MediaBackend backend,
}) {
  return showDialog<NewHouseholdMemberInput>(
    context: context,
    builder: (_) => _CreateHouseholdMemberDialog(backend: backend),
  );
}

class HouseholdMemberDevicesList extends ConsumerWidget {
  const HouseholdMemberDevicesList({super.key, required this.memberId, required this.service});

  final String memberId;
  final BackendHouseholdService service;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final devicesAsync = ref.watch(householdMemberDevicesProvider(memberId));

    return devicesAsync.when(
      data: (devices) {
        if (devices.isEmpty) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(l10n.connectedDevicesEmpty, style: Theme.of(context).textTheme.bodySmall),
          );
        }

        return Column(
          children: [
            for (final device in devices)
              ListTile(
                dense: true,
                contentPadding: const EdgeInsets.only(left: 16, right: 0),
                leading: const Icon(Icons.devices_rounded, size: 18),
                title: Text(device.name),
                subtitle: device.clientName == null ? null : Text(device.clientName!),
                trailing: TextButton(
                  onPressed: () async {
                    try {
                      await service.revokeMemberDevice(memberId, device.id);
                      ref.invalidate(householdMemberDevicesProvider(memberId));
                    } catch (error) {
                      if (!context.mounted) {
                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.errorOperationFailed(l10n.connectedDeviceRevoke, error.toString())),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  child: Text(l10n.connectedDeviceRevoke),
                ),
              ),
          ],
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.all(12),
        child: Center(child: YaabsaCircularProgressIndicator()),
      ),
      error: (error, _) => Text(l10n.errorOperationFailed(l10n.settingsConnectedDevices, error.toString())),
    );
  }
}

class _CreateHouseholdMemberDialog extends StatefulWidget {
  const _CreateHouseholdMemberDialog({required this.backend});

  final MediaBackend backend;

  @override
  State<_CreateHouseholdMemberDialog> createState() => _CreateHouseholdMemberDialogState();
}

class _CreateHouseholdMemberDialogState extends State<_CreateHouseholdMemberDialog> {
  final _nameController = TextEditingController();
  String _kind = 'kid';
  String _access = 'all';
  List<MediaCollection> _collections = const <MediaCollection>[];
  final Set<String> _selectedCollectionIds = <String>{};
  bool _loadingCollections = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadCollections());
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadCollections() async {
    final collectionsService = widget.backend.collections;
    if (collectionsService == null) {
      return;
    }

    setState(() {
      _loadingCollections = true;
    });

    try {
      final libraries = await widget.backend.libraries.listLibraries();
      final byId = <String, MediaCollection>{};
      for (final library in libraries) {
        final page = await collectionsService.listCollections(library.id, limit: 100);
        for (final collection in page.items) {
          byId[collection.id] = collection;
        }
      }

      if (!mounted) {
        return;
      }

      setState(() {
        _collections = byId.values.toList(growable: false);
        _loadingCollections = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _loadingCollections = false;
      });
    }
  }

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      return;
    }

    Navigator.of(context).pop((
      name: name,
      kind: _kind,
      access: _access,
      collectionIds: _access == 'collections' ? _selectedCollectionIds.toList(growable: false) : const <String>[],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(l10n.householdMemberAdd),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StyledTextField(controller: _nameController, label: l10n.fieldName, autofocus: true),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'kid', label: Text(l10n.householdMemberKindKid)),
                  ButtonSegment(value: 'adult', label: Text(l10n.householdMemberKindAdult)),
                ],
                selected: <String>{_kind},
                onSelectionChanged: (values) {
                  setState(() {
                    _kind = values.first;
                  });
                },
              ),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'all', label: Text(l10n.householdMemberAccessAll)),
                  ButtonSegment(value: 'collections', label: Text(l10n.householdMemberAccessCollections)),
                ],
                selected: <String>{_access},
                onSelectionChanged: (values) {
                  setState(() {
                    _access = values.first;
                  });
                },
              ),
              if (_access == 'collections') ...[
                const SizedBox(height: 12),
                if (_loadingCollections)
                  const Center(child: YaabsaCircularProgressIndicator())
                else
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final collection in _collections)
                        FilterChip(
                          label: Text(collection.name),
                          selected: _selectedCollectionIds.contains(collection.id),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedCollectionIds.add(collection.id);
                              } else {
                                _selectedCollectionIds.remove(collection.id);
                              }
                            });
                          },
                        ),
                    ],
                  ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.actionCancel)),
        FilledButton(onPressed: _submit, child: Text(l10n.actionCreate)),
      ],
    );
  }
}
