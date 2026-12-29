import 'package:yaabsa/provider/core/server_reachability_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ABSInterceptor extends Interceptor {
  const ABSInterceptor(this.container, {required this.ownerUserId});

  final ProviderContainer container;
  final String ownerUserId;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (_isConnectivityFailure(err) && _isCurrentServerRequest(err.requestOptions)) {
      container.read(serverReachabilityProvider.notifier).reportConnectionFailure();
    }
    handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final status = response.statusCode;
    if (status != null &&
        status >= 200 &&
        status < 300 &&
        response.extra['yaabsaFromCache'] != true &&
        _isCurrentServerRequest(response.requestOptions)) {
      container.read(serverReachabilityProvider.notifier).reportSuccessfulResponse();
    }
    handler.next(response);
  }

  bool _isCurrentServerRequest(RequestOptions options) {
    final user = container.read(currentUserProvider).value;
    final url = user?.server?.url;
    if (user?.id != ownerUserId || url == null) {
      return false;
    }

    final serverUri = Uri.tryParse(url);
    final requestBaseUri = Uri.tryParse(options.baseUrl);
    final requestUri = options.uri;
    if (serverUri == null || requestBaseUri == null) {
      return false;
    }

    return _sameServerOrigin(serverUri, requestUri) &&
        _sameServerOrigin(serverUri, requestBaseUri) &&
        serverUri.path.replaceFirst(RegExp(r'/+$'), '') == requestBaseUri.path.replaceFirst(RegExp(r'/+$'), '');
  }

  bool _sameServerOrigin(Uri left, Uri right) {
    return left.scheme == right.scheme && left.host == right.host && left.port == right.port;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger('Request: ${options.uri.toString()}', tag: 'ABSInterceptor', level: InfoLevel.debug);
    return handler.next(options);
  }

  bool _isConnectivityFailure(DioException err) {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError) {
      logger('${err.requestOptions.uri} failed with ${err.type}', tag: 'ABSInterceptor', level: InfoLevel.info);
      return true;
    }

    if (err.type == DioExceptionType.badResponse) {
      final statusCode = err.response?.statusCode;
      if (statusCode == 502 || statusCode == 503 || statusCode == 504) {
        return true;
      }
    }

    return false;
  }
}
