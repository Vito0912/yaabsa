import 'package:meta/meta.dart';

@immutable
sealed class BackendException implements Exception {
  const BackendException(this.message, {this.statusCode, this.cause, this.stackTrace});

  final String message;
  final int? statusCode;
  final Object? cause;
  final StackTrace? stackTrace;

  @override
  String toString() {
    final codeSuffix = statusCode == null ? '' : ' (HTTP $statusCode)';
    return '$runtimeType$codeSuffix: $message';
  }
}

final class BackendNetworkException extends BackendException {
  const BackendNetworkException(super.message, {super.statusCode, super.cause, super.stackTrace});
}

final class BackendUnauthorizedException extends BackendException {
  const BackendUnauthorizedException(
    super.message, {
    super.statusCode = 401,
    this.isServerVerified = true,
    this.serverAuthCode,
    super.cause,
    super.stackTrace,
  });

  final bool isServerVerified;
  final String? serverAuthCode;
}

final class BackendForbiddenException extends BackendException {
  const BackendForbiddenException(super.message, {super.statusCode = 403, super.cause, super.stackTrace});
}

final class BackendNotFoundException extends BackendException {
  const BackendNotFoundException(super.message, {super.statusCode = 404, super.cause, super.stackTrace});
}

final class BackendValidationException extends BackendException {
  const BackendValidationException(super.message, {super.statusCode = 400, super.cause, super.stackTrace});
}

final class BackendUnsupportedException extends BackendException {
  const BackendUnsupportedException(super.message, {super.cause, super.stackTrace});
}

final class BackendServerException extends BackendException {
  const BackendServerException(super.message, {super.statusCode, super.cause, super.stackTrace});
}
