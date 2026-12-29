import 'package:backend_abs/api/me/items_in_progress.dart';
import 'package:backend_abs/api/filesystem/path_exists_response.dart';
import 'package:backend_abs/src/mappers/abs_item_mapper.dart';
import 'package:backend_abs/src/wire/abs_media_item_dto.dart';
import 'package:backend_abs/src/wire/abs_optional_dtos.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

export 'package:backend_abs/src/abs_podcasts_service.dart';
export 'package:backend_abs/src/abs_stats_service.dart';

class AbsShelvesService implements BackendPersonalizedShelvesService {
  AbsShelvesService({required this._client, required this._coverResolver});

  final BackendDioClient _client;
  final AbsCoverResolver _coverResolver;

  @override
  Future<List<ListeningItem>> continueListening({required int limit, Future<void>? cancelled}) async {
    final response = await _client.requestObject<ItemsInProgress>(
      '/api/me/items-in-progress',
      method: 'GET',
      queryParameters: {'limit': limit},
      fromJson: ItemsInProgress.fromJson,
      cancelToken: BackendDioClient.cancelTokenFor(cancelled),
      noCache: true,
    );
    final results = <ListeningItem>[];
    for (final entry in response.libraryItems.take(limit)) {
      final episode = entry.recentEpisode;
      final podcast = entry.mediaType == 'podcast' || entry.media?.podcastMedia != null;
      if (entry.media == null || (!podcast && !entry.media!.hasAudio)) {
        continue;
      }

      final item = MediaItem(
        id: entry.id,
        libraryId: entry.libraryId ?? '',
        backendType: BackendTypeId.abs.value,
        kind: podcast ? MediaKind.podcast : MediaKind.audiobook,
        facets: const {MediaFacet.audio},
        title: episode?.title ?? entry.title,
        subtitle: episode == null ? entry.authorString : entry.title,
        cover: entry.hasCover ? _coverResolver(entry.id) : null,
      );
      results.add((item: item, episodeId: episode?.id));
    }
    return results;
  }

  @override
  Future<List<ShelfSection>> fetchShelves(String libraryId, {int limit = 15, bool forceRefresh = false}) async {
    final response = await _client.request<dynamic>(
      '/api/libraries/${Uri.encodeComponent(libraryId)}/personalized',
      method: 'GET',
      queryParameters: <String, dynamic>{'limit': limit},
      cacheBucket: CacheBucket.libraryItems,
      noCache: forceRefresh,
    );

    final rawList = response.data;
    if (rawList is! List) {
      return const <ShelfSection>[];
    }

    final sections = <ShelfSection>[];
    for (final rawShelf in rawList) {
      if (rawShelf is! Map) {
        continue;
      }

      final dto = AbsShelfDto.fromJson(Map<String, dynamic>.from(rawShelf));
      final type = dto.type ?? '';
      final items = <MediaItem>[];
      final entities = <CatalogEntitySummary>[];

      for (final rawEntity in dto.entities) {
        if (rawEntity is! Map) {
          continue;
        }

        final entityMap = Map<String, dynamic>.from(rawEntity);
        if (type == 'book' || type == 'podcast' || type == 'episode') {
          final itemDto = AbsLibraryItemDto.fromJson(entityMap);
          items.add(mapAbsLibraryItemDto(itemDto, coverResolver: _coverResolver));
        } else {
          final authorDto = AbsAuthorSummaryDto.fromJson(entityMap);
          if (authorDto.id != null && authorDto.name != null) {
            entities.add(
              CatalogEntitySummary(
                id: authorDto.id!,
                name: authorDto.name!,
                kind: type == 'series' ? CatalogEntityKind.series : CatalogEntityKind.author,
                description: authorDto.description,
                itemCount: authorDto.numBooks,
              ),
            );
          }
        }
      }

      sections.add(
        ShelfSection(id: dto.id ?? '', label: dto.label ?? '', type: type, items: items, entities: entities),
      );
    }

    return sections;
  }
}

class AbsFilesystemService
    implements BackendFilesystemService, BackendServerFolderService, BackendUploadDestinationService {
  AbsFilesystemService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<FilesystemEntry>> listDirectory({required String libraryId, String path = ''}) async {
    return listServerEntries(path: path);
  }

  @override
  bool get includesFiles => false;

  @override
  Future<List<FilesystemEntry>> listServerEntries({String path = ''}) async {
    final dto = await _client.requestObject<AbsFilesystemResponseDto>(
      '/api/filesystem',
      method: 'GET',
      fromJson: AbsFilesystemResponseDto.fromJson,
      queryParameters: <String, dynamic>{if (path.isNotEmpty) 'path': path, 'level': 0},
      noCache: true,
    );

    return dto.directories
        .where((dir) => (dir.path?.isNotEmpty ?? false) && (dir.dirname?.isNotEmpty ?? false))
        .map((dir) => FilesystemEntry(name: dir.dirname!, path: dir.path!, isDirectory: true))
        .toList(growable: false);
  }

  @override
  Future<UploadDestinationStatus> checkDestination({required String folderPath, required String relativePath}) async {
    final result = await _client.requestObject<PathExistsResponse>(
      '/api/filesystem/pathexists',
      method: 'POST',
      data: <String, String>{'directory': relativePath, 'folderPath': folderPath},
      fromJson: PathExistsResponse.fromJson,
      noCache: true,
    );
    return (exists: result.exists, existingItemTitle: result.libraryItemTitle);
  }
}

class AbsItemManagementService implements BackendItemManagementService {
  AbsItemManagementService({required this._client});

  final BackendDioClient _client;

  @override
  Future<void> deleteItem(String itemId, {bool hardDelete = false}) async {
    await _client.request<dynamic>(
      '/api/items/${Uri.encodeComponent(itemId)}',
      method: 'DELETE',
      queryParameters: <String, dynamic>{'hard': hardDelete ? 1 : 0},
      noCache: true,
    );
  }
}
