import 'package:yaabsa/backend/backend_model_adapters.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/setting_key.dart';

part 'primary_library_items_query.g.dart';

class PrimaryLibraryItemsQuery {
  const PrimaryLibraryItemsQuery({required this.libraryId, required this.collapseSeries, this.sortScope});

  final String libraryId;
  final bool collapseSeries;
  final LibrarySortScope? sortScope;

  LibraryItemsNotifierProvider get itemsProvider =>
      libraryItemsProvider(libraryId, initialCollapseSeries: collapseSeries ? 1 : 0, sortScope: sortScope);
}

@riverpod
PrimaryLibraryItemsQuery? primaryLibraryItemsQuery(Ref ref) {
  final library = ref.watch(
    selectedLibraryProvider.select(
      (library) => library == null ? null : (id: library.id, mediaType: library.legacyMediaType),
    ),
  );
  final userId = ref.watch(currentUserProvider.select((user) => user.value?.id));
  if (library == null || userId == null) {
    return null;
  }

  final mediaType = library.mediaType;
  final collapse =
      mediaType == 'book' &&
      SettingsParser.decodeValue<bool>(ref.watch(userSettingValueProvider(userId, SettingKeys.collapseSeries)), false);
  final rememberSort = SettingsParser.decodeValue<bool>(
    ref.watch(userSettingValueProvider(userId, SettingKeys.rememberLibrarySort)),
    false,
  );
  return PrimaryLibraryItemsQuery(
    libraryId: library.id,
    collapseSeries: collapse,
    sortScope: rememberSort ? (userId: userId, mediaType: mediaType) : null,
  );
}
