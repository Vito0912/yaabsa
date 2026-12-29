import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsAccountSecurityService implements BackendAccountSecurityService {
  AbsAccountSecurityService({required this._client});

  final BackendDioClient _client;

  @override
  Future<void> changePassword({required String currentPassword, required String newPassword}) async {
    await _client.request<dynamic>(
      '/api/me/password',
      method: 'PATCH',
      data: <String, dynamic>{'password': currentPassword, 'newPassword': newPassword},
      noCache: true,
    );
  }

  @override
  Future<String> generateRecoveryCode() {
    throw UnsupportedError('Audiobookshelf does not support recovery codes');
  }

  @override
  Future<void> deleteRecoveryCode() {
    throw UnsupportedError('Audiobookshelf does not support recovery codes');
  }

  @override
  Future<ServerAddresses> fetchServerAddresses() {
    throw UnsupportedError('Audiobookshelf does not expose server address discovery');
  }
}
