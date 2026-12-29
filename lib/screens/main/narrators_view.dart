import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/narrator_card.dart';
import 'package:yaabsa/components/common/scroll_to_top_button.dart';
import 'package:yaabsa/components/common/loading_view.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/util/globals.dart';

class NarratorsView extends HookConsumerWidget {
  const NarratorsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    final serverReachable = ref.watch(serverStatusProvider).value ?? false;

    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    if (selectedLibrary.legacyMediaType != 'book') {
      return Center(child: Text(context.l10n.errorBookLibrariesOnly));
    }

    final libraryId = selectedLibrary.id;
    final filterDataAsync = ref.watch(libraryFilterDataProvider(libraryId));

    return filterDataAsync.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      data: (filterData) {
        final narrators =
            filterData?.narrators
                .map((name) => name.trim())
                .where((name) => name.isNotEmpty)
                .toSet()
                .toList(growable: false) ??
            const [];
        final sortedNarrators = [...narrators]..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

        if (sortedNarrators.isEmpty) {
          return Center(child: Text(context.l10n.statusNoNarratorsInLibrary));
        }

        final horizontalPadding = context.isDesktop
            ? 24.0
            : context.isTablet
            ? 16.0
            : 10.0;
        final crossAxisCount = context.isDesktop
            ? 3
            : context.isTablet
            ? 2
            : 1;

        return Stack(
          children: [
            Positioned.fill(
              child: ScreenRefreshIndicator(
                onRefresh: () => ref.refresh(libraryFilterDataProvider(libraryId).future),
                child: GridView.builder(
                  controller: scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  addAutomaticKeepAlives: false,
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    12,
                    horizontalPadding,
                    16 + MediaQuery.paddingOf(context).bottom,
                  ),
                  itemCount: sortedNarrators.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: context.isMobile ? 3.5 : 3.8,
                  ),
                  itemBuilder: (context, index) {
                    final narratorName = sortedNarrators[index];
                    return NarratorCard(
                      name: narratorName,
                      onTap: () {
                        final encodedName = Uri.encodeComponent(narratorName);
                        context.push('/narrator/$encodedName');
                      },
                    );
                  },
                ),
              ),
            ),
            ScrollToTopButton(controller: scrollController),
          ],
        );
      },
      loading: () => const LoadingView(),
      error: (error, stackTrace) {
        if (!serverReachable) {
          return ConnectionIssueView.offline(
            onRetry: () async {
              ref.invalidate(libraryFilterDataProvider(libraryId));
              await ref.read(libraryFilterDataProvider(libraryId).future);
            },
          );
        }

        return ConnectionIssueView.requestFailed(
          error: error,
          title: context.l10n.errorLoadingNamedContent(context.l10n.navNarrators),
          onRetry: () async {
            ref.invalidate(libraryFilterDataProvider(libraryId));
            await ref.read(libraryFilterDataProvider(libraryId).future);
          },
        );
      },
    );
  }
}
