import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_book_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_status_dto.dart';

class StorytellerItemStatusService implements BackendItemStatusService {
  StorytellerItemStatusService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<ItemStatus>> listStatuses() async {
    final dtos = await _client.requestObjectList<StorytellerStatusDto>(
      '/api/v2/statuses',
      method: 'GET',
      fromJson: StorytellerStatusDto.fromJson,
      noCache: true,
    );

    return List<ItemStatus>.unmodifiable([for (final dto in dtos) ?_mapStatus(dto)]);
  }

  @override
  Future<ItemStatus?> getItemStatus(String itemId) async {
    final dto = await _client.requestObject<StorytellerBookDto>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}',
      method: 'GET',
      fromJson: StorytellerBookDto.fromJson,
      noCache: true,
    );

    final statusDto = dto.status;
    if (statusDto == null) {
      return null;
    }

    return _mapStatus(statusDto);
  }

  @override
  Future<ItemStatus> createStatus({required String name, String? label}) async {
    final body = <String, dynamic>{'name': name, 'label': ?label};
    final dto = await _client.requestObject<StorytellerStatusDto>(
      '/api/v2/statuses',
      method: 'POST',
      data: body,
      fromJson: StorytellerStatusDto.fromJson,
      noCache: true,
    );

    final id = dto.uuid ?? name;
    return ItemStatus(id: id, name: dto.name ?? name, label: dto.label ?? label, isBuiltIn: false);
  }

  @override
  Future<ItemStatus> renameStatus({required String statusId, required String name, String? label}) async {
    final body = <String, dynamic>{'name': name, 'label': ?label};
    final dto = await _client.requestObject<StorytellerStatusDto>(
      '/api/v2/statuses/${Uri.encodeComponent(statusId)}',
      method: 'PUT',
      data: body,
      fromJson: StorytellerStatusDto.fromJson,
      noCache: true,
    );

    final id = dto.uuid ?? statusId;
    return ItemStatus(id: id, name: dto.name ?? name, label: dto.label ?? label, isBuiltIn: dto.isDefault ?? false);
  }

  @override
  Future<void> deleteStatus(String statusId) async {
    await _client.request<dynamic>(
      '/api/v2/statuses/${Uri.encodeComponent(statusId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<void> setItemStatus({required String itemId, String? statusId}) async {
    await _client.request<dynamic>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}/status',
      method: 'PUT',
      data: <String, dynamic>{'status': statusId},
      noCache: true,
    );
  }

  @override
  Future<void> setItemsStatus({required List<String> itemIds, String? statusId}) async {
    for (final itemId in itemIds) {
      await setItemStatus(itemId: itemId, statusId: statusId);
    }
  }

  ItemStatus? _mapStatus(StorytellerStatusDto dto) {
    final id = dto.uuid;
    final name = dto.name;
    if (id == null || name == null) {
      return null;
    }

    return ItemStatus(id: id, name: name, label: dto.label, isBuiltIn: dto.isDefault ?? false);
  }
}
