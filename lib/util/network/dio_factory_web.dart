import 'package:dio/dio.dart';

Dio createNativeDio({BaseOptions? options, bool usePlatformCookies = true}) {
  return Dio(options);
}
