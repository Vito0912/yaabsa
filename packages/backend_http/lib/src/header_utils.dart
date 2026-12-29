import 'package:backend_http/src/json_value_parsers.dart';

Map<String, String> buildAuthHeaders({
  Map<String, dynamic>? baseHeaders,
  Map<String, String>? customHeaders,
  String? bearerToken,
  String? userAgent,
  Uri? targetUri,
  Uri? trustedOrigin,
}) {
  final headers = <String, String>{};

  void mergeHeaders(Map<String, Object?>? source) {
    if (source == null || source.isEmpty) {
      return;
    }

    for (final entry in source.entries) {
      final key = entry.key.trim();
      final value = jsonNonEmptyString(entry.value);
      if (key.isEmpty || value == null) {
        continue;
      }

      if (key.toLowerCase() == 'authorization') {
        continue;
      }

      headers[key] = value;
    }
  }

  mergeHeaders(baseHeaders);
  mergeHeaders(customHeaders);

  final normalizedUserAgent = userAgent?.trim();
  if (normalizedUserAgent != null && normalizedUserAgent.isNotEmpty) {
    headers['User-Agent'] = normalizedUserAgent;
  }

  final allowAuthHeader = _isSameOrigin(targetUri, trustedOrigin);
  final normalizedToken = bearerToken?.trim();
  if (allowAuthHeader && normalizedToken != null && normalizedToken.isNotEmpty) {
    headers['Authorization'] = 'Bearer $normalizedToken';
  }

  return headers;
}

bool _isSameOrigin(Uri? targetUri, Uri? trustedOrigin) {
  if (targetUri == null || trustedOrigin == null) {
    return true;
  }

  return targetUri.scheme.toLowerCase() == trustedOrigin.scheme.toLowerCase() &&
      targetUri.host.toLowerCase() == trustedOrigin.host.toLowerCase() &&
      targetUri.port == trustedOrigin.port;
}
