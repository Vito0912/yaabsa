import 'package:backend_core/backend_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/features/upload/book_upload_panel.dart';
import 'package:yaabsa/features/upload/library_upload_panel.dart';
import 'package:yaabsa/provider/common/library_filter_data_provider.dart';
import 'package:yaabsa/provider/common/library_item_provider.dart';
import 'package:yaabsa/provider/common/library_provider.dart';
import 'package:yaabsa/provider/library/personalized_library_provider.dart';

Widget? resolveUploadPage({
  required WidgetRef ref,
  required String accountId,
  required MediaLibrary library,
  required VoidCallback onClose,
  required ValueChanged<bool> onUploadingChanged,
}) {
  if (!ref.watch(effectiveCapabilitiesProvider).canUpload) {
    return null;
  }

  final backend = ref.watch(activeBackendProvider);
  final service = backend?.libraries;
  final owner = '$accountId|${backend?.baseUrl}|${library.id}';

  void refreshLibrary() {
    ref.invalidate(libraryItemsProvider);
    ref.invalidate(personalizedLibraryProvider(library.id));
    ref.invalidate(libraryFilterDataProvider(library.id));
  }

  if (service is BackendBookUploadService) {
    return BookUploadPanel(
      key: ValueKey((owner, service)),
      service: service as BackendBookUploadService,
      owner: owner,
      libraryName: library.name,
      onClose: onClose,
      onUploadingChanged: onUploadingChanged,
      onComplete: refreshLibrary,
    );
  }

  final destination = ref.watch(selectedAbsLibraryProvider);
  if (destination == null || destination.id != library.id || backend?.filesystem is! BackendUploadDestinationService) {
    return null;
  }

  return LibraryUploadPanel(
    key: ValueKey(owner),
    selectedLibrary: destination,
    onClose: onClose,
    onUploadingChanged: onUploadingChanged,
    onUploadComplete: refreshLibrary,
  );
}
