import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_ereader_delivery_dto.dart';

class StorytellerEreaderDeliveryService implements BackendEreaderDeliveryService {
  StorytellerEreaderDeliveryService({required this._client});

  final BackendDioClient _client;

  @override
  Future<EreaderDeliveryStatus> fetchStatus() async {
    try {
      final dto = await _client.requestObject<StorytellerPreferencesDto>(
        '/api/v2/user/settings',
        method: 'GET',
        fromJson: StorytellerPreferencesDto.fromJson,
        noCache: true,
      );

      final devices = <EreaderDevice>[
        for (final address in dto.kindleAddresses)
          if (address.email case final email?)
            EreaderDevice(id: email, name: address.name ?? email, email: email, isDefault: address.isDefault ?? false),
      ];
      return EreaderDeliveryStatus(isConfigured: devices.isNotEmpty, devices: devices);
    } on BackendException {
      return const EreaderDeliveryStatus(isConfigured: false);
    }
  }

  @override
  Future<List<EreaderDevice>> listDevices() async {
    final status = await fetchStatus();
    return status.devices;
  }

  @override
  Future<EreaderDeliveryResult> sendToDevice({required List<String> itemIds, String? deviceIdentifier}) async {
    final body = <String, dynamic>{
      'books': itemIds,
      if (deviceIdentifier != null && deviceIdentifier.trim().isNotEmpty) 'to': <String>[deviceIdentifier.trim()],
    };

    final dto = await _client.requestObject<StorytellerDeliveryDto>(
      '/api/v2/books/kindle',
      method: 'POST',
      data: body,
      fromJson: StorytellerDeliveryDto.fromJson,
      noCache: true,
    );

    return EreaderDeliveryResult(sentCount: dto.sent ?? 0, skippedCount: dto.skipped ?? 0);
  }
}
