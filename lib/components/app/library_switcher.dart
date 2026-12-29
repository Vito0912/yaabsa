import 'package:yaabsa/components/app/app_switcher_chip.dart';
import 'package:yaabsa/components/platform_builder.dart';
import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/ui/components/menus/yaabsa_context_menu_button.dart';
import 'package:yaabsa/util/l10n.dart';

class LibrarySwitcher extends ConsumerWidget {
  const LibrarySwitcher({super.key});

  Widget _chipButton(BuildContext context, String label, {required bool compact, bool loading = false}) {
    final loadingMinWidth = compact ? 120.0 : 160.0;

    return AppSwitcherChip(
      minWidth: loading ? loadingMinWidth : 0,
      horizontalPadding: compact ? 10 : 12,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: compact ? 90 : 150),
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
          ),
          const SizedBox(width: 2),
          if (loading)
            YaabsaLoadingIndicator(size: 20, semanticLabel: context.l10n.operationLoadLibraries)
          else
            Icon(
              Icons.arrow_drop_down_rounded,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: compact ? 20 : 22,
            ),
        ],
      ),
    );
  }

  YaabsaContextMenuButton<String> _buildSelector(
    BuildContext context,
    WidgetRef ref,
    List<MediaLibrary> libraries,
    String? selectedLibraryId, {
    String? fallbackName,
    required bool compact,
  }) {
    MediaLibrary? selectedLibrary;
    for (final library in libraries) {
      if (library.id == selectedLibraryId) {
        selectedLibrary = library;
        break;
      }
    }
    final selectedName = selectedLibrary?.name ?? fallbackName ?? context.l10n.fieldLibrary;

    return YaabsaContextMenuButton<String>(
      tooltip: context.l10n.actionSelectLibrary,
      onSelected: (String newLibraryId) async {
        await ref.read(selectedLibraryIdProvider.notifier).set(newLibraryId);
      },
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (context) {
        return libraries
            .map<PopupMenuEntry<String>>(
              (library) => PopupMenuItem<String>(
                value: library.id,
                child: Row(
                  children: [
                    Icon(
                      library.id == selectedLibraryId ? Icons.check_circle : Icons.radio_button_unchecked,
                      size: 18,
                      color: library.id == selectedLibraryId
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        library.name,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: library.id == selectedLibraryId ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList();
      },
      child: _chipButton(context, selectedName, compact: compact),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supportsMultipleLibraries = ref.watch(effectiveCapabilitiesProvider).backend.browse.supportsMultipleLibraries;
    if (!supportsMultipleLibraries) {
      return const SizedBox.shrink();
    }

    final userLibrariesAsyncValue = ref.watch(userLibrariesProvider);
    final selectedLibraryId = ref.watch(selectedLibraryIdProvider);
    final selectedLibrary = ref.watch(selectedLibraryProvider);

    return userLibrariesAsyncValue.when(
      data: (libraries) {
        if (libraries.isEmpty) {
          return _chipButton(context, selectedLibrary?.name ?? context.l10n.statusNoLibrarySelected, compact: true);
        }
        return PlatformBuilder(
          mobileBuilder: (ctx) => _buildSelector(
            ctx,
            ref,
            libraries,
            selectedLibraryId.value,
            fallbackName: selectedLibrary?.name,
            compact: true,
          ),
          tabletBuilder: (ctx) => _buildSelector(
            ctx,
            ref,
            libraries,
            selectedLibraryId.value,
            fallbackName: selectedLibrary?.name,
            compact: false,
          ),
          desktopBuilder: (ctx) => _buildSelector(
            ctx,
            ref,
            libraries,
            selectedLibraryId.value,
            fallbackName: selectedLibrary?.name,
            compact: false,
          ),
        );
      },
      loading: () => PlatformBuilder(
        mobileBuilder: (ctx) =>
            _chipButton(ctx, selectedLibrary?.name ?? ctx.l10n.fieldLibrary, compact: true, loading: true),
        tabletBuilder: (ctx) =>
            _chipButton(ctx, selectedLibrary?.name ?? ctx.l10n.fieldLibrary, compact: false, loading: true),
        desktopBuilder: (ctx) =>
            _chipButton(ctx, selectedLibrary?.name ?? ctx.l10n.fieldLibrary, compact: false, loading: true),
      ),
      error: (error, stack) =>
          _chipButton(context, selectedLibrary?.name ?? context.l10n.statusNoLibrarySelected, compact: true),
    );
  }
}
