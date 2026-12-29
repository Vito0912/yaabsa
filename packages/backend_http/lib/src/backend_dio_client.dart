import 'dart:async';
import 'dart:convert';

import 'package:backend_core/backend_core.dart';
import 'package:backend_http/src/cache_bucket.dart';
import 'package:backend_http/src/dio_error_mapper.dart';
import 'package:backend_http/src/json_value_parsers.dart';
import 'package:dio/dio.dart';

class BackendDioClient {
  const BackendDioClient(this.dio);

  final Dio dio;

  static CancelToken? cancelTokenFor(Future<void>? signal) {
    if (signal == null) {
      return null;
    }

    final token = CancelToken();
    unawaited(signal.then((_) => token.cancel()));
    return token;
  }

  Future<Response<T>> request<T>(
    String path, {
    required String method,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    String? contentType,
    CacheBucket? cacheBucket,
    bool noCache = false,
    bool fallbackOnNetworkErrorOnly = false,
    CancelToken? cancelToken,
    Duration? receiveTimeout,
    Duration? sendTimeout,
  }) async {
    final requestExtra = <String, dynamic>{...?extra};
    if (cacheBucket != null) {
      requestExtra[CacheBucket.extraKey] = cacheBucket.name;
    }

    if (noCache) {
      requestExtra[CacheBucket.noCacheExtraKey] = true;
    }

    if (fallbackOnNetworkErrorOnly) {
      requestExtra[CacheBucket.fallbackOnNetworkErrorOnlyKey] = true;
    }

    final effectiveContentType = contentType ?? ((data is Map || data is List) ? Headers.jsonContentType : null);

    final options = Options(
      method: method,
      headers: headers,
      extra: requestExtra,
      contentType: effectiveContentType,
      receiveTimeout: receiveTimeout,
      sendTimeout: sendTimeout,
    );

    try {
      return await dio.request<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on BackendException {
      rethrow;
    } catch (error, stackTrace) {
      throw mapDioErrorToBackendException(error, stackTrace);
    }
  }

  Future<T> requestObject<T>(
    String path, {
    required String method,
    required T Function(Map<String, dynamic> json) fromJson,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    String? contentType,
    CacheBucket? cacheBucket,
    bool noCache = false,
    bool fallbackOnNetworkErrorOnly = false,
    CancelToken? cancelToken,
    Duration? receiveTimeout,
    Duration? sendTimeout,
  }) async {
    final response = await request<dynamic>(
      path,
      method: method,
      data: data,
      queryParameters: queryParameters,
      headers: headers,
      extra: extra,
      contentType: contentType,
      cacheBucket: cacheBucket,
      noCache: noCache,
      fallbackOnNetworkErrorOnly: fallbackOnNetworkErrorOnly,
      cancelToken: cancelToken,
      receiveTimeout: receiveTimeout,
      sendTimeout: sendTimeout,
    );

    final normalized = normalizeJsonResponsePayload(response.data);
    return _decodeObject(normalized, fromJson, method, path, response.statusCode);
  }

  Future<List<T>> requestObjectList<T>(
    String path, {
    CancelToken? cancelToken,
    required String method,
    required T Function(Map<String, dynamic> json) fromJson,
    bool noCache = false,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await request<dynamic>(
      path,
      method: method,
      noCache: noCache,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    );
    final normalized = normalizeJsonResponsePayload(response.data);
    if (normalized is! List) {
      throw BackendServerException(
        'Expected JSON array from $method $path, got ${normalized.runtimeType}',
        statusCode: response.statusCode,
      );
    }

    final items = <T>[];
    for (final entry in normalized) {
      items.add(_decodeObject(entry, fromJson, method, path, response.statusCode));
    }

    return List<T>.unmodifiable(items);
  }

  T _decodeObject<T>(
    Object? value,
    T Function(Map<String, dynamic> json) fromJson,
    String method,
    String path,
    int? statusCode,
  ) {
    if (value is! Map) {
      throw BackendServerException(
        'Expected JSON object from $method $path, got ${value.runtimeType}',
        statusCode: statusCode,
      );
    }

    try {
      return fromJson(jsonMapFromDynamic(value));
    } catch (error, stackTrace) {
      throw BackendServerException(
        'Failed to parse response from $method $path: $error',
        statusCode: statusCode,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  static bool _looksLikeJsonContainer(String value) {
    if (value.isEmpty) {
      return false;
    }

    final isObject = value.startsWith('{') && value.endsWith('}');
    final isArray = value.startsWith('[') && value.endsWith(']');
    return isObject || isArray;
  }

  static Object? normalizeJsonResponsePayload(Object? payload) {
    if (payload is! String) {
      return payload;
    }

    final trimmed = payload.trim();
    if (!_looksLikeJsonContainer(trimmed)) {
      return payload;
    }

    try {
      return jsonDecode(trimmed);
    } on FormatException {
      return payload;
    }
  }
}
