import 'package:backend_core/backend_core.dart';
import 'package:flutter/services.dart';

/// Phone side: hands a freshly created token pair to the watch that is
/// waiting on a pending pairing request.
Future<bool> sendWearCredentialsToWatch({
  required BackendTypeId backendType,
  required bool isApiKey,
  required String serverUrl,
  required String accessToken,
  String? refreshToken,
  Map<String, String>? headers,
}) async {
  const channel = MethodChannel('de.vito0912.yaabsa/wear_data');
  try {
    final sent = await channel.invokeMethod<bool>('sendWearCredentials', {
      'backendType': backendType.value,
      'isApiKey': isApiKey,
      'serverUrl': serverUrl,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'headers': headers,
    });
    return sent ?? false;
  } on PlatformException catch (_) {
    return false;
  }
}
