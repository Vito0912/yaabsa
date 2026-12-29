import 'dart:convert';

class AudioSiloItemRef {
  const AudioSiloItemRef({required this.libraryId, required this.relPath});

  final String libraryId;
  final String relPath;
}

class AudioSiloIdCodec {
  AudioSiloIdCodec._();

  static const String _prefix = 'as1_';

  static String encode({required String libraryId, required String relPath}) {
    final payload = jsonEncode(<String>[libraryId, relPath]);
    final encoded = base64Url.encode(utf8.encode(payload)).replaceAll('=', '');
    return '$_prefix$encoded';
  }

  static AudioSiloItemRef? tryDecode(String opaqueId) {
    if (!opaqueId.startsWith(_prefix)) {
      return null;
    }

    final body = opaqueId.substring(_prefix.length);
    if (body.isEmpty) {
      return null;
    }

    try {
      final padded = base64Url.normalize(body);
      final decoded = jsonDecode(utf8.decode(base64Url.decode(padded)));
      if (decoded is! List || decoded.length != 2) {
        return null;
      }

      final libraryId = decoded[0]?.toString();
      final relPath = decoded[1]?.toString();
      if (libraryId == null || libraryId.isEmpty || relPath == null) {
        return null;
      }

      return AudioSiloItemRef(libraryId: libraryId, relPath: relPath);
    } catch (_) {
      return null;
    }
  }
}
