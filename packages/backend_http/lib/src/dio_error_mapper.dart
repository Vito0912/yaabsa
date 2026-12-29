import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';

BackendException mapDioErrorToBackendException(Object error, [StackTrace? stackTrace]) {
  if (error is BackendException) {
    return error;
  }

  if (error is! DioException) {
    return BackendServerException(error.toString(), cause: error, stackTrace: stackTrace);
  }

  final innerBackendError = error.error;
  if (innerBackendError is BackendException) {
    return innerBackendError;
  }

  final statusCode = error.response?.statusCode;
  final message = _extractMessage(error);

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
    case DioExceptionType.connectionError:
    case DioExceptionType.cancel:
      return BackendNetworkException(
        message,
        statusCode: statusCode,
        cause: error,
        stackTrace: stackTrace ?? error.stackTrace,
      );
    case DioExceptionType.badCertificate:
      return BackendNetworkException(
        message,
        statusCode: statusCode,
        cause: error,
        stackTrace: stackTrace ?? error.stackTrace,
      );
    case DioExceptionType.badResponse:
      return _mapStatusCode(
        statusCode: statusCode,
        message: message,
        error: error,
        stackTrace: stackTrace ?? error.stackTrace,
      );
    case DioExceptionType.unknown:
      if (statusCode != null) {
        return _mapStatusCode(
          statusCode: statusCode,
          message: message,
          error: error,
          stackTrace: stackTrace ?? error.stackTrace,
        );
      }

      return BackendNetworkException(message, cause: error, stackTrace: stackTrace ?? error.stackTrace);
  }
}

BackendException _mapStatusCode({
  required int? statusCode,
  required String message,
  required DioException error,
  required StackTrace stackTrace,
}) {
  if (statusCode == 401) {
    return BackendUnauthorizedException(message, statusCode: statusCode, cause: error, stackTrace: stackTrace);
  }

  if (statusCode == 403) {
    return BackendForbiddenException(message, statusCode: statusCode, cause: error, stackTrace: stackTrace);
  }

  if (statusCode == 404) {
    return BackendNotFoundException(message, statusCode: statusCode, cause: error, stackTrace: stackTrace);
  }

  if (statusCode == 400 || statusCode == 422) {
    return BackendValidationException(message, statusCode: statusCode, cause: error, stackTrace: stackTrace);
  }

  if (statusCode == 502 || statusCode == 503 || statusCode == 504) {
    return BackendNetworkException(message, statusCode: statusCode, cause: error, stackTrace: stackTrace);
  }

  return BackendServerException(message, statusCode: statusCode, cause: error, stackTrace: stackTrace);
}

String _extractMessage(DioException error) {
  final data = error.response?.data;
  if (data is Map) {
    final nestedError = data['error'] ?? data['message'] ?? data['detail'];
    if (nestedError is String && nestedError.trim().isNotEmpty) {
      return nestedError.trim();
    }
  }

  if (data is String && data.trim().isNotEmpty && data.length < 300) {
    return data.trim();
  }

  final dioMessage = error.message;
  if (dioMessage != null && dioMessage.trim().isNotEmpty) {
    return dioMessage.trim();
  }

  final innerError = error.error;
  if (innerError != null) {
    final innerText = innerError.toString().trim();
    if (innerText.isNotEmpty) {
      return innerText;
    }
  }

  return error.type.name;
}
