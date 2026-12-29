import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/library/folders_provider.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';

class FoldersView extends ConsumerStatefulWidget {
  const FoldersView({super.key});

  @override
  ConsumerState<FoldersView> createState() => _FoldersViewState();
}

class _FoldersViewState extends ConsumerState<FoldersView> {
  String _currentPath = '';
  String? _lastLibraryId;

  List<String> _segmentsFor(String path) {
    final normalized = path.trim();
    if (normalized.isEmpty) {
      return const <String>[];
    }

    return normalized.split('/').where((segment) => segment.isNotEmpty).toList(growable: false);
  }

  void _navigateToPath(String nextPath) {
    if (_currentPath == nextPath) {
      return;
    }

    setState(() {
      _currentPath = nextPath;
    });
  }

  void _navigateUp() {
    final segments = _segmentsFor(_currentPath);
    if (segments.isEmpty) {
      return;
    }

    final parent = segments.length == 1 ? '' : segments.sublist(0, segments.length - 1).join('/');
    _navigateToPath(parent);
  }

  String _formatSize(int? sizeBytes) {
    if (sizeBytes == null || sizeBytes <= 0) {
      return '';
    }

    const kb = 1024;
    const mb = kb * 1024;
    const gb = mb * 1024;
    if (sizeBytes >= gb) {
      return '${(sizeBytes / gb).toStringAsFixed(1)} GB';
    }
    if (sizeBytes >= mb) {
      return '${(sizeBytes / mb).toStringAsFixed(1)} MB';
    }
    if (sizeBytes >= kb) {
      return '${(sizeBytes / kb).toStringAsFixed(0)} KB';
    }

    return '$sizeBytes B';
  }

  @override
  Widget build(BuildContext context) {
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    final backend = ref.watch(activeBackendProvider);

    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.folderEmpty));
    }

    if (_lastLibraryId != selectedLibrary.id) {
      _lastLibraryId = selectedLibrary.id;
      _currentPath = '';
    }

    final provider = folderEntriesProvider(libraryId: selectedLibrary.id, path: _currentPath);
    final entriesAsync = ref.watch(provider);
    final segments = _segmentsFor(_currentPath);
    final colorScheme = Theme.of(context).colorScheme;
    final horizontalPadding = context.isMobile ? 12.0 : 20.0;

    return PopScope(
      canPop: segments.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && segments.isNotEmpty) {
          _navigateUp();
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _FolderBreadcrumbs(
            rootLabel: context.l10n.folderRoot,
            segments: segments,
            onSelectPath: _navigateToPath,
            horizontalPadding: horizontalPadding,
          ),
          Expanded(
            child: ScreenRefreshIndicator(
              onRefresh: () async {
                ref.invalidate(provider);
                await ref.read(provider.future);
              },
              child: entriesAsync.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: true,
                loading: () => const Center(child: YaabsaCircularProgressIndicator()),
                error: (error, _) => ConnectionIssueView.requestFailed(
                  error: error,
                  title: context.l10n.errorLoadingNamedContent(context.l10n.navFolders),
                  onRetry: () async {
                    ref.invalidate(provider);
                    await ref.read(provider.future);
                  },
                ),
                data: (entries) {
                  if (entries.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: 80),
                        Icon(
                          Icons.folder_open_rounded,
                          size: 48,
                          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          context.l10n.folderEmpty,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                      ],
                    );
                  }

                  final folders = <FilesystemEntry>[];
                  final bookItems = <FilesystemEntry>[];
                  final looseFiles = <FilesystemEntry>[];

                  for (final entry in entries) {
                    final hasItemId = entry.itemId != null && entry.itemId!.isNotEmpty;
                    if (hasItemId) {
                      bookItems.add(entry);
                    } else if (entry.isDirectory) {
                      folders.add(entry);
                    } else {
                      looseFiles.add(entry);
                    }
                  }

                  final sorted = <FilesystemEntry>[...folders, ...bookItems, ...looseFiles];

                  return ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      8,
                      horizontalPadding,
                      28 + MediaQuery.paddingOf(context).bottom,
                    ),
                    itemCount: sorted.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 6),
                    itemBuilder: (context, index) {
                      final entry = sorted[index];
                      final isBookItem = entry.itemId != null && entry.itemId!.isNotEmpty;
                      final isDirectory = entry.isDirectory && !isBookItem;
                      final coverAsset = isBookItem ? backend?.resolveItemCover(entry.itemId!, width: 96) : null;
                      final sizeLabel = _formatSize(entry.sizeBytes);

                      final tapCallback = _onEntryTap(
                        context: context,
                        entry: entry,
                        isBookItem: isBookItem,
                        isDirectory: isDirectory,
                      );
                      final trailing = _buildTrailing(
                        colorScheme: colorScheme,
                        isBookItem: isBookItem,
                        isDirectory: isDirectory,
                      );

                      return Card(
                        margin: EdgeInsets.zero,
                        elevation: 0,
                        color: colorScheme.surfaceContainerLow,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: tapCallback,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 64),
                            child: Row(
                              children: [
                                _buildLeading(
                                  colorScheme: colorScheme,
                                  entry: entry,
                                  isBookItem: isBookItem,
                                  isDirectory: isDirectory,
                                  coverAsset: coverAsset,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          entry.name,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context).textTheme.bodyLarge,
                                        ),
                                        if (sizeLabel.isNotEmpty) ...[
                                          const SizedBox(height: 2),
                                          Text(
                                            sizeLabel,
                                            style: Theme.of(context).textTheme.bodyMedium
                                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                                if (trailing != null)
                                  Padding(padding: const EdgeInsets.only(right: 12), child: trailing),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget? _buildTrailing({required ColorScheme colorScheme, required bool isBookItem, required bool isDirectory}) {
    if (isBookItem) {
      return Icon(Icons.chevron_right_rounded, size: 22, color: colorScheme.onSurfaceVariant);
    }

    if (isDirectory) {
      return Icon(Icons.arrow_forward_ios_rounded, size: 14, color: colorScheme.onSurfaceVariant);
    }

    return null;
  }

  VoidCallback? _onEntryTap({
    required BuildContext context,
    required FilesystemEntry entry,
    required bool isBookItem,
    required bool isDirectory,
  }) {
    if (isBookItem) {
      return () => context.push('/item/${Uri.encodeComponent(entry.itemId!)}');
    }

    if (isDirectory) {
      return () => _navigateToPath(entry.path);
    }

    return null;
  }

  Widget _buildLeading({
    required ColorScheme colorScheme,
    required FilesystemEntry entry,
    required bool isBookItem,
    required bool isDirectory,
    required CoverAsset? coverAsset,
  }) {
    if (isBookItem) {
      return SizedBox(
        width: 64,
        height: 64,
        child: BackendCoverImage(
          cover: coverAsset,
          width: 64,
          height: 64,
          fit: BoxFit.cover,
          borderRadius: 0,
          failurePlaceholder: ColoredBox(
            color: colorScheme.secondaryContainer,
            child: Icon(Icons.menu_book_rounded, color: colorScheme.onSecondaryContainer),
          ),
        ),
      );
    }

    if (isDirectory) {
      return Padding(
        padding: const EdgeInsets.only(left: 10),
        child: CircleAvatar(
          backgroundColor: colorScheme.primaryContainer,
          child: Icon(Icons.folder_rounded, color: colorScheme.onPrimaryContainer),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: CircleAvatar(
        backgroundColor: colorScheme.surfaceContainerHighest,
        child: Icon(_iconForLooseFile(entry.name), color: colorScheme.onSurfaceVariant),
      ),
    );
  }

  IconData _iconForLooseFile(String name) {
    final lower = name.toLowerCase();
    const audioExtensions = <String>['.mp3', '.m4a', '.m4b', '.flac', '.ogg', '.opus', '.aac', '.wav', '.wma'];
    for (final ext in audioExtensions) {
      if (lower.endsWith(ext)) {
        return Icons.audio_file_rounded;
      }
    }

    const docExtensions = <String>['.epub', '.pdf', '.mobi', '.azw3', '.txt', '.cbz', '.cbr'];
    for (final ext in docExtensions) {
      if (lower.endsWith(ext)) {
        return Icons.description_rounded;
      }
    }

    return Icons.insert_drive_file_rounded;
  }
}

class _FolderBreadcrumbs extends StatelessWidget {
  const _FolderBreadcrumbs({
    required this.rootLabel,
    required this.segments,
    required this.onSelectPath,
    required this.horizontalPadding,
  });

  final String rootLabel;
  final List<String> segments;
  final ValueChanged<String> onSelectPath;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(horizontalPadding, 10, horizontalPadding, 6),
      child: Row(
        children: [
          ActionChip(
            avatar: const Icon(Icons.home_outlined, size: 16),
            label: Text(rootLabel),
            onPressed: segments.isEmpty ? null : () => onSelectPath(''),
          ),
          for (var index = 0; index < segments.length; index++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Icon(Icons.chevron_right_rounded, size: 18, color: colorScheme.onSurfaceVariant),
            ),
            ActionChip(
              label: Text(
                segments[index],
                style: index == segments.length - 1
                    ? textTheme.labelLarge?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w600)
                    : textTheme.labelLarge,
              ),
              onPressed: index == segments.length - 1
                  ? null
                  : () {
                      final targetPath = segments.sublist(0, index + 1).join('/');
                      onSelectPath(targetPath);
                    },
            ),
          ],
        ],
      ),
    );
  }
}
