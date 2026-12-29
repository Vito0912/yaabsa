import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_processing_dto.dart';

class StorytellerMediaProcessingService implements BackendMediaProcessingService {
  StorytellerMediaProcessingService({required this._client});

  final BackendDioClient _client;

  @override
  Future<void> startAlignment({
    required String itemId,
    MediaProcessingRestartMode restartMode = MediaProcessingRestartMode.resume,
  }) async {
    final queryParameters = <String, dynamic>{
      if (restartMode != MediaProcessingRestartMode.resume) 'restart': restartMode.name,
    };

    await _client.request<dynamic>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}/process',
      method: 'POST',
      queryParameters: queryParameters.isEmpty ? null : queryParameters,
      data: const <String, dynamic>{},
      noCache: true,
    );
  }

  @override
  Future<void> cancelAlignment(String itemId) async {
    await _client.request<dynamic>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}/process',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<BatchTranscodeResult> enqueueBatchTranscode() async {
    final dto = await _client.requestObject<StorytellerProcessingDto>(
      '/api/v2/books/transcode-all',
      method: 'POST',
      fromJson: StorytellerProcessingDto.fromJson,
      noCache: true,
    );

    return BatchTranscodeResult(enqueuedCount: dto.enqueued ?? 0, skippedCount: dto.skipped ?? 0);
  }
}
