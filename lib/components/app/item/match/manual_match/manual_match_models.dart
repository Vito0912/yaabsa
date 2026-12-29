import 'package:backend_core/backend_core.dart' show MetadataSearchMatch, SeriesReference;

typedef ManualMatchResult = MetadataSearchMatch;
typedef ManualMatchSeriesEntry = SeriesReference;

extension MatchEditorFields on MetadataSearchMatch {
  List<SeriesReference> get seriesEntries => series;
  bool get hasMeaningfulData {
    return title?.trim().isNotEmpty == true ||
        subtitle != null ||
        authors.isNotEmpty ||
        narrators.isNotEmpty ||
        description != null ||
        publisher != null ||
        publishedYear != null ||
        runtime != null ||
        seriesEntries.isNotEmpty ||
        genres.isNotEmpty ||
        tags.isNotEmpty ||
        language != null ||
        isbn != null ||
        asin != null ||
        explicit != null ||
        abridged != null ||
        coverUrl != null;
  }

  List<ManualMatchField> get availableFields {
    final fields = <ManualMatchField>[];

    if (coverUrl != null) {
      fields.add(ManualMatchField.cover);
    }
    if (title?.trim().isNotEmpty == true) {
      fields.add(ManualMatchField.title);
    }
    if (subtitle != null) {
      fields.add(ManualMatchField.subtitle);
    }
    if (authors.isNotEmpty) {
      fields.add(ManualMatchField.authors);
    }
    if (narrators.isNotEmpty) {
      fields.add(ManualMatchField.narrators);
    }
    if (description != null) {
      fields.add(ManualMatchField.description);
    }
    if (publisher != null) {
      fields.add(ManualMatchField.publisher);
    }
    if (publishedYear != null) {
      fields.add(ManualMatchField.publishedYear);
    }
    if (seriesEntries.isNotEmpty) {
      fields.add(ManualMatchField.series);
    }
    if (genres.isNotEmpty) {
      fields.add(ManualMatchField.genres);
    }
    if (tags.isNotEmpty) {
      fields.add(ManualMatchField.tags);
    }
    if (language != null) {
      fields.add(ManualMatchField.language);
    }
    if (isbn != null) {
      fields.add(ManualMatchField.isbn);
    }
    if (asin != null) {
      fields.add(ManualMatchField.asin);
    }
    if (explicit != null) {
      fields.add(ManualMatchField.explicit);
    }
    if (abridged != null) {
      fields.add(ManualMatchField.abridged);
    }

    return fields;
  }
}

enum ManualMatchField {
  cover,
  title,
  subtitle,
  authors,
  narrators,
  description,
  publisher,
  publishedYear,
  series,
  genres,
  tags,
  language,
  isbn,
  asin,
  explicit,
  abridged,
}

enum ManualListApplyMode { overwrite, add }

const Set<ManualMatchField> manualListFields = <ManualMatchField>{
  ManualMatchField.authors,
  ManualMatchField.narrators,
  ManualMatchField.series,
  ManualMatchField.genres,
  ManualMatchField.tags,
};

List<String> extractStringList(String? input) {
  final seen = <String>{};
  final names = <String>[];
  for (final value in input?.split(',') ?? const <String>[]) {
    final name = value.trim();
    if (name.isNotEmpty && seen.add(name.toLowerCase())) {
      names.add(name);
    }
  }
  return names;
}
