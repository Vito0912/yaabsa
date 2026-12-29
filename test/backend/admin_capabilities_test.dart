import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:backend_core/backend_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/backend/effective_capabilities.dart';

void main() {
  EffectiveCapabilities capabilities(BackendCapabilities backend, {bool admin = false, bool signedIn = true}) {
    return EffectiveCapabilities(
      backend: backend,
      permissions: AccountPermissions(isAdmin: admin),
      isSignedIn: signedIn,
      device: const AppDeviceCapabilities(
        isWeb: false,
        supportsCast: false,
        supportsCamera: false,
        supportsShakeActions: false,
        supportsCustomDownloadLocation: false,
      ),
    );
  }

  test('AudioSilo only offers connected admin workflows to administrators', () {
    expect(capabilities(audioSiloMvpCapabilities).canOpenServerBackups, isFalse);
    expect(capabilities(audioSiloMvpCapabilities).hasAnyAdminServerSettings, isFalse);
    final admin = capabilities(audioSiloMvpCapabilities, admin: true);
    expect(admin.canOpenServerBackups, isTrue);
    expect(admin.canOpenServerLogs, isTrue);
    expect(admin.hasAnyAdminServerSettings, isTrue);
    expect(admin.backend.management.supportsLogLevel, isFalse);
    expect(admin.canOpenServerUsers, isFalse);
    expect(admin.hasServerAdminTools, isFalse);
    expect(admin.hasServerOperations, isFalse);
  });

  test('individual server features cannot bypass sign-in or admin permissions', () {
    const backend = BackendCapabilities(
      management: ManagementCapabilities(
        supportsLogLevel: true,
        supportsServerBackups: true,
        supportsServerInvites: true,
        supportsServerMaintenance: true,
      ),
    );
    for (final caps in [capabilities(backend), capabilities(backend, admin: true, signedIn: false)]) {
      expect(caps.canOpenServerLogs, isFalse);
      expect(caps.canOpenServerBackups, isFalse);
      expect(caps.canOpenServerUsers, isFalse);
      expect(caps.canOpenServerConfiguration, isFalse);
      expect(caps.hasServerAdminTools, isFalse);
      expect(caps.hasAnyAdminServerSettings, isFalse);
    }
    final admin = capabilities(backend, admin: true);
    expect(admin.canOpenServerLogs, isTrue);
    expect(admin.canOpenServerUsers, isTrue);
    expect(admin.canOpenServerConfiguration, isTrue);
    expect(admin.hasServerAdminTools, isTrue);
    expect(admin.hasAnyAdminServerSettings, isTrue);
  });
}
