// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_links_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppDeepLinks)
final appDeepLinksProvider = AppDeepLinksProvider._();

final class AppDeepLinksProvider extends $NotifierProvider<AppDeepLinks, void> {
  AppDeepLinksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDeepLinksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDeepLinksHash();

  @$internal
  @override
  AppDeepLinks create() => AppDeepLinks();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<void>(value));
  }
}

String _$appDeepLinksHash() => r'1c22033f18bed2ab9c7d344862d463bfc79e5539';

abstract class _$AppDeepLinks extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element = ref.element as $ClassProviderElement<AnyNotifier<void, void>, void, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}
