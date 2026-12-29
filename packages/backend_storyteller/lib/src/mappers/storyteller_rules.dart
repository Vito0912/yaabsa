import 'package:backend_core/backend_core.dart';
import 'package:backend_storyteller/src/wire/storyteller_shelf_dto.dart';

const _roles = {RuleField.author: 'aut', RuleField.narrator: 'nrt', RuleField.translator: 'trl'};
const _fields = {
  RuleField.added: 'createdAt',
  RuleField.modified: 'updatedAt',
  RuleField.rating: 'userRating',
  RuleField.progress: 'readingPosition',
  RuleField.confidence: 'alignmentConfidence',
  RuleField.sentenceCoverage: 'alignmentSentenceCoverage',
  RuleField.audioCoverage: 'alignmentAudioCoverage',
};
const _operations = {
  RuleOperator.equals: 'is',
  RuleOperator.differs: 'isNot',
  RuleOperator.excludesText: 'notContains',
  RuleOperator.greater: 'greaterThan',
  RuleOperator.less: 'lessThan',
  RuleOperator.atLeast: 'greaterOrEqual',
  RuleOperator.atMost: 'lessOrEqual',
  RuleOperator.empty: 'isEmpty',
  RuleOperator.present: 'isNotEmpty',
  RuleOperator.anyOf: 'isAnyOf',
  RuleOperator.noneOf: 'isNoneOf',
};

const _text = {RuleOperator.contains, RuleOperator.excludesText, RuleOperator.startsWith, RuleOperator.endsWith};
const _numbers = {
  RuleOperator.greater,
  RuleOperator.less,
  RuleOperator.atLeast,
  RuleOperator.atMost,
  RuleOperator.between,
};
const _dates = {RuleOperator.before, RuleOperator.after, RuleOperator.between};
const _arrays = {RuleOperator.includes, RuleOperator.includesAll, RuleOperator.excludes};

Set<RuleOperator> _operators(RuleField field) {
  final specific = switch (field) {
    RuleField.author ||
    RuleField.narrator ||
    RuleField.translator ||
    RuleField.tags ||
    RuleField.series ||
    RuleField.collections => _arrays,
    RuleField.added ||
    RuleField.modified ||
    RuleField.lastRead ||
    RuleField.publicationDate ||
    RuleField.releaseDate ||
    RuleField.alignedAt => _dates,
    RuleField.title ||
    RuleField.subtitle ||
    RuleField.language ||
    RuleField.description ||
    RuleField.review ||
    RuleField.identifiers => _text,
    RuleField.status || RuleField.format || RuleField.alignmentGrade => const <RuleOperator>{},
    _ => _numbers,
  };
  return Set.unmodifiable(<RuleOperator>{
    if (specific != _arrays) ...[RuleOperator.equals, RuleOperator.differs],
    ...specific,
    if (specific.isEmpty || specific == _text && field != RuleField.review) ...[
      RuleOperator.anyOf,
      RuleOperator.noneOf,
    ],
    RuleOperator.empty,
    RuleOperator.present,
  });
}

final storytellerOperators = Map<RuleField, Set<RuleOperator>>.unmodifiable({
  for (final field in RuleField.values) field: _operators(field),
});

String _wireField(RuleField field) {
  if (_roles.containsKey(field)) {
    return 'creators';
  }
  return _fields[field] ?? field.name;
}

Map<String, dynamic> encodeStorytellerRule(ShelfRuleNode node) {
  switch (node) {
    case ShelfRuleGroup(:final combinator, :final children):
      if (children.isEmpty || (combinator == ShelfRuleCombinator.not && children.length != 1)) {
        throw const BackendValidationException('Invalid logical group');
      }
      if (combinator == ShelfRuleCombinator.not) {
        return {'type': 'not', 'child': encodeStorytellerRule(children.single)};
      }
      return {'type': combinator.name, 'children': children.map(encodeStorytellerRule).toList()};
    case ShelfRuleCondition(:final field, :final operator, :final value, :final qualifier, :final format):
      return {
        'type': 'condition',
        'field': _wireField(field),
        'operator': _operations[operator] ?? operator.name,
        'qualifier': ?(_roles[field] ?? qualifier),
        'format': ?format,
        'value': ?value,
      };
  }
}

ShelfRuleNode? decodeStorytellerRule(StorytellerShelfRuleDto? dto) {
  if (dto == null) {
    return null;
  }
  final group = ShelfRuleCombinator.values.where((value) => value.name == dto.type).firstOrNull;
  if (group != null) {
    final children = group == ShelfRuleCombinator.not ? [?dto.child] : dto.children;
    final decoded = children.map(decodeStorytellerRule).whereType<ShelfRuleNode>().toList();
    if (decoded.length != children.length || decoded.isEmpty) {
      return null;
    }
    return ShelfRuleNode.group(combinator: group, children: decoded);
  }

  final field = RuleField.values.where((field) {
    if (_roles.containsKey(field)) {
      return dto.field == 'creators' && _roles[field] == dto.qualifier;
    }
    return _wireField(field) == dto.field;
  }).firstOrNull;
  final operator = RuleOperator.values.where((op) => (_operations[op] ?? op.name) == dto.operator).firstOrNull;
  if (dto.type != 'condition' ||
      field == null ||
      operator == null ||
      !storytellerOperators[field]!.contains(operator)) {
    return null;
  }
  return ShelfRuleNode.condition(
    field: field,
    operator: operator,
    value: dto.value,
    format: dto.format,
    qualifier: _roles.containsKey(field) ? null : dto.qualifier,
  );
}
