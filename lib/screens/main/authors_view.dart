import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/backend/backend_model_adapters.dart';
// ignore_for_file: use_null_aware_elements

import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library/request/library_author_sort.dart';
import 'package:yaabsa/components/app/library/library_grid_layout_builder.dart';
import 'package:yaabsa/components/app/library/author_cleanup_tool.dart';
import 'package:yaabsa/components/app/library/author_sort_sheet.dart';
import 'package:yaabsa/components/common/author_grid_card.dart';
import 'package:yaabsa/components/common/connection_issue_view.dart';
import 'package:yaabsa/components/common/cover_loading_placeholder.dart';
import 'package:yaabsa/components/common/scroll_to_top_button.dart';
import 'package:yaabsa/components/common/loading_view.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/library_author_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/server_status_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/layout_sizes.dart';
import 'package:yaabsa/ui/components/buttons/yaabsa_button.dart';
import 'package:yaabsa/util/library_view_subtitle_preferences.dart';
import 'package:yaabsa/util/library_view_subtitles.dart';
import 'package:yaabsa/components/common/pinned_scroll_header.dart';

const int _authorsPrefetchThreshold = 8;
const int _authorsApproxScrollPastCount = 24;

class AuthorsView extends HookConsumerWidget {
  const AuthorsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final selectedLibrary = ref.watch(selectedLibraryProvider);
    final serverReachable = ref.watch(serverStatusProvider).value ?? false;
    final capabilities = ref.watch(effectiveCapabilitiesProvider);
    final activeBackend = ref.watch(activeBackendProvider);
    final currentUser = ref.watch(currentUserProvider).value;
    ref.watch(userSettingsWatcherProvider);

    if (selectedLibrary == null) {
      return Center(child: Text(context.l10n.errorNoLibrarySelected));
    }

    if (selectedLibrary.legacyMediaType != 'book') {
      return Center(child: Text(context.l10n.errorBookLibrariesOnly));
    }

    final libraryId = selectedLibrary.id;
    final subtitlePreferences = currentUser == null
        ? LibraryViewSubtitlePreferencesCodec.defaultsFor(LibraryViewSubtitleView.authors)
        : LibraryViewSubtitlePreferencesCodec.decode(
            ref
                .read(settingsManagerProvider.notifier)
                .getUserSetting<String>(
                  currentUser.id,
                  LibraryViewSubtitleView.authors.settingKey,
                  defaultValue: LibraryViewSubtitlePreferencesCodec.defaultEncodedFor(LibraryViewSubtitleView.authors),
                ),
            LibraryViewSubtitleView.authors,
          );
    final authorsProvider = libraryAuthorsProvider(libraryId);
    final authorsStateAsync = ref.watch(authorsProvider);

    return authorsStateAsync.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      data: (state) {
        final authors = state.items;
        final subtitleResolver = LibraryViewSubtitleResolver(
          preferences: subtitlePreferences,
          view: LibraryViewSubtitleView.authors,
          activeSort: state.sort,
        );

        Future<void> openSortSheet() async {
          final result = await showModalBottomSheet<LibraryAuthorSortSelection>(
            context: context,
            isScrollControlled: true,
            showDragHandle: true,
            builder: (context) => LibraryAuthorSortSheet(
              activeSort: state.sort,
              activeSortDesc: state.desc,
              supportedSorts: capabilities.backend.browse.supportedAuthorSorts,
              supportsSortDirectionToggle: capabilities.backend.browse.supportsSortDirectionToggle,
            ),
          );

          if (result == null) {
            return;
          }

          await ref.read(authorsProvider.notifier).setSort(result.sort, newDesc: result.desc);
        }

        final estimatedItemCount = _estimatedItemCount(
          loadedCount: authors.length,
          totalItems: state.totalItems,
          hasNextPage: state.hasNextPage,
        );

        final header = _AuthorsToolbar(
          sortLabel: buildLibraryAuthorSortLabel(activeSort: state.sort, activeDesc: state.desc),
          onSortPressed: capabilities.backend.browse.supportedAuthorSorts.isNotEmpty ? openSortSheet : null,
          trailingAction: capabilities.canCleanUpAuthors ? RemoveAuthorsWithoutBooksTool(libraryId: libraryId) : null,
        );
        final isEmpty = authors.isEmpty && !state.hasNextPage && !state.isLoadingNextPage;
        final bottomInset = MediaQuery.paddingOf(context).bottom;

        return Stack(
          children: [
            Positioned.fill(
              child: ScreenRefreshIndicator(
                onRefresh: () => ref.read(authorsProvider.notifier).refresh(withLoading: false),
                child: LibraryGridLayoutBuilder(
                  builder: (context, gridLayout, tileWidth, _) => CustomScrollView(
                    controller: scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    semanticChildCount: isEmpty ? 0 : estimatedItemCount,
                    slivers: [
                      PinnedScrollHeader(child: header),
                      if (isEmpty)
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(16, 12, 16, 16 + bottomInset),
                          sliver: SliverToBoxAdapter(
                            child: Column(
                              children: [
                                const SizedBox(height: 80),
                                Center(child: Text(context.l10n.statusNoAuthorsInLibrary)),
                              ],
                            ),
                          ),
                        )
                      else
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            gridLayout.horizontalPadding,
                            8,
                            gridLayout.horizontalPadding,
                            16 + bottomInset,
                          ),
                          sliver: SliverGrid(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: gridLayout.crossAxisCount,
                              mainAxisSpacing: appGridSpacing,
                              crossAxisSpacing: appGridSpacing,
                              mainAxisExtent: libraryGridTileExtent(
                                context: context,
                                coverHeight: (tileWidth - 16).clamp(1.0, tileWidth),
                                hasSubtitle: true,
                              ),
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                if (index >= authors.length - _authorsPrefetchThreshold) {
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    ref.read(authorsProvider.notifier).ensureLoadedForIndex(index);
                                  });
                                }

                                if (index >= authors.length) {
                                  return const _AuthorGridPlaceholderTile();
                                }

                                final author = authors[index];
                                final authorImage =
                                    state.authorImages[author.id] ??
                                    (author.imagePath?.trim().isNotEmpty == true
                                        ? activeBackend?.resolveAuthorImage(author.id)
                                        : null);
                                return AuthorGridCard(
                                  name: author.name,
                                  image: authorImage,
                                  subtitle: subtitleResolver.forAuthor(author),
                                  onTap: () {
                                    context.push('/author/${Uri.encodeComponent(author.id)}');
                                  },
                                );
                              },
                              childCount: estimatedItemCount,
                              addAutomaticKeepAlives: false,
                              addRepaintBoundaries: true,
                            ),
                          ),
                        ),
                    ],
                  ),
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
              ref.invalidate(authorsProvider);
              await ref.read(authorsProvider.future);
            },
          );
        }

        return ConnectionIssueView.requestFailed(
          error: error,
          title: context.l10n.errorLoadingNamedContent(context.l10n.navAuthors),
          onRetry: () async {
            ref.invalidate(authorsProvider);
            await ref.read(authorsProvider.future);
          },
        );
      },
    );
  }
}

int _estimatedItemCount({required int loadedCount, required int totalItems, required bool hasNextPage}) {
  if (totalItems > loadedCount) {
    return totalItems;
  }

  if (hasNextPage) {
    return loadedCount + _authorsApproxScrollPastCount;
  }

  return loadedCount;
}

class _AuthorsToolbar extends StatelessWidget {
  const _AuthorsToolbar({required this.sortLabel, required this.onSortPressed, this.trailingAction});

  final String sortLabel;
  final VoidCallback? onSortPressed;
  final Widget? trailingAction;

  @override
  Widget build(BuildContext context) {
    if (onSortPressed == null && trailingAction == null) {
      return const SizedBox.shrink();
    }

    final sortButtonLabel = context.l10n.actionSortBy(_truncateLabel(sortLabel));
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(appBarHorizontalPadding, 0, appBarHorizontalPadding, 4),
      child: Align(
        alignment: Alignment.centerRight,
        child: Wrap(
          alignment: WrapAlignment.end,
          spacing: appBarControlSpacing,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (trailingAction != null) trailingAction!,
            if (onSortPressed != null)
              YaabsaButton.small(
                onPressed: onSortPressed,
                variant: YaabsaButtonVariant.outlined,
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(colorScheme.surfaceContainerLow),
                  side: WidgetStatePropertyAll(BorderSide(color: colorScheme.outlineVariant)),
                ),
                icon: const Icon(Icons.sort_rounded),
                label: Text(sortButtonLabel),
              ),
          ],
        ),
      ),
    );
  }

  static String _truncateLabel(String label, {int maxLength = 34}) {
    if (label.length <= maxLength) {
      return label;
    }

    return '${label.substring(0, maxLength - 3)}...';
  }
}

class _AuthorGridPlaceholderTile extends StatelessWidget {
  const _AuthorGridPlaceholderTile();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AspectRatio(aspectRatio: 1, child: CoverLoadingPlaceholder(borderRadius: 16)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            height: 14,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(height: 6),
          FractionallySizedBox(
            widthFactor: 0.62,
            child: Container(
              height: 12,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
