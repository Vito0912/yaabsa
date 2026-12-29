import 'dart:convert';

import 'package:backend_abs/api/me/user.dart';
import 'package:backend_abs/api/routes/admin_api.dart';
import 'package:backend_abs/api/routes/interceptors/bearer_auth_interceptor.dart';
import 'package:backend_abs/api/routes/interceptors/o_auth_interceptor.dart';
import 'package:backend_abs/api/routes/library_api.dart';
import 'package:backend_abs/api/routes/library_item_api.dart';
import 'package:backend_abs/api/routes/list_api.dart';
import 'package:backend_abs/api/routes/me_api.dart';
import 'package:backend_abs/api/routes/podcast_api.dart';
import 'package:backend_abs/api/routes/session_api.dart';
import 'package:backend_abs/api/routes/upload_api.dart';
import 'package:dio/dio.dart';

class ABSApi {
  static const String basePath = r'http://localhost:3000';

  final Dio dio;

  final User? user;

  String? get token {
    if (dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      return (dio.interceptors.firstWhere(
        (i) => i is BearerAuthInterceptor,
      ) as BearerAuthInterceptor).tokens['BearerAuth'];
    }
    return null;
  }

  String get basePathOverride {
    return dio.options.baseUrl;
  }

  ABSApi({Dio? dio, String? basePathOverride, List<Interceptor>? interceptors, this.user})
    : dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            ),
          ) {
    if (interceptors != null) {
      this.dio.interceptors.addAll(interceptors);
    } else {
      this.dio.interceptors.addAll([OAuthInterceptor(), BearerAuthInterceptor()]);
    }
  }

  void setOAuthToken(String name, String token) {
    if (dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  void setBearerAuth(String name, String token) {
    if (dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  static bool _looksLikeJsonPayload(String value) {
    if (value.isEmpty) {
      return false;
    }

    final startsWithObject = value.startsWith('{') && value.endsWith('}');
    final startsWithArray = value.startsWith('[') && value.endsWith(']');
    final quotedJsonString = value.startsWith('"') && value.endsWith('"');
    return startsWithObject || startsWithArray || quotedJsonString;
  }

  static Object? _normalizeResponsePayload(Object? payload) {
    if (payload is! String) {
      return payload;
    }

    final trimmed = payload.trim();
    if (!_looksLikeJsonPayload(trimmed)) {
      return payload;
    }

    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is String) {
        final nested = decoded.trim();
        if (_looksLikeJsonPayload(nested)) {
          try {
            return jsonDecode(nested);
          } on FormatException {
            return decoded;
          }
        }
      }
      return decoded;
    } on FormatException {
      return payload;
    }
  }

  static Future<Response<T>> makeApiPostRequest<T>({
    required String route,
    required Function(dynamic)? fromJson,
    required Object? bodyData,
    required Dio dio,
    T? returnData,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    final options = Options(
      method: 'POST',
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {'type': 'http', 'scheme': 'bearer', 'name': 'BearerAuth'},
        ],
        ...?extra,
      },
      contentType: 'application/json',
    );

    try {
      final response = await dio.request<Object>(route, data: bodyData, options: options, cancelToken: cancelToken);
      T? responseData;

      if (fromJson != null) {
        final rawResponse = _normalizeResponsePayload(response.data);
        responseData = rawResponse == null ? null : fromJson(rawResponse);
      }

      return Response<T>(
        data: fromJson != null ? responseData : returnData,
        headers: response.headers,
        isRedirect: response.isRedirect,
        requestOptions: response.requestOptions,
        redirects: response.redirects,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
        extra: response.extra,
      );
    } catch (error) {
      rethrow;
    }
  }

  static Future<Response<T>> makeApiGetRequest<T>({
    required String route,
    required Function(dynamic) fromJson,
    required Map<String, dynamic> queryParams,
    required Dio dio,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    final options = Options(
      method: 'GET',
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {'type': 'http', 'scheme': 'bearer', 'name': 'BearerAuth'},
        ],
        ...?extra,
      },
      contentType: 'application/json',
    );

    final replacedRoute = route.replaceAllMapped(RegExp(r'\{(\w+)\}'), (match) {
      final key = match.group(1);
      if (key != null && queryParams.containsKey(key)) {
        return queryParams.remove(key).toString();
      } else {
        throw ArgumentError("Missing required parameter: $key for route $route");
      }
    });

    final nonNullQueryParams = Map<String, String>.fromEntries(
      queryParams.entries
          .where((entry) => entry.value != null)
          .map((entry) => MapEntry(entry.key, entry.value.toString())),
    );
    final parsedUri = Uri.parse(replacedRoute);
    final uri = (nonNullQueryParams.isEmpty ? parsedUri : parsedUri.replace(queryParameters: nonNullQueryParams))
        .toString();

    try {
      final response = await dio.request<Object>(uri, options: options, cancelToken: cancelToken);

      T? responseData;
      final rawResponse = _normalizeResponsePayload(response.data);
      responseData = rawResponse == null ? null : fromJson(rawResponse);

      return Response<T>(
        data: responseData,
        headers: response.headers,
        isRedirect: response.isRedirect,
        requestOptions: response.requestOptions,
        redirects: response.redirects,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
        extra: response.extra,
      );
    } catch (error) {
      if (error is DioException) {
        if (error.response != null) {}
      }
      rethrow;
    }
  }

  static Future<bool> makeApiDeleteRequest({
    required String route,
    required Dio dio,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    Map<String, dynamic>? data,
  }) async {
    final options = Options(
      method: 'DELETE',
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {'type': 'http', 'scheme': 'bearer', 'name': 'BearerAuth'},
        ],
        ...?extra,
      },
      contentType: 'application/json',
    );

    try {
      final response = await dio.request<Object>(route, options: options, cancelToken: cancelToken, data: data);

      return response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300;
    } catch (error) {
      if (error is DioException && error.response != null) {}
      return false;
    }
  }

  static Future<Response<T>> makeApiDeleteRequestWithResponse<T>({
    required String route,
    required Function(dynamic)? fromJson,
    required Dio dio,
    T? returnData,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    Object? data,
  }) async {
    final options = Options(
      method: 'DELETE',
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {'type': 'http', 'scheme': 'bearer', 'name': 'BearerAuth'},
        ],
        ...?extra,
      },
      contentType: 'application/json',
    );

    final response = await dio.request<Object>(route, options: options, cancelToken: cancelToken, data: data);
    T? responseData;

    if (fromJson != null) {
      final rawResponse = _normalizeResponsePayload(response.data);
      responseData = rawResponse == null ? null : fromJson(rawResponse);
    }

    return Response<T>(
      data: fromJson != null ? responseData : returnData,
      headers: response.headers,
      isRedirect: response.isRedirect,
      requestOptions: response.requestOptions,
      redirects: response.redirects,
      statusCode: response.statusCode,
      statusMessage: response.statusMessage,
      extra: response.extra,
    );
  }

  static Future<Response<T>> makeApiPatchRequest<T>({
    required String route,
    required Function(dynamic)? fromJson,
    required Map<String, dynamic>? bodyData,
    required Dio dio,
    T? returnData,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    final options = Options(
      method: 'PATCH',
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {'type': 'http', 'scheme': 'bearer', 'name': 'BearerAuth'},
        ],
        ...?extra,
      },
      contentType: 'application/json',
    );

    try {
      final response = await dio.request<Object>(route, data: bodyData, options: options, cancelToken: cancelToken);
      T? responseData;

      if (fromJson != null) {
        final rawResponse = _normalizeResponsePayload(response.data);
        responseData = rawResponse == null ? null : fromJson(rawResponse);
      }

      return Response<T>(
        data: fromJson != null ? responseData : returnData,
        headers: response.headers,
        isRedirect: response.isRedirect,
        requestOptions: response.requestOptions,
        redirects: response.redirects,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
        extra: response.extra,
      );
    } catch (error) {
      rethrow;
    }
  }

  MeApi getMeApi() {
    return MeApi(dio);
  }

  LibraryItemApi getLibraryItemApi() {
    return LibraryItemApi(dio);
  }

  SessionApi getSessionApi() {
    return SessionApi(dio);
  }

  LibraryApi getLibraryApi() {
    return LibraryApi(dio);
  }

  ListApi getListApi() {
    return ListApi(dio);
  }

  UploadApi getUploadApi() {
    return UploadApi(dio);
  }

  PodcastApi getPodcastApi() {
    return PodcastApi(dio);
  }

  AdminApi getAdminApi() {
    return AdminApi(dio);
  }
}
