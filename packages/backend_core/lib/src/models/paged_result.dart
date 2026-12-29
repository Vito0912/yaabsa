import 'package:meta/meta.dart';

@immutable
class PagedResult<T> {
  const PagedResult({required this.items, this.totalCount, this.page, this.nextCursor, required this.hasMore});

  final List<T> items;
  final int? totalCount;
  final int? page;
  final String? nextCursor;
  final bool hasMore;

  factory PagedResult.fromSlice(List<T> all, {required int page, required int limit}) {
    final safeLimit = limit <= 0 ? (all.isEmpty ? 50 : all.length) : limit;
    final safePage = page < 0 ? 0 : page;
    final start = (safePage * safeLimit).clamp(0, all.length);
    final end = (start + safeLimit).clamp(0, all.length);

    return PagedResult<T>(
      items: List<T>.unmodifiable(all.sublist(start, end)),
      totalCount: all.length,
      page: safePage,
      hasMore: end < all.length,
    );
  }

  factory PagedResult.fromOffsetPage({
    required List<T> items,
    required int page,
    required int limit,
    required int? totalCount,
    int? totalPages,
  }) {
    final bool hasMore;
    if (totalPages != null && totalPages > 0) {
      hasMore = page + 1 < totalPages;
    } else if (totalCount != null) {
      hasMore = (page + 1) * limit < totalCount;
    } else {
      hasMore = limit > 0 && items.length >= limit;
    }

    return PagedResult<T>(items: items, totalCount: totalCount, page: page, hasMore: hasMore);
  }

  PagedResult<R> map<R>(R Function(T item) transform) {
    return PagedResult<R>(
      items: items.map(transform).toList(growable: false),
      totalCount: totalCount,
      page: page,
      nextCursor: nextCursor,
      hasMore: hasMore,
    );
  }
}
