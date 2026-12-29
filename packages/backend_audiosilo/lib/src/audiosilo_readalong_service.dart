import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_engagement_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:dio/dio.dart';

class AudioSiloReadAlongService implements BackendReadAlongService {
  AudioSiloReadAlongService({required this._client});

  final BackendDioClient _client;

  @override
  Future<ReadAlongAlignment?> fetchReadAlong(String itemId, {String? ifNoneMatch}) async {
    final ref = requireAudioSiloRef(itemId);
    final trimmedEtag = jsonNonEmptyString(ifNoneMatch);
    final headers = <String, dynamic>{'If-None-Match': ?trimmedEtag};

    try {
      final response = await _client.dio.request<dynamic>(
        '/api/v1/libraries/${Uri.encodeComponent(ref.libraryId)}/readalong',
        queryParameters: <String, dynamic>{'path': ref.relPath},
        options: Options(
          method: 'GET',
          headers: headers.isEmpty ? null : headers,
          validateStatus: (status) {
            if (status == null) {
              return false;
            }

            return (status >= 200 && status < 300) || status == 304 || status == 404 || status == 409;
          },
        ),
      );

      final statusCode = response.statusCode ?? 0;
      if (statusCode == 304 || statusCode == 404) {
        return null;
      }

      final normalized = BackendDioClient.normalizeJsonResponsePayload(response.data);
      if (normalized is! Map) {
        throw const BackendServerException('Expected an AudioSilo read-along object');
      }
      final payload = jsonMapFromDynamic(normalized);

      if (statusCode == 409) {
        final stale = AudioSiloStaleAlignmentDto.fromJson(payload);
        return ReadAlongAlignment(state: 'stale', reason: stale.reason);
      }

      return ReadAlongAlignment(
        state: 'ready',
        payload: Map<String, Object?>.from(payload),
        etag: jsonNonEmptyString(response.headers.value('etag')),
      );
    } on BackendException {
      rethrow;
    } catch (error, stackTrace) {
      throw mapDioErrorToBackendException(error, stackTrace);
    }
  }
}
