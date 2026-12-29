import 'package:backend_abs/src/abs_capabilities_builder.dart';
import 'package:backend_abs/src/wire/abs_bookmark_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsBookmarksService implements BackendBookmarksService {
  AbsBookmarksService({required this._client, required this._serverVersionProvider});

  final BackendDioClient _client;
  final String? Function() _serverVersionProvider;

  @override
  Future<List<MediaBookmark>> fetchBookmarks({String? itemId}) async {
    final useDedicatedRoute = supportsMediaProgressAndBookmarkRoutes(_serverVersionProvider());

    final String route;
    if (!useDedicatedRoute) {
      route = '/api/me';
    } else if (itemId != null && itemId.isNotEmpty) {
      route = '/api/me/bookmarks/$itemId';
    } else {
      route = '/api/me/bookmarks';
    }

    final response = await _client.requestObject<AbsBookmarksResponseDto>(
      route,
      method: 'GET',
      fromJson: AbsBookmarksResponseDto.fromJson,
      noCache: true,
    );

    return response.bookmarks
        .where((bookmark) => bookmark.time >= 0)
        .where((bookmark) => itemId == null || itemId.isEmpty || bookmark.libraryItemId == itemId)
        .map(
          (bookmark) => MediaBookmark(
            itemId: bookmark.libraryItemId ?? '',
            timeSeconds: bookmark.time,
            title: bookmark.title ?? '',
            createdAtEpochMs: bookmark.createdAt,
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<MediaBookmark> createBookmark({
    required String itemId,
    required double timeSeconds,
    required String title,
    String? label,
    String? clientId,
  }) async {
    final dto = await _client.requestObject<AbsBookmarkDto>(
      '/api/me/item/$itemId/bookmark',
      method: 'POST',
      fromJson: AbsBookmarkDto.fromJson,
      data: <String, dynamic>{'time': timeSeconds.round(), 'title': title},
      noCache: true,
    );

    return MediaBookmark(
      itemId: dto.libraryItemId ?? itemId,
      timeSeconds: dto.time,
      title: dto.title ?? title,
      clientId: clientId,
      createdAtEpochMs: dto.createdAt,
    );
  }

  @override
  Future<MediaBookmark> updateBookmark({
    required String itemId,
    required double timeSeconds,
    required String title,
    String? label,
    String? bookmarkId,
    bool clearLabel = false,
  }) async {
    final dto = await _client.requestObject<AbsBookmarkDto>(
      '/api/me/item/$itemId/bookmark',
      method: 'PATCH',
      fromJson: AbsBookmarkDto.fromJson,
      data: <String, dynamic>{'time': timeSeconds.round(), 'title': title},
      noCache: true,
    );

    return MediaBookmark(
      id: bookmarkId,
      itemId: dto.libraryItemId ?? itemId,
      timeSeconds: dto.time,
      title: dto.title ?? title,
      createdAtEpochMs: dto.createdAt,
    );
  }

  @override
  Future<void> deleteBookmark({required String itemId, required double timeSeconds, String? bookmarkId}) async {
    await _client.request<dynamic>(
      '/api/me/item/$itemId/bookmark/${timeSeconds.round()}',
      method: 'DELETE',
      noCache: true,
    );
  }
}
