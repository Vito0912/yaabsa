// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wear_sign_in_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WearSignIn)
final wearSignInProvider = WearSignInProvider._();

final class WearSignInProvider extends $AsyncNotifierProvider<WearSignIn, void> {
  WearSignInProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wearSignInProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wearSignInHash();

  @$internal
  @override
  WearSignIn create() => WearSignIn();
}

String _$wearSignInHash() => r'8e13b05a3bba9428d2b3d87e4d4ff2b3435865db';

abstract class _$WearSignIn extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element as $ClassProviderElement<AnyNotifier<AsyncValue<void>, void>, AsyncValue<void>, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}
