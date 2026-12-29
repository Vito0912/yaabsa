import 'dart:convert';

import 'package:backend_core/backend_core.dart';

const _prefix = 'facets:';

String encodeLibraryFacets(Iterable<LibraryFacetValue> values) {
  if (values.isEmpty) {
    return '';
  }

  final data = values.map((value) => value.toJson()).toList(growable: false);
  return '$_prefix${base64Url.encode(utf8.encode(jsonEncode(data)))}';
}

List<LibraryFacetValue> decodeLibraryFacets(String? filter) {
  if (filter == null || !filter.startsWith(_prefix)) {
    return const [];
  }

  final bytes = base64Url.decode(filter.substring(_prefix.length));
  final data = jsonDecode(utf8.decode(bytes)) as List<dynamic>;
  return data.map((item) => LibraryFacetValue.fromJson(item as Map<String, dynamic>)).toList(growable: false);
}

const _rulePrefix = 'rules:';

String encodeLibraryRules(ShelfRuleNode rules) {
  final data = jsonEncode(rules.toJson());
  return '$_rulePrefix${base64Url.encode(utf8.encode(data))}';
}

ShelfRuleNode? decodeLibraryRules(String? filter) {
  if (filter == null || !filter.startsWith(_rulePrefix)) {
    return null;
  }
  final bytes = base64Url.decode(filter.substring(_rulePrefix.length));
  return ShelfRuleNode.fromJson(jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>);
}
