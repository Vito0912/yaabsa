import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_account_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloConnectedDevicesService implements BackendConnectedDevicesService {
  AudioSiloConnectedDevicesService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<ConnectedDevice>> listDevices() async {
    final response = await _client.requestObject<AudioSiloDevicesDto>(
      '/api/v1/me/devices',
      method: 'GET',
      fromJson: AudioSiloDevicesDto.fromJson,
      noCache: true,
    );

    return mapAudioSiloDevices(response.devices);
  }

  @override
  Future<void> revokeDevice(String deviceId, {bool alsoMembers = false}) async {
    await _client.request<dynamic>(
      '/api/v1/me/devices/${Uri.encodeComponent(deviceId)}',
      method: 'DELETE',
      queryParameters: alsoMembers ? const <String, dynamic>{'also_members': '1'} : null,
      noCache: true,
    );
  }
}
