import 'package:backend_core/backend_core.dart' show BookField;
import 'package:material_ui/material_ui.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_data.dart';
import 'package:backend_abs/api/library/filter_data/library_filter_named_entity.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/components/app/item/editor/library_item_description_controller.dart';
import 'package:yaabsa/components/app/item/editor/library_item_description_field.dart';
import 'package:yaabsa/components/app/item/editor/library_item_edit_models.dart';
import 'package:yaabsa/components/app/item/editor/library_item_editor_field_container.dart';
import 'package:yaabsa/components/app/item/editor/library_item_editor_inputs.dart';
import 'package:yaabsa/components/common/inputs/string_chip_list_input.dart';
import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';

class LibraryItemEditorForm extends StatefulWidget {
  const LibraryItemEditorForm({
    super.key,
    required this.item,
    required this.isSaving,
    this.onSave,
    this.bookFields,
    this.onSaveFields,
    this.filterData,
    this.onClose,
  }) : assert((onSave != null && bookFields == null) || (onSaveFields != null && bookFields != null));
  final Map<BookField, String>? bookFields;
  final Future<bool> Function(Map<BookField, String>)? onSaveFields;
  final LibraryItem item;
  final bool isSaving;
  final LibraryFilterData? filterData;
  final Future<void> Function(LibraryItemEditorDiff diff)? onSave;
  final VoidCallback? onClose;

  @override
  State<LibraryItemEditorForm> createState() => _LibraryItemEditorFormState();
}

class _LibraryItemEditorFormState extends State<LibraryItemEditorForm> {
  final _publicationDate = TextEditingController();
  final _pageCount = TextEditingController();
  late final TextEditingController _titleController;
  late final TextEditingController _subtitleController;
  late final TextEditingController _podcastAuthorController;
  late final TextEditingController _publishedYearController;
  late final TextEditingController _publisherController;
  late final TextEditingController _isbnController;
  late final TextEditingController _asinController;
  late final TextEditingController _languageController;
  late final TextEditingController _releaseDateController;
  late final TextEditingController _feedUrlController;
  late final TextEditingController _itunesIdController;
  late String _podcastTypeValue;

  late LibraryItemDescriptionController _descriptionController;

  late LibraryItemEditorDraft _initialDraft;

  List<LibraryItemEditorNamedEntity> _authors = const <LibraryItemEditorNamedEntity>[];
  List<String> _narrators = const <String>[];
  List<LibraryItemEditorSeriesEntry> _series = const <LibraryItemEditorSeriesEntry>[];
  List<String> _genres = const <String>[];
  List<String> _tags = const <String>[];
  final Map<String, String> _pendingSeriesSequences = <String, String>{};
  bool _explicit = false;
  bool _abridged = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _subtitleController = TextEditingController();
    _podcastAuthorController = TextEditingController();
    _publishedYearController = TextEditingController();
    _publisherController = TextEditingController();
    _isbnController = TextEditingController();
    _asinController = TextEditingController();
    _languageController = TextEditingController();
    _releaseDateController = TextEditingController();
    _feedUrlController = TextEditingController();
    _itunesIdController = TextEditingController();
    _podcastTypeValue = 'episodic';

    _descriptionController = LibraryItemDescriptionController('');
    _loadItem(widget.item);
  }

  @override
  void didUpdateWidget(covariant LibraryItemEditorForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id) {
      _loadItem(widget.item);
    }
  }

  @override
  void dispose() {
    _publicationDate.dispose();
    _pageCount.dispose();
    _titleController.dispose();
    _subtitleController.dispose();
    _podcastAuthorController.dispose();
    _publishedYearController.dispose();
    _publisherController.dispose();
    _isbnController.dispose();
    _asinController.dispose();
    _languageController.dispose();
    _releaseDateController.dispose();
    _feedUrlController.dispose();
    _itunesIdController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _loadItem(LibraryItem item) {
    var draft = LibraryItemEditorDraft.fromLibraryItem(item);
    final fields = widget.bookFields;
    if (fields != null) {
      final tags = fields[BookField.tags] ?? '';
      draft = draft.copyWith(
        title: fields[BookField.title],
        subtitle: fields[BookField.subtitle],
        language: fields[BookField.language],
        descriptionHtml: fields[BookField.description],
        releaseDate: _normalizeIsoDate(fields[BookField.releaseDate]),
        tags: tags.isEmpty ? [] : tags.split('\n'),
      );
      _publicationDate.text = _normalizeIsoDate(fields[BookField.publicationDate]);
      _pageCount.text = fields[BookField.pageCount] ?? '';
    }
    _descriptionController.dispose();
    _descriptionController = LibraryItemDescriptionController(draft.descriptionHtml);

    _initialDraft = draft;

    _titleController.text = draft.title;
    _subtitleController.text = draft.subtitle;
    _podcastAuthorController.text = draft.podcastAuthor;
    _publishedYearController.text = draft.publishedYear;
    _publisherController.text = draft.publisher;
    _isbnController.text = draft.isbn;
    _asinController.text = draft.asin;
    _languageController.text = draft.language;
    _releaseDateController.text = draft.releaseDate;
    _feedUrlController.text = draft.feedUrl;
    _itunesIdController.text = draft.itunesId;
    _podcastTypeValue = _normalizedPodcastTypeValue(draft.podcastType);

    _authors = List<LibraryItemEditorNamedEntity>.from(draft.authors);
    _narrators = List<String>.from(draft.narrators);
    _series = List<LibraryItemEditorSeriesEntry>.from(draft.series);
    _genres = List<String>.from(draft.genres);
    _tags = List<String>.from(draft.tags);
    _explicit = draft.explicit;
    _abridged = draft.abridged;

    if (mounted) {
      setState(() {});
    }
  }

  LibraryItemEditorDraft _currentDraft() {
    return _initialDraft.copyWith(
      title: _titleController.text,
      subtitle: _subtitleController.text,
      authors: _authors,
      podcastAuthor: _podcastAuthorController.text,
      narrators: _narrators,
      series: _series,
      genres: _genres,
      tags: _tags,
      publishedYear: _publishedYearController.text,
      publisher: _publisherController.text,
      descriptionHtml: _descriptionController.html,
      isbn: _isbnController.text,
      asin: _asinController.text,
      language: _languageController.text,
      explicit: _explicit,
      abridged: _abridged,
      releaseDate: _releaseDateController.text,
      feedUrl: _feedUrlController.text,
      itunesId: _itunesIdController.text,
      podcastType: _podcastTypeValue,
    );
  }

  Future<void> _submitFields(Map<BookField, String> fields, bool pop) async {
    final values = {
      BookField.title: _titleController.text,
      BookField.subtitle: _subtitleController.text,
      BookField.language: _languageController.text,
      BookField.description: _descriptionController.html,
      BookField.releaseDate: _releaseDateController.text,
      BookField.publicationDate: _publicationDate.text,
      BookField.pageCount: _pageCount.text,
      BookField.tags: _tags.join('\n'),
    };
    final changes = <BookField, String>{};
    for (final entry in fields.entries) {
      final updated = values[entry.key]!;
      if (updated == entry.value) {
        continue;
      }
      final text = updated.trim();
      final valid = switch (entry.key) {
        BookField.title => text.isNotEmpty,
        BookField.pageCount => text.isEmpty || (int.tryParse(text) ?? 0) > 0,
        BookField.publicationDate || BookField.releaseDate => text.isEmpty || _isValidIsoDate(text),
        _ => true,
      };
      if (!valid) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.toolsInvalid)));
        return;
      }
      changes[entry.key] = updated;
    }
    if (changes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusNoChangesToSave)));
      return;
    }
    final saved = await widget.onSaveFields!(Map.unmodifiable(changes));
    if (saved && mounted && pop) {
      widget.onClose?.call();
    }
  }

  Future<void> _submit({bool pop = false}) async {
    final fields = widget.bookFields;
    if (fields != null) {
      await _submitFields(fields, pop);
      return;
    }

    if (_initialDraft.isPodcast) {
      final releaseDate = _releaseDateController.text.trim();
      if (releaseDate.isNotEmpty && !_isValidIsoDate(releaseDate)) {
        if (!mounted) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.validationReleaseDateFormat)));
        return;
      }

      final feedUrl = _feedUrlController.text.trim();
      if (feedUrl.isNotEmpty && !_isValidHttpUrl(feedUrl)) {
        if (!mounted) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.validationFeedUrl)));
        return;
      }
    }

    final currentDraft = _currentDraft();
    final diff = buildLibraryItemEditorDiff(
      initial: _initialDraft,
      current: currentDraft,
      descriptionChanged: currentDraft.descriptionHtml != _initialDraft.descriptionHtml,
    );

    if (!diff.hasChanges) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.statusNoChangesToSave)));
      return;
    }

    await widget.onSave!(diff);
    if (pop && mounted) {
      widget.onClose?.call();
    }
  }

  bool _isValidIsoDate(String value) {
    final datePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!datePattern.hasMatch(value)) {
      return false;
    }

    final parsed = DateTime.tryParse(value);
    if (parsed == null) {
      return false;
    }

    final normalized =
        '${parsed.year.toString().padLeft(4, '0')}-${parsed.month.toString().padLeft(2, '0')}-${parsed.day.toString().padLeft(2, '0')}';
    return normalized == value;
  }

  bool _isValidHttpUrl(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null) {
      return false;
    }

    final hasValidScheme = uri.scheme == 'http' || uri.scheme == 'https';
    return hasValidScheme && uri.host.trim().isNotEmpty;
  }

  String _normalizedPodcastTypeValue(String value) {
    final normalized = value.trim().toLowerCase();
    if (normalized == 'serial') {
      return 'serial';
    }
    return 'episodic';
  }

  String _sanitizeSeriesSequence(String value) => value.replaceAll(RegExp(r'\s+'), '');

  Future<String?> _promptSeriesSequence({String initialValue = ''}) async {
    if (!mounted) {
      return null;
    }

    final controller = TextEditingController(text: initialValue);
    try {
      final value = await showDialog<String>(
        context: context,
        builder: (dialogContext) {
          var completed = false;

          void complete(String value) {
            if (completed) {
              return;
            }
            completed = true;

            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!dialogContext.mounted) {
                return;
              }
              Navigator.of(dialogContext).pop(_sanitizeSeriesSequence(value));
            });
          }

          return AlertDialog(
            title: Text(context.l10n.fieldSeriesNumber),
            content: StyledTextField(
              controller: controller,
              autofocus: true,
              textInputAction: TextInputAction.done,
              onSubmitted: complete,
              label: context.l10n.fieldSequence,
              hintText: context.l10n.hintSeriesSequence,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  complete(initialValue);
                },
                child: Text(context.l10n.actionSkip),
              ),
              FilledButton(
                onPressed: () {
                  complete(controller.text);
                },
                child: Text(context.l10n.actionSave),
              ),
            ],
          );
        },
      );

      return value;
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.errorSeriesSequencePromptUnavailable)));
      }
      return null;
    } finally {
      controller.dispose();
    }
  }

  Future<String?> _prepareSeriesValue(String value, List<String> currentValues) async {
    final normalizedName = value.trim();
    if (normalizedName.isEmpty) {
      return null;
    }

    final sequence = await _promptSeriesSequence();
    if (!mounted || sequence == null) {
      return null;
    }

    _pendingSeriesSequences[normalizedName.toLowerCase()] = sequence;
    return normalizedName;
  }

  String _seriesChipLabel(String seriesName) {
    final normalizedName = seriesName.trim().toLowerCase();
    for (final entry in _series) {
      if (entry.name.toLowerCase() != normalizedName) {
        continue;
      }

      final sequence = entry.sequence.trim();
      return sequence.isEmpty ? entry.name : '${entry.name} #$sequence';
    }

    return seriesName;
  }

  void _updateAuthorsFromNames(List<String> nextNames, List<LibraryFilterNamedEntity> suggestions) {
    final existingByLower = <String, LibraryItemEditorNamedEntity>{
      for (final entry in _authors) entry.name.toLowerCase(): entry,
    };
    final suggestionByLower = <String, LibraryFilterNamedEntity>{
      for (final entry in suggestions) entry.name.toLowerCase(): entry,
    };

    final nextAuthors = nextNames
        .map((rawName) => rawName.trim())
        .where((name) => name.isNotEmpty)
        .map((name) {
          final lowerName = name.toLowerCase();
          final existing = existingByLower[lowerName];
          if (existing != null) {
            return existing;
          }

          final matchedSuggestion = suggestionByLower[lowerName];
          if (matchedSuggestion != null) {
            return LibraryItemEditorNamedEntity(id: matchedSuggestion.id, name: matchedSuggestion.name);
          }

          return LibraryItemEditorNamedEntity(id: name, name: name);
        })
        .toList(growable: false);

    setState(() {
      _authors = nextAuthors;
    });
  }

  void _updateSeriesFromNames(List<String> nextNames, List<LibraryFilterNamedEntity> suggestions) {
    final existingByLower = <String, LibraryItemEditorSeriesEntry>{
      for (final entry in _series) entry.name.toLowerCase(): entry,
    };
    final suggestionByLower = <String, LibraryFilterNamedEntity>{
      for (final entry in suggestions) entry.name.toLowerCase(): entry,
    };

    final nextSeries = nextNames
        .map((rawName) => rawName.trim())
        .where((name) => name.isNotEmpty)
        .map((name) {
          final lowerName = name.toLowerCase();
          final existing = existingByLower[lowerName];
          if (existing != null) {
            return existing;
          }

          final matchedSuggestion = suggestionByLower[lowerName];
          final pendingSequence = _pendingSeriesSequences.remove(lowerName) ?? '';
          return LibraryItemEditorSeriesEntry(
            id: matchedSuggestion != null && matchedSuggestion.id.trim().isNotEmpty ? matchedSuggestion.id : name,
            name: name,
            sequence: pendingSequence,
          );
        })
        .toList(growable: false);

    setState(() {
      _series = nextSeries;
    });
  }

  Future<void> _editSeriesSequenceByName(String seriesName) async {
    final normalizedName = seriesName.trim().toLowerCase();
    final index = _series.indexWhere((entry) => entry.name.toLowerCase() == normalizedName);
    if (index < 0) {
      return;
    }

    final current = _series[index];
    final updated = await _promptSeriesSequence(initialValue: current.sequence);
    if (!mounted || updated == null) {
      return;
    }

    setState(() {
      final next = List<LibraryItemEditorSeriesEntry>.from(_series);
      next[index] = current.copyWith(sequence: updated);
      _series = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filterData = widget.filterData;
    final isPodcast = _initialDraft.isPodcast;

    final authorsSuggestions = filterData?.authors ?? const [];
    final seriesSuggestions = filterData?.series ?? const [];
    final genresSuggestions = filterData?.genres ?? const <String>[];
    final tagsSuggestions = filterData?.tags ?? const <String>[];
    final narratorsSuggestions = filterData?.narrators ?? const <String>[];
    final languageSuggestions = filterData?.languages ?? const <String>[];
    final publisherSuggestions = filterData?.publishers ?? const <String>[];

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
            children: [
              _buildCoreMetadataSection(
                context,
                isPodcast: isPodcast,
                languageSuggestions: languageSuggestions,
                publisherSuggestions: publisherSuggestions,
              ),
              const SizedBox(height: 12),
              Divider(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5), height: 1),
              const SizedBox(height: 12),
              if (_supports(BookField.tags))
                _buildPeopleAndTaxonomySection(
                  context,
                  isPodcast: isPodcast,
                  authorsSuggestions: authorsSuggestions,
                  narratorsSuggestions: narratorsSuggestions,
                  seriesSuggestions: seriesSuggestions,
                  genresSuggestions: genresSuggestions,
                  tagsSuggestions: tagsSuggestions,
                ),
              const SizedBox(height: 12),
              Divider(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5), height: 1),
              const SizedBox(height: 12),
              if (_supports(BookField.description)) _buildDescriptionSection(context),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: widget.isSaving ? null : widget.onClose,
                icon: const Icon(Icons.close_rounded),
                label: Text(context.l10n.actionClose),
              ),
              const Spacer(),
              FilledButton.tonalIcon(
                onPressed: widget.isSaving ? null : _submit,
                icon: widget.isSaving
                    ? const SizedBox(width: 16, height: 16, child: YaabsaCircularProgressIndicator(strokeWidth: 2.2))
                    : const Icon(Icons.save_outlined),
                label: Text(widget.isSaving ? context.l10n.statusSaving : context.l10n.actionSave),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: widget.isSaving ? null : () => _submit(pop: true),
                icon: widget.isSaving
                    ? const SizedBox(width: 16, height: 16, child: YaabsaCircularProgressIndicator(strokeWidth: 2.2))
                    : const Icon(Icons.save_rounded),
                label: Text(widget.isSaving ? context.l10n.statusSaving : context.l10n.actionSaveAndClose),
              ),
            ],
          ),
        ),
      ],
    );
  }

  bool _supports(BookField field) => widget.bookFields?.containsKey(field) ?? true;

  String _normalizeIsoDate(String? raw) {
    final trimmed = (raw ?? '').trim();
    final match = RegExp(r'^(\d{4}-\d{2}-\d{2})').firstMatch(trimmed);
    return match != null ? match.group(1)! : trimmed;
  }

  Future<void> _pickDate(TextEditingController controller) async {
    final now = DateTime.now();
    final parsed = DateTime.tryParse(_normalizeIsoDate(controller.text));
    final initialDate = parsed ?? now;
    final selected = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1000),
      lastDate: DateTime(now.year + 25),
    );
    if (!mounted || selected == null) {
      return;
    }

    final year = selected.year.toString().padLeft(4, '0');
    final month = selected.month.toString().padLeft(2, '0');
    final day = selected.day.toString().padLeft(2, '0');
    controller.text = '$year-$month-$day';
  }

  Widget _buildCoreMetadataSection(
    BuildContext context, {
    required bool isPodcast,
    required List<String> languageSuggestions,
    required List<String> publisherSuggestions,
  }) {
    final fields = <Widget>[
      if (_supports(BookField.title)) StyledTextField(label: context.l10n.fieldTitle, controller: _titleController),
      if (!isPodcast && _supports(BookField.subtitle))
        StyledTextField(label: context.l10n.fieldSubtitle, controller: _subtitleController),
      if (isPodcast) StyledTextField(label: context.l10n.fieldAuthor, controller: _podcastAuthorController),
      if (!isPodcast && widget.bookFields == null)
        StyledTextField(
          label: context.l10n.fieldPublishedYear,
          controller: _publishedYearController,
          keyboardType: TextInputType.number,
        ),
      if (!isPodcast && widget.bookFields == null)
        StyledTextField(
          label: context.l10n.fieldPublisher,
          controller: _publisherController,
          hintText: publisherSuggestions.isEmpty ? null : publisherSuggestions.first,
        ),
      if (widget.bookFields?.containsKey(BookField.publicationDate) == true)
        StyledTextField(
          label: context.l10n.toolsPublicationDate,
          controller: _publicationDate,
          hintText: context.l10n.dateFormatIso,
          suffixIcon: IconButton(
            tooltip: context.l10n.toolsPublicationDate,
            icon: const Icon(Icons.calendar_today_outlined, size: 18),
            onPressed: widget.isSaving ? null : () => _pickDate(_publicationDate),
          ),
        ),
      if (widget.bookFields?.containsKey(BookField.pageCount) == true)
        StyledTextField(label: context.l10n.toolsPageCount, controller: _pageCount, keyboardType: TextInputType.number),
      if (isPodcast || widget.bookFields?.containsKey(BookField.releaseDate) == true)
        StyledTextField(
          label: context.l10n.fieldReleaseDate,
          controller: _releaseDateController,
          hintText: context.l10n.dateFormatIso,
          suffixIcon: IconButton(
            tooltip: context.l10n.fieldReleaseDate,
            icon: const Icon(Icons.calendar_today_outlined, size: 18),
            onPressed: widget.isSaving ? null : () => _pickDate(_releaseDateController),
          ),
        ),
      if (_supports(BookField.language))
        StyledTextField(
          label: context.l10n.fieldLanguage,
          controller: _languageController,
          hintText: languageSuggestions.isEmpty ? null : languageSuggestions.first,
        ),
      if (!isPodcast && widget.bookFields == null)
        StyledTextField(label: context.l10n.fieldIsbn, controller: _isbnController),
      if (!isPodcast && widget.bookFields == null)
        StyledTextField(label: context.l10n.fieldAsin, controller: _asinController),
      if (isPodcast)
        StyledTextField(
          label: context.l10n.fieldFeedUrl,
          controller: _feedUrlController,
          hintText: context.l10n.hintPodcastFeedUrlExample,
        ),
      if (isPodcast) StyledTextField(label: context.l10n.fieldItunesId, controller: _itunesIdController),
      if (isPodcast)
        LibraryItemEditorPodcastTypeField(
          value: _podcastTypeValue,
          onChanged: (value) {
            setState(() {
              _podcastTypeValue = value;
            });
          },
        ),
      if (widget.bookFields == null)
        _MetadataFlagsField(
          explicit: _explicit,
          abridged: _abridged,
          showAbridged: !isPodcast,
          onExplicitChanged: (value) {
            setState(() {
              _explicit = value;
            });
          },
          onAbridgedChanged: (value) {
            setState(() {
              _abridged = value;
            });
          },
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.headingMetadata, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 15)),
        const SizedBox(height: 12),
        _ResponsiveEditorFields(children: fields),
      ],
    );
  }

  Widget _buildPeopleAndTaxonomySection(
    BuildContext context, {
    required bool isPodcast,
    required List<LibraryFilterNamedEntity> authorsSuggestions,
    required List<String> narratorsSuggestions,
    required List<LibraryFilterNamedEntity> seriesSuggestions,
    required List<String> genresSuggestions,
    required List<String> tagsSuggestions,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isPodcast && widget.bookFields == null)
          _ResponsiveEditorFields(
            children: [
              StringChipListInput(
                label: context.l10n.fieldAuthors,
                values: _authors.map((entry) => entry.name).toList(growable: false),
                suggestions: authorsSuggestions.map((entry) => entry.name).toList(growable: false),
                onChanged: (next) => _updateAuthorsFromNames(next, authorsSuggestions),
              ),
              StringChipListInput(
                label: context.l10n.fieldNarrators,
                values: _narrators,
                suggestions: narratorsSuggestions,
                onChanged: (next) {
                  setState(() {
                    _narrators = next;
                  });
                },
              ),
            ],
          ),
        if (!isPodcast && widget.bookFields == null) const SizedBox(height: 6),
        if (widget.bookFields != null)
          StringChipListInput(
            label: context.l10n.fieldTags,
            values: _tags,
            suggestions: tagsSuggestions,
            onChanged: (next) {
              setState(() {
                _tags = next;
              });
            },
          )
        else
          _ResponsiveEditorFields(
            children: [
              if (!isPodcast)
                StringChipListInput(
                  label: context.l10n.fieldSeries,
                  values: _series.map((entry) => entry.name).toList(growable: false),
                  suggestions: seriesSuggestions.map((entry) => entry.name).toList(growable: false),
                  hintText: context.l10n.hintAddSeries,
                  chipLabelBuilder: _seriesChipLabel,
                  onChipTap: _editSeriesSequenceByName,
                  onTryAdd: _prepareSeriesValue,
                  onChanged: (next) => _updateSeriesFromNames(next, seriesSuggestions),
                ),
              StringChipListInput(
                label: context.l10n.fieldGenres,
                values: _genres,
                suggestions: genresSuggestions,
                onChanged: (next) {
                  setState(() {
                    _genres = next;
                  });
                },
              ),
              StringChipListInput(
                label: context.l10n.fieldTags,
                values: _tags,
                suggestions: tagsSuggestions,
                onChanged: (next) {
                  setState(() {
                    _tags = next;
                  });
                },
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildDescriptionSection(BuildContext context) {
    return LibraryItemDescriptionField(
      controller: _descriptionController,
      editorHeight: context.isDesktop ? 250 : 200,
      enabled: !widget.isSaving,
    );
  }
}

class _ResponsiveEditorFields extends StatelessWidget {
  const _ResponsiveEditorFields({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final twoColumns = constraints.maxWidth >= 720;
        final width = twoColumns ? (constraints.maxWidth - 8) / 2 : constraints.maxWidth;

        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final child in children) SizedBox(width: width, child: child)],
        );
      },
    );
  }
}

class _MetadataFlagsField extends StatelessWidget {
  const _MetadataFlagsField({
    required this.explicit,
    required this.abridged,
    required this.showAbridged,
    required this.onExplicitChanged,
    required this.onAbridgedChanged,
  });

  final bool explicit;
  final bool abridged;
  final bool showAbridged;
  final ValueChanged<bool> onExplicitChanged;
  final ValueChanged<bool> onAbridgedChanged;

  @override
  Widget build(BuildContext context) {
    return LibraryItemEditorFieldContainer(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Wrap(
        spacing: 12,
        runSpacing: 4,
        children: [
          _InlineSwitchField(label: context.l10n.fieldExplicit, value: explicit, onChanged: onExplicitChanged),
          if (showAbridged)
            _InlineSwitchField(label: context.l10n.fieldAbridged, value: abridged, onChanged: onAbridgedChanged),
        ],
      ),
    );
  }
}

class _InlineSwitchField extends StatelessWidget {
  const _InlineSwitchField({required this.label, required this.value, required this.onChanged});

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switch.adaptive(value: value, onChanged: onChanged),
            const SizedBox(width: 4),
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}
