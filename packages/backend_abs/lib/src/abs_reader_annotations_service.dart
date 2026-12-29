import 'dart:convert';

import 'package:backend_abs/src/abs_capabilities_builder.dart';
import 'package:backend_abs/src/wire/abs_bookmark_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsReaderAnnotationsService implements BackendReaderAnnotationsService {
  AbsReaderAnnotationsService({required this._client, required this._serverVersionProvider});

  static const int sentinelBookmarkTime = -1;

  final BackendDioClient _client;
  final String? Function() _serverVersionProvider;

  @override
  Future<List<ReaderAnnotation>> fetchAnnotations(String itemId) async {
    final useDedicatedRoute = supportsMediaProgressAndBookmarkRoutes(_serverVersionProvider());
    final route = useDedicatedRoute ? '/api/me/bookmarks/$itemId' : '/api/me';

    final response = await _client.requestObject<AbsBookmarksResponseDto>(
      route,
      method: 'GET',
      fromJson: AbsBookmarksResponseDto.fromJson,
      noCache: true,
    );

    final sentinels = response.bookmarks
        .where((bookmark) => bookmark.libraryItemId == itemId && bookmark.time == sentinelBookmarkTime)
        .toList(growable: false);
    if (sentinels.isEmpty) {
      return const <ReaderAnnotation>[];
    }

    final newest = sentinels.reduce(
      (current, candidate) => (candidate.createdAt ?? 0) > (current.createdAt ?? 0) ? candidate : current,
    );

    final rawTitle = newest.title;
    if (rawTitle == null || rawTitle.isEmpty) {
      return const <ReaderAnnotation>[];
    }

    final decoded = BackendDioClient.normalizeJsonResponsePayload(rawTitle);
    if (decoded is! List) {
      return const <ReaderAnnotation>[];
    }

    final annotations = <ReaderAnnotation>[];
    for (final value in decoded) {
      if (value is! Map) {
        continue;
      }

      try {
        annotations.add(ReaderAnnotation.fromJson(Map<String, dynamic>.from(value)));
      } catch (_) {
        continue;
      }
    }

    return annotations;
  }

  @override
  Future<void> saveAnnotations(String itemId, List<ReaderAnnotation> annotations) async {
    final compactList = annotations.map(_toCompactJson).toList(growable: false);

    await _client.request<dynamic>(
      '/api/me/item/$itemId/bookmark',
      method: 'POST',
      data: <String, dynamic>{'time': sentinelBookmarkTime, 'title': jsonEncode(compactList)},
      noCache: true,
    );
  }

  Map<String, dynamic> _toCompactJson(ReaderAnnotation annotation) {
    final compact = Map<String, dynamic>.from(annotation.toJson());
    compact.removeWhere((key, value) {
      if (value == null) {
        return true;
      }

      return key == 'text' && value is String && value.trim().isEmpty;
    });

    return compact;
  }
}
