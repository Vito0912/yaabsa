// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_engagement_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(externalWorkCompanionMode)
final externalWorkCompanionModeProvider = ExternalWorkCompanionModeProvider._();

final class ExternalWorkCompanionModeProvider
    extends $FunctionalProvider<ExternalWorkCompanionMode, ExternalWorkCompanionMode, ExternalWorkCompanionMode>
    with $Provider<ExternalWorkCompanionMode> {
  ExternalWorkCompanionModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'externalWorkCompanionModeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$externalWorkCompanionModeHash();

  @$internal
  @override
  $ProviderElement<ExternalWorkCompanionMode> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ExternalWorkCompanionMode create(Ref ref) {
    return externalWorkCompanionMode(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExternalWorkCompanionMode value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ExternalWorkCompanionMode>(value));
  }
}

String _$externalWorkCompanionModeHash() => r'c294f637dd8bf7e36bfdccaed330294c54c482d5';

@ProviderFor(externalWorkCompanionBaseUrl)
final externalWorkCompanionBaseUrlProvider = ExternalWorkCompanionBaseUrlProvider._();

final class ExternalWorkCompanionBaseUrlProvider extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  ExternalWorkCompanionBaseUrlProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'externalWorkCompanionBaseUrlProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$externalWorkCompanionBaseUrlHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return externalWorkCompanionBaseUrl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<String>(value));
  }
}

String _$externalWorkCompanionBaseUrlHash() => r'cc2959786c2234328bd07f1b246b08cc0e928bc1';

@ProviderFor(audioSiloMetaService)
final audioSiloMetaServiceProvider = AudioSiloMetaServiceProvider._();

final class AudioSiloMetaServiceProvider
    extends $FunctionalProvider<AudioSiloMetaService, AudioSiloMetaService, AudioSiloMetaService>
    with $Provider<AudioSiloMetaService> {
  AudioSiloMetaServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioSiloMetaServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioSiloMetaServiceHash();

  @$internal
  @override
  $ProviderElement<AudioSiloMetaService> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AudioSiloMetaService create(Ref ref) {
    return audioSiloMetaService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioSiloMetaService value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AudioSiloMetaService>(value));
  }
}

String _$audioSiloMetaServiceHash() => r'fca6557c238b7a0ef03b9e3e1f594749a9bb0a19';

@ProviderFor(externalWorkCompanionMatch)
final externalWorkCompanionMatchProvider = ExternalWorkCompanionMatchFamily._();

final class ExternalWorkCompanionMatchProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExternalWorkMatchInfo?>,
          ExternalWorkMatchInfo?,
          FutureOr<ExternalWorkMatchInfo?>
        >
    with $FutureModifier<ExternalWorkMatchInfo?>, $FutureProvider<ExternalWorkMatchInfo?> {
  ExternalWorkCompanionMatchProvider._({
    required ExternalWorkCompanionMatchFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'externalWorkCompanionMatchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$externalWorkCompanionMatchHash();

  @override
  String toString() {
    return r'externalWorkCompanionMatchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ExternalWorkMatchInfo?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ExternalWorkMatchInfo?> create(Ref ref) {
    final argument = this.argument as String;
    return externalWorkCompanionMatch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ExternalWorkCompanionMatchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$externalWorkCompanionMatchHash() => r'06eaad210d52fe8f332950cae9e125dc97dd30eb';

final class ExternalWorkCompanionMatchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ExternalWorkMatchInfo?>, String> {
  ExternalWorkCompanionMatchFamily._()
    : super(
        retry: null,
        name: r'externalWorkCompanionMatchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ExternalWorkCompanionMatchProvider call(String itemId) =>
      ExternalWorkCompanionMatchProvider._(argument: itemId, from: this);

  @override
  String toString() => r'externalWorkCompanionMatchProvider';
}

@ProviderFor(ExternalWorkCompanionController)
final externalWorkCompanionControllerProvider = ExternalWorkCompanionControllerProvider._();

final class ExternalWorkCompanionControllerProvider extends $NotifierProvider<ExternalWorkCompanionController, void> {
  ExternalWorkCompanionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'externalWorkCompanionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$externalWorkCompanionControllerHash();

  @$internal
  @override
  ExternalWorkCompanionController create() => ExternalWorkCompanionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<void>(value));
  }
}

String _$externalWorkCompanionControllerHash() => r'7c7b8144e2200f5b4ae2e9b3658df17a18f3fe0d';

abstract class _$ExternalWorkCompanionController extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element = ref.element as $ClassProviderElement<AnyNotifier<void, void>, void, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(itemWorkCompanionAvailable)
final itemWorkCompanionAvailableProvider = ItemWorkCompanionAvailableProvider._();

final class ItemWorkCompanionAvailableProvider extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  ItemWorkCompanionAvailableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'itemWorkCompanionAvailableProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemWorkCompanionAvailableHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return itemWorkCompanionAvailable(ref);
  }
}

String _$itemWorkCompanionAvailableHash() => r'e61584e497174cd5156505f356c0d3b31496d149';

@ProviderFor(itemWorkCompanion)
final itemWorkCompanionProvider = ItemWorkCompanionFamily._();

final class ItemWorkCompanionProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkCompanionMetadata?>,
          WorkCompanionMetadata?,
          FutureOr<WorkCompanionMetadata?>
        >
    with $FutureModifier<WorkCompanionMetadata?>, $FutureProvider<WorkCompanionMetadata?> {
  ItemWorkCompanionProvider._({
    required ItemWorkCompanionFamily super.from,
    required (String, {bool hideSpoilers, bool includePrevious}) super.argument,
  }) : super(
         retry: null,
         name: r'itemWorkCompanionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemWorkCompanionHash();

  @override
  String toString() {
    return r'itemWorkCompanionProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<WorkCompanionMetadata?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<WorkCompanionMetadata?> create(Ref ref) {
    final argument = this.argument as (String, {bool hideSpoilers, bool includePrevious});
    return itemWorkCompanion(
      ref,
      argument.$1,
      hideSpoilers: argument.hideSpoilers,
      includePrevious: argument.includePrevious,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ItemWorkCompanionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemWorkCompanionHash() => r'1c98630469b2ecb896e834e8d5782243fb239c60';

final class ItemWorkCompanionFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<WorkCompanionMetadata?>,
          (String, {bool hideSpoilers, bool includePrevious})
        > {
  ItemWorkCompanionFamily._()
    : super(
        retry: null,
        name: r'itemWorkCompanionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ItemWorkCompanionProvider call(String itemId, {bool hideSpoilers = true, bool includePrevious = true}) =>
      ItemWorkCompanionProvider._(
        argument: (itemId, hideSpoilers: hideSpoilers, includePrevious: includePrevious),
        from: this,
      );

  @override
  String toString() => r'itemWorkCompanionProvider';
}

@ProviderFor(ItemRatingNotifier)
final itemRatingProvider = ItemRatingNotifierFamily._();

final class ItemRatingNotifierProvider extends $AsyncNotifierProvider<ItemRatingNotifier, ItemRating?> {
  ItemRatingNotifierProvider._({required ItemRatingNotifierFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'itemRatingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemRatingNotifierHash();

  @override
  String toString() {
    return r'itemRatingProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ItemRatingNotifier create() => ItemRatingNotifier();

  @override
  bool operator ==(Object other) {
    return other is ItemRatingNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemRatingNotifierHash() => r'68d3b0f9a8242732d868d08b723df8941eb6b444';

final class ItemRatingNotifierFamily extends $Family
    with $ClassFamilyOverride<ItemRatingNotifier, AsyncValue<ItemRating?>, ItemRating?, FutureOr<ItemRating?>, String> {
  ItemRatingNotifierFamily._()
    : super(
        retry: null,
        name: r'itemRatingProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ItemRatingNotifierProvider call(String itemId) => ItemRatingNotifierProvider._(argument: itemId, from: this);

  @override
  String toString() => r'itemRatingProvider';
}

abstract class _$ItemRatingNotifier extends $AsyncNotifier<ItemRating?> {
  late final _$args = ref.$arg as String;
  String get itemId => _$args;

  FutureOr<ItemRating?> build(String itemId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ItemRating?>, ItemRating?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ItemRating?>, ItemRating?>,
              AsyncValue<ItemRating?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(FavouriteItemsNotifier)
final favouriteItemsProvider = FavouriteItemsNotifierProvider._();

final class FavouriteItemsNotifierProvider extends $AsyncNotifierProvider<FavouriteItemsNotifier, Set<String>> {
  FavouriteItemsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favouriteItemsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favouriteItemsNotifierHash();

  @$internal
  @override
  FavouriteItemsNotifier create() => FavouriteItemsNotifier();
}

String _$favouriteItemsNotifierHash() => r'ada0f9ab76ca3dc9d1f8c6e030b3b9c5e3874dde';

abstract class _$FavouriteItemsNotifier extends $AsyncNotifier<Set<String>> {
  FutureOr<Set<String>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Set<String>>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Set<String>>, Set<String>>,
              AsyncValue<Set<String>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(itemNextRecommendation)
final itemNextRecommendationProvider = ItemNextRecommendationFamily._();

final class ItemNextRecommendationProvider
    extends
        $FunctionalProvider<
          AsyncValue<NextItemRecommendation?>,
          NextItemRecommendation?,
          FutureOr<NextItemRecommendation?>
        >
    with $FutureModifier<NextItemRecommendation?>, $FutureProvider<NextItemRecommendation?> {
  ItemNextRecommendationProvider._({required ItemNextRecommendationFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'itemNextRecommendationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemNextRecommendationHash();

  @override
  String toString() {
    return r'itemNextRecommendationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<NextItemRecommendation?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<NextItemRecommendation?> create(Ref ref) {
    final argument = this.argument as String;
    return itemNextRecommendation(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemNextRecommendationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemNextRecommendationHash() => r'787f49ff5e5cd5031f483dce33a06354191412b7';

final class ItemNextRecommendationFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<NextItemRecommendation?>, String> {
  ItemNextRecommendationFamily._()
    : super(
        retry: null,
        name: r'itemNextRecommendationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ItemNextRecommendationProvider call(String itemId) => ItemNextRecommendationProvider._(argument: itemId, from: this);

  @override
  String toString() => r'itemNextRecommendationProvider';
}

@ProviderFor(itemEbookAsset)
final itemEbookAssetProvider = ItemEbookAssetFamily._();

final class ItemEbookAssetProvider
    extends $FunctionalProvider<AsyncValue<EbookAsset?>, EbookAsset?, FutureOr<EbookAsset?>>
    with $FutureModifier<EbookAsset?>, $FutureProvider<EbookAsset?> {
  ItemEbookAssetProvider._({required ItemEbookAssetFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'itemEbookAssetProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemEbookAssetHash();

  @override
  String toString() {
    return r'itemEbookAssetProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<EbookAsset?> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<EbookAsset?> create(Ref ref) {
    final argument = this.argument as String;
    return itemEbookAsset(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemEbookAssetProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemEbookAssetHash() => r'00cfda518b168435670007320524c35be9d35ecd';

final class ItemEbookAssetFamily extends $Family with $FunctionalFamilyOverride<FutureOr<EbookAsset?>, String> {
  ItemEbookAssetFamily._()
    : super(
        retry: null,
        name: r'itemEbookAssetProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ItemEbookAssetProvider call(String itemId) => ItemEbookAssetProvider._(argument: itemId, from: this);

  @override
  String toString() => r'itemEbookAssetProvider';
}
