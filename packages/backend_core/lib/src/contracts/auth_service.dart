import 'package:backend_core/src/models/account_models.dart';

abstract interface class BackendAuthService {
  Future<bool> ping();

  Future<ServerProbeResult> probeServer();

  Future<AuthResult> authenticate(AuthCredentials credentials);

  Future<BackendAccountProfile> fetchCurrentAccount();

  Future<AuthResult?> refreshSession({required String refreshToken});

  Future<void> logout({String? refreshToken});
}
