import 'package:backend_audiosilo/src/mappers/audiosilo_json_helpers.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_account_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AudioSiloAccountSecurityService implements BackendAccountSecurityService {
  AudioSiloAccountSecurityService({required this._client});

  final BackendDioClient _client;

  @override
  Future<void> changePassword({required String currentPassword, required String newPassword}) async {
    await _client.request<dynamic>(
      '/api/v1/auth/password',
      method: 'POST',
      data: <String, dynamic>{
        'password': newPassword,
        if (currentPassword.isNotEmpty) 'current_password': currentPassword,
      },
      noCache: true,
    );
  }

  @override
  Future<String> generateRecoveryCode() async {
    final response = await _client.requestObject<AudioSiloRecoveryDto>(
      '/api/v1/auth/recovery',
      method: 'POST',
      fromJson: AudioSiloRecoveryDto.fromJson,
      noCache: true,
    );

    final code = response.recoveryCode;
    if (code == null) {
      throw const BackendServerException('AudioSilo recovery response missing recovery_code');
    }

    return code;
  }

  @override
  Future<void> deleteRecoveryCode() async {
    await _client.request<dynamic>('/api/v1/auth/recovery', method: 'DELETE', noCache: true);
  }

  @override
  Future<ServerAddresses> fetchServerAddresses() async {
    final response = await _client.requestObject<AudioSiloAddressesDto>(
      '/api/v1/addresses',
      method: 'GET',
      fromJson: AudioSiloAddressesDto.fromJson,
      noCache: true,
    );

    return parseServerAddresses(response) ?? const ServerAddresses();
  }
}
