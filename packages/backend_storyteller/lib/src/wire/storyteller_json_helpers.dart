import 'package:backend_http/backend_http.dart';

int? storytellerParseEpochMs(Object? raw) {
  if (raw == null) {
    return null;
  }

  if (raw is num) {
    if (!raw.isFinite) {
      return null;
    }

    final value = raw.toInt();
    if (value <= 0) {
      return null;
    }

    // Treat 10-digit values as seconds since epoch.
    return value < 100000000000 ? value * 1000 : value;
  }

  final text = jsonNonEmptyString(raw);
  if (text == null) {
    return null;
  }

  final parsedNumber = num.tryParse(text);
  if (parsedNumber != null) {
    return storytellerParseEpochMs(parsedNumber);
  }

  return parseIsoEpochMs(text);
}

Uri storytellerBookFileUri({required String baseUrl, required String bookUuid, required String format}) {
  final path = '/api/v2/books/${Uri.encodeComponent(bookUuid)}/files';
  return Uri.parse(joinUrlPath(baseUrl, path)).replace(queryParameters: <String, String>{'format': format});
}
