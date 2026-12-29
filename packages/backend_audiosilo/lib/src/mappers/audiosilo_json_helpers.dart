import 'package:backend_audiosilo/src/audiosilo_id_codec.dart';
import 'package:backend_audiosilo/src/mappers/audiosilo_item_mapper.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_account_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

AudioSiloItemRef requireAudioSiloRef(String itemId) {
  final ref = AudioSiloIdCodec.tryDecode(itemId);
  if (ref == null) {
    throw BackendNotFoundException('Invalid AudioSilo item id: $itemId');
  }

  return ref;
}

Object libraryIdForBody(String libraryId) {
  return int.tryParse(libraryId) ?? libraryId;
}

List<int> parseIntIdList(List<String> rawIds) {
  final parsed = <int>[];
  for (final dto in rawIds) {
    final value = int.tryParse(dto.trim());
    if (value != null && value > 0) {
      parsed.add(value);
    }
  }

  return parsed;
}

ServerAddresses? parseServerAddresses(AudioSiloAddressesDto? addresses) {
  final home = addresses?.home;
  final away = addresses?.away;
  if (home == null && away == null) {
    return null;
  }

  return ServerAddresses(homeUrl: home, awayUrl: away);
}

PairingTicket parsePairingTicket(AudioSiloPairingDto response) {
  final pairingToken = response.pairingToken;
  if (pairingToken == null) {
    throw const BackendServerException('AudioSilo pairing response missing pairing_token');
  }

  return PairingTicket(
    pairingToken: pairingToken,
    deepLink: response.uri,
    baseUrl: response.baseUrl,
    serverName: response.serverName,
    expiresAtEpochMs: parseIsoEpochMs(response.codeExpiresAt),
    usesRemaining: response.usesRemaining,
    isAdmin: response.admin ?? false,
    addresses: parseServerAddresses(response.addresses),
  );
}

List<ConnectedDevice> mapAudioSiloDevices(List<AudioSiloDeviceDto> devices) {
  return List<ConnectedDevice>.unmodifiable(devices.map(_mapDevice));
}

ConnectedDevice _mapDevice(AudioSiloDeviceDto response) {
  final parts = <String>[?response.client?.app, ?response.client?.version];
  final clientName = parts.isEmpty ? null : parts.join(' ');
  final memberSignIns = <ConnectedDeviceMemberSignIn>[];
  for (final entry in response.memberSignIns) {
    final memberId = entry.id;
    if (memberId == null) {
      continue;
    }
    memberSignIns.add(ConnectedDeviceMemberSignIn(memberId: memberId, memberName: entry.name ?? ''));
  }

  return ConnectedDevice(
    id: response.id ?? '',
    kind: response.kind ?? 'session',
    name: response.name ?? '',
    clientName: clientName,
    createdAtEpochMs: parseIsoEpochMs(response.createdAt),
    lastSeenEpochMs: parseIsoEpochMs(response.lastSeen),
    lastIp: response.lastIp,
    isCurrent: response.current ?? false,
    memberSignIns: List<ConnectedDeviceMemberSignIn>.unmodifiable(memberSignIns),
  );
}

MediaItem? parseMediaItemFromBook(
  AudioSiloBookDto? bookDto, {
  required AudioSiloCoverResolver coverResolver,
  required String Function() baseUrlProvider,
  required Map<String, String> Function() authHeadersProvider,
  String? fallbackLibraryId,
  String? fallbackRelPath,
}) {
  if (bookDto == null) {
    return null;
  }

  final resolvedLibraryId = jsonNonEmptyString(bookDto.libraryId) ?? fallbackLibraryId;
  final resolvedRelPath = jsonNonEmptyString(bookDto.relPath) ?? fallbackRelPath;
  if (resolvedLibraryId == null || resolvedRelPath == null) {
    return null;
  }

  final identified = bookDto.copyWith(libraryId: resolvedLibraryId, relPath: resolvedRelPath);
  return mapAudioSiloBookDto(
    identified,
    coverResolver: coverResolver,
    baseUrlProvider: baseUrlProvider,
    authHeadersProvider: authHeadersProvider,
  );
}
