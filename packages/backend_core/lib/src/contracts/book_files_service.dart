import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_files_service.freezed.dart';

@freezed
abstract class BookTranscodedFile with _$BookTranscodedFile {
  const factory BookTranscodedFile({
    required String filename,
    int? sizeBytes,
    String? format,
    double? durationSeconds,
    @Default(true) bool present,
  }) = _BookTranscodedFile;
}

abstract interface class BackendBookFilesService {
  Future<void> rescanBook(String itemId);

  Future<void> relocateBook(String itemId);

  Future<void> upgradeEpub(String itemId);

  Future<List<BookTranscodedFile>> listTranscodedFiles(String itemId);
}
