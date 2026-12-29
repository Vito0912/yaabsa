class HomeLayoutSection {
  const HomeLayoutSection({
    required this.id,
    required this.kind,
    this.name,
    this.shelfId,
    required this.enabled,
    required this.position,
  });

  final String id;
  final String kind;
  final String? name;
  final String? shelfId;
  final bool enabled;
  final int position;
}

class SidebarLayoutItem {
  const SidebarLayoutItem({
    required this.id,
    required this.kind,
    this.builtinKey,
    this.name,
    required this.hidden,
    required this.position,
  });

  final String id;
  final String kind;
  final String? builtinKey;
  final String? name;
  final bool hidden;
  final int position;
}

class SidebarLayoutSection {
  const SidebarLayoutSection({
    required this.id,
    required this.name,
    required this.kind,
    required this.hidden,
    required this.position,
    this.items = const <SidebarLayoutItem>[],
  });

  final String id;
  final String name;
  final String kind;
  final bool hidden;
  final int position;
  final List<SidebarLayoutItem> items;
}

abstract interface class BackendLayoutSyncService {
  Future<List<HomeLayoutSection>> listHomeSections();

  Future<void> updateHomeSection(String sectionId, {bool? enabled, int? position});

  Future<List<SidebarLayoutSection>> listSidebarSections();

  Future<void> updateSidebarSection(String sectionId, {bool? hidden, int? position});
}
