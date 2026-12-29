import 'package:backend_core/src/models/account_models.dart';
import 'package:backend_core/src/models/account_security_models.dart';
import 'package:backend_core/src/models/household_models.dart';

abstract interface class BackendDevicePairingService {
  Future<PairingTicket> createPairingTicket({int? ttlSeconds});

  Future<String> redeemPairingCode({required String code});

  Future<AuthResult> exchangePairingToken({required String pairingToken, String? deviceName});

  Future<AuthResult> redeemAndExchangePairingCode({required String code, String? deviceName});

  Future<AuthResult> createDemoSession({String? deviceName});

  Future<DeviceAuthorizationSession> startDeviceAuthorization();

  Future<DeviceAuthorizationStatus> checkDeviceAuthorizationStatus(String deviceCode);

  Future<DeviceAuthorizationPollResult> pollDeviceAuthorizationToken(String deviceCode);
}

abstract interface class BackendAccountSecurityService {
  Future<void> changePassword({required String currentPassword, required String newPassword});

  Future<String> generateRecoveryCode();

  Future<void> deleteRecoveryCode();

  Future<ServerAddresses> fetchServerAddresses();
}

abstract interface class BackendUserTokensService {
  Future<List<PersonalApiToken>> listApiTokens();

  Future<CreatedPersonalApiToken> createApiToken({required String label});

  Future<void> revokeApiToken(String tokenId);

  Future<ReaderSyncTokensOverview> listReaderTokens();

  Future<CreatedReaderSyncToken> createReaderToken({required String name});

  Future<void> revokeReaderToken(String tokenId);
}

abstract interface class BackendConnectedDevicesService {
  Future<List<ConnectedDevice>> listDevices();

  Future<void> revokeDevice(String deviceId, {bool alsoMembers = false});
}

abstract interface class BackendHouseholdService {
  Future<HouseholdSettings> getSettings();

  Future<HouseholdSettings> setShareListening({required bool shareListening});

  Future<HouseholdListeningOverview> fetchHouseListening();

  Future<HouseholdMembersOverview> listMembers();

  Future<HouseholdMember> createMember({
    required String name,
    required String kind,
    required String access,
    List<String> sharedCollectionIds = const <String>[],
  });

  Future<HouseholdMember> updateMember(
    String memberId, {
    String? name,
    String? access,
    bool? disabled,
    List<String>? sharedCollectionIds,
  });

  Future<void> deleteMember(String memberId);

  Future<PairingTicket> createMemberPairingTicket(String memberId, {int? ttlSeconds});

  Future<List<ConnectedDevice>> listMemberDevices(String memberId);

  Future<void> revokeMemberDevice(String memberId, String deviceId);

  Future<List<ReaderSyncToken>> listMemberReaderTokens(String memberId);

  Future<void> revokeMemberReaderToken(String memberId, String tokenId);

  Future<AuthResult> createMemberSession(String memberId, {String? deviceName});
}
