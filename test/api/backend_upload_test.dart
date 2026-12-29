import 'dart:async';

import 'package:backend_abs/api/routes/upload_api.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_storyteller/backend_storyteller.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final request = BookUploadRequest(
    id: 'book',
    libraryId: 'library',
    folderId: 'folder',
    title: 'Title',
    files: [
      (name: 'track.mp3', length: 3, openRange: (start, end) => Stream.value([1, 2, 3].sublist(start, end))),
    ],
  );

  test('ABS sends destination metadata and indexed multipart files', () async {
    final dio = Dio();
    late RequestOptions sent;
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          sent = options;
          handler.resolve(Response(requestOptions: options, statusCode: 200));
        },
      ),
    );
    final service = UploadApi(dio);
    expect(service.transfer, UploadTransfer.singleRequest);
    await service.uploadBook(request, cancelled: Completer<void>().future, onProgress: (_, _) {});
    expect(sent.path, '/api/upload');
    expect(sent.method, 'POST');
    final form = sent.data as FormData;
    final fields = Map.fromEntries(form.fields);
    expect(fields['library'], 'library');
    expect(fields['folder'], 'folder');
    expect(fields['title'], 'Title');
    expect(form.files.single.key, '0');
    expect(form.files.single.value.filename, 'track.mp3');
    expect(await form.files.single.value.finalize().expand((bytes) => bytes).toList(), [1, 2, 3]);
  });

  test('Storyteller resumes at the confirmed offset and sends only the remaining bytes', () async {
    final dio = Dio();
    final methods = <String>[];
    final bytes = <int>[];
    final progress = <int>[];
    final checkpoints = _Checkpoints();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          methods.add(options.method);
          final headers = Headers();
          if (options.method == 'HEAD') {
            headers.set('upload-length', '3');
            headers.set('upload-offset', '1');
          }
          if (options.method == 'PATCH') {
            final stream = options.data as Stream<List<int>>;
            await stream.forEach(bytes.addAll);
            headers.set('upload-offset', '3');
          }
          handler.resolve(
            Response(
              requestOptions: options,
              statusCode: options.method == 'PATCH' ? 204 : 200,
              headers: headers,
              data: options.method == 'GET' ? {'maxUploadChunkSize': 2} : null,
            ),
          );
        },
      ),
    );
    final backend = StorytellerBackend(dio: dio, baseUrl: 'https://example.test');
    addTearDown(backend.dispose);
    final service = backend.libraries as BackendBookUploadService;
    expect(service.transfer, UploadTransfer.chunked);
    await service.uploadBook(
      request,
      checkpoints: checkpoints,
      cancelled: Completer<void>().future,
      onProgress: (completed, total) => progress.add(completed),
    );
    expect(methods, ['GET', 'HEAD', 'PATCH']);
    expect(bytes, [2, 3]);
    expect(progress, [1, 3]);
    expect(checkpoints.complete, isTrue);
  });
}

class _Checkpoints implements UploadCheckpointStore {
  bool complete = false;

  @override
  Future<({String resource, bool complete})?> read(String name) async {
    return (resource: '0123456789abcdef0123456789abcdef.mp3', complete: complete);
  }

  @override
  Future<void> save(String name, String resource, {required bool complete}) async {
    this.complete = complete;
  }
}
