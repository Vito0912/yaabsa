// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'primary_library_items_query.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(primaryLibraryItemsQuery)
final primaryLibraryItemsQueryProvider = PrimaryLibraryItemsQueryProvider._();

final class PrimaryLibraryItemsQueryProvider
    extends $FunctionalProvider<PrimaryLibraryItemsQuery?, PrimaryLibraryItemsQuery?, PrimaryLibraryItemsQuery?>
    with $Provider<PrimaryLibraryItemsQuery?> {
  PrimaryLibraryItemsQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'primaryLibraryItemsQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$primaryLibraryItemsQueryHash();

  @$internal
  @override
  $ProviderElement<PrimaryLibraryItemsQuery?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  PrimaryLibraryItemsQuery? create(Ref ref) {
    return primaryLibraryItemsQuery(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PrimaryLibraryItemsQuery? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PrimaryLibraryItemsQuery?>(value));
  }
}

String _$primaryLibraryItemsQueryHash() => r'2320e12577d88c4a8f99ffce1c9f0cea0bbe3d3e';
