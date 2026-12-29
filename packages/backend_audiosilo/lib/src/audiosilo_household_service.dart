import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_user_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_account_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_household_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloHouseholdService implements BackendHouseholdService {
  AudioSiloHouseholdService({required this._client, required this._coverResolver});

  final BackendDioClient _client;
  final AudioSiloCoverResolver _coverResolver;

  @override
  Future<HouseholdSettings> getSettings() async {
    final response = await _client.requestObject<AudioSiloHouseSettingsDto>(
      '/api/v1/me/household',
      method: 'GET',
      fromJson: AudioSiloHouseSettingsDto.fromJson,
      noCache: true,
    );

    return HouseholdSettings(shareListening: response.shareListening ?? false);
  }

  @override
  Future<HouseholdSettings> setShareListening({required bool shareListening}) async {
    final response = await _client.requestObject<AudioSiloHouseSettingsDto>(
      '/api/v1/me/household',
      method: 'PUT',
      data: <String, dynamic>{'share_listening': shareListening},
      fromJson: AudioSiloHouseSettingsDto.fromJson,
      noCache: true,
    );

    return HouseholdSettings(shareListening: response.shareListening ?? shareListening);
  }

  @override
  Future<HouseholdListeningOverview> fetchHouseListening() async {
    final response = await _client.requestObject<AudioSiloListeningDto>(
      '/api/v1/household/listening',
      method: 'GET',
      fromJson: AudioSiloListeningDto.fromJson,
      noCache: true,
    );

    final sharing = response.sharing ?? false;
    final entries = <HouseholdListeningEntry>[];
    for (final row in response.listening) {
      final outsideGrant = row.outsideGrant ?? false;
      final libraryId = row.libraryId;
      final relPath = row.path;
      final itemId = (!outsideGrant && libraryId != null && relPath != null)
          ? AudioSiloIdCodec.encode(libraryId: libraryId, relPath: relPath)
          : null;
      final coverVersion = row.coverVersion;

      entries.add(
        HouseholdListeningEntry(
          userId: row.userId ?? '',
          username: row.username ?? '',
          itemId: itemId,
          title: row.title ?? '',
          author: row.author,
          state: row.state ?? 'listening',
          positionSeconds: row.position ?? 0,
          durationSeconds: row.duration,
          chapterTitle: row.chapter,
          chapterIndex: row.chapterIndex,
          updatedAtEpochMs: parseIsoEpochMs(row.updatedAt),
          cover: itemId == null ? null : _coverResolver(itemId, coverToken: coverVersion),
          outsideGrant: outsideGrant,
        ),
      );
    }

    return HouseholdListeningOverview(sharing: sharing, entries: List<HouseholdListeningEntry>.unmodifiable(entries));
  }

  @override
  Future<HouseholdMembersOverview> listMembers() async {
    final response = await _client.requestObject<AudioSiloMembersDto>(
      '/api/v1/me/household/members',
      method: 'GET',
      fromJson: AudioSiloMembersDto.fromJson,
      noCache: true,
    );

    final members = <HouseholdMember>[];
    for (final dto in response.members) {
      members.add(_parseMember(dto));
    }

    return HouseholdMembersOverview(
      allowed: response.allowed ?? false,
      reason: response.reason,
      maxMembers: response.max,
      members: List<HouseholdMember>.unmodifiable(members),
    );
  }

  @override
  Future<HouseholdMember> createMember({
    required String name,
    required String kind,
    required String access,
    List<String> sharedCollectionIds = const <String>[],
  }) async {
    final collectionIds = parseIntIdList(sharedCollectionIds);
    final body = <String, dynamic>{
      'name': name.trim(),
      'kind': kind,
      'access': access,
      if (collectionIds.isNotEmpty) 'collection_ids': collectionIds,
    };

    final response = await _client.requestObject<AudioSiloCreatedMemberDto>(
      '/api/v1/me/household/members',
      method: 'POST',
      data: body,
      fromJson: AudioSiloCreatedMemberDto.fromJson,
      noCache: true,
    );

    return _parseMember(response.member);
  }

  @override
  Future<HouseholdMember> updateMember(
    String memberId, {
    String? name,
    String? access,
    bool? disabled,
    List<String>? sharedCollectionIds,
  }) async {
    final body = <String, dynamic>{
      if (name != null) 'name': name.trim(),
      'access': ?access,
      if (sharedCollectionIds != null) 'collection_ids': parseIntIdList(sharedCollectionIds),
    };

    final response = await _client.requestObject<AudioSiloMemberDto>(
      '/api/v1/me/household/members/${Uri.encodeComponent(memberId)}',
      method: 'PATCH',
      data: body,
      fromJson: AudioSiloMemberDto.fromJson,
      noCache: true,
    );

    return _parseMember(response);
  }

  @override
  Future<void> deleteMember(String memberId) async {
    await _client.request<dynamic>(
      '/api/v1/me/household/members/${Uri.encodeComponent(memberId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<PairingTicket> createMemberPairingTicket(String memberId, {int? ttlSeconds}) async {
    final response = await _client.requestObject<AudioSiloPairingDto>(
      '/api/v1/me/household/members/${Uri.encodeComponent(memberId)}/pair',
      method: 'POST',
      fromJson: AudioSiloPairingDto.fromJson,
      noCache: true,
    );

    return parsePairingTicket(response);
  }

  @override
  Future<List<ConnectedDevice>> listMemberDevices(String memberId) async {
    final devices = await _client.requestObjectList<AudioSiloDeviceDto>(
      '/api/v1/me/household/members/${Uri.encodeComponent(memberId)}/devices',
      method: 'GET',
      fromJson: AudioSiloDeviceDto.fromJson,
      noCache: true,
    );

    return mapAudioSiloDevices(devices);
  }

  @override
  Future<void> revokeMemberDevice(String memberId, String deviceId) async {
    await _client.request<dynamic>(
      '/api/v1/me/household/members/${Uri.encodeComponent(memberId)}/devices/${Uri.encodeComponent(deviceId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<List<ReaderSyncToken>> listMemberReaderTokens(String memberId) async {
    final response = await _client.requestObject<AudioSiloReadersDto>(
      '/api/v1/me/household/members/${Uri.encodeComponent(memberId)}/reader-tokens',
      method: 'GET',
      fromJson: AudioSiloReadersDto.fromJson,
      noCache: true,
    );

    final tokens = <ReaderSyncToken>[];
    for (final dto in response.readers) {
      tokens.add(
        ReaderSyncToken(
          id: dto.id ?? '',
          name: dto.name ?? '',
          createdAtEpochMs: parseIsoEpochMs(dto.createdAt),
          lastUsedEpochMs: parseIsoEpochMs(dto.lastSeen),
        ),
      );
    }

    return List<ReaderSyncToken>.unmodifiable(tokens);
  }

  @override
  Future<void> revokeMemberReaderToken(String memberId, String tokenId) async {
    await _client.request<dynamic>(
      '/api/v1/me/household/members/${Uri.encodeComponent(memberId)}/reader-tokens/${Uri.encodeComponent(tokenId)}',
      method: 'DELETE',
      noCache: true,
    );
  }

  @override
  Future<AuthResult> createMemberSession(String memberId, {String? deviceName}) async {
    final trimmedDeviceName = jsonNonEmptyString(deviceName);
    final response = await _client.requestObject<AudioSiloMemberSessionDto>(
      '/api/v1/me/household/members/${Uri.encodeComponent(memberId)}/session',
      method: 'POST',
      data: trimmedDeviceName == null ? const <String, dynamic>{} : <String, dynamic>{'device_name': trimmedDeviceName},
      fromJson: AudioSiloMemberSessionDto.fromJson,
      noCache: true,
    );

    final userDto = response.user;
    final token = response.token;
    if (userDto == null || token == null || token.trim().isEmpty) {
      throw const BackendServerException('AudioSilo member session response missing token or user');
    }

    return AuthResult(
      account: mapAudioSiloUserDtoToAccountProfile(userDto),
      tokens: SessionTokenBundle(accessToken: token),
    );
  }

  HouseholdMember _parseMember(AudioSiloMemberDto map) {
    final sharedCollectionIds = map.collections.map((entry) => entry.id).nonNulls;
    return HouseholdMember(
      id: map.id ?? '',
      name: map.name ?? map.username ?? '',
      kind: map.kind ?? 'adult',
      access: map.access ?? 'all',
      disabled: false,
      sharedCollectionIds: List<String>.unmodifiable(sharedCollectionIds),
      lastListenedAtEpochMs: parseIsoEpochMs(map.lastListenedAt),
    );
  }
}
