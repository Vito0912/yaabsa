import 'package:backend_core/backend_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yaabsa/backend/backend_providers.dart';

part 'account_features_providers.g.dart';

@riverpod
Future<List<ConnectedDevice>> connectedDevices(Ref ref) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.connectedDevices;
  if (backend == null || service == null || !backend.capabilities.account.supportsConnectedDevices) {
    return const <ConnectedDevice>[];
  }

  return service.listDevices();
}

@Riverpod(retry: _noRetry)
Future<List<PersonalApiToken>> personalApiTokens(Ref ref) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.userTokens;
  if (backend == null || service == null || !backend.capabilities.auth.supportsPersonalApiTokens) {
    return const <PersonalApiToken>[];
  }

  return service.listApiTokens();
}

@Riverpod(retry: _noRetry)
Future<bool> ereaderDeliveryConfigured(Ref ref) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.ereaderDelivery;
  if (backend == null || service == null || !backend.capabilities.playback.supportsEreaderDelivery) {
    return false;
  }

  final status = await service.fetchStatus();
  return status.isConfigured;
}

Duration? _noRetry(int retryCount, Object error) => null;

@riverpod
Future<ReaderSyncTokensOverview?> readerSyncTokens(Ref ref) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.userTokens;
  if (backend == null || service == null || !backend.capabilities.auth.supportsReaderSyncTokens) {
    return null;
  }

  return service.listReaderTokens();
}

@riverpod
Future<HouseholdSettings?> householdSettings(Ref ref) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.household;
  if (backend == null || service == null || !backend.capabilities.account.supportsHouseholdSharing) {
    return null;
  }

  return service.getSettings();
}

@riverpod
Future<HouseholdListeningOverview?> householdListening(Ref ref) async {
  final backend = ref.watch(activeBackendProvider);
  final household = backend?.household;
  if (backend == null || household == null || !backend.capabilities.account.supportsHouseholdSharing) {
    return null;
  }

  return household.fetchHouseListening();
}

@riverpod
Future<HouseholdMembersOverview?> householdMembers(Ref ref) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.household;
  if (backend == null || service == null || !backend.capabilities.account.supportsHouseholdMembers) {
    return null;
  }

  return service.listMembers();
}

@riverpod
Future<List<ConnectedDevice>> householdMemberDevices(Ref ref, String memberId) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.household;
  if (backend == null || service == null || !backend.capabilities.account.supportsHouseholdMembers) {
    return const <ConnectedDevice>[];
  }

  return service.listMemberDevices(memberId);
}

@riverpod
Future<List<ReaderSyncToken>> householdMemberReaderTokens(Ref ref, String memberId) async {
  final backend = ref.watch(activeBackendProvider);
  final service = backend?.household;
  if (backend == null || service == null || !backend.capabilities.account.supportsHouseholdMembers) {
    return const <ReaderSyncToken>[];
  }

  return service.listMemberReaderTokens(memberId);
}
