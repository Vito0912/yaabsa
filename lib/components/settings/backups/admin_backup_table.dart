import 'package:backend_core/backend_core.dart' show ServerBackup;
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/tables/expressive_action_table.dart';
import 'package:yaabsa/screens/main/stats/stats_formatters.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/util/l10n.dart';

class AdminBackupTable extends StatelessWidget {
  const AdminBackupTable({
    super.key,
    required this.backups,
    required this.busyBackupIds,
    this.onRestore,
    this.onDownload,
    required this.onDelete,
    this.loading = false,
    this.topActions,
    this.physics = const ClampingScrollPhysics(),
    this.hideUnavailableRestore = false,
    this.formatAsPath = true,
  });

  final List<ServerBackup> backups;
  final Set<String> busyBackupIds;
  final Future<void> Function(ServerBackup backup)? onRestore;
  final Future<void> Function(ServerBackup backup)? onDownload;
  final Future<void> Function(ServerBackup backup) onDelete;
  final bool loading;
  final Widget? topActions;
  final ScrollPhysics physics;
  final bool hideUnavailableRestore;
  final bool formatAsPath;

  String _fileLabel(ServerBackup backup) {
    if (!formatAsPath) {
      final rawName = (backup.filename ?? backup.path ?? backup.id).trim();
      if (rawName.isNotEmpty) {
        return rawName;
      }

      return backup.id;
    }

    final rawPath = (backup.path ?? backup.filename ?? backup.id).trim();
    if (rawPath.isEmpty) {
      return backup.id;
    }

    final normalized = rawPath.replaceAll('\\', '/');
    return normalized.startsWith('/') ? normalized : '/$normalized';
  }

  String _createdLabel(ServerBackup backup) {
    final epochMs = backup.createdAtEpochMs;
    if (epochMs == null || epochMs <= 0) {
      return currentAppLocalizations().statusUnknown;
    }

    return formatDateTimeLabel(DateTime.fromMillisecondsSinceEpoch(epochMs));
  }

  String _sizeLabel(ServerBackup backup) {
    final size = backup.sizeBytes;
    if (size == null || size <= 0) {
      return currentAppLocalizations().statusUnknown;
    }

    return formatBytes(size);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ExpressiveActionTable<ServerBackup>(
      rows: backups,
      columns: [
        ExpressiveTableColumn<ServerBackup>(
          id: 'file',
          label: l10n.fieldFile,
          width: 280,
          cellBuilder: (context, backup) =>
              Text(_fileLabel(backup), softWrap: true, maxLines: 3, overflow: TextOverflow.ellipsis),
          tooltipBuilder: _fileLabel,
        ),
        ExpressiveTableColumn<ServerBackup>(
          id: 'created',
          label: l10n.fieldCreated,
          width: 152,
          cellBuilder: (context, backup) => Text(_createdLabel(backup)),
        ),
        ExpressiveTableColumn<ServerBackup>(
          id: 'size',
          label: l10n.fieldSize,
          width: 110,
          alignment: ExpressiveTableCellAlignment.end,
          cellBuilder: (context, backup) => Text(_sizeLabel(backup), textAlign: TextAlign.end),
        ),
      ],
      topActions: topActions,
      rowId: (backup) => backup.id,
      busyRowIds: busyBackupIds,
      actions: [
        if (onRestore != null)
          ExpressiveTableAction<ServerBackup>(
            icon: Icons.settings_backup_restore_rounded,
            tooltip: l10n.actionRestore,
            tone: ExpressiveTableActionTone.primary,
            onPressed: onRestore!,
            isVisible: hideUnavailableRestore ? (backup) => backup.canRestore : null,
            isEnabled: (backup) => backup.canRestore,
          ),
        if (onDownload != null)
          ExpressiveTableAction<ServerBackup>(
            icon: Icons.download_rounded,
            tooltip: l10n.actionDownload,
            onPressed: onDownload!,
          ),
        ExpressiveTableAction<ServerBackup>(
          icon: Icons.delete_outline_rounded,
          tooltip: l10n.actionDelete,
          tone: ExpressiveTableActionTone.danger,
          onPressed: onDelete,
        ),
      ],
      emptyTitle: l10n.statusNoBackupsFound,
      loading: loading,
      physics: physics,
    );
  }
}
