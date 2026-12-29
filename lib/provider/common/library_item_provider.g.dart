// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_item_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LibraryItemsNotifier)
final libraryItemsProvider = LibraryItemsNotifierFamily._();

final class LibraryItemsNotifierProvider extends $AsyncNotifierProvider<LibraryItemsNotifier, LibraryItemState> {
  LibraryItemsNotifierProvider._({
    required LibraryItemsNotifierFamily super.from,
    required (
      String, {
      String? initialSort,
      int? initialDesc,
      String? initialFilter,
      int? initialCollapseSeries,
      String? initialInclude,
      LibrarySortScope? sortScope,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'libraryItemsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$libraryItemsNotifierHash();

  @override
  String toString() {
    return r'libraryItemsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  LibraryItemsNotifier create() => LibraryItemsNotifier();

  @override
  bool operator ==(Object other) {
    return other is LibraryItemsNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$libraryItemsNotifierHash() => r'134c9e8d6142b84e6ae88374bede5bff8a14e1a3';

final class LibraryItemsNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          LibraryItemsNotifier,
          AsyncValue<LibraryItemState>,
          LibraryItemState,
          FutureOr<LibraryItemState>,
          (
            String, {
            String? initialSort,
            int? initialDesc,
            String? initialFilter,
            int? initialCollapseSeries,
            String? initialInclude,
            LibrarySortScope? sortScope,
          })
        > {
  LibraryItemsNotifierFamily._()
    : super(
        retry: null,
        name: r'libraryItemsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LibraryItemsNotifierProvider call(
    String libraryId, {
    String? initialSort,
    int? initialDesc,
    String? initialFilter,
    int? initialCollapseSeries,
    String? initialInclude,
    LibrarySortScope? sortScope,
  }) => LibraryItemsNotifierProvider._(
    argument: (
      libraryId,
      initialSort: initialSort,
      initialDesc: initialDesc,
      initialFilter: initialFilter,
      initialCollapseSeries: initialCollapseSeries,
      initialInclude: initialInclude,
      sortScope: sortScope,
    ),
    from: this,
  );

  @override
  String toString() => r'libraryItemsProvider';
}

abstract class _$LibraryItemsNotifier extends $AsyncNotifier<LibraryItemState> {
  late final _$args =
      ref.$arg
          as (
            String, {
            String? initialSort,
            int? initialDesc,
            String? initialFilter,
            int? initialCollapseSeries,
            String? initialInclude,
            LibrarySortScope? sortScope,
          });
  String get libraryId => _$args.$1;
  String? get initialSort => _$args.initialSort;
  int? get initialDesc => _$args.initialDesc;
  String? get initialFilter => _$args.initialFilter;
  int? get initialCollapseSeries => _$args.initialCollapseSeries;
  String? get initialInclude => _$args.initialInclude;
  LibrarySortScope? get sortScope => _$args.sortScope;

  FutureOr<LibraryItemState> build(
    String libraryId, {
    String? initialSort,
    int? initialDesc,
    String? initialFilter,
    int? initialCollapseSeries,
    String? initialInclude,
    LibrarySortScope? sortScope,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<LibraryItemState>, LibraryItemState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LibraryItemState>, LibraryItemState>,
              AsyncValue<LibraryItemState>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(
        _$args.$1,
        initialSort: _$args.initialSort,
        initialDesc: _$args.initialDesc,
        initialFilter: _$args.initialFilter,
        initialCollapseSeries: _$args.initialCollapseSeries,
        initialInclude: _$args.initialInclude,
        sortScope: _$args.sortScope,
      ),
    );
  }
}

@ProviderFor(backendItemDetails)
final backendItemDetailsProvider = BackendItemDetailsFamily._();

final class BackendItemDetailsProvider
    extends $FunctionalProvider<AsyncValue<MediaItem?>, MediaItem?, FutureOr<MediaItem?>>
    with $FutureModifier<MediaItem?>, $FutureProvider<MediaItem?> {
  BackendItemDetailsProvider._({required BackendItemDetailsFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'backendItemDetailsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backendItemDetailsHash();

  @override
  String toString() {
    return r'backendItemDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MediaItem?> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<MediaItem?> create(Ref ref) {
    final argument = this.argument as String;
    return backendItemDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BackendItemDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$backendItemDetailsHash() => r'21c8d96cc0e0923b4ddce9540d0d03c8ea36430d';

final class BackendItemDetailsFamily extends $Family with $FunctionalFamilyOverride<FutureOr<MediaItem?>, String> {
  BackendItemDetailsFamily._()
    : super(
        retry: null,
        name: r'backendItemDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BackendItemDetailsProvider call(String itemId) => BackendItemDetailsProvider._(argument: itemId, from: this);

  @override
  String toString() => r'backendItemDetailsProvider';
}

@ProviderFor(libraryItem)
final libraryItemProvider = LibraryItemFamily._();

final class LibraryItemProvider extends $FunctionalProvider<AsyncValue<LibraryItem>, LibraryItem, FutureOr<LibraryItem>>
    with $FutureModifier<LibraryItem>, $FutureProvider<LibraryItem> {
  LibraryItemProvider._({required LibraryItemFamily super.from, required (String, {String? episodeId}) super.argument})
    : super(
        retry: null,
        name: r'libraryItemProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryItemHash();

  @override
  String toString() {
    return r'libraryItemProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<LibraryItem> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<LibraryItem> create(Ref ref) {
    final argument = this.argument as (String, {String? episodeId});
    return libraryItem(ref, argument.$1, episodeId: argument.episodeId);
  }

  @override
  bool operator ==(Object other) {
    return other is LibraryItemProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$libraryItemHash() => r'2331f73ec8002c0a299759cbb8cee7a5e9b692b6';

final class LibraryItemFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<LibraryItem>, (String, {String? episodeId})> {
  LibraryItemFamily._()
    : super(
        retry: null,
        name: r'libraryItemProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LibraryItemProvider call(String itemId, {String? episodeId}) =>
      LibraryItemProvider._(argument: (itemId, episodeId: episodeId), from: this);

  @override
  String toString() => r'libraryItemProvider';
}

@ProviderFor(completedDownloadItemIds)
final completedDownloadItemIdsProvider = CompletedDownloadItemIdsProvider._();

final class CompletedDownloadItemIdsProvider
    extends $FunctionalProvider<AsyncValue<Set<String>>, Set<String>, Stream<Set<String>>>
    with $FutureModifier<Set<String>>, $StreamProvider<Set<String>> {
  CompletedDownloadItemIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'completedDownloadItemIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$completedDownloadItemIdsHash();

  @$internal
  @override
  $StreamProviderElement<Set<String>> $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<Set<String>> create(Ref ref) {
    return completedDownloadItemIds(ref);
  }
}

String _$completedDownloadItemIdsHash() => r'aca295e2457fdd4cbf3fa79c15e004d1c577f99e';

@ProviderFor(completedDownloadForItem)
final completedDownloadForItemProvider = CompletedDownloadForItemFamily._();

final class CompletedDownloadForItemProvider extends $FunctionalProvider<bool, bool, bool> with $Provider<bool> {
  CompletedDownloadForItemProvider._({
    required CompletedDownloadForItemFamily super.from,
    required (String, {String? episodeId}) super.argument,
  }) : super(
         retry: null,
         name: r'completedDownloadForItemProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$completedDownloadForItemHash();

  @override
  String toString() {
    return r'completedDownloadForItemProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as (String, {String? episodeId});
    return completedDownloadForItem(ref, argument.$1, episodeId: argument.episodeId);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<bool>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is CompletedDownloadForItemProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$completedDownloadForItemHash() => r'f79d491f16d030ac2b6ce2e9784c86e6a37f9c1a';

final class CompletedDownloadForItemFamily extends $Family
    with $FunctionalFamilyOverride<bool, (String, {String? episodeId})> {
  CompletedDownloadForItemFamily._()
    : super(
        retry: null,
        name: r'completedDownloadForItemProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CompletedDownloadForItemProvider call(String itemId, {String? episodeId}) =>
      CompletedDownloadForItemProvider._(argument: (itemId, episodeId: episodeId), from: this);

  @override
  String toString() => r'completedDownloadForItemProvider';
}
