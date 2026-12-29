import 'dart:convert';

import 'package:backend_storyteller/src/mappers/storyteller_rules.dart';
import 'package:backend_storyteller/src/storyteller_library_service.dart';
import 'package:backend_storyteller/src/mappers/storyteller_item_mapper.dart';
import 'package:backend_storyteller/src/wire/storyteller_shelf_dto.dart';

import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class StorytellerDynamicShelvesService implements BackendDynamicShelvesService, BackendRuleEditor {
  StorytellerDynamicShelvesService({required this._client, required this._libraries, required this._coverResolver});

  static const Duration _shelvesCacheTtl = Duration(seconds: 5);

  final BackendDioClient _client;
  final StorytellerLibraryService _libraries;
  final StorytellerCoverResolver _coverResolver;

  List<DynamicShelf>? _cachedShelves;
  DateTime? _cachedAt;
  Future<List<DynamicShelf>>? _inFlightShelves;

  void clearCache() {
    _cachedShelves = null;
    _cachedAt = null;
  }

  @override
  Future<List<DynamicShelf>> listShelves({bool forceRefresh = false}) {
    final now = DateTime.now();
    if (!forceRefresh && _cachedShelves != null && _cachedAt != null && now.difference(_cachedAt!) < _shelvesCacheTtl) {
      return Future<List<DynamicShelf>>.value(_cachedShelves!);
    }

    final existing = _inFlightShelves;
    if (!forceRefresh && existing != null) {
      return existing;
    }

    final request = _fetchShelves();
    _inFlightShelves = request;
    return request.whenComplete(() {
      if (identical(_inFlightShelves, request)) {
        _inFlightShelves = null;
      }
    });
  }

  Future<List<DynamicShelf>> _fetchShelves() async {
    final shelves = await _client.requestObjectList<StorytellerShelfDto>(
      '/api/v2/shelves',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerShelfDto.fromJson,
    );
    final result = List<DynamicShelf>.unmodifiable(shelves.map(_mapShelf).whereType<DynamicShelf>());
    _cachedShelves = result;
    _cachedAt = DateTime.now();
    return result;
  }

  @override
  Future<void> replaceShelfBooks(String shelfId, List<String> itemIds) async {
    await _client.requestObject<StorytellerShelfDto>(
      '/api/v2/shelves/${Uri.encodeComponent(shelfId)}',
      method: 'PUT',
      data: {'books': itemIds},
      fromJson: StorytellerShelfDto.fromJson,
      noCache: true,
    );
    clearCache();
  }

  @override
  Future<void> updateShelfDetails(String shelfId, {required String name, String? description}) async {
    await _client.requestObject<StorytellerShelfDto>(
      '/api/v2/shelves/${Uri.encodeComponent(shelfId)}',
      method: 'PUT',
      data: {'name': name, 'description': description},
      fromJson: StorytellerShelfDto.fromJson,
      noCache: true,
    );
    clearCache();
  }

  @override
  Future<DynamicShelf?> getShelf(String shelfId) async {
    try {
      final json = await _client.requestObject<StorytellerShelfDto>(
        '/api/v2/shelves/${Uri.encodeComponent(shelfId)}',
        method: 'GET',
        fromJson: StorytellerShelfDto.fromJson,
        noCache: true,
      );
      return _mapShelf(json);
    } on BackendNotFoundException {
      return null;
    }
  }

  @override
  Future<DynamicShelf> createShelf(DynamicShelf shelf) async {
    final json = await _client.requestObject<StorytellerShelfDto>(
      '/api/v2/shelves',
      method: 'POST',
      data: _toPayload(shelf),
      fromJson: StorytellerShelfDto.fromJson,
      noCache: true,
    );

    final mapped = _mapShelf(json);
    if (mapped == null) {
      throw const BackendServerException('Storyteller create shelf response missing uuid');
    }

    clearCache();
    return mapped;
  }

  @override
  Future<DynamicShelf> updateShelf(DynamicShelf shelf) async {
    final json = await _client.requestObject<StorytellerShelfDto>(
      '/api/v2/shelves/${Uri.encodeComponent(shelf.id)}',
      method: 'PUT',
      data: _toPayload(shelf),
      fromJson: StorytellerShelfDto.fromJson,
      noCache: true,
    );

    final mapped = _mapShelf(json);
    if (mapped == null) {
      throw const BackendServerException('Storyteller update shelf response missing uuid');
    }

    clearCache();
    return mapped;
  }

  @override
  Future<void> deleteShelf(String shelfId) async {
    await _client.request<dynamic>('/api/v2/shelves/${Uri.encodeComponent(shelfId)}', method: 'DELETE', noCache: true);
    clearCache();
  }

  Map<String, dynamic> _toPayload(DynamicShelf shelf) {
    return <String, dynamic>{
      'name': shelf.name,
      if (shelf.description != null) 'description': shelf.description,
      if (shelf.filter != null) 'filter': encodeStorytellerRule(shelf.filter!),
      if (shelf.orderBy != null) 'orderBy': shelf.orderBy,
      'orderDirection': shelf.descending ? 'desc' : 'asc',
      if (shelf.limitCount != null) 'limitCount': shelf.limitCount,
      if (shelf.icon != null) 'icon': shelf.icon,
      if (shelf.color != null) 'color': shelf.color,
      if (shelf.itemIds.isNotEmpty) 'books': shelf.itemIds,
    };
  }

  DynamicShelf? _mapShelf(StorytellerShelfDto dto) {
    final id = dto.uuid;
    final name = dto.name;
    if (id == null || name == null) {
      return null;
    }

    final rules = decodeStorytellerRule(dto.filter);
    return DynamicShelf(
      id: id,
      itemIds: dto.books.map((book) => book.bookUuid).toList(growable: false),
      name: name,
      description: dto.description,
      filter: rules,
      editableRules: dto.filter == null || rules != null,
      orderBy: dto.orderBy,
      descending: dto.orderDirection != 'asc',
      limitCount: dto.limitCount,
      icon: dto.icon,
      color: dto.color,
    );
  }

  @override
  Map<RuleField, Set<RuleOperator>> get operators => storytellerOperators;

  @override
  Map<String, RuleField> get sortFields => const {
    'title': RuleField.title,
    'duration': RuleField.duration,
    'authors': RuleField.author,
    'createdAt': RuleField.added,
    'updatedAt': RuleField.modified,
    'publicationDate': RuleField.publicationDate,
    'userRating': RuleField.rating,
    'lastRead': RuleField.lastRead,
    'alignmentGrade': RuleField.alignmentGrade,
    'fileSize': RuleField.fileSize,
    'pageCount': RuleField.pageCount,
    'status': RuleField.status,
  };

  @override
  Future<({int count, List<MediaItem> items})> preview(ShelfRuleNode rules) async {
    final filter = jsonEncode(encodeStorytellerRule(rules));
    final result = await _client.requestObject<StorytellerCountDto>(
      '/api/v2/books/count',
      method: 'GET',
      noCache: true,
      queryParameters: {'filter': filter},
      fromJson: StorytellerCountDto.fromJson,
    );
    final books = await _libraries.fetchAllBookDtos(queryParameters: {'limit': 8, 'filter': filter});
    final items = books
        .map((book) => mapStorytellerBookDto(book, coverResolver: _coverResolver))
        .toList(growable: false);
    return (count: result.count, items: items);
  }

  @override
  Future<void> saveRules(DynamicShelf shelf) async {
    if (!shelf.editableRules) {
      throw const BackendUnsupportedException('Unsupported shelf rule');
    }
    if (shelf.id.isEmpty) {
      await createShelf(shelf);
      return;
    }
    final filter = shelf.filter;
    await _client.requestObject<StorytellerShelfDto>(
      '/api/v2/shelves/${Uri.encodeComponent(shelf.id)}',
      method: 'PUT',
      noCache: true,
      fromJson: StorytellerShelfDto.fromJson,
      data: {
        'filter': filter == null ? null : encodeStorytellerRule(filter),
        'orderBy': ?shelf.orderBy,
        'orderDirection': shelf.descending ? 'desc' : 'asc',
        'limitCount': shelf.limitCount,
        'icon': shelf.icon,
        'color': shelf.color,
      },
    );
  }
}
