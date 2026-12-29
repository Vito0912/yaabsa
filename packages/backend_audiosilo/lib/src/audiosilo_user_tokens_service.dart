import 'package:backend_audiosilo/src/wire/audiosilo_account_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloUserTokensService implements BackendUserTokensService {
  AudioSiloUserTokensService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<PersonalApiToken>> listApiTokens() async {
    final response = await _client.requestObject<AudioSiloApiKeysDto>(
      '/api/v1/auth/tokens',
      method: 'GET',
      fromJson: AudioSiloApiKeysDto.fromJson,
      noCache: true,
    );

    final tokens = <PersonalApiToken>[];
    for (final dto in response.apiKeys) {
      tokens.add(_parsePersonalApiToken(dto));
    }

    return List<PersonalApiToken>.unmodifiable(tokens);
  }

  @override
  Future<CreatedPersonalApiToken> createApiToken({required String label}) async {
    final response = await _client.requestObject<AudioSiloIssuedKeyDto>(
      '/api/v1/auth/tokens',
      method: 'POST',
      data: <String, dynamic>{'label': label.trim()},
      fromJson: AudioSiloIssuedKeyDto.fromJson,
      noCache: true,
    );

    final secret = response.token;
    final keyNode = response.apiKey;
    if (secret == null) {
      throw const BackendServerException('AudioSilo create API token response missing token or api_key');
    }

    return CreatedPersonalApiToken(secret: secret, token: _parsePersonalApiToken(keyNode));
  }

  @override
  Future<void> revokeApiToken(String tokenId) async {
    await _client.request<dynamic>(
      '/api/v1/auth/tokens/${Uri.encodeComponent(tokenId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<ReaderSyncTokensOverview> listReaderTokens() async {
    final response = await _client.requestObject<AudioSiloReadersDto>(
      '/api/v1/me/reader-tokens',
      method: 'GET',
      fromJson: AudioSiloReadersDto.fromJson,
      noCache: true,
    );

    final tokens = <ReaderSyncToken>[];
    for (final dto in response.readers) {
      tokens.add(_parseReaderToken(dto));
    }

    return ReaderSyncTokensOverview(
      username: response.username ?? '',
      syncPath: response.kosyncPath,
      opdsPath: response.opdsPath,
      tokens: List<ReaderSyncToken>.unmodifiable(tokens),
    );
  }

  @override
  Future<CreatedReaderSyncToken> createReaderToken({required String name}) async {
    final response = await _client.requestObject<AudioSiloIssuedReaderDto>(
      '/api/v1/me/reader-tokens',
      method: 'POST',
      data: <String, dynamic>{'name': name.trim()},
      fromJson: AudioSiloIssuedReaderDto.fromJson,
      noCache: true,
    );

    final secret = response.secret;
    final readerNode = response.reader;
    if (secret == null) {
      throw const BackendServerException('AudioSilo create reader token response missing secret or reader');
    }

    return CreatedReaderSyncToken(
      secret: secret,
      username: response.username ?? '',
      syncPath: response.kosyncPath,
      opdsPath: response.opdsPath,
      token: _parseReaderToken(readerNode),
    );
  }

  @override
  Future<void> revokeReaderToken(String tokenId) async {
    await _client.request<dynamic>(
      '/api/v1/me/reader-tokens/${Uri.encodeComponent(tokenId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  PersonalApiToken _parsePersonalApiToken(AudioSiloApiKeyDto map) {
    return PersonalApiToken(
      id: map.id ?? '',
      label: map.label ?? '',
      createdAtEpochMs: parseIsoEpochMs(map.createdAt),
      lastUsedEpochMs: parseIsoEpochMs(map.lastSeen),
    );
  }

  ReaderSyncToken _parseReaderToken(AudioSiloReaderDto map) {
    return ReaderSyncToken(
      id: map.id ?? '',
      name: map.name ?? '',
      createdAtEpochMs: parseIsoEpochMs(map.createdAt),
      lastUsedEpochMs: parseIsoEpochMs(map.lastSeen),
    );
  }
}
