import 'dart:async';

import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:backend_abs/api/search/search_providers_response.dart';

class UploadApi implements BackendBookUploadService {
  UploadApi(Dio dio) : _dio = dio;

  final Dio _dio;

  static const _secureExtra = [
    {'type': 'http', 'scheme': 'bearer', 'name': 'BearerAuth'},
  ];

  Future<Response<SearchProvidersResponse>> getSearchProviders({
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    CancelToken? cancelToken,
  }) async {
    return ABSApi.makeApiGetRequest(
      route: '/api/search/providers',
      fromJson: (data) => SearchProvidersResponse.fromJson(data as Map<String, dynamic>),
      queryParams: const <String, dynamic>{},
      dio: _dio,
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
    );
  }

  @override
  UploadTransfer get transfer => UploadTransfer.singleRequest;

  @override
  Set<String> get supportedUploadExtensions => const {};

  @override
  Future<void> uploadBook(
    BookUploadRequest request, {
    required Future<void> cancelled,
    required void Function(int completed, int total) onProgress,
    UploadCheckpointStore? checkpoints,
  }) async {
    final token = CancelToken();
    unawaited(cancelled.then((_) => token.cancel()));
    final form = FormData.fromMap({
      'title': request.title,
      'author': request.author,
      'series': request.series,
      'library': request.libraryId,
      'folder': request.folderId,
      for (final (index, file) in request.files.indexed)
        '$index': MultipartFile.fromStream(() => file.openRange(0, file.length), file.length, filename: file.name),
    });

    await uploadLibraryItem(
      formData: form,
      cancelToken: token,
      sendTimeout: const Duration(hours: 1),
      receiveTimeout: Duration.zero,
      onSendProgress: onProgress,
    );
  }

  Future<void> uploadLibraryItem({
    required FormData formData,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    Duration? sendTimeout,
    Duration? receiveTimeout,
  }) {
    return _dio.request<void>(
      '/api/upload',
      data: formData,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      options: Options(
        method: 'POST',
        contentType: 'multipart/form-data',
        headers: headers,
        extra: {'secure': _secureExtra, ...?extra},
        validateStatus: validateStatus,
        sendTimeout: sendTimeout,
        receiveTimeout: receiveTimeout,
      ),
    );
  }
}
