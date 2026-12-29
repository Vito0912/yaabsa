import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_bookmark_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloBookmarksService implements BackendBookmarksService {
  AudioSiloBookmarksService({required this._client, this._serverCapabilitiesProvider});

  static const double _fallbackTimeToleranceSeconds = 1.0;
  static const _legacyBookmarkPrefix = 'legacy-note:';

  final BackendDioClient _client;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;

  @override
  Future<List<MediaBookmark>> fetchBookmarks({String? itemId}) async {
    final results = await Future.wait([_fetchStoredBookmarks(itemId), _fetchLegacyBookmarks(itemId)]);
    return [...results[0], ...results[1]];
  }

  Future<List<MediaBookmark>> _fetchStoredBookmarks(String? itemId) async {
    if (itemId == null) {
      final bookmarks = <MediaBookmark>[];
      final seenCursors = <String>{};
      String? cursor;

      do {
        final dto = await _client.requestObject<AudioSiloBookmarksResponseDto>(
          '/api/v1/me/bookmarks',
          method: 'GET',
          fromJson: AudioSiloBookmarksResponseDto.fromJson,
          queryParameters: {'limit': 100, 'cursor': ?cursor},
          noCache: true,
        );

        bookmarks.addAll(dto.bookmarks.map(_mapBookmark));
        cursor = jsonNonEmptyString(dto.nextCursor);
      } while (cursor != null && seenCursors.add(cursor));

      return bookmarks;
    }

    final ref = requireAudioSiloRef(itemId);
    final dto = await _client.requestObject<AudioSiloBookmarksResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/bookmarks',
      method: 'GET',
      fromJson: AudioSiloBookmarksResponseDto.fromJson,
      queryParameters: <String, dynamic>{'path': ref.relPath},
      cacheBucket: null,
      noCache: true,
    );

    return dto.bookmarks.map(_mapBookmark).toList(growable: false);
  }

  Future<List<MediaBookmark>> _fetchLegacyBookmarks(String? itemId) async {
    final ref = itemId == null ? null : requireAudioSiloRef(itemId);
    final path = ref == null ? '/api/v1/me/notes' : '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/notes';
    final bookmarks = <MediaBookmark>[];
    final seenCursors = <String>{};
    String? cursor;

    do {
      try {
        final response = await _client.requestObject<AudioSiloNotesDto>(
          path,
          method: 'GET',
          fromJson: AudioSiloNotesDto.fromJson,
          queryParameters: ref == null ? {'limit': 100, 'cursor': ?cursor} : {'path': ref.relPath},
          noCache: true,
        );

        for (final note in response.notes) {
          final bookmark = _mapLegacyBookmark(note, fallbackItemId: itemId);
          if (bookmark != null) {
            bookmarks.add(bookmark);
          }
        }
        cursor = ref == null ? response.nextCursor : null;
      } on BackendException {
        return bookmarks;
      }
    } while (cursor != null && seenCursors.add(cursor));

    return bookmarks;
  }

  MediaBookmark? _mapLegacyBookmark(AudioSiloNoteDto row, {String? fallbackItemId, String? fallbackId}) {
    final id = row.id ?? fallbackId;
    final libraryId = row.libraryId;
    final path = row.path;
    final itemId = libraryId != null && libraryId.isNotEmpty && path != null
        ? AudioSiloIdCodec.encode(libraryId: libraryId, relPath: path)
        : fallbackItemId;

    if (id == null || id.trim().isEmpty || itemId == null) {
      return null;
    }

    final time = row.position;
    return MediaBookmark(
      id: '$_legacyBookmarkPrefix$id',
      itemId: itemId,
      timeSeconds: time != null && time.isFinite && time > 0 ? time : 0,
      title: row.body ?? '',
      createdAtEpochMs: parseIsoEpochMs(row.createdAt),
      supportsLabels: false,
      supportsOfflineMutations: false,
    );
  }

  String? _legacyBookmarkId(String id) {
    return id.startsWith(_legacyBookmarkPrefix) ? id.substring(_legacyBookmarkPrefix.length) : null;
  }

  @override
  Future<MediaBookmark> createBookmark({
    required String itemId,
    required double timeSeconds,
    required String title,
    String? label,
    String? clientId,
  }) async {
    final ref = requireAudioSiloRef(itemId);
    final trimmedLabel = jsonNonEmptyString(label);
    final trimmedClientId = _serverCapabilitiesProvider?.call()?.bookmarkClientId == false
        ? null
        : jsonNonEmptyString(clientId);

    final body = <String, dynamic>{
      'position': timeSeconds,
      'note': title,
      'label': ?trimmedLabel,
      'client_id': ?trimmedClientId,
    };

    final dto = await _client.requestObject<AudioSiloBookmarkDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/bookmarks',
      method: 'POST',
      fromJson: AudioSiloBookmarkDto.fromJson,
      queryParameters: <String, dynamic>{'path': ref.relPath},
      data: body,
      cacheBucket: null,
      noCache: true,
    );

    return _mapBookmark(dto);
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
    final resolvedId = await _resolveBookmarkId(itemId: itemId, timeSeconds: timeSeconds, bookmarkId: bookmarkId);

    final legacyId = _legacyBookmarkId(resolvedId);
    if (legacyId != null) {
      final result = await _client.requestObject<AudioSiloNoteDto>(
        '/api/v1/notes/${Uri.encodeComponent(legacyId)}',
        method: 'PATCH',
        fromJson: AudioSiloNoteDto.fromJson,
        data: {'body': title},
        noCache: true,
      );
      final bookmark = _mapLegacyBookmark(result, fallbackItemId: itemId, fallbackId: legacyId);
      if (bookmark == null) {
        throw const BackendServerException('AudioSilo returned an invalid bookmark');
      }

      return bookmark;
    }

    final body = <String, dynamic>{'note': title};
    if (clearLabel) {
      body['label'] = '';
    } else if (label != null) {
      body['label'] = label.trim();
    }

    final dto = await _client.requestObject<AudioSiloBookmarkDto>(
      '/api/v1/bookmarks/${Uri.encodeComponent(resolvedId)}',
      method: 'PATCH',
      fromJson: AudioSiloBookmarkDto.fromJson,
      data: body,
      cacheBucket: null,
      noCache: true,
    );

    return _mapBookmark(dto);
  }

  @override
  Future<void> deleteBookmark({required String itemId, required double timeSeconds, String? bookmarkId}) async {
    final resolvedId = await _resolveBookmarkId(itemId: itemId, timeSeconds: timeSeconds, bookmarkId: bookmarkId);

    final legacyId = _legacyBookmarkId(resolvedId);
    final path = legacyId == null
        ? '/api/v1/bookmarks/${Uri.encodeComponent(resolvedId)}'
        : '/api/v1/notes/${Uri.encodeComponent(legacyId)}';

    await _client.request<dynamic>(path, method: 'DELETE', cacheBucket: null, noCache: true);
  }

  Future<String> _resolveBookmarkId({required String itemId, required double timeSeconds, String? bookmarkId}) async {
    final explicitId = jsonNonEmptyString(bookmarkId);
    if (explicitId != null) {
      return explicitId;
    }

    final target = await _findBookmarkDto(itemId: itemId, timeSeconds: timeSeconds);
    return target.id.toString();
  }

  Future<AudioSiloBookmarkDto> _findBookmarkDto({required String itemId, required double timeSeconds}) async {
    final ref = requireAudioSiloRef(itemId);
    final dto = await _client.requestObject<AudioSiloBookmarksResponseDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/bookmarks',
      method: 'GET',
      fromJson: AudioSiloBookmarksResponseDto.fromJson,
      queryParameters: <String, dynamic>{'path': ref.relPath},
      cacheBucket: null,
      noCache: true,
    );

    AudioSiloBookmarkDto? closest;
    var closestDelta = double.infinity;

    for (final bookmark in dto.bookmarks) {
      final delta = (bookmark.position - timeSeconds).abs();
      if (delta <= _fallbackTimeToleranceSeconds && delta < closestDelta) {
        closest = bookmark;
        closestDelta = delta;
      }
    }

    if (closest != null) {
      return closest;
    }

    throw BackendNotFoundException('Bookmark not found at ${timeSeconds}s for item $itemId');
  }

  MediaBookmark _mapBookmark(AudioSiloBookmarkDto dto) {
    final createdAtEpochMs = parseIsoEpochMs(dto.createdAt);
    final trimmedLabel = jsonNonEmptyString(dto.label);
    final trimmedClientId = jsonNonEmptyString(dto.clientId);

    return MediaBookmark(
      id: dto.id.toString(),
      itemId: AudioSiloIdCodec.encode(libraryId: dto.libraryId.toString(), relPath: dto.path ?? ''),
      timeSeconds: dto.position,
      title: dto.note ?? '',
      label: trimmedLabel,
      clientId: trimmedClientId,
      createdAtEpochMs: createdAtEpochMs,
    );
  }
}
