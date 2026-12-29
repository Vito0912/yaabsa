import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_account_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_json_helpers.dart';

class StorytellerAccountSecurityService implements BackendAccountSecurityService {
  StorytellerAccountSecurityService({required this._client});

  final BackendDioClient _client;

  @override
  Future<void> changePassword({required String currentPassword, required String newPassword}) async {
    await _client.request<dynamic>(
      '/api/v2/user',
      method: 'PUT',
      data: <String, dynamic>{'password': newPassword},
      noCache: true,
    );
  }

  @override
  Future<String> generateRecoveryCode() {
    throw const BackendUnsupportedException('Storyteller does not support recovery codes');
  }

  @override
  Future<void> deleteRecoveryCode() {
    throw const BackendUnsupportedException('Storyteller does not support recovery codes');
  }

  @override
  Future<ServerAddresses> fetchServerAddresses() {
    throw const BackendUnsupportedException('Storyteller does not expose alternate server addresses');
  }
}

class StorytellerUserTokensService implements BackendUserTokensService {
  StorytellerUserTokensService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<PersonalApiToken>> listApiTokens() async {
    final response = await _client.request<dynamic>('/api/v2/user/tokens', method: 'GET', noCache: true);
    final raw = response.data;
    if (raw is! List) {
      return const <PersonalApiToken>[];
    }

    final tokens = <PersonalApiToken>[];
    for (final entry in raw) {
      if (entry is! Map) {
        continue;
      }

      final map = jsonMapFromDynamic(entry);
      final id = jsonNonEmptyString(map['uuid']);
      if (id == null) {
        continue;
      }

      tokens.add(
        PersonalApiToken(
          id: id,
          label: jsonNonEmptyString(map['name']) ?? id,
          createdAtEpochMs: storytellerParseEpochMs(map['createdAt']),
          lastUsedEpochMs: storytellerParseEpochMs(map['lastUsedAt']),
        ),
      );
    }

    return List<PersonalApiToken>.unmodifiable(tokens);
  }

  @override
  Future<CreatedPersonalApiToken> createApiToken({required String label}) async {
    final dto = await _client.requestObject<StorytellerApiTokenDto>(
      '/api/v2/user/tokens',
      method: 'POST',
      data: <String, dynamic>{'name': label, 'access': 'full', 'expiration': 'never'},
      fromJson: StorytellerApiTokenDto.fromJson,
      noCache: true,
    );

    final tokenValue = dto.token;
    if (tokenValue == null) {
      throw const BackendServerException('Storyteller API token response missing token');
    }

    final id = label;
    return CreatedPersonalApiToken(
      secret: tokenValue,
      token: PersonalApiToken(id: id, label: label),
    );
  }

  @override
  Future<void> revokeApiToken(String tokenId) async {
    await _client.request<dynamic>(
      '/api/v2/user/tokens/${Uri.encodeComponent(tokenId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<ReaderSyncTokensOverview> listReaderTokens() {
    throw const BackendUnsupportedException('Storyteller does not expose reader sync tokens');
  }

  @override
  Future<CreatedReaderSyncToken> createReaderToken({required String name}) {
    throw const BackendUnsupportedException('Storyteller does not expose reader sync tokens');
  }

  @override
  Future<void> revokeReaderToken(String tokenId) {
    throw const BackendUnsupportedException('Storyteller does not expose reader sync tokens');
  }
}
