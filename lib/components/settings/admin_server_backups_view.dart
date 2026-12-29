import 'dart:async';

import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:backend_abs/api/admin/admin_backup.dart';
import 'package:backend_abs/api/admin/update_backup_path_request.dart';
import 'package:backend_abs/api/me/server_settings.dart';
import 'package:backend_core/backend_core.dart'
    show BackendException, BackendLibraryAccess, BackendServerBackupsService, LibraryAccess, ServerBackup;
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/list_management_dialogs.dart';
import 'package:yaabsa/components/settings/backups/admin_backup_settings_panel.dart';
import 'package:yaabsa/components/settings/backups/admin_backup_table.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/screens/main/stats/stats_formatters.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

DateTime? _backupDateTime(ServerBackup backup) {
  final epochMs = backup.createdAtEpochMs;
  if (epochMs == null || epochMs <= 0) {
    return null;
  }

  return DateTime.fromMillisecondsSinceEpoch(epochMs);
}

List<ServerBackup> _sortedBackups(List<ServerBackup> backups) {
  final sorted = List<ServerBackup>.from(backups);
  sorted.sort((left, right) {
    final leftCreatedAt = left.createdAtEpochMs ?? 0;
    final rightCreatedAt = right.createdAtEpochMs ?? 0;
    final byCreatedAt = rightCreatedAt.compareTo(leftCreatedAt);
    if (byCreatedAt != 0) {
      return byCreatedAt;
    }

    return left.id.compareTo(right.id);
  });
  return sorted;
}

class AdminServerBackupsView extends ConsumerStatefulWidget {
  const AdminServerBackupsView({super.key});

  @override
  ConsumerState<AdminServerBackupsView> createState() => _AdminServerBackupsViewState();
}

class _AdminServerBackupsViewState extends ConsumerState<AdminServerBackupsView> {
  static const String _serverSettingsId = 'server-settings';
  static const String _defaultCronExpression = '30 1 * * *';
  static const double _tableMinHeightForStaticLayout = 220;
  static const double _contentSectionSpacing = 8;

  final TextEditingController _backupPathController = TextEditingController();
  final TextEditingController _cronExpressionController = TextEditingController();
  final TextEditingController _backupsToKeepController = TextEditingController();
  final TextEditingController _maxBackupSizeController = TextEditingController();
  final GlobalKey _topContentKey = GlobalKey();

  String? _activeUserId;
  String? _errorMessage;
  String _backupLocation = '';

  bool _backupPathEnvSet = false;
  bool _showEditBackupPath = false;
  bool _enableAutomaticBackups = false;
  bool _isLoading = true;
  bool _isSavingBackupPath = false;
  bool _isUpdatingSettings = false;
  bool _isCreatingBackup = false;
  bool _isUploadingBackup = false;
  bool _isBackupConfigurationExpanded = false;
  bool _isTopContentMeasureQueued = false;

  String? _backupPathError;
  String? _cronExpressionError;
  String? _backupsToKeepError;
  String? _maxBackupSizeError;

  final Set<String> _busyBackupIds = <String>{};
  List<ServerBackup> _backups = const <ServerBackup>[];
  double _topContentHeight = 0;

  @override
  void dispose() {
    _backupPathController.dispose();
    _cronExpressionController.dispose();
    _backupsToKeepController.dispose();
    _maxBackupSizeController.dispose();
    super.dispose();
  }

  bool _isAdminType(String? userType) {
    final normalized = (userType ?? '').trim().toLowerCase();
    return normalized == 'admin' || normalized == 'root';
  }

  void _showMessage(String message) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) {
      return;
    }

    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  String _resolveErrorMessage(Object error, {required String fallback}) {
    if (error is DioException) {
      final responseData = error.response?.data;
      if (responseData is String && responseData.trim().isNotEmpty) {
        return responseData.trim();
      }
      if (responseData is Map) {
        final message = responseData['message'];
        if (message is String && message.trim().isNotEmpty) {
          return message.trim();
        }
        final responseError = responseData['error'];
        if (responseError is String && responseError.trim().isNotEmpty) {
          return responseError.trim();
        }
      }
      if (error.message != null && error.message!.trim().isNotEmpty) {
        return error.message!.trim();
      }
    }

    return fallback;
  }

  ServerBackup _toServerBackup(AdminBackup backup) {
    return ServerBackup(
      id: backup.id,
      filename: backup.filename,
      path: backup.fullPath ?? backup.path,
      sizeBytes: backup.fileSize,
      createdAtEpochMs: backup.createdAt,
      serverVersion: backup.serverVersion,
      canRestore: backup.canRestore,
    );
  }

  void _applyServerBackupSettings(ServerSettings settings) {
    final backupSchedule = settings.backupSchedule;
    final cronExpression = backupSchedule is String && backupSchedule.trim().isNotEmpty
        ? backupSchedule.trim()
        : _defaultCronExpression;

    _enableAutomaticBackups = backupSchedule is String && backupSchedule.trim().isNotEmpty;
    _cronExpressionController.text = cronExpression;
    _backupsToKeepController.text = (settings.backupsToKeep ?? 2).toString();
    _maxBackupSizeController.text = (settings.maxBackupSize ?? 1).toString();
  }

  Future<void> _loadBackupsData({bool showLoading = true}) async {
    final l10n = currentAppLocalizations();
    final api = ref.read(absApiProvider);
    if (api == null) {
      if (!mounted) {
        return;
      }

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
      final backupsFuture = api.getAdminApi().getBackups();
      final authFuture = api.getMeApi().checkLogin();

      final results = await Future.wait<dynamic>([backupsFuture, authFuture]);
      final backupsResponse = results[0];
      final authResponse = results[1];

      final responseData = backupsResponse.data;
      final authData = authResponse.data;
      final serverSettings = authData?.serverSettings;

      if (!mounted) {
        return;
      }

      final backups = _sortedBackups((responseData?.backups ?? const <AdminBackup>[]).map(_toServerBackup).toList());
      final backupLocation = (responseData?.backupLocation ?? serverSettings?.backupPath ?? '').trim();

      setState(() {
        _backups = backups;
        _backupLocation = backupLocation;
        _backupPathEnvSet = responseData?.backupPathEnvSet ?? false;
        _errorMessage = null;
        _backupPathError = null;
        if (!_showEditBackupPath) {
          _backupPathController.text = backupLocation;
        }

        if (serverSettings != null) {
          _applyServerBackupSettings(serverSettings);
          _cronExpressionError = null;
          _backupsToKeepError = null;
          _maxBackupSizeError = null;
        }
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = _resolveErrorMessage(error, fallback: l10n.errorLoadBackups);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String? _validateBackupPath(String value) {
    if (value.trim().isEmpty) {
      return currentAppLocalizations().errorBackupPathRequired;
    }
    return null;
  }

  String? _validateCronExpression(String value) {
    final l10n = currentAppLocalizations();
    if (!_enableAutomaticBackups) {
      return null;
    }

    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return l10n.errorCronRequired;
    }

    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length != 5) {
      return l10n.errorCronFieldCount;
    }

    return null;
  }

  String? _validateBackupsToKeep(String value) {
    final l10n = currentAppLocalizations();
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return l10n.errorBackupsToKeepRequired;
    }

    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed < 1 || parsed > 99) {
      return l10n.errorWholeNumberRange(1, 99);
    }

    return null;
  }

  String? _validateMaxBackupSize(String value) {
    final l10n = currentAppLocalizations();
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return l10n.errorMaximumBackupSizeRequired;
    }

    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed < 0) {
      return l10n.errorWholeNumberMinimum(0);
    }

    return null;
  }

  void _setBusyBackup(String backupId, bool isBusy) {
    setState(() {
      if (isBusy) {
        _busyBackupIds.add(backupId);
      } else {
        _busyBackupIds.remove(backupId);
      }
    });
  }

  void _queueTopContentMeasurement() {
    if (_isTopContentMeasureQueued) {
      return;
    }

    _isTopContentMeasureQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _isTopContentMeasureQueued = false;
      if (!mounted) {
        return;
      }

      final renderObject = _topContentKey.currentContext?.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.hasSize) {
        return;
      }

      final nextHeight = renderObject.size.height;
      if ((nextHeight - _topContentHeight).abs() < 0.5) {
        return;
      }

      setState(() {
        _topContentHeight = nextHeight;
      });
    });
  }

  Future<void> _saveBackupPath() async {
    if (_isSavingBackupPath) {
      return;
    }

    final l10n = currentAppLocalizations();
    final backupPathError = _validateBackupPath(_backupPathController.text);
    if (backupPathError != null) {
      setState(() {
        _backupPathError = backupPathError;
      });
      return;
    }

    final nextPath = _backupPathController.text.trim();
    if (nextPath == _backupLocation) {
      setState(() {
        _showEditBackupPath = false;
        _backupPathError = null;
      });
      return;
    }

    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    setState(() {
      _isSavingBackupPath = true;
      _backupPathError = null;
    });

    try {
      await api.getAdminApi().updateBackupPath(payload: UpdateBackupPathRequest(path: nextPath));

      if (!mounted) {
        return;
      }

      setState(() {
        _backupLocation = nextPath;
        _showEditBackupPath = false;
      });

      await _loadBackupsData(showLoading: false);
      _showMessage(l10n.statusBackupLocationUpdated);
    } catch (error) {
      if (!mounted) {
        return;
      }

      final message = _resolveErrorMessage(error, fallback: l10n.errorUpdateBackupLocation);
      _showMessage(message);
    } finally {
      if (mounted) {
        setState(() {
          _isSavingBackupPath = false;
        });
      }
    }
  }

  void _cancelBackupPathEdit() {
    setState(() {
      _showEditBackupPath = false;
      _backupPathController.text = _backupLocation;
      _backupPathError = null;
    });
  }

  Future<void> _saveBackupSettings() async {
    if (_isUpdatingSettings) {
      return;
    }

    final l10n = currentAppLocalizations();
    final cronError = _validateCronExpression(_cronExpressionController.text);
    final backupsToKeepError = _validateBackupsToKeep(_backupsToKeepController.text);
    final maxBackupSizeError = _validateMaxBackupSize(_maxBackupSizeController.text);

    if (cronError != null || backupsToKeepError != null || maxBackupSizeError != null) {
      setState(() {
        _cronExpressionError = cronError;
        _backupsToKeepError = backupsToKeepError;
        _maxBackupSizeError = maxBackupSizeError;
      });
      return;
    }

    final backupsToKeep = int.parse(_backupsToKeepController.text.trim());
    final maxBackupSize = int.parse(_maxBackupSizeController.text.trim());
    final backupSchedule = _enableAutomaticBackups ? _cronExpressionController.text.trim() : false;

    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    setState(() {
      _isUpdatingSettings = true;
      _cronExpressionError = null;
      _backupsToKeepError = null;
      _maxBackupSizeError = null;
    });

    try {
      final response = await api.getAdminApi().updateServerSettings(
        settingsUpdate: ServerSettings(
          id: _serverSettingsId,
          backupSchedule: backupSchedule,
          backupsToKeep: backupsToKeep,
          maxBackupSize: maxBackupSize,
        ),
      );

      if (!mounted) {
        return;
      }

      final updatedSettings = response.data;
      if (updatedSettings != null) {
        setState(() {
          _applyServerBackupSettings(updatedSettings);
        });
      }

      _showMessage(l10n.statusBackupSettingsUpdated);
    } catch (error) {
      if (!mounted) {
        return;
      }

      final message = _resolveErrorMessage(error, fallback: l10n.errorUpdateBackupSettings);
      _showMessage(message);
    } finally {
      if (mounted) {
        setState(() {
          _isUpdatingSettings = false;
        });
      }
    }
  }

  Future<void> _createBackup() async {
    if (_isCreatingBackup) {
      return;
    }

    final l10n = currentAppLocalizations();
    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    setState(() {
      _isCreatingBackup = true;
    });

    try {
      final response = await api.getAdminApi().createBackup();

      if (!mounted) {
        return;
      }

      setState(() {
        _backups = _sortedBackups((response.data?.backups ?? const <AdminBackup>[]).map(_toServerBackup).toList());
      });

      _showMessage(l10n.statusBackupCreated);
    } catch (error) {
      final message = listManagementErrorMessage(error, fallback: l10n.errorCreateBackup);
      _showMessage(message);
    } finally {
      if (mounted) {
        setState(() {
          _isCreatingBackup = false;
        });
      }
    }
  }

  Future<void> _uploadBackup() async {
    if (_isUploadingBackup) {
      return;
    }

    final l10n = currentAppLocalizations();
    final pickedFile = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const ['audiobookshelf'],
      dialogTitle: l10n.actionSelectBackupArchive,
    );

    if (pickedFile == null) {
      return;
    }

    final filePath = pickedFile.path;
    if (filePath == null || filePath.trim().isEmpty) {
      _showMessage(l10n.errorBackupFileUnavailable);
      return;
    }

    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    setState(() {
      _isUploadingBackup = true;
    });

    try {
      final formData = FormData.fromMap({'file': await MultipartFile.fromFile(filePath, filename: pickedFile.name)});
      final response = await api.getAdminApi().uploadBackup(formData: formData);

      if (!mounted) {
        return;
      }

      setState(() {
        _backups = _sortedBackups((response.data?.backups ?? const <AdminBackup>[]).map(_toServerBackup).toList());
      });

      _showMessage(l10n.statusBackupUploaded);
    } catch (error) {
      final message = listManagementErrorMessage(error, fallback: l10n.errorUploadBackup);
      _showMessage(message);
    } finally {
      if (mounted) {
        setState(() {
          _isUploadingBackup = false;
        });
      }
    }
  }

  Uri _backupDownloadUri({required String backupId, required String baseUrl, String? token}) {
    final baseUri = Uri.parse(baseUrl);
    final basePath = baseUri.path.endsWith('/') ? baseUri.path.substring(0, baseUri.path.length - 1) : baseUri.path;

    return baseUri.replace(
      path: '$basePath/api/backups/${Uri.encodeComponent(backupId)}/download',
      queryParameters: (token ?? '').trim().isEmpty ? null : <String, String>{'token': token!.trim()},
    );
  }

  Future<void> _downloadBackup(ServerBackup backup) async {
    final l10n = currentAppLocalizations();
    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    _setBusyBackup(backup.id, true);
    try {
      final uri = _backupDownloadUri(backupId: backup.id, baseUrl: api.basePathOverride, token: api.token);

      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened) {
        _showMessage(l10n.errorOpenBackupDownload);
      }
    } catch (error) {
      _showMessage(_resolveErrorMessage(error, fallback: l10n.errorOpenBackupDownload));
    } finally {
      _setBusyBackup(backup.id, false);
    }
  }

  Future<void> _restoreBackup(ServerBackup backup) async {
    final l10n = currentAppLocalizations();
    if (!backup.canRestore) {
      _showMessage(l10n.errorLegacyBackupUnsupported);
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final l10n = context.l10n;
        return AlertDialog(
          title: Text(l10n.headingRestoreBackup),
          content: Text(l10n.promptRestoreBackup(formatDateTimeLabel(_backupDateTime(backup)))),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.actionRestore)),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    _setBusyBackup(backup.id, true);
    try {
      await api.getAdminApi().applyBackup(backupId: backup.id);
      _showMessage(l10n.statusBackupRestoreStarted);
    } catch (error) {
      final message = listManagementErrorMessage(error, fallback: l10n.errorRestoreBackup);
      _showMessage(message);
    } finally {
      _setBusyBackup(backup.id, false);
    }
  }

  Future<void> _deleteBackup(ServerBackup backup) async {
    final l10n = currentAppLocalizations();
    final confirmed = await showListManagementDeleteDialog(
      context: context,
      title: l10n.headingDeleteBackup,
      message: l10n.promptDeleteBackup(formatDateTimeLabel(_backupDateTime(backup))),
    );

    if (!confirmed) {
      return;
    }

    final api = ref.read(absApiProvider);
    if (api == null) {
      _showMessage(l10n.errorNoActiveApiClient);
      return;
    }

    _setBusyBackup(backup.id, true);
    try {
      final response = await api.getAdminApi().deleteBackup(backup.id);

      if (!mounted) {
        return;
      }

      setState(() {
        _backups = _sortedBackups((response.data?.backups ?? const <AdminBackup>[]).map(_toServerBackup).toList());
      });

      _showMessage(l10n.statusBackupDeleted);
    } catch (error) {
      final message = listManagementErrorMessage(error, fallback: l10n.errorDeleteBackup);
      _showMessage(message);
    } finally {
      _setBusyBackup(backup.id, false);
    }
  }

  Widget _buildToolbar({required bool compact}) {
    final l10n = context.l10n;
    final canStartOperation = !_isLoading && !_isCreatingBackup && !_isUploadingBackup;

    if (compact) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton.filledTonal(
            tooltip: l10n.actionRefresh,
            onPressed: _isLoading ? null : () => unawaited(_loadBackupsData(showLoading: true)),
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 6),
          IconButton.filledTonal(
            tooltip: l10n.actionUploadBackup,
            onPressed: canStartOperation ? _uploadBackup : null,
            icon: _isUploadingBackup
                ? const SizedBox(width: 14, height: 14, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.upload_file_rounded),
          ),
          const SizedBox(width: 6),
          IconButton.filled(
            tooltip: l10n.actionCreateBackup,
            onPressed: canStartOperation ? _createBackup : null,
            icon: _isCreatingBackup
                ? const SizedBox(width: 14, height: 14, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.archive_rounded),
          ),
        ],
      );
    }

    return Row(
      children: [
        OutlinedButton.icon(
          onPressed: _isLoading ? null : () => unawaited(_loadBackupsData(showLoading: true)),
          icon: const Icon(Icons.refresh_rounded),
          label: Text(l10n.actionRefresh),
        ),
        const SizedBox(width: 10),
        OutlinedButton.icon(
          onPressed: canStartOperation ? _uploadBackup : null,
          icon: _isUploadingBackup
              ? const SizedBox(width: 14, height: 14, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.upload_file_outlined),
          label: Text(l10n.actionUploadBackup),
        ),
        const Spacer(),
        FilledButton.icon(
          onPressed: canStartOperation ? _createBackup : null,
          icon: _isCreatingBackup
              ? const SizedBox(width: 14, height: 14, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.archive_rounded),
          label: Text(l10n.actionCreateBackup),
        ),
      ],
    );
  }

  Widget _buildErrorCard() {
    final message = _errorMessage;
    if (message == null || message.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return _BackupErrorCard(message: message, onRetry: () => unawaited(_loadBackupsData(showLoading: true)));
  }

  Widget _buildTopContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminBackupSettingsPanel(
          backupLocation: _backupLocation,
          backupPathEnvSet: _backupPathEnvSet,
          showEditBackupPath: _showEditBackupPath,
          isSavingBackupPath: _isSavingBackupPath,
          isUpdatingSettings: _isUpdatingSettings,
          enableAutomaticBackups: _enableAutomaticBackups,
          backupPathController: _backupPathController,
          cronExpressionController: _cronExpressionController,
          backupsToKeepController: _backupsToKeepController,
          maxBackupSizeController: _maxBackupSizeController,
          backupPathError: _backupPathError,
          cronExpressionError: _cronExpressionError,
          backupsToKeepError: _backupsToKeepError,
          maxBackupSizeError: _maxBackupSizeError,
          onConfigurationExpandedChanged: (expanded) {
            setState(() {
              _isBackupConfigurationExpanded = expanded;
            });
            _queueTopContentMeasurement();
          },
          onTogglePathEditing: () {
            setState(() {
              _showEditBackupPath = true;
            });
          },
          onCancelPathEditing: _cancelBackupPathEdit,
          onSaveBackupPath: _saveBackupPath,
          onAutomaticBackupsChanged: (enabled) {
            setState(() {
              _enableAutomaticBackups = enabled;
              _cronExpressionError = _validateCronExpression(_cronExpressionController.text);
            });
          },
          onSaveBackupSettings: _saveBackupSettings,
          onBackupPathChanged: (_) {
            if (_backupPathError == null) {
              return;
            }
            setState(() {
              _backupPathError = _validateBackupPath(_backupPathController.text);
            });
          },
          onCronChanged: (_) {
            if (_cronExpressionError == null) {
              return;
            }
            setState(() {
              _cronExpressionError = _validateCronExpression(_cronExpressionController.text);
            });
          },
          onBackupsToKeepChanged: (_) {
            if (_backupsToKeepError == null) {
              return;
            }
            setState(() {
              _backupsToKeepError = _validateBackupsToKeep(_backupsToKeepController.text);
            });
          },
          onMaxBackupSizeChanged: (_) {
            if (_maxBackupSizeError == null) {
              return;
            }
            setState(() {
              _maxBackupSizeError = _validateMaxBackupSize(_maxBackupSizeController.text);
            });
          },
        ),
        const SizedBox(height: 10),
        if (_isLoading && _backups.isNotEmpty) ...[
          const SizedBox(height: 8),
          const YaabsaLinearProgressIndicator(minHeight: 2),
        ],
        const SizedBox(height: 10),
        _buildErrorCard(),
        if (_errorMessage?.isNotEmpty == true) const SizedBox(height: 10),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final api = ref.watch(absApiProvider);
    final backend = ref.watch(activeBackendProvider);
    final capabilities = ref.watch(effectiveCapabilitiesProvider);

    if (api == null) {
      final backupsService = backend?.serverBackups;
      if (capabilities.canOpenServerBackups && backupsService != null) {
        final libraries = backend?.libraries;
        return _BackendServerBackupsView(
          key: ObjectKey(backupsService),
          backupsService: backupsService,
          accessService: libraries is BackendLibraryAccess ? libraries as BackendLibraryAccess : null,
        );
      }

      return Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 0), child: Text(l10n.errorNoActiveApiClient));
    }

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
            unawaited(_loadBackupsData(showLoading: true));
          });
        }

        final compact = MediaQuery.sizeOf(context).width < 720;
        final horizontalPadding = compact ? 10.0 : 0.0;
        final table = ScreenRefreshIndicator(
          onRefresh: () => _loadBackupsData(showLoading: false),
          child: AdminBackupTable(
            backups: _backups,
            busyBackupIds: _busyBackupIds,
            onRestore: _restoreBackup,
            onDownload: _downloadBackup,
            onDelete: _deleteBackup,
            loading: _isLoading,
            topActions: _buildToolbar(compact: compact),
            physics: const ClampingScrollPhysics(),
          ),
        );

        return LayoutBuilder(
          builder: (context, constraints) {
            _queueTopContentMeasurement();

            final topContent = KeyedSubtree(key: _topContentKey, child: _buildTopContent());
            final viewportHeight = constraints.maxHeight;
            final usePageScroll =
                _isBackupConfigurationExpanded &&
                (_topContentHeight <= 0 ||
                    _topContentHeight + _contentSectionSpacing + _tableMinHeightForStaticLayout > viewportHeight);

            final body = usePageScroll
                ? CustomScrollView(
                    physics: const ClampingScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(child: topContent),
                      const SliverToBoxAdapter(child: SizedBox(height: _contentSectionSpacing)),
                      SliverFillRemaining(hasScrollBody: true, child: table),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      topContent,
                      const SizedBox(height: _contentSectionSpacing),
                      Expanded(child: table),
                    ],
                  );

            return Padding(padding: EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 16), child: body);
          },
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

class _BackupErrorCard extends StatelessWidget {
  const _BackupErrorCard({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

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
            TextButton(onPressed: onRetry, child: Text(l10n.actionRetry)),
          ],
        ),
      ),
    );
  }
}

class _BackendServerBackupsView extends StatefulWidget {
  const _BackendServerBackupsView({super.key, required this.backupsService, this.accessService});

  final BackendServerBackupsService backupsService;
  final BackendLibraryAccess? accessService;

  @override
  State<_BackendServerBackupsView> createState() => _BackendServerBackupsViewState();
}

class _BackendServerBackupsViewState extends State<_BackendServerBackupsView> {
  final Set<String> _busyBackupIds = <String>{};

  List<ServerBackup> _backups = const <ServerBackup>[];
  String? _errorMessage;
  bool _allowed = true;
  bool _isLoading = true;
  bool _isCreatingBackup = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadBackups(showLoading: true));
  }

  void _showMessage(String message) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) {
      return;
    }

    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  String _resolveErrorMessage(Object error, {required String fallback}) {
    if (error is BackendException) {
      final message = error.message.trim();
      if (message.isNotEmpty) {
        return message;
      }
    }

    return listManagementErrorMessage(error, fallback: fallback);
  }

  void _setBusyBackup(String backupId, bool isBusy) {
    if (!mounted) {
      return;
    }

    setState(() {
      if (isBusy) {
        _busyBackupIds.add(backupId);
      } else {
        _busyBackupIds.remove(backupId);
      }
    });
  }

  Future<void> _loadBackups({required bool showLoading}) async {
    final l10n = currentAppLocalizations();

    if (showLoading && mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final accessService = widget.accessService;
      if (accessService != null) {
        final LibraryAccess access = await accessService.access();
        if (!mounted) {
          return;
        }

        if (!access.configure) {
          setState(() {
            _allowed = false;
            _errorMessage = null;
            _isLoading = false;
          });
          return;
        }
      }

      final backups = await widget.backupsService.listBackups();
      if (!mounted) {
        return;
      }

      setState(() {
        _allowed = true;
        _backups = _sortedBackups(backups);
        _errorMessage = null;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = _resolveErrorMessage(error, fallback: l10n.errorLoadBackups);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _createBackup() async {
    if (_isCreatingBackup) {
      return;
    }

    final l10n = currentAppLocalizations();

    setState(() {
      _isCreatingBackup = true;
    });

    var created = false;
    try {
      final backup = await widget.backupsService.createBackup();
      created = true;
      if (!mounted) {
        return;
      }

      _showMessage(backup == null ? l10n.statusBackupRequested : l10n.statusBackupCreated);
    } catch (error) {
      if (!mounted) {
        return;
      }

      _showMessage(_resolveErrorMessage(error, fallback: l10n.errorCreateBackup));
    } finally {
      if (mounted) {
        setState(() {
          _isCreatingBackup = false;
        });
      }
    }

    if (created && mounted) {
      await _loadBackups(showLoading: false);
    }
  }

  Future<void> _restoreBackup(ServerBackup backup) async {
    if (!backup.canRestore) {
      return;
    }

    final l10n = currentAppLocalizations();
    final dateLabel = formatDateTimeLabel(_backupDateTime(backup));
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final dialogL10n = dialogContext.l10n;
        return AlertDialog(
          title: Text(dialogL10n.headingRestoreBackup),
          content: Text(dialogL10n.promptRestoreBackup(dateLabel)),
          actions: [
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(dialogL10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(dialogL10n.actionRestore)),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    _setBusyBackup(backup.id, true);
    try {
      await widget.backupsService.restoreBackup(backup.id);
      if (!mounted) {
        return;
      }

      _showMessage(l10n.statusBackupRestoreRequested);
    } catch (error) {
      if (!mounted) {
        return;
      }

      _showMessage(_resolveErrorMessage(error, fallback: l10n.errorRestoreBackup));
    } finally {
      _setBusyBackup(backup.id, false);
    }
  }

  Future<void> _deleteBackup(ServerBackup backup) async {
    final l10n = currentAppLocalizations();
    final dateLabel = formatDateTimeLabel(_backupDateTime(backup));
    final confirmed = await showListManagementDeleteDialog(
      context: context,
      title: l10n.headingDeleteBackup,
      message: l10n.promptDeleteBackup(dateLabel),
      confirmLabel: l10n.actionDelete,
    );

    if (!confirmed || !mounted) {
      return;
    }

    _setBusyBackup(backup.id, true);
    try {
      await widget.backupsService.deleteBackup(backup.id);
      if (!mounted) {
        return;
      }

      setState(() {
        _backups = _backups.where((item) => item.id != backup.id).toList();
      });

      _showMessage(l10n.statusBackupDeleted);
    } catch (error) {
      if (!mounted) {
        return;
      }

      _showMessage(_resolveErrorMessage(error, fallback: l10n.errorDeleteBackup));
    } finally {
      _setBusyBackup(backup.id, false);
    }
  }

  Widget _buildToolbar({required bool compact}) {
    final l10n = context.l10n;
    final canCreate = !_isLoading && !_isCreatingBackup;

    final createIcon = _isCreatingBackup
        ? const SizedBox(width: 14, height: 14, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
        : const Icon(Icons.archive_rounded);

    if (compact) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton.filledTonal(
            tooltip: l10n.actionRefresh,
            onPressed: _isLoading ? null : () => unawaited(_loadBackups(showLoading: true)),
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 6),
          IconButton.filled(
            tooltip: l10n.actionCreateBackup,
            onPressed: canCreate ? _createBackup : null,
            icon: createIcon,
          ),
        ],
      );
    }

    return Row(
      children: [
        OutlinedButton.icon(
          onPressed: _isLoading ? null : () => unawaited(_loadBackups(showLoading: true)),
          icon: const Icon(Icons.refresh_rounded),
          label: Text(l10n.actionRefresh),
        ),
        const Spacer(),
        FilledButton.icon(
          onPressed: canCreate ? _createBackup : null,
          icon: createIcon,
          label: Text(l10n.actionCreateBackup),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (!_allowed) {
      return Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 0), child: Text(l10n.errorAdminRequired));
    }

    final compact = MediaQuery.sizeOf(context).width < 720;
    final horizontalPadding = compact ? 10.0 : 0.0;
    final errorMessage = _errorMessage;
    final hasError = errorMessage != null && errorMessage.trim().isNotEmpty;

    final table = ScreenRefreshIndicator(
      onRefresh: () => _loadBackups(showLoading: false),
      child: AdminBackupTable(
        backups: _backups,
        busyBackupIds: _busyBackupIds,
        onRestore: _restoreBackup,
        onDelete: _deleteBackup,
        loading: _isLoading,
        hideUnavailableRestore: true,
        formatAsPath: false,
        topActions: _buildToolbar(compact: compact),
        physics: const ClampingScrollPhysics(),
      ),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_isLoading && _backups.isNotEmpty) ...[
            const YaabsaLinearProgressIndicator(minHeight: 2),
            const SizedBox(height: 10),
          ],
          if (hasError) ...[
            _BackupErrorCard(message: errorMessage, onRetry: () => unawaited(_loadBackups(showLoading: true))),
            const SizedBox(height: 10),
          ],
          Expanded(child: table),
        ],
      ),
    );
  }
}
