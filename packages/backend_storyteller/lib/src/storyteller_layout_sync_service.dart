import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_layout_dto.dart';

class StorytellerLayoutSyncService implements BackendLayoutSyncService {
  StorytellerLayoutSyncService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<HomeLayoutSection>> listHomeSections() async {
    final sections = await _client.requestObjectList<StorytellerHomeSectionDto>(
      '/api/v2/home/sections',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerHomeSectionDto.fromJson,
    );

    final mapped = <HomeLayoutSection>[];
    for (final dto in sections) {
      final id = dto.uuid;
      if (id == null) {
        continue;
      }

      mapped.add(
        HomeLayoutSection(
          id: id,
          kind: dto.kind,
          name: dto.name,
          shelfId: dto.shelfUuid,
          enabled: dto.enabled,
          position: dto.position,
        ),
      );
    }

    mapped.sort((a, b) => a.position.compareTo(b.position));
    return List<HomeLayoutSection>.unmodifiable(mapped);
  }

  @override
  Future<void> updateHomeSection(String sectionId, {bool? enabled, int? position}) async {
    final payload = <String, dynamic>{'enabled': ?enabled, 'position': ?position};
    if (payload.isEmpty) {
      return;
    }

    await _client.request<dynamic>(
      '/api/v2/home/sections/${Uri.encodeComponent(sectionId)}',
      method: 'PATCH',
      data: payload,
      noCache: true,
    );
  }

  @override
  Future<List<SidebarLayoutSection>> listSidebarSections() async {
    final sections = await _client.requestObjectList<StorytellerSidebarSectionDto>(
      '/api/v2/sidebar',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerSidebarSectionDto.fromJson,
    );

    final mapped = <SidebarLayoutSection>[];
    for (final dto in sections) {
      final id = dto.uuid;
      if (id == null) {
        continue;
      }

      final items = _mapSidebarItems(dto.items);
      mapped.add(
        SidebarLayoutSection(
          id: id,
          name: dto.name,
          kind: dto.kind,
          hidden: dto.hidden,
          position: dto.position,
          items: items,
        ),
      );
    }

    mapped.sort((a, b) => a.position.compareTo(b.position));
    return List<SidebarLayoutSection>.unmodifiable(mapped);
  }

  @override
  Future<void> updateSidebarSection(String sectionId, {bool? hidden, int? position}) async {
    final payload = <String, dynamic>{'hidden': ?hidden, 'position': ?position};
    if (payload.isEmpty) {
      return;
    }

    await _client.request<dynamic>(
      '/api/v2/sidebar/${Uri.encodeComponent(sectionId)}',
      method: 'PATCH',
      data: payload,
      noCache: true,
    );
  }

  List<SidebarLayoutItem> _mapSidebarItems(List<StorytellerSidebarItemDto> dtos) {
    final items = <SidebarLayoutItem>[];
    for (final dto in dtos) {
      final id = dto.uuid;
      if (id == null) {
        continue;
      }

      items.add(
        SidebarLayoutItem(
          id: id,
          kind: dto.kind,
          builtinKey: dto.builtinKey,
          name: dto.name,
          hidden: dto.hidden,
          position: dto.position,
        ),
      );
    }

    items.sort((a, b) => a.position.compareTo(b.position));
    return List<SidebarLayoutItem>.unmodifiable(items);
  }
}
