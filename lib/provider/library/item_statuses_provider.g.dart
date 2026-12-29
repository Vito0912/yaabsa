// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_statuses_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(itemStatuses)
final itemStatusesProvider = ItemStatusesProvider._();

final class ItemStatusesProvider
    extends $FunctionalProvider<AsyncValue<List<ItemStatus>>, List<ItemStatus>, FutureOr<List<ItemStatus>>>
    with $FutureModifier<List<ItemStatus>>, $FutureProvider<List<ItemStatus>> {
  ItemStatusesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'itemStatusesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemStatusesHash();

  @$internal
  @override
  $FutureProviderElement<List<ItemStatus>> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ItemStatus>> create(Ref ref) {
    return itemStatuses(ref);
  }
}

String _$itemStatusesHash() => r'3b53d9fd280356961e24f3af963453c83935e1f2';

@ProviderFor(itemStatus)
final itemStatusProvider = ItemStatusFamily._();

final class ItemStatusProvider extends $FunctionalProvider<AsyncValue<ItemStatus?>, ItemStatus?, FutureOr<ItemStatus?>>
    with $FutureModifier<ItemStatus?>, $FutureProvider<ItemStatus?> {
  ItemStatusProvider._({required ItemStatusFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'itemStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemStatusHash();

  @override
  String toString() {
    return r'itemStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ItemStatus?> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<ItemStatus?> create(Ref ref) {
    final argument = this.argument as String;
    return itemStatus(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemStatusHash() => r'a41f4f10506d45fdb2e8fe0b507d3ce5d6708750';

final class ItemStatusFamily extends $Family with $FunctionalFamilyOverride<FutureOr<ItemStatus?>, String> {
  ItemStatusFamily._()
    : super(
        retry: null,
        name: r'itemStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ItemStatusProvider call(String itemId) => ItemStatusProvider._(argument: itemId, from: this);

  @override
  String toString() => r'itemStatusProvider';
}

@ProviderFor(itemLibraryAccess)
final itemLibraryAccessProvider = ItemLibraryAccessProvider._();

final class ItemLibraryAccessProvider
    extends $FunctionalProvider<AsyncValue<LibraryAccess?>, LibraryAccess?, FutureOr<LibraryAccess?>>
    with $FutureModifier<LibraryAccess?>, $FutureProvider<LibraryAccess?> {
  ItemLibraryAccessProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'itemLibraryAccessProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemLibraryAccessHash();

  @$internal
  @override
  $FutureProviderElement<LibraryAccess?> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<LibraryAccess?> create(Ref ref) {
    return itemLibraryAccess(ref);
  }
}

String _$itemLibraryAccessHash() => r'f28cec9094be16c1d5efdcd86525065192e62c43';
