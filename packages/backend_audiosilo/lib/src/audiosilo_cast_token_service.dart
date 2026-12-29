import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_account_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloCastTokenService implements BackendCastTokenService {
  AudioSiloCastTokenService({required this._client});

  final BackendDioClient _client;

  @override
  Future<CastToken> mintCastToken(String itemId) async {
    final ref = requireAudioSiloRef(itemId);
    final response = await _client.requestObject<AudioSiloCastTokenDto>(
      '/api/v1/cast/token',
      method: 'POST',
      data: <String, dynamic>{'library_id': libraryIdForBody(ref.libraryId), 'path': ref.relPath},
      fromJson: AudioSiloCastTokenDto.fromJson,
      noCache: true,
    );

    final token = response.token;
    if (token == null) {
      throw const BackendServerException('AudioSilo cast token response missing token');
    }

    return CastToken(token: token, expiresAtEpochMs: parseIsoEpochMs(response.expiresAt));
  }
}
