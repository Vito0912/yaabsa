import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/util/l10n.dart';

export 'package:backend_core/backend_core.dart' show kDefaultBookmarkLabels;

String? localizedBookmarkLabel(BuildContext context, String? rawKey) {
  switch ((rawKey ?? '').trim().toLowerCase()) {
    case 'quote':
      return context.l10n.bookmarkLabelQuote;
    case 'favourite':
      return context.l10n.bookmarkLabelFavourite;
    case 'relisten':
      return context.l10n.bookmarkLabelRelisten;
    case 'funny':
      return context.l10n.bookmarkLabelFunny;
    case 'question':
      return context.l10n.bookmarkLabelQuestion;
    case 'fell_asleep':
      return context.l10n.bookmarkLabelFellAsleep;
    default:
      return null;
  }
}
