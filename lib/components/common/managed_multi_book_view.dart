import 'package:yaabsa/components/common/screen_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/list_management_header.dart';
import 'package:yaabsa/components/common/multi_book_entry_widget.dart';
import 'package:yaabsa/components/common/scroll_to_top_button.dart';
import 'package:yaabsa/util/layout_sizes.dart';
import 'package:yaabsa/components/common/paged_list_footer.dart';
import 'package:yaabsa/ui/components/feedback/feedback_panel.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/components/common/pinned_scroll_header.dart';

class ManagedMultiBookCardConfig {
  const ManagedMultiBookCardConfig({required this.entry, required this.onTap, this.onLongPress});

  final MultiBookEntryData entry;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
}

class ManagedMultiBookView extends StatelessWidget {
  const ManagedMultiBookView({
    required this.createLabel,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.emptyIcon,
    required this.scrollController,
    required this.cards,
    required this.onRefresh,
    this.onCreate,
    this.hasNextPage = false,
    this.isLoadingNextPage = false,
    this.nextPageError,
    this.refreshError,
    this.onLoadMore,
    super.key,
  });

  final String createLabel;
  final String emptyTitle;
  final String emptyMessage;
  final IconData emptyIcon;
  final VoidCallback? onCreate;
  final ScrollController scrollController;
  final List<ManagedMultiBookCardConfig> cards;
  final Future<void> Function() onRefresh;
  final bool hasNextPage;
  final bool isLoadingNextPage;
  final Object? nextPageError;
  final Object? refreshError;
  final VoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final gridLayout = appCenteredGridLayout(constraints.maxWidth, tileWidth: appGridTileWidth * 1.5);

        final header = Column(
          children: [
            ListManagementHeader(
              onCreate: onCreate,
              createLabel: createLabel,
              padding: const EdgeInsets.fromLTRB(appBarHorizontalPadding, 0, appBarHorizontalPadding, 8),
            ),
            if (refreshError != null)
              FilledButton.tonal(onPressed: onRefresh, child: Text(context.l10n.errorRefreshLists)),
          ],
        );

        if (cards.isEmpty && !hasNextPage) {
          return Column(
            children: [
              header,
              Expanded(
                child: _ManagedMultiBookEmptyState(
                  title: emptyTitle,
                  message: emptyMessage,
                  icon: emptyIcon,
                  onCreate: onCreate,
                  createLabel: createLabel,
                ),
              ),
            ],
          );
        }

        return Stack(
          children: [
            Positioned.fill(
              child: ScreenRefreshIndicator(
                onRefresh: onRefresh,
                child: NotificationListener<ScrollNotification>(
                  onNotification: (notification) {
                    if (notification.depth == 0 &&
                        notification.metrics.extentAfter < 240 &&
                        hasNextPage &&
                        !isLoadingNextPage &&
                        nextPageError == null) {
                      onLoadMore?.call();
                    }
                    return false;
                  },
                  child: CustomScrollView(
                    controller: scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    semanticChildCount: cards.length + (hasNextPage ? 1 : 0),
                    slivers: [
                      PinnedScrollHeader(child: header),
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          gridLayout.horizontalPadding,
                          4,
                          gridLayout.horizontalPadding,
                          hasNextPage ? 8 : 16 + MediaQuery.paddingOf(context).bottom,
                        ),
                        sliver: SliverGrid(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: gridLayout.crossAxisCount,
                            mainAxisSpacing: appGridSpacing,
                            crossAxisSpacing: appGridSpacing,
                            mainAxisExtent: libraryGridTileExtent(
                              context: context,
                              coverHeight: appGridTileWidth,
                              compact: constraints.maxWidth < 700,
                              hasSubtitle: true,
                            ),
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final card = cards[index];
                              return MultiBookEntryWidget(
                                entry: card.entry,
                                compact: constraints.maxWidth < 700,
                                squareCover: true,
                                coverHeight: appGridTileWidth,
                                showSubtitle: true,
                                maxBooksToShow: defaultMultiBookPreviewLimit,
                                onTap: card.onTap,
                                onLongPress: card.onLongPress,
                              );
                            },
                            childCount: cards.length,
                            addAutomaticKeepAlives: false,
                            addRepaintBoundaries: true,
                          ),
                        ),
                      ),
                      if (hasNextPage)
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            gridLayout.horizontalPadding,
                            0,
                            gridLayout.horizontalPadding,
                            16 + MediaQuery.paddingOf(context).bottom,
                          ),
                          sliver: SliverToBoxAdapter(
                            child: PagedListFooter(
                              loading: isLoadingNextPage,
                              error: nextPageError,
                              onLoadMore: () => onLoadMore?.call(),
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
    );
  }
}

class _ManagedMultiBookEmptyState extends StatelessWidget {
  const _ManagedMultiBookEmptyState({
    required this.title,
    required this.message,
    required this.createLabel,
    required this.icon,
    this.onCreate,
  });

  final String title;
  final String message;
  final String createLabel;
  final IconData icon;
  final VoidCallback? onCreate;

  @override
  Widget build(BuildContext context) {
    return YaabsaFeedbackPanel(
      icon: icon,
      title: title,
      message: message,
      action: onCreate == null
          ? null
          : FilledButton.tonalIcon(onPressed: onCreate, icon: const Icon(Icons.add_rounded), label: Text(createLabel)),
    );
  }
}
