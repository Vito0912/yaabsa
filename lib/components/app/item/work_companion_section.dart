import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yaabsa/ui/components/buttons/action_icon_button.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/app/item/external_work_companion_search_dialog.dart';
import 'package:yaabsa/components/common/backend_cover_image.dart';
import 'package:yaabsa/components/common/expressive_expandable_card.dart';
import 'package:yaabsa/provider/item/item_engagement_providers.dart';
import 'package:yaabsa/services/external_work_companion/audiosilo_meta_service.dart';
import 'package:yaabsa/util/item_formatters.dart';
import 'package:yaabsa/util/l10n.dart';

enum _CompanionTab { characters, recaps, editions }

class WorkCompanionSection extends ConsumerStatefulWidget {
  const WorkCompanionSection({super.key, required this.itemId, this.itemTitle, this.isAbridged});

  final String itemId;
  final String? itemTitle;
  final bool? isAbridged;

  @override
  ConsumerState<WorkCompanionSection> createState() => _WorkCompanionSectionState();
}

class _WorkCompanionSectionState extends ConsumerState<WorkCompanionSection> {
  bool _hideSpoilers = true;
  bool _hasExpanded = false;
  _CompanionTab? _selectedTab;

  Future<void> _openManualSearch(String? currentWorkId) async {
    await showExternalWorkCompanionSearchDialog(
      context,
      ref,
      itemId: widget.itemId,
      initialQuery: widget.itemTitle ?? '',
      currentWorkId: currentWorkId,
    );
  }

  Future<void> _dismissMatch() async {
    await ref.read(externalWorkCompanionControllerProvider.notifier).dismissMatch(itemId: widget.itemId);
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.workCompanionDismissedMessage)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final externalMode = ref.watch(externalWorkCompanionModeProvider);
    final isExternalMode = externalMode != ExternalWorkCompanionMode.off;

    if (externalMode == ExternalWorkCompanionMode.onExpand && !_hasExpanded) {
      return ExpressiveExpandableCard(
        title: l10n.workCompanionTitle,
        initiallyExpanded: false,
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        childrenCrossAxisAlignment: CrossAxisAlignment.stretch,
        onExpansionChanged: (expanded) {
          if (expanded && !_hasExpanded) {
            setState(() {
              _hasExpanded = true;
            });
          }
        },
        children: const <Widget>[],
      );
    }

    final safeAsync = ref.watch(itemWorkCompanionProvider(widget.itemId));
    final safeMetadata = safeAsync.value;
    final metadata = _hideSpoilers
        ? safeMetadata
        : ref.watch(itemWorkCompanionProvider(widget.itemId, hideSpoilers: false)).value ?? safeMetadata;

    if (externalMode == ExternalWorkCompanionMode.onExpand) {
      if (safeAsync.isLoading && metadata == null) {
        return ExpressiveExpandableCard(
          title: l10n.workCompanionTitle,
          initiallyExpanded: true,
          childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          childrenCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: const <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: YaabsaLoadingIndicator()),
            ),
          ],
        );
      }

      final hasContent =
          metadata != null &&
          (metadata.matched ||
              metadata.characters.isNotEmpty ||
              metadata.recaps.isNotEmpty ||
              metadata.recapSummary != null ||
              metadata.previousWorks.isNotEmpty ||
              metadata.alternateRecordings.isNotEmpty);
      if (!hasContent) {
        return ExpressiveExpandableCard(
          title: l10n.workCompanionTitle,
          initiallyExpanded: true,
          childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          childrenCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.workCompanionNoMatchFound,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.manage_search_rounded),
                label: Text(l10n.workCompanionSearchManually),
                onPressed: () => _openManualSearch(null),
              ),
            ),
          ],
        );
      }
    }

    if (metadata == null) {
      return const SizedBox.shrink();
    }

    final hasEditions = metadata.alternateRecordings.isNotEmpty;
    final hasRecaps = metadata.recaps.isNotEmpty || metadata.recapSummary != null || metadata.previousWorks.isNotEmpty;
    if (!metadata.matched && metadata.characters.isEmpty && !hasRecaps && !hasEditions) {
      return const SizedBox.shrink();
    }

    final characters = metadata.characters;
    final selectedTab = _selectedTab;
    final effectiveTab =
        selectedTab ?? (characters.isEmpty && hasRecaps ? _CompanionTab.recaps : _CompanionTab.characters);
    final tab = effectiveTab == _CompanionTab.editions && !hasEditions ? _CompanionTab.characters : effectiveTab;

    return ExpressiveExpandableCard(
      title: l10n.workCompanionTitle,
      initiallyExpanded: externalMode == ExternalWorkCompanionMode.onExpand && _hasExpanded,
      childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      childrenCrossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final (value, label) in [
                    (_CompanionTab.characters, l10n.workCompanionCharactersTab),
                    (_CompanionTab.recaps, l10n.workCompanionRecapsTab),
                    if (hasEditions) (_CompanionTab.editions, l10n.workCompanionEditionsTab),
                  ])
                    ChoiceChip(
                      label: Text(label),
                      selected: tab == value,
                      onSelected: (_) {
                        setState(() {
                          _selectedTab = value;
                        });
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (isExternalMode) ...[
              YaabsaActionIconButton(
                icon: Icons.manage_search_rounded,
                tooltip: l10n.workCompanionChangeMatch,
                variant: YaabsaActionButtonVariant.filledTonal,
                shape: YaabsaActionButtonShape.rounded,
                onPressed: () => _openManualSearch(metadata.workId),
              ),
              const SizedBox(width: 4),
              YaabsaActionIconButton(
                icon: Icons.link_off_rounded,
                tooltip: l10n.workCompanionNotThisBook,
                variant: YaabsaActionButtonVariant.filledTonal,
                shape: YaabsaActionButtonShape.rounded,
                onPressed: _dismissMatch,
              ),
              const SizedBox(width: 4),
            ],
            YaabsaActionIconButton(
              icon: _hideSpoilers ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              tooltip: _hideSpoilers ? l10n.workCompanionShowSpoilers : l10n.workCompanionHideSpoilers,
              variant: _hideSpoilers ? YaabsaActionButtonVariant.filled : YaabsaActionButtonVariant.filledTonal,
              shape: YaabsaActionButtonShape.rounded,
              onPressed: () {
                setState(() {
                  _hideSpoilers = !_hideSpoilers;
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (tab == _CompanionTab.characters)
          _CharactersList(characters: characters)
        else if (tab == _CompanionTab.recaps)
          _RecapsList(key: ValueKey(_hideSpoilers), metadata: metadata)
        else ...[
          if (widget.isAbridged == true) Text(l10n.fieldAbridged, style: Theme.of(context).textTheme.labelMedium),
          _EditionsList(recordings: metadata.alternateRecordings),
        ],
      ],
    );
  }
}

class _CharactersList extends StatelessWidget {
  const _CharactersList({required this.characters});

  final List<WorkCharacter> characters;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (characters.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          l10n.workCompanionNoCharacters,
          style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < characters.length; index++) ...[
          if (index > 0) const Divider(height: 1),
          _CharacterDetails(character: characters[index]),
        ],
      ],
    );
  }
}

class _CharacterDetails extends StatelessWidget {
  const _CharacterDetails({required this.character});

  final WorkCharacter character;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final role = character.role?.trim();
    final chapter = character.revealChapter;
    final description = character.description?.trim();
    final l10n = context.l10n;
    final detailStyle = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final roleIcon = switch (role?.toLowerCase()) {
      'protagonist' => Icons.star_outline_rounded,
      'antagonist' => Icons.bolt_outlined,
      'supporting' => Icons.group_outlined,
      'minor' => Icons.person_outline_rounded,
      _ => null,
    };
    final details = [
      if (role != null && role.isNotEmpty && roleIcon == null) Text(role, style: detailStyle),
      if (chapter != null && chapter > 1) Text(l10n.fieldChapterNumber(chapter), style: detailStyle),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(character.name, style: theme.textTheme.titleSmall),
              if (roleIcon != null && role != null)
                Tooltip(
                  message: role,
                  child: Icon(roleIcon, size: 16, color: theme.colorScheme.onSurfaceVariant),
                ),
              ...details,
            ],
          ),
          if (character.aliases.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(character.aliases.join(' · '), style: detailStyle?.copyWith(fontStyle: FontStyle.italic)),
          ],
          if (description != null && description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(description, style: theme.textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}

class _RecapsList extends StatelessWidget {
  const _RecapsList({super.key, required this.metadata});

  final WorkCompanionMetadata metadata;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final summary = metadata.recapSummary;
    final inShort = summary?.inShort?.trim();
    final ending = summary?.ending?.trim();
    final hasInShort = inShort != null && inShort.isNotEmpty;
    final hasEnding = ending != null && ending.isNotEmpty;
    final previousBooks = metadata.previousWorks.where((work) => work.recapSummary?.inShort != null).toList();
    final hasPrevious = previousBooks.isNotEmpty;

    if (!hasInShort && !hasEnding && metadata.recaps.isEmpty && !hasPrevious) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          l10n.workCompanionNoRecaps,
          style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < metadata.recaps.length; index++) ...[
          if (index > 0) const Divider(height: 1),
          _buildChapterRecap(context, metadata.recaps[index]),
        ],
        if (hasInShort)
          _CompanionRecapRow(
            title: l10n.workCompanionWholeBookSummary,
            children: [Text(inShort, style: theme.textTheme.bodyMedium)],
          ),
        if (hasEnding)
          _CompanionRecapRow(
            title: l10n.workCompanionRevealEnding,
            children: [Text(ending, style: theme.textTheme.bodyMedium)],
          ),
        if (hasPrevious) ...[
          const SizedBox(height: 8),
          Text(l10n.workCompanionPreviousBooks, style: theme.textTheme.titleSmall),
          const SizedBox(height: 6),
          for (final previous in previousBooks)
            if (previous.recapSummary?.inShort case final summary?)
              _CompanionRecapRow(
                key: ValueKey((previous.workId, previous.title)),
                title: previous.title ?? l10n.workCompanionWholeBookSummary,
                children: [
                  Text(summary, style: theme.textTheme.bodyMedium),
                  if (previous.recapSummary?.ending case final previousEnding?)
                    _CompanionRecapRow(
                      title: l10n.workCompanionRevealEnding,
                      children: [Text(previousEnding, style: theme.textTheme.bodyMedium)],
                    ),
                ],
              ),
        ],
      ],
    );
  }

  Widget _buildChapterRecap(BuildContext context, WorkRecap recap) {
    final l10n = context.l10n;
    final chapter = recap.throughChapter;
    final title = chapter != null ? l10n.workCompanionThroughChapter(chapter) : l10n.workCompanionRecapsTab;

    return _CompanionRecapRow(
      title: title,
      children: [Text(recap.text.trim(), style: Theme.of(context).textTheme.bodyMedium)],
    );
  }
}

class _CompanionRecapRow extends StatelessWidget {
  const _CompanionRecapRow({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(title),
      childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}

class _EditionsList extends StatelessWidget {
  const _EditionsList({required this.recordings});

  final List<AlternateRecording> recordings;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < recordings.length; index++) ...[
          if (index > 0) const Divider(height: 1),
          _EditionRow(recording: recordings[index]),
        ],
      ],
    );
  }
}

class _EditionRow extends StatelessWidget {
  const _EditionRow({required this.recording});

  final AlternateRecording recording;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final narrator = recording.narrator?.trim();
    final duration = recording.durationSeconds;
    final details = [
      if (narrator != null && narrator.isNotEmpty) narrator,
      if (duration != null && duration > 0) formatDurationLong(Duration(seconds: duration.round())),
      if (recording.isAbridged == true) l10n.fieldAbridged,
    ];

    return ListTile(
      leading: SizedBox.square(
        dimension: 48,
        child: BackendCoverImage(
          cover: recording.cover,
          cacheKey: 'edition_${recording.itemId}',
          requestWidth: 120,
          borderRadius: 8,
        ),
      ),
      title: Text(recording.title),
      subtitle: details.isEmpty ? null : Text(details.join(' · ')),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => context.push('/item/${recording.itemId}'),
    );
  }
}
