import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/settings/reorderable_shelf_list.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class ServerLayoutSyncSection extends ConsumerWidget {
  const ServerLayoutSyncSection({
    super.key,
    required this.service,
    this.showHomeSection = true,
    this.showSidebarSection = true,
  });

  final BackendLayoutSyncService service;
  final bool showHomeSection;
  final bool showSidebarSection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _ServerLayoutSyncCard(
      service: service,
      showHomeSection: showHomeSection,
      showSidebarSection: showSidebarSection,
      onLayoutChanged: () {
        ref.invalidate(personalizedLibraryProvider);
        ref.invalidate(navigationShelvesProvider);
      },
    );
  }
}

class _ServerLayoutSyncCard extends StatefulWidget {
  const _ServerLayoutSyncCard({
    required this.service,
    required this.showHomeSection,
    required this.showSidebarSection,
    required this.onLayoutChanged,
  });

  final BackendLayoutSyncService service;
  final bool showHomeSection;
  final bool showSidebarSection;
  final VoidCallback onLayoutChanged;

  @override
  State<_ServerLayoutSyncCard> createState() => _ServerLayoutSyncCardState();
}

class _ServerLayoutSyncCardState extends State<_ServerLayoutSyncCard> {
  List<HomeLayoutSection> _homeSections = const <HomeLayoutSection>[];
  List<SidebarLayoutSection> _sidebarSections = const <SidebarLayoutSection>[];
  bool _loading = true;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(covariant _ServerLayoutSyncCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.service, widget.service) ||
        oldWidget.showHomeSection != widget.showHomeSection ||
        oldWidget.showSidebarSection != widget.showSidebarSection) {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    if (!mounted) {
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final homeSections = widget.showHomeSection
          ? await widget.service.listHomeSections()
          : const <HomeLayoutSection>[];
      final sidebarSections = widget.showSidebarSection
          ? await widget.service.listSidebarSections()
          : const <SidebarLayoutSection>[];
      if (!mounted) {
        return;
      }

      setState(() {
        _homeSections = List<HomeLayoutSection>.of(homeSections)..sort((a, b) => a.position.compareTo(b.position));
        _sidebarSections = List<SidebarLayoutSection>.of(sidebarSections)
          ..sort((a, b) => a.position.compareTo(b.position));
        _loading = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = context.l10n.toolsFailed;
        _loading = false;
      });
    }
  }

  Future<void> _toggleHomeSection(String sectionId, bool enabled) async {
    if (_busy) {
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await widget.service.updateHomeSection(sectionId, enabled: enabled);
      if (!mounted) {
        return;
      }

      setState(() {
        _homeSections = _homeSections
            .map((entry) {
              if (entry.id != sectionId) {
                return entry;
              }

              return HomeLayoutSection(
                id: entry.id,
                kind: entry.kind,
                name: entry.name,
                shelfId: entry.shelfId,
                enabled: enabled,
                position: entry.position,
              );
            })
            .toList(growable: false);
      });
      widget.onLayoutChanged();
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = context.l10n.toolsFailed;
      });
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _reorderHomeSections(int oldIndex, int newIndex) async {
    if (_busy || newIndex == oldIndex) {
      return;
    }

    final updated = List<HomeLayoutSection>.of(_homeSections);
    final moved = updated.removeAt(oldIndex);
    updated.insert(newIndex, moved);

    final reindexed = <HomeLayoutSection>[
      for (var i = 0; i < updated.length; i++)
        HomeLayoutSection(
          id: updated[i].id,
          kind: updated[i].kind,
          name: updated[i].name,
          shelfId: updated[i].shelfId,
          enabled: updated[i].enabled,
          position: i,
        ),
    ];

    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await Future.wait([
        for (final entry in reindexed) widget.service.updateHomeSection(entry.id, position: entry.position),
      ]);
      if (!mounted) {
        return;
      }

      setState(() {
        _homeSections = reindexed;
      });
      widget.onLayoutChanged();
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = context.l10n.toolsFailed;
      });
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _toggleSidebarSection(String sectionId, bool visible) async {
    if (_busy) {
      return;
    }

    final hidden = !visible;
    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await widget.service.updateSidebarSection(sectionId, hidden: hidden);
      if (!mounted) {
        return;
      }

      setState(() {
        _sidebarSections = _sidebarSections
            .map((entry) {
              if (entry.id != sectionId) {
                return entry;
              }

              return SidebarLayoutSection(
                id: entry.id,
                name: entry.name,
                kind: entry.kind,
                hidden: hidden,
                position: entry.position,
                items: entry.items,
              );
            })
            .toList(growable: false);
      });
      widget.onLayoutChanged();
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = context.l10n.toolsFailed;
      });
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _reorderSidebarSections(int oldIndex, int newIndex) async {
    if (_busy || newIndex == oldIndex) {
      return;
    }

    final updated = List<SidebarLayoutSection>.of(_sidebarSections);
    final moved = updated.removeAt(oldIndex);
    updated.insert(newIndex, moved);

    final reindexed = <SidebarLayoutSection>[
      for (var i = 0; i < updated.length; i++)
        SidebarLayoutSection(
          id: updated[i].id,
          name: updated[i].name,
          kind: updated[i].kind,
          hidden: updated[i].hidden,
          position: i,
          items: updated[i].items,
        ),
    ];

    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await Future.wait([
        for (final entry in reindexed) widget.service.updateSidebarSection(entry.id, position: entry.position),
      ]);
      if (!mounted) {
        return;
      }

      setState(() {
        _sidebarSections = reindexed;
      });
      widget.onLayoutChanged();
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = context.l10n.toolsFailed;
      });
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  String _homeSectionTitle(HomeLayoutSection section) {
    final name = section.name?.trim();
    if (name != null && name.isNotEmpty && name != section.kind) {
      return name;
    }

    final l = context.l10n;
    return switch (section.kind) {
      'getStarted' => l.layoutStart,
      'hero' => l.layoutHero,
      'stats' => l.layoutStats,
      'currentlyReading' => l.layoutReading,
      'recentlyAdded' => l.shelfRecentlyAdded,
      'addSection' => l.layoutAdd,
      _ => l.homeShelf,
    };
  }

  IconData _homeSectionIcon(String kind) {
    return switch (kind) {
      'getStarted' => Icons.rocket_launch_outlined,
      'hero' => Icons.auto_awesome_outlined,
      'stats' => Icons.bar_chart_rounded,
      'currentlyReading' => Icons.menu_book_outlined,
      'recentlyAdded' => Icons.schedule_rounded,
      'addSection' => Icons.add_circle_outline_rounded,
      _ => Icons.view_carousel_outlined,
    };
  }

  String _sidebarSectionTitle(SidebarLayoutSection section) {
    final name = section.name.trim();
    if (name.isNotEmpty) {
      return name;
    }

    return context.l10n.navigationSettingsTitle;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final refreshButton = IconButton(
      tooltip: l10n.actionRefresh,
      icon: const Icon(Icons.refresh_rounded),
      onPressed: _loading || _busy ? null : () => unawaited(_load()),
    );

    if (_loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(child: YaabsaCircularProgressIndicator()),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_error != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
                const SizedBox(height: 8),
                FilledButton.tonalIcon(
                  onPressed: _busy ? null : () => unawaited(_load()),
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: Text(l10n.actionRetry),
                ),
              ],
            ),
          ),
        if (_homeSections.isEmpty && _sidebarSections.isEmpty && _error == null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.statusNoPersonalizedSections,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        if (widget.showHomeSection && _homeSections.isNotEmpty)
          ReorderableShelfList(
            title: widget.showSidebarSection ? l10n.layoutServerHome : l10n.settingShelfSections,
            keyPrefix: 'server-home',
            isBusy: _busy,
            trailing: refreshButton,
            items: [
              for (final section in _homeSections)
                ReorderableShelfItem(
                  id: section.id,
                  label: _homeSectionTitle(section),
                  icon: _homeSectionIcon(section.kind),
                  isVisible: section.enabled,
                ),
            ],
            onReorder: _reorderHomeSections,
            onVisibilityChanged: (id, enabled) => unawaited(_toggleHomeSection(id, enabled)),
          ),
        if (widget.showSidebarSection && _sidebarSections.isNotEmpty)
          ReorderableShelfList(
            title: l10n.navigationSettingsTitle,
            keyPrefix: 'server-sidebar',
            isBusy: _busy,
            trailing: widget.showHomeSection && _homeSections.isNotEmpty ? null : refreshButton,
            items: [
              for (final section in _sidebarSections)
                ReorderableShelfItem(
                  id: section.id,
                  label: _sidebarSectionTitle(section),
                  icon: Icons.bookmarks_outlined,
                  isVisible: !section.hidden,
                ),
            ],
            onReorder: _reorderSidebarSections,
            onVisibilityChanged: (id, visible) => unawaited(_toggleSidebarSection(id, visible)),
          ),
      ],
    );
  }
}
