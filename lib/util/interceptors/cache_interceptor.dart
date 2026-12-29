import 'dart:async';
import 'dart:convert';

import 'package:backend_http/backend_http.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:yaabsa/util/network/dio_factory.dart';
import 'package:yaabsa/util/setting_key.dart';
import 'package:yaabsa/util/l10n.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sembast/sembast.dart';

part 'cache_storage.dart';

const List<CacheRouteDefinition> cacheRouteDefinitions = [
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteLibraries,
    labelKey: CacheRouteLabel.librariesList,
    pathPattern: '/api/libraries',
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteLibraryById,
    labelKey: CacheRouteLabel.libraryDetails,
    pathPattern: '/api/libraries/{uuidv4}',
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteLibraryItems,
    labelKey: CacheRouteLabel.libraryItems,
    pathPattern: '/api/libraries/{uuidv4}/items',
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteItemById,
    labelKey: CacheRouteLabel.itemDetails,
    pathPattern: '/api/items/{uuidv4}',
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteItemChild,
    labelKey: CacheRouteLabel.itemResource,
    pathPattern: '/api/items/{uuidv4}/{uuidv4}',
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteLibraryFilterData,
    labelKey: CacheRouteLabel.libraryFilterData,
    pathPattern: '/api/libraries/{uuidv4}/filterdata',
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteLibrarySeries,
    labelKey: CacheRouteLabel.librarySeries,
    pathPattern: '/api/libraries/{uuidv4}/series',
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRoutePlaylists,
    labelKey: CacheRouteLabel.playlists,
    pathPattern: '/api/playlists',
    additionalPathPatterns: ['/api/libraries/{uuidv4}/playlists', '/api/playlists/{uuidv4}'],
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteCollections,
    labelKey: CacheRouteLabel.collections,
    pathPattern: '/api/collections',
    additionalPathPatterns: ['/api/libraries/{uuidv4}/collections', '/api/collections/{uuidv4}'],
    cacheDuration: Duration(days: 7),
  ),
  CacheRouteDefinition(
    settingKey: SettingKeys.cacheRouteMe,
    labelKey: CacheRouteLabel.currentUserProfile,
    pathPattern: '/api/me',
    cacheDuration: Duration(days: 1),
    aggressiveCache: true,
  ),
];

// TODO: Replace by Drift cache
class CacheInterceptor extends Interceptor {
  final ProviderContainer container;
  final bool cachingEnabled;
  final bool boostLoading;
  final Map<String, bool> routeEnabledBySettingKey;

  CacheInterceptor(
    this.container, {
    this.cachingEnabled = true,
    this.boostLoading = false,
    this.routeEnabledBySettingKey = const {},
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final operations = _cacheOperations(container);
    options.extra.putIfAbsent('_yaabsaCacheKey', () => _getCacheKey(options.uri));
    options.extra.putIfAbsent('_yaabsaCacheEpoch', () => operations.epoch);
    if (options.extra['noCache'] == true ||
        options.extra['doNotCache'] == true ||
        options.responseType == ResponseType.stream) {
      return handler.next(options);
    }

    final matchingRoute = _getMatchingRoute(options);

    if (matchingRoute != null) {
      final cacheKey = options.extra['_yaabsaCacheKey'] as String;
      await operations.pending;
      final cachedData = await _cacheStore.record(cacheKey).get(cacheDb);

      if (cachedData != null) {
        final DateTime cachedTime = DateTime.parse(cachedData['timestamp']);
        final DateTime now = DateTime.now();
        final isFresh = now.difference(cachedTime) < matchingRoute.cacheDuration;
        final serverReachable = container.read(serverReachabilityProvider);

        if (isFresh || !serverReachable) {
          final decodedHeaders = jsonDecode(cachedData['headers']) as Map<String, dynamic>;
          final headers = decodedHeaders.map<String, List<String>>((key, dynamic value) {
            if (value is List) {
              return MapEntry(key, value.cast<String>());
            } else {
              throw Exception("Expected a List<String> but got something else");
            }
          });

          logger(
            isFresh ? 'Cache hit: ${options.uri.toString()}' : 'Offline cache hit: ${options.uri.toString()}',
            tag: 'CacheInterceptor',
            level: InfoLevel.debug,
          );
          handler.resolve(
            Response(
              requestOptions: options,
              data: cachedData['data'],
              statusCode: cachedData['statusCode'],
              statusMessage: cachedData['statusMessage'],
              headers: Headers.fromMap(headers),
              extra: const {'yaabsaFromCache': true},
            ),
          );

          if (boostLoading && serverReachable) {
            unawaited(_refreshCachedResponse(options, cacheKey));
          }
          return;
        } else {
          logger('Cache expired: ${options.uri.toString()}', tag: 'CacheInterceptor', level: InfoLevel.debug);
        }
      }
    }

    return handler.next(options);
  }

  Future<void> _refreshCachedResponse(RequestOptions options, String cacheKey) async {
    final operations = _cacheOperations(container);
    if (!operations.refreshing.add(cacheKey)) {
      return;
    }

    final dio = createNativeDio();
    dio.interceptors.add(this);
    final refreshedExtra = Map<String, dynamic>.from(options.extra)
      ..['noCache'] = true
      ..['skipCacheOnError'] = true;
    final refreshedOptions = options.copyWith(extra: refreshedExtra, cancelToken: CancelToken());

    try {
      await dio.fetch<Object?>(refreshedOptions);
      await operations.pending;
    } catch (error) {
      logger('Background cache refresh failed: $error', tag: 'CacheInterceptor', level: InfoLevel.debug);
    } finally {
      dio.close(force: true);
      operations.refreshing.remove(cacheKey);
    }
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    if (response.requestOptions.extra['doNotCache'] == true ||
        response.requestOptions.responseType == ResponseType.stream) {
      return handler.next(response);
    }
    final matchingRoute = _getMatchingRoute(response.requestOptions);

    if (matchingRoute != null &&
        response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300) {
      final operations = _cacheOperations(container);
      final options = response.requestOptions;
      final cacheKey = options.extra['_yaabsaCacheKey'] as String? ?? _getCacheKey(options.uri);
      final epoch = options.extra['_yaabsaCacheEpoch'] as int? ?? operations.epoch;
      final record = <String, dynamic>{
        'data': response.data,
        'statusCode': response.statusCode,
        'statusMessage': response.statusMessage,
        'headers': jsonEncode(response.headers.map),
        'timestamp': DateTime.now().toIso8601String(),
      };
      unawaited(
        operations
            .enqueue(() async {
              if (epoch == operations.epoch) {
                await _cacheStore.record(cacheKey).put(cacheDb, record);
              }
            })
            .catchError((Object error, StackTrace stack) {
              logger('Failed to persist response cache: $error', tag: 'CacheInterceptor', level: InfoLevel.warning);
            }),
      );
    }

    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // noCache bypasses request-time lookup but still permits the fallback below.
    // Fresh validation and post-save synchronization must not return stale data.
    // skipCacheOnError still allows successful responses to update the cache.
    if (err.requestOptions.extra['doNotCache'] == true ||
        err.requestOptions.extra['skipCacheOnError'] == true ||
        (err.requestOptions.extra['cacheFallbackOnNetworkErrorOnly'] == true &&
            err.response?.statusCode != null &&
            err.response!.statusCode! < 500) ||
        err.requestOptions.responseType == ResponseType.stream) {
      return handler.next(err);
    }
    final matchingRoute = _getMatchingRoute(err.requestOptions);

    if (matchingRoute != null) {
      final String cacheKey = _getCacheKey(err.requestOptions.uri);
      _cacheStore.record(cacheKey).get(cacheDb).then((cachedData) {
        if (cachedData != null) {
          try {
            final decodedHeaders = jsonDecode(cachedData['headers']) as Map<String, dynamic>;
            final headers = decodedHeaders.map<String, List<String>>((key, dynamic value) {
              if (value is List) {
                return MapEntry(key, value.cast<String>());
              }
              throw Exception("Expected a List<String> but got something else");
            });

            return handler.resolve(
              Response(
                requestOptions: err.requestOptions,
                data: cachedData['data'],
                statusCode: cachedData['statusCode'],
                statusMessage: cachedData['statusMessage'],
                headers: Headers.fromMap(headers),
                extra: const {'yaabsaFromCache': true},
              ),
            );
          } catch (e) {
            logger('Error while serving from cache: $e', tag: 'CacheInterceptor', level: InfoLevel.debug);
            return handler.next(err);
          }
        } else {
          return handler.next(err);
        }
      });
    } else {
      return handler.next(err);
    }
  }

  CacheRouteDefinition? _getMatchingRoute(RequestOptions options) {
    if (!cachingEnabled) {
      return null;
    }

    if (options.method.toUpperCase() != 'GET') {
      return null;
    }

    final bucketDefinition = _routeDefinitionForBucketExtra(options.extra[CacheBucket.extraKey]);
    if (bucketDefinition != null) {
      if (!_isRouteEnabled(bucketDefinition.settingKey)) {
        return null;
      }

      return bucketDefinition;
    }

    for (var routePattern in cacheRouteDefinitions) {
      if (routePattern.matches(options.path)) {
        if (!_isRouteEnabled(routePattern.settingKey)) {
          continue;
        }

        return routePattern;
      }
    }

    return null;
  }

  CacheRouteDefinition? _routeDefinitionForBucketExtra(Object? rawBucket) {
    if (rawBucket == null) {
      return null;
    }

    final bucketName = rawBucket is CacheBucket ? rawBucket.name : rawBucket.toString();
    final settingKey = switch (bucketName) {
      'libraries' => SettingKeys.cacheRouteLibraries,
      'libraryDetails' => SettingKeys.cacheRouteLibraryById,
      'libraryItems' => SettingKeys.cacheRouteLibraryItems,
      'itemDetails' => SettingKeys.cacheRouteItemById,
      'itemChild' => SettingKeys.cacheRouteItemChild,
      'libraryFilterData' => SettingKeys.cacheRouteLibraryFilterData,
      'librarySeries' => SettingKeys.cacheRouteLibrarySeries,
      'playlists' => SettingKeys.cacheRoutePlaylists,
      'collections' => SettingKeys.cacheRouteCollections,
      'userProfile' => SettingKeys.cacheRouteMe,
      _ => null,
    };

    if (settingKey == null) {
      return null;
    }

    for (final definition in cacheRouteDefinitions) {
      if (definition.settingKey == settingKey) {
        return definition;
      }
    }

    return null;
  }

  bool _isRouteEnabled(String settingKey) {
    return routeEnabledBySettingKey[settingKey] ?? true;
  }

  String _getCacheKey(Uri uri) {
    final user = container.read(currentUserProvider).value;
    return '${user?.id}${uri.toString()}';
  }
}

class CacheRouteDefinition {
  final String settingKey;
  final CacheRouteLabel labelKey;
  final String pathPattern;
  final List<String> additionalPathPatterns;
  final Duration cacheDuration;
  final bool aggressiveCache;

  const CacheRouteDefinition({
    required this.settingKey,
    required this.labelKey,
    required this.pathPattern,
    this.additionalPathPatterns = const [],
    required this.cacheDuration,
    this.aggressiveCache = false,
  });

  String get label {
    final l10n = currentAppLocalizations();
    return switch (labelKey) {
      CacheRouteLabel.librariesList => l10n.cacheLibrariesList,
      CacheRouteLabel.libraryDetails => l10n.cacheLibraryDetails,
      CacheRouteLabel.libraryItems => l10n.libraryItems,
      CacheRouteLabel.itemDetails => l10n.cacheItemDetails,
      CacheRouteLabel.itemResource => l10n.cacheItemResource,
      CacheRouteLabel.libraryFilterData => l10n.cacheLibraryFilterData,
      CacheRouteLabel.librarySeries => l10n.cacheLibrarySeries,
      CacheRouteLabel.playlists => l10n.navPlaylists,
      CacheRouteLabel.collections => l10n.navCollections,
      CacheRouteLabel.currentUserProfile => l10n.cacheCurrentUserProfile,
    };
  }

  bool matches(String path) {
    return [pathPattern, ...additionalPathPatterns].any((pattern) => _matchesPattern(pattern, path));
  }

  bool _matchesPattern(String pattern, String path) {
    final patternSegments = pattern.split('/');
    final pathSegments = Uri.parse(path).path.split('/');

    if (patternSegments.length != pathSegments.length) {
      return false;
    }

    for (var i = 0; i < patternSegments.length; i++) {
      if (patternSegments[i].startsWith('{') && patternSegments[i].endsWith('}')) {
        continue;
      }
      if (patternSegments[i] != pathSegments[i]) {
        return false;
      }
    }

    return true;
  }
}

enum CacheRouteLabel {
  librariesList,
  libraryDetails,
  libraryItems,
  itemDetails,
  itemResource,
  libraryFilterData,
  librarySeries,
  playlists,
  collections,
  currentUserProfile,
}
