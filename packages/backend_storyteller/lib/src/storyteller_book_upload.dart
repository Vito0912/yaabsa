import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_upload_dto.dart';
import 'package:dio/dio.dart';

const bookUploadExtensions = {'epub', 'mp3', 'm4b', 'm4a', 'aac', 'flac', 'ogg', 'opus', 'wav'};
const _endpoint = '/api/v2/books/upload';
const _headers = {'Tus-Resumable': '1.0.0'};

class StorytellerBookUpload {
  StorytellerBookUpload(this.client, this.token);

  final BackendDioClient client;
  final CancelToken token;

  Future<void> run(
    BookUploadRequest request, {
    required void Function(int completed, int total) onProgress,
    UploadCheckpointStore? checkpoints,
  }) async {
    final files = request.files;
    final names = <String>{};
    var total = 0;
    for (final file in files) {
      final name = file.name.toLowerCase();
      if (file.length <= 0 ||
          !names.add(name) ||
          name.contains(RegExp(r'[/\\\x00-\x1f]')) ||
          !name.contains('.') ||
          !bookUploadExtensions.contains(name.split('.').last)) {
        throw const BackendValidationException('Invalid upload file');
      }
      total += file.length;
    }
    if (files.isEmpty || names.where((name) => name.endsWith('.epub')).length > 1) {
      throw const BackendValidationException('Expected one book per upload');
    }

    final settings = await client.requestObject<StorytellerUploadSettingsDto>(
      '/api/v2/settings/maxUploadChunkSize',
      method: 'GET',
      fromJson: StorytellerUploadSettingsDto.fromJson,
      cancelToken: token,
      noCache: true,
    );
    const localLimit = 4 * 1024 * 1024;
    final limit = min(settings.maxUploadChunkSize ?? localLimit, localLimit);
    if (limit <= 0) {
      throw const BackendServerException('Invalid upload chunk size');
    }

    var completed = 0;
    for (final file in files) {
      final metadata = {
        'filename': file.name,
        'bookUuid': request.id,
        'totalFiles': files.length.toString(),
        'collection': ?request.collectionId,
      };
      final saved = await checkpoints?.read(file.name);
      if (saved?.complete == true) {
        completed += file.length;
        onProgress(completed, total);
        continue;
      }

      final path = saved == null ? await _create(file.length, metadata) : _resourcePath(saved.resource);
      await checkpoints?.save(file.name, path.split('/').last, complete: false);
      final offset = saved == null ? 0 : await _confirmedOffset(path, file.length);
      onProgress(completed + offset, total);
      await _transfer(path, file, limit, offset, (offset) => onProgress(completed + offset, total));
      await checkpoints?.save(file.name, path.split('/').last, complete: true);
      completed += file.length;
    }
  }

  Future<String> _create(int length, Map<String, String> metadata) async {
    final encoded = metadata.entries
        .map((entry) {
          final value = base64Encode(utf8.encode(entry.value));
          return '${entry.key} $value';
        })
        .join(',');
    final response = await client.request<void>(
      _endpoint,
      method: 'POST',
      headers: {..._headers, 'Upload-Length': length.toString(), 'Upload-Metadata': encoded},
      cancelToken: token,
      noCache: true,
    );

    final location = response.headers.value('location');
    final resource = location == null ? null : Uri.tryParse(location)?.pathSegments.lastOrNull;
    if (response.statusCode != 201 || resource == null) {
      throw const BackendServerException('Missing upload location');
    }
    return _resourcePath(resource);
  }

  String _resourcePath(String resource) {
    if (!RegExp(r'^[a-f0-9]{32}\.[a-zA-Z0-9]+$').hasMatch(resource)) {
      throw const BackendServerException('Invalid upload location');
    }
    return '$_endpoint/$resource';
  }

  Future<int> _confirmedOffset(String path, int length) async {
    final status = await client.request<void>(
      path,
      method: 'HEAD',
      headers: _headers,
      noCache: true,
      cancelToken: token,
    );
    final offset = _offset(status);
    if (offset < 0 || offset > length || status.headers.value('upload-length') != length.toString()) {
      throw const BackendServerException('Invalid upload checkpoint');
    }
    return offset;
  }

  Future<void> _transfer(String path, BookUploadFile file, int limit, int offset, void Function(int) report) async {
    var retries = 0;
    while (offset < file.length) {
      final end = min(offset + limit, file.length);
      try {
        final response = await client.request<void>(
          path,
          method: 'PATCH',
          data: file.openRange(offset, end).map(Uint8List.fromList),
          contentType: 'application/offset+octet-stream',
          headers: {..._headers, 'Upload-Offset': offset.toString(), 'Content-Length': (end - offset).toString()},
          noCache: true,
          cancelToken: token,
          receiveTimeout: const Duration(minutes: 5),
        );
        if (response.statusCode != 204 || _offset(response) != end) {
          throw const BackendServerException('Unexpected upload acknowledgement');
        }
        offset = end;
        retries = 0;
      } on BackendNetworkException {
        if (token.isCancelled || retries >= 2) {
          rethrow;
        }
        retries++;
        final confirmed = await _confirmedOffset(path, file.length);
        if (confirmed < offset || confirmed > end) {
          rethrow;
        }
        offset = confirmed;
      }
      report(offset);
    }
  }

  int _offset(Response<void> response) {
    final value = response.headers.value('upload-offset');
    return int.tryParse(value ?? '') ?? -1;
  }
}
