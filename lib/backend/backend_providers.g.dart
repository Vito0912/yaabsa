// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backend_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(backendRegistry)
final backendRegistryProvider = BackendRegistryProvider._();

final class BackendRegistryProvider extends $FunctionalProvider<BackendRegistry, BackendRegistry, BackendRegistry>
    with $Provider<BackendRegistry> {
  BackendRegistryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backendRegistryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backendRegistryHash();

  @$internal
  @override
  $ProviderElement<BackendRegistry> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  BackendRegistry create(Ref ref) {
    return backendRegistry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackendRegistry value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<BackendRegistry>(value));
  }
}

String _$backendRegistryHash() => r'57c15cb80368d13459b3e763f2bc41e3626cd59e';

@ProviderFor(activeAccount)
final activeAccountProvider = ActiveAccountProvider._();

final class ActiveAccountProvider
    extends $FunctionalProvider<AsyncValue<LocalAccountRecord?>, LocalAccountRecord?, FutureOr<LocalAccountRecord?>>
    with $FutureModifier<LocalAccountRecord?>, $FutureProvider<LocalAccountRecord?> {
  ActiveAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeAccountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeAccountHash();

  @$internal
  @override
  $FutureProviderElement<LocalAccountRecord?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<LocalAccountRecord?> create(Ref ref) {
    return activeAccount(ref);
  }
}

String _$activeAccountHash() => r'1aa5b5d7c40b78ca5782d2bc7cdb9f9aa1e1c04d';

@ProviderFor(activeBackend)
final activeBackendProvider = ActiveBackendProvider._();

final class ActiveBackendProvider extends $FunctionalProvider<MediaBackend?, MediaBackend?, MediaBackend?>
    with $Provider<MediaBackend?> {
  ActiveBackendProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeBackendProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeBackendHash();

  @$internal
  @override
  $ProviderElement<MediaBackend?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  MediaBackend? create(Ref ref) {
    return activeBackend(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaBackend? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<MediaBackend?>(value));
  }
}

String _$activeBackendHash() => r'7497e30e8e128be08d0e4730949df04f94cabdf0';

@ProviderFor(appDeviceCapabilities)
final appDeviceCapabilitiesProvider = AppDeviceCapabilitiesProvider._();

final class AppDeviceCapabilitiesProvider
    extends $FunctionalProvider<AppDeviceCapabilities, AppDeviceCapabilities, AppDeviceCapabilities>
    with $Provider<AppDeviceCapabilities> {
  AppDeviceCapabilitiesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDeviceCapabilitiesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDeviceCapabilitiesHash();

  @$internal
  @override
  $ProviderElement<AppDeviceCapabilities> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AppDeviceCapabilities create(Ref ref) {
    return appDeviceCapabilities(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDeviceCapabilities value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AppDeviceCapabilities>(value));
  }
}

String _$appDeviceCapabilitiesHash() => r'363935016c69c1874d841842c774aaab7ba64a67';

@ProviderFor(effectiveCapabilities)
final effectiveCapabilitiesProvider = EffectiveCapabilitiesProvider._();

final class EffectiveCapabilitiesProvider
    extends $FunctionalProvider<EffectiveCapabilities, EffectiveCapabilities, EffectiveCapabilities>
    with $Provider<EffectiveCapabilities> {
  EffectiveCapabilitiesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'effectiveCapabilitiesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$effectiveCapabilitiesHash();

  @$internal
  @override
  $ProviderElement<EffectiveCapabilities> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  EffectiveCapabilities create(Ref ref) {
    return effectiveCapabilities(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EffectiveCapabilities value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<EffectiveCapabilities>(value));
  }
}

String _$effectiveCapabilitiesHash() => r'232767d0d14c09271e3cbd9a9a7c48d2ee8d96f2';
