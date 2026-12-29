import 'package:backend_abs/api/admin/admin_email_settings_response.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsEreaderDeliveryService implements BackendEreaderDeliveryService {
  AbsEreaderDeliveryService({required this._client});

  final BackendDioClient _client;

  @override
  Future<EreaderDeliveryStatus> fetchStatus() async {
    try {
      final json = await _client.requestObject<AdminEmailSettingsResponse>(
        '/api/emails/settings',
        method: 'GET',
        fromJson: AdminEmailSettingsResponse.fromJson,
        noCache: true,
      );

      final settings = json.settings;
      final devices = <EreaderDevice>[
        for (final device in settings?.ereaderDevices ?? const [])
          if (device.name.trim().isNotEmpty && device.email.trim().isNotEmpty)
            EreaderDevice(
              id: device.name,
              name: device.name,
              email: device.email,
              availability: device.availabilityOption,
            ),
      ];
      return EreaderDeliveryStatus(isConfigured: settings?.hasHost == true && devices.isNotEmpty, devices: devices);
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
    final deviceName = deviceIdentifier?.trim() ?? '';
    if (deviceName.isEmpty) {
      throw const BackendValidationException('Audiobookshelf requires an e-reader device name');
    }

    var sent = 0;
    for (final itemId in itemIds) {
      await _client.request<dynamic>(
        '/api/emails/send-ebook-to-device',
        method: 'POST',
        data: <String, String>{'libraryItemId': itemId, 'deviceName': deviceName},
        noCache: true,
      );
      sent += 1;
    }

    return EreaderDeliveryResult(sentCount: sent, skippedCount: 0);
  }
}
