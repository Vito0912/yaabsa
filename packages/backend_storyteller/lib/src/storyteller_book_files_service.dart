import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_book_files_dto.dart';

class StorytellerBookFilesService implements BackendBookFilesService {
  StorytellerBookFilesService({required this._client});

  final BackendDioClient _client;

  @override
  Future<void> rescanBook(String itemId) async {
    final encodedId = Uri.encodeComponent(itemId);
    await _client.request<dynamic>('/api/v2/books/$encodedId/scan', method: 'POST', noCache: true);
  }

  @override
  Future<void> relocateBook(String itemId) async {
    final encodedId = Uri.encodeComponent(itemId);
    await _client.request<dynamic>('/api/v2/books/$encodedId/relocate-to-internal', method: 'POST', noCache: true);
  }

  @override
  Future<void> upgradeEpub(String itemId) async {
    final encodedId = Uri.encodeComponent(itemId);
    final result = await _client.requestObject<StorytellerEpubUpgradeDto>(
      '/api/v2/books/$encodedId/upgrade-epub',
      method: 'POST',
      data: const {'createBackup': true},
      fromJson: StorytellerEpubUpgradeDto.fromJson,
      noCache: true,
    );
    final outcomes = [result.ebook, result.readaloud].nonNulls;
    if (outcomes.isEmpty || outcomes.contains(EpubUpgradeOutcome.error)) {
      throw const BackendServerException('EPUB upgrade failed');
    }
  }

  @override
  Future<List<BookTranscodedFile>> listTranscodedFiles(String itemId) async {
    final encodedId = Uri.encodeComponent(itemId);
    final dtos = await _client.requestObjectList<StorytellerTranscodedFileDto>(
      '/api/v2/books/$encodedId/transcoded-audio',
      method: 'GET',
      fromJson: StorytellerTranscodedFileDto.fromJson,
      noCache: true,
    );

    final files = dtos
        .map((dto) => BookTranscodedFile(filename: dto.filename, durationSeconds: dto.duration, present: dto.present))
        .toList(growable: false);

    return List<BookTranscodedFile>.unmodifiable(files);
  }
}
