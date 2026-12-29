import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/library_items/chapter.dart';
import 'package:backend_abs/api/library_items/playback_session.dart';
import 'package:backend_abs/api/library_items/quick_match_library_item_response.dart';
import 'package:backend_abs/api/library_items/batch_update_library_items_response.dart';
import 'package:backend_abs/api/library_items/request/batch_quick_match_library_items_request.dart';
import 'package:backend_abs/api/library_items/request/batch_update_library_item_request.dart';
import 'package:backend_abs/api/library_items/request/play_library_item_request.dart';
import 'package:backend_abs/api/library_items/request/quick_match_library_item_options.dart';
import 'package:backend_abs/api/library_items/request/update_library_item_media_request.dart';
import 'package:backend_abs/api/library_items/update_library_item_media_response.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:dio/dio.dart';

class LibraryItemApi {
  final Dio _dio;

  LibraryItemApi(this._dio);

  Dio get dio => _dio;

  Map<String, dynamic> get defaultHeaders => _dio.options.headers;

  Uri getCoverUri(String id, {LibraryItem? item, double? width, double? height, bool raw = false}) {
    final queryParams = <String, String>{};

    final widthPx = width?.round();
    if (widthPx != null && widthPx > 0) {
      queryParams['width'] = widthPx.toString();
    }

    final heightPx = height?.round();
    if (heightPx != null && heightPx > 0) {
      queryParams['height'] = heightPx.toString();
    }

    if (raw == true) {
      assert(width == null && height == null, 'Raw cover request should not include width or height');
      queryParams['raw'] = '1';
    }

    final updatedAt = item?.updatedAt;
    if (updatedAt != null) {
      queryParams['ts'] = updatedAt.toString();
    }

    final base = Uri.parse('${_dio.options.baseUrl}/api/items/$id/cover');
    return queryParams.isEmpty ? base : base.replace(queryParameters: queryParams);
  }

  Future<bool> _postStatusOnly({
    required String route,
    required Object? bodyData,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    final response = await ABSApi.makeApiPostRequest<bool>(
      route: route,
      fromJson: null,
      bodyData: bodyData,
      returnData: true,
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
    );

    final statusCode = response.statusCode;
    return statusCode != null && statusCode >= 200 && statusCode < 300;
  }

  Future<void> scanLibraryItem(String itemId) async {
    await ABSApi.makeApiPostRequest<Object>(
      route: '/api/items/$itemId/scan',
      fromJson: (data) => data,
      bodyData: const <String, dynamic>{},
      dio: _dio,
    );
  }

  Future<Response<LibraryItem>> getLibraryItem({
    required String itemId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    return ABSApi.makeApiGetRequest(
      route: '/api/items/$itemId',
      fromJson: (data) => LibraryItem.fromJson(data),
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
      queryParams: {},
    );
  }

  Future<List<LibraryItem>> batchGetLibraryItems(
    List<String> libraryItemIds, {
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    if (libraryItemIds.isEmpty) {
      return const <LibraryItem>[];
    }

    final response = await ABSApi.makeApiPostRequest<List<LibraryItem>>(
      route: '/api/items/batch/get',
      fromJson: (data) {
        if (data is! Map) {
          return const <LibraryItem>[];
        }

        final rawItems = data['libraryItems'];
        if (rawItems is! List) {
          return const <LibraryItem>[];
        }

        final items = <LibraryItem>[];
        for (final entry in rawItems) {
          if (entry is Map<String, dynamic>) {
            items.add(LibraryItem.fromJson(entry));
          } else if (entry is Map) {
            items.add(LibraryItem.fromJson(Map<String, dynamic>.from(entry)));
          }
        }

        return items;
      },
      bodyData: <String, dynamic>{'libraryItemIds': libraryItemIds},
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
    );

    return response.data ?? const <LibraryItem>[];
  }

  Future<Response<PlaybackSession>> playLibraryItem(
    String id, {
    String? episodeId,
    required PlayLibraryItemRequest playRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    String route;
    if (episodeId != null) {
      route = '/api/items/$id/play/$episodeId';
    } else {
      route = '/api/items/$id/play';
    }

    return ABSApi.makeApiPostRequest(
      route: route,
      fromJson: (data) => PlaybackSession.fromJson(data),
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
      bodyData: playRequest.toJson(),
    );
  }

  Future<bool> deleteLibraryItem(
    String itemId, {
    bool hardDelete = false,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    return ABSApi.makeApiDeleteRequest(
      route: '/api/items/$itemId?hard=${hardDelete ? 1 : 0}',
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
    );
  }

  Future<bool> deleteLibraryItems(
    List<String> libraryItemIds, {
    bool hardDelete = false,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    if (libraryItemIds.isEmpty) {
      return true;
    }

    return _postStatusOnly(
      route: '/api/items/batch/delete?hard=${hardDelete ? 1 : 0}',
      bodyData: <String, dynamic>{'libraryItemIds': libraryItemIds},
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
    );
  }

  Future<BatchUpdateLibraryItemsResponse> batchUpdateLibraryItems(
    List<BatchUpdateLibraryItemRequest> updatePayloads, {
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    if (updatePayloads.isEmpty) {
      return const BatchUpdateLibraryItemsResponse(success: true, updates: 0);
    }

    final requestBody = updatePayloads.map((payload) => payload.toJson()).toList(growable: false);

    final response = await ABSApi.makeApiPostRequest<BatchUpdateLibraryItemsResponse>(
      route: '/api/items/batch/update',
      fromJson: (data) => BatchUpdateLibraryItemsResponse.fromJson(data as Map<String, dynamic>),
      bodyData: requestBody,
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
    );

    return response.data ?? const BatchUpdateLibraryItemsResponse(success: false, updates: 0);
  }

  Future<bool> batchQuickMatchLibraryItems({
    required BatchQuickMatchLibraryItemsRequest request,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    if (request.libraryItemIds.isEmpty) {
      return true;
    }

    return _postStatusOnly(
      route: '/api/items/batch/quickmatch',
      bodyData: request.toJson(),
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
    );
  }

  Future<QuickMatchLibraryItemResponse> quickMatchLibraryItem(
    String itemId, {
    required QuickMatchLibraryItemOptions request,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    final response = await ABSApi.makeApiPostRequest<QuickMatchLibraryItemResponse>(
      route: '/api/items/$itemId/match',
      fromJson: (data) => QuickMatchLibraryItemResponse.fromJson(data as Map<String, dynamic>),
      bodyData: request.toJson(),
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
    );

    return response.data ?? const QuickMatchLibraryItemResponse();
  }

  Future<Response<UpdateLibraryItemMediaResponse>> updateLibraryItemMedia(
    String itemId, {
    required UpdateLibraryItemMediaRequest request,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    return ABSApi.makeApiPatchRequest(
      route: '/api/items/$itemId/media',
      fromJson: (data) => UpdateLibraryItemMediaResponse.fromJson(data),
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
      bodyData: request.toJson(),
    );
  }

  Future<bool> deleteLibraryFile(String itemId, String fileIno) {
    return ABSApi.makeApiDeleteRequest(
      route: '/api/items/${Uri.encodeComponent(itemId)}/file/${Uri.encodeComponent(fileIno)}',
      dio: _dio,
    );
  }

  Future<Map<String, dynamic>> getAudioFileFFProbeData(
    String itemId,
    String fileIno, {
    CancelToken? cancelToken,
  }) async {
    final response = await ABSApi.makeApiGetRequest<Map<String, dynamic>>(
      route: '/api/items/${Uri.encodeComponent(itemId)}/ffprobe/${Uri.encodeComponent(fileIno)}',
      queryParams: {},
      fromJson: (data) => Map<String, dynamic>.from(data as Map),
      cancelToken: cancelToken,
      extra: {'doNotCache': true},
      dio: _dio,
    );
    final data = response.data;
    if (data == null) {
      throw StateError('No FFprobe data available.');
    }

    return data;
  }

  Future<void> updateLibraryItemChapters(
    String itemId, {
    required List<Chapter> chapters,
    CancelToken? cancelToken,
  }) async {
    final response = await ABSApi.makeApiPostRequest<Map<String, dynamic>>(
      route: '/api/items/$itemId/chapters',
      fromJson: (data) => Map<String, dynamic>.from(data as Map),
      bodyData: {'chapters': chapters.map((chapter) => chapter.toJson()).toList(growable: false)},
      cancelToken: cancelToken,
      dio: _dio,
    );

    final status = response.statusCode;
    if (status == null || status < 200 || status >= 300 || response.data?['error'] != null) {
      throw StateError('Could not save chapters.');
    }
  }

  Future<Map<String, dynamic>> searchChapters({
    required String asin,
    required String region,
    CancelToken? cancelToken,
  }) async {
    final response = await ABSApi.makeApiGetRequest<Map<String, dynamic>>(
      route: '/api/search/chapters',
      queryParams: {'asin': asin, 'region': region},
      fromJson: (data) => Map<String, dynamic>.from(data as Map),
      cancelToken: cancelToken,
      dio: _dio,
    );

    final data = response.data;
    if (data == null || data['error'] != null) {
      throw StateError(data?['error']?.toString() ?? 'No chapters found.');
    }

    return data;
  }

  Future<Response<Map<String, dynamic>>> getLibraryItemMetadataObject(
    String itemId, {
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    return ABSApi.makeApiGetRequest(
      route: '/api/items/$itemId/metadata-object',
      fromJson: (data) => data as Map<String, dynamic>,
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
      queryParams: {},
    );
  }

  Future<bool> startEmbedMetadata(
    String itemId, {
    bool backup = false,
    bool forceEmbedChapters = false,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    final route = Uri(
      path: '/api/tools/item/$itemId/embed-metadata',
      queryParameters: <String, String>{
        'backup': backup ? '1' : '0',
        if (forceEmbedChapters) 'forceEmbedChapters': '1',
      },
    ).toString();

    return _postStatusOnly(
      route: route,
      bodyData: const <String, dynamic>{},
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
    );
  }

  Future<bool> startEncodeM4b(
    String itemId, {
    required String codec,
    required String bitrate,
    required int channels,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    final route = Uri(
      path: '/api/tools/item/$itemId/encode-m4b',
      queryParameters: <String, String>{
        if (codec.trim().isNotEmpty) 'codec': codec.trim(),
        if (bitrate.trim().isNotEmpty) 'bitrate': bitrate.trim(),
        'channels': channels.toString(),
      },
    ).toString();

    return _postStatusOnly(
      route: route,
      bodyData: const <String, dynamic>{},
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
    );
  }

  Future<bool> cancelEncodeM4b(
    String itemId, {
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
  }) async {
    return ABSApi.makeApiDeleteRequest(
      route: '/api/tools/item/$itemId/encode-m4b',
      cancelToken: cancelToken,
      headers: headers,
      extra: extra,
      dio: _dio,
    );
  }
}
