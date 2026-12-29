import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_server_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_upcoming_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloPlayQueueService implements BackendPlayQueueService {
  AudioSiloPlayQueueService({
    required this._client,
    required this._coverResolver,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final AudioSiloCoverResolver _coverResolver;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<List<PlayQueueEntry>> getQueue() async {
    final response = await _client.requestObject<AudioSiloQueueDto>(
      '/api/v1/me/queue',
      method: 'GET',
      fromJson: AudioSiloQueueDto.fromJson,
      noCache: true,
    );

    return _parseQueue(response.queue);
  }

  @override
  Future<List<PlayQueueEntry>> replaceQueue(List<String> itemIds) async {
    final payloadItems = <Map<String, dynamic>>[];
    for (final itemId in itemIds) {
      final ref = requireAudioSiloRef(itemId);
      payloadItems.add(<String, dynamic>{'library_id': libraryIdForBody(ref.libraryId), 'path': ref.relPath});
    }

    final response = await _client.requestObject<AudioSiloQueueDto>(
      '/api/v1/me/queue',
      method: 'PUT',
      data: <String, dynamic>{'items': payloadItems},
      fromJson: AudioSiloQueueDto.fromJson,
      noCache: true,
    );

    return _parseQueue(response.queue);
  }

  @override
  Future<List<PlayQueueEntry>> addToQueue(String itemId, {int? position}) async {
    final ref = requireAudioSiloRef(itemId);
    final response = await _client.requestObject<AudioSiloQueueDto>(
      '/api/v1/me/queue',
      method: 'POST',
      data: <String, dynamic>{
        'library_id': libraryIdForBody(ref.libraryId),
        'path': ref.relPath,
        'position': ?position,
      },
      fromJson: AudioSiloQueueDto.fromJson,
      noCache: true,
    );

    return _parseQueue(response.queue);
  }

  @override
  Future<List<PlayQueueEntry>> removeFromQueue(String itemId) async {
    final ref = requireAudioSiloRef(itemId);
    await _client.request<dynamic>(
      '/api/v1/me/queue',
      method: 'DELETE',
      queryParameters: <String, dynamic>{'library_id': ref.libraryId, 'path': ref.relPath},
      noCache: true,
    );

    return getQueue();
  }

  List<PlayQueueEntry> _parseQueue(List<AudioSiloListItemDto> queue) {
    final entries = <PlayQueueEntry>[];
    for (final (index, row) in queue.indexed) {
      final libraryId = row.libraryId;
      final relPath = row.path;
      if (libraryId == null || relPath == null) {
        throw const BackendServerException('Invalid AudioSilo queue entry');
      }

      final itemId = AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath);
      final book = row.book;
      final item = book == null
          ? null
          : mapAudioSiloBookDto(
              book.copyWith(libraryId: libraryId, relPath: relPath),
              coverResolver: _coverResolver,
              baseUrlProvider: _baseUrlProvider,
              authHeadersProvider: _authHeadersProvider,
            );
      entries.add(PlayQueueEntry(position: index, itemId: itemId, item: item));
    }

    return List<PlayQueueEntry>.unmodifiable(entries);
  }
}

class AudioSiloNextItemService implements BackendNextItemService {
  AudioSiloNextItemService({
    required this._client,
    required this._coverResolver,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
  });

  final BackendDioClient _client;
  final AudioSiloCoverResolver _coverResolver;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;

  @override
  Future<NextItemRecommendation> fetchNextItem(String itemId) async {
    final ref = requireAudioSiloRef(itemId);
    final json = await _client.requestObject<AudioSiloNextDto>(
      '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/next',
      method: 'GET',
      queryParameters: <String, dynamic>{'path': ref.relPath},
      fromJson: AudioSiloNextDto.fromJson,
      noCache: true,
    );

    final nextNode = json.next;
    final nextLibraryId = nextNode?.libraryId;
    final nextRelPath = nextNode?.path;
    final nextItemId = (nextLibraryId != null && nextRelPath != null)
        ? AudioSiloIdCodec.encode(libraryId: nextLibraryId, relPath: nextRelPath)
        : null;

    final item = parseMediaItemFromBook(
      json.book,
      coverResolver: _coverResolver,
      baseUrlProvider: _baseUrlProvider,
      authHeadersProvider: _authHeadersProvider,
      fallbackLibraryId: nextLibraryId,
      fallbackRelPath: nextRelPath,
    );

    final workNode = json.work;
    return NextItemRecommendation(
      source: json.source ?? 'none',
      itemId: nextItemId,
      item: item,
      workTitle: workNode?.title,
      seriesPosition: workNode?.position,
    );
  }
}

class AudioSiloUpcomingReleasesService implements BackendUpcomingReleasesService {
  AudioSiloUpcomingReleasesService({
    required this._client,
    required this._baseUrlProvider,
    required this._authHeadersProvider,
    this._serverCapabilitiesProvider,
  });

  static const int _defaultUpcomingCoverSize = 320;

  final BackendDioClient _client;
  final String Function() _baseUrlProvider;
  final Map<String, String> Function() _authHeadersProvider;
  final AudioSiloServerCapabilitiesDto? Function()? _serverCapabilitiesProvider;

  @override
  Future<List<UpcomingRelease>> listUpcoming({String? libraryId}) async {
    try {
      final json = await _client.requestObject<AudioSiloUpcomingDto>(
        '/api/v1/me/upcoming',
        method: 'GET',
        fromJson: AudioSiloUpcomingDto.fromJson,
        noCache: true,
      );

      final rawItems = json.items;

      final releases = <UpcomingRelease>[];
      for (final row in rawItems) {
        final work = row.work;
        final series = row.series;
        final local = row.local;

        final itemLibraryId = local?.libraryId;
        if (libraryId != null && libraryId.isNotEmpty && itemLibraryId != null && itemLibraryId != libraryId) {
          continue;
        }

        final title = work.title;
        if (title == null) {
          continue;
        }

        final workId = work.id;
        final releaseId = workId ?? title;
        final authors = work.authors.map((author) => author.name).nonNulls;
        final cover = _resolveUpcomingCover(workId: workId, hasCover: work.coverUrl != null);

        releases.add(
          UpcomingRelease(
            id: releaseId,
            kind: row.kind ?? 'upcoming',
            title: title,
            authors: List<String>.unmodifiable(authors),
            seriesName: local?.series ?? series?.name,
            seriesPosition: series?.position,
            releaseDate: row.releaseDate,
            cover: cover,
            webUrl: work.webUrl,
            libraryId: itemLibraryId,
          ),
        );
      }

      return List<UpcomingRelease>.unmodifiable(releases);
    } on BackendNotFoundException {
      return const <UpcomingRelease>[];
    } on BackendForbiddenException {
      return const <UpcomingRelease>[];
    }
  }

  @override
  Future<CalendarFeedStatus> getCalendarFeedStatus() async {
    if (_serverCapabilitiesProvider?.call()?.upcomingCalendar == false) {
      throw const BackendUnsupportedException('Upcoming calendar feed is disabled by this server');
    }

    final json = await _client.requestObject<AudioSiloCalendarDto>(
      '/api/v1/me/upcoming/calendar',
      method: 'GET',
      fromJson: AudioSiloCalendarDto.fromJson,
      noCache: true,
    );

    return CalendarFeedStatus(active: json.active ?? false, createdAtEpochMs: parseIsoEpochMs(json.createdAt));
  }

  @override
  Future<CalendarFeedStatus> mintCalendarFeed() async {
    if (_serverCapabilitiesProvider?.call()?.upcomingCalendar == false) {
      throw const BackendUnsupportedException('Upcoming calendar feed is disabled by this server');
    }

    final json = await _client.requestObject<AudioSiloCalendarTokenDto>(
      '/api/v1/me/upcoming/calendar',
      method: 'POST',
      fromJson: AudioSiloCalendarTokenDto.fromJson,
      noCache: true,
    );

    return CalendarFeedStatus(active: true, createdAtEpochMs: parseIsoEpochMs(json.createdAt), feedPath: json.path);
  }

  @override
  Future<void> revokeCalendarFeed() async {
    if (_serverCapabilitiesProvider?.call()?.upcomingCalendar == false) {
      throw const BackendUnsupportedException('Upcoming calendar feed is disabled by this server');
    }

    await _client.request<dynamic>('/api/v1/me/upcoming/calendar', method: 'DELETE', noCache: true);
  }

  CoverAsset? _resolveUpcomingCover({required String? workId, required bool hasCover}) {
    if (_serverCapabilitiesProvider?.call()?.upcomingCovers == false) {
      return null;
    }

    if (workId == null || !hasCover) {
      return null;
    }

    final normalizedBase = trimTrailingSlash(_baseUrlProvider());
    final uri = Uri.parse('$normalizedBase/api/v1/me/upcoming/cover')
        .replace(queryParameters: <String, String>{'work': workId, 'size': '$_defaultUpcomingCoverSize'});

    return CoverAsset(
      uri: uri.toString(),
      headers: _authHeadersProvider(),
      resizeStrategy: CoverResizeStrategy.none,
      cacheKey: 'audiosilo:upcoming:$workId:$_defaultUpcomingCoverSize',
    );
  }
}
