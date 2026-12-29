import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_shelf_dto.dart';

Future<List<LibraryFacetValue>> loadStorytellerFacet(BackendDioClient client, LibraryFacet facet) async {
  final section = facet == LibraryFacet.alignmentGrades ? 'grades' : facet.name;
  final values = await client.requestObjectList<StorytellerFacetDto>(
    '/api/v2/library/facets',
    method: 'GET',
    queryParameters: {'section': section},
    noCache: true,
    fromJson: StorytellerFacetDto.fromJson,
  );
  return List.unmodifiable([
    for (final value in values)
      LibraryFacetValue(
        facet: facet,
        key: value.key,
        name: value.name,
        missing: value.key == '__none__',
        bookCount: value.bookCount,
      ),
  ]);
}

Map<String, dynamic> storytellerFacetFilter(List<LibraryFacetValue> values) {
  final groups = <LibraryFacet, List<Map<String, dynamic>>>{};
  for (final value in values) {
    final conditions = groups.putIfAbsent(value.facet, () => []);
    conditions.add(_condition(value));
  }

  return {
    'type': 'and',
    'children': [
      for (final conditions in groups.values)
        if (conditions.length == 1) conditions.single else {'type': 'or', 'children': conditions},
    ],
  };
}

Map<String, dynamic> _condition(LibraryFacetValue option) {
  final key = option.key;
  final (field, operator, qualifier) = switch (option.facet) {
    LibraryFacet.authors => ('creators', 'includes', 'aut'),
    LibraryFacet.narrators => ('creators', 'includes', 'nrt'),
    LibraryFacet.translators => ('creators', 'includes', 'trl'),
    LibraryFacet.series || LibraryFacet.collections || LibraryFacet.tags => (option.facet.name, 'includes', null),
    LibraryFacet.statuses => ('status', 'is', null),
    LibraryFacet.identifiers => ('identifiers', 'isNotEmpty', option.missing ? null : key),
    LibraryFacet.publicationYears => ('publicationDate', 'between', null),
    LibraryFacet.ratings => ('userRating', 'between', null),
    LibraryFacet.formats => ('format', 'is', null),
    LibraryFacet.alignmentGrades => ('alignmentGrade', 'is', null),
    LibraryFacet.shelves => throw const BackendUnsupportedException('Shelf membership requires a shelf query'),
  };

  final condition = <String, dynamic>{
    'type': 'condition',
    'field': field,
    'operator': option.missing ? 'isEmpty' : operator,
    'qualifier': ?qualifier,
  };
  if (!option.missing && option.facet != LibraryFacet.identifiers) {
    condition['value'] = switch (option.facet) {
      LibraryFacet.publicationYears => [key, '$key-12-31'],
      LibraryFacet.ratings => key.split('-').map(num.parse).toList(growable: false),
      _ when operator == 'includes' => [key],
      _ => key,
    };
  }
  return condition;
}
