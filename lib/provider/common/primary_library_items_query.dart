import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/setting_key.dart';

// share a stable query between the library tab and filter links
final primaryLibraryItemsQueryProvider = StreamProvider.autoDispose<LibraryItemsNotifierProvider?>((ref) {
  // ignore metadata changes that do not change the query
  final library = ref.watch(
    selectedLibraryProvider.select(
      (library) => library == null ? null : (id: library.id, mediaType: library.mediaType),
    ),
  );
  final userId = ref.watch(currentUserProvider.select((user) => user.value?.id));
  // wait for an authenticated library scope
  if (library == null || userId == null) return Stream.value(null);

  final mediaType = library.mediaType;
  // keep preference values out of the query identity
  LibraryItemsNotifierProvider items(bool collapse) => libraryItemsProvider(
    library.id,
    initialCollapseSeries: collapse ? 1 : 0,
    sortScope: (userId: userId, mediaType: mediaType),
  );

  // only book libraries use the collapse series setting
  if (mediaType != 'book') return Stream.value(items(false));

  final db = ref.watch(appDatabaseProvider);
  // update both callers when the collapse setting changes
  return db.watchUserSetting(userId, SettingKeys.collapseSeries).map((row) {
    return items(SettingsParser.decodeValue<bool>(row?.value, false));
  }).distinct();
});
