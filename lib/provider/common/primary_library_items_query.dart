import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/database/settings_manager.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/setting_key.dart';

// share the same item query between the library tab and filter links
final primaryLibraryItemsQueryProvider = Provider.autoDispose<LibraryItemsNotifierProvider?>((ref) {
  final library = ref.watch(
    selectedLibraryProvider.select(
      (library) => library == null ? null : (id: library.id, mediaType: library.mediaType),
    ),
  );
  final userId = ref.watch(currentUserProvider.select((user) => user.value?.id));
  if (library == null || userId == null) return null;

  final mediaType = library.mediaType;
  final collapse =
      mediaType == 'book' &&
      SettingsParser.decodeValue<bool>(ref.watch(userSettingValueProvider(userId, SettingKeys.collapseSeries)), false);
  final rememberSort = SettingsParser.decodeValue<bool>(
    ref.watch(userSettingValueProvider(userId, SettingKeys.rememberLibrarySort)),
    false,
  );
  return libraryItemsProvider(
    library.id,
    initialCollapseSeries: collapse ? 1 : 0,
    sortScope: rememberSort ? (userId: userId, mediaType: mediaType) : null,
  );
});
