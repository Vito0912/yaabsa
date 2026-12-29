import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/interceptors/cache_interceptor.dart';

class _OfflineAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    throw DioException(requestOptions: options, type: DioExceptionType.connectionError);
  }

  @override
  void close({bool force = false}) {}
}

class _ForbiddenAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString('Forbidden', 403);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('detail lookups do not restore cached data after permission denial', () async {
    final container = ProviderContainer(
      overrides: [currentUserProvider.overrideWith((ref) => Stream.value(null))],
    );
    addTearDown(container.dispose);
    final dio = Dio(BaseOptions(baseUrl: 'https://test.invalid'))
      ..httpClientAdapter = _ForbiddenAdapter()
      ..interceptors.add(CacheInterceptor(container));
    addTearDown(dio.close);
    final api = ABSApi(dio: dio, interceptors: []);
    const extra = {'noCache': true, 'cacheFallbackOnNetworkErrorOnly': true};

    await expectLater(api.getListApi().getCollection('id', extra: extra), throwsA(isA<DioException>()));
    await expectLater(api.getListApi().getPlaylist('id', extra: extra), throwsA(isA<DioException>()));
  });

  test('fresh membership validation cannot fall back to the offline cache', () async {
    final container = ProviderContainer(
      overrides: [currentUserProvider.overrideWith((ref) => Stream.value(null))],
    );
    addTearDown(container.dispose);
    final dio = Dio(BaseOptions(baseUrl: 'https://test.invalid'))
      ..httpClientAdapter = _OfflineAdapter()
      ..interceptors.add(CacheInterceptor(container));
    addTearDown(dio.close);
    final api = ABSApi(dio: dio, interceptors: []);
    // No cache database is initialized: a fallback attempt would fail here.
    await expectLater(
      api.getListApi().getAllLibraryCollections('library', forceServer: true, extra: {'skipCacheOnError': true}),
      throwsA(isA<DioException>()),
    );
    await expectLater(
      api.getListApi().getAllLibraryPlaylists('library', forceServer: true, extra: {'skipCacheOnError': true}),
      throwsA(isA<DioException>()),
    );
  });
}
