import 'package:backend_core/backend_core.dart';
import 'package:yaabsa/util/l10n.dart';

extension RuleFieldText on RuleField {
  String label(AppLocalizations l10n) {
    return switch (this) {
      RuleField.title => l10n.toolsTitle,
      RuleField.subtitle => l10n.toolsSubtitle,
      RuleField.description => l10n.toolsDescription,
      RuleField.language => l10n.toolsLanguage,
      RuleField.review => l10n.toolsReview,
      RuleField.pageCount => l10n.toolsPageCount,
      RuleField.duration => l10n.toolsDuration,
      RuleField.publicationDate => l10n.toolsPublicationDate,
      RuleField.releaseDate => l10n.toolsReleaseDate,
      RuleField.added => l10n.toolsAdded,
      RuleField.modified => l10n.toolsModified,
      RuleField.fileSize => l10n.toolsFileSize,
      RuleField.format => l10n.toolsFormat,
      RuleField.tags => l10n.toolsTags,
      RuleField.collections => l10n.toolsCollections,
      RuleField.series => l10n.toolsSeries,
      RuleField.seriesPosition => l10n.toolsSeriesPosition,
      RuleField.author => l10n.toolsAuthor,
      RuleField.narrator => l10n.toolsNarrator,
      RuleField.translator => l10n.toolsTranslator,
      RuleField.identifiers => l10n.toolsIdentifiers,
      RuleField.status => l10n.toolsStatus,
      RuleField.rating => l10n.toolsRating,
      RuleField.progress => l10n.toolsProgress,
      RuleField.lastRead => l10n.toolsLastRead,
      RuleField.alignmentGrade => l10n.toolsAlignmentGrade,
      RuleField.confidence => l10n.toolsConfidence,
      RuleField.sentenceCoverage => l10n.toolsSentenceCoverage,
      RuleField.audioCoverage => l10n.toolsAudioCoverage,
      RuleField.alignedAt => l10n.toolsAlignedAt,
    };
  }
}

extension RuleOperatorText on RuleOperator {
  String label(AppLocalizations l10n) {
    return switch (this) {
      RuleOperator.equals => l10n.toolsEquals,
      RuleOperator.differs => l10n.toolsDiffers,
      RuleOperator.contains => l10n.toolsContains,
      RuleOperator.excludesText => l10n.toolsExcludesText,
      RuleOperator.startsWith => l10n.toolsStartsWith,
      RuleOperator.endsWith => l10n.toolsEndsWith,
      RuleOperator.greater => l10n.toolsGreater,
      RuleOperator.atLeast => l10n.toolsAtLeast,
      RuleOperator.less => l10n.toolsLess,
      RuleOperator.atMost => l10n.toolsAtMost,
      RuleOperator.between => l10n.toolsBetween,
      RuleOperator.before => l10n.toolsBefore,
      RuleOperator.after => l10n.toolsAfter,
      RuleOperator.includes => l10n.toolsIncludes,
      RuleOperator.includesAll => l10n.toolsIncludesAll,
      RuleOperator.excludes => l10n.toolsExcludes,
      RuleOperator.empty => l10n.toolsEmpty,
      RuleOperator.present => l10n.toolsPresent,
      RuleOperator.anyOf => l10n.toolsAnyOf,
      RuleOperator.noneOf => l10n.toolsNoneOf,
    };
  }
}

extension BookFieldText on BookField {
  String label(AppLocalizations l10n) {
    return switch (this) {
      BookField.title => l10n.toolsTitle,
      BookField.subtitle => l10n.toolsSubtitle,
      BookField.description => l10n.toolsDescription,
      BookField.language => l10n.toolsLanguage,
      BookField.publicationDate => l10n.toolsPublicationDate,
      BookField.releaseDate => l10n.toolsReleaseDate,
      BookField.pageCount => l10n.toolsPageCount,
      BookField.tags => l10n.toolsTags,
    };
  }
}

extension ImportModeText on ImportMode {
  String label(AppLocalizations l10n) {
    return switch (this) {
      ImportMode.reference => l10n.toolsReference,
      ImportMode.copy => l10n.toolsCopy,
      ImportMode.move => l10n.toolsMove,
      ImportMode.hardlink => l10n.toolsHardlink,
    };
  }
}

extension LegacyEbookActionText on LegacyEbookAction {
  String label(AppLocalizations l10n) {
    return switch (this) {
      LegacyEbookAction.replace => l10n.toolsReplace,
      LegacyEbookAction.skip => l10n.toolsSkip,
      LegacyEbookAction.backup => l10n.toolsBackup,
      LegacyEbookAction.alongside => l10n.toolsAlongside,
    };
  }
}

extension ShelfRuleCombinatorText on ShelfRuleCombinator {
  String label(AppLocalizations l10n) {
    return switch (this) {
      ShelfRuleCombinator.and => l10n.toolsAll,
      ShelfRuleCombinator.or => l10n.toolsAny,
      ShelfRuleCombinator.not => l10n.toolsNot,
    };
  }
}
