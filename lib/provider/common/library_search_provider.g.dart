// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_search_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(librarySearch)
final librarySearchProvider = LibrarySearchFamily._();

final class LibrarySearchProvider
    extends $FunctionalProvider<AsyncValue<SearchLibrary?>, SearchLibrary?, FutureOr<SearchLibrary?>>
    with $FutureModifier<SearchLibrary?>, $FutureProvider<SearchLibrary?> {
  LibrarySearchProvider._({required LibrarySearchFamily super.from, required LibrarySearchProviderArgs super.argument})
    : super(
        retry: null,
        name: r'librarySearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$librarySearchHash();

  @override
  String toString() {
    return r'librarySearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SearchLibrary?> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<SearchLibrary?> create(Ref ref) {
    final argument = this.argument as LibrarySearchProviderArgs;
    return librarySearch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LibrarySearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$librarySearchHash() => r'5962bf8fa2b08b4a50d94619edf4adb5afdd60cb';

final class LibrarySearchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<SearchLibrary?>, LibrarySearchProviderArgs> {
  LibrarySearchFamily._()
    : super(
        retry: null,
        name: r'librarySearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LibrarySearchProvider call(LibrarySearchProviderArgs args) => LibrarySearchProvider._(argument: args, from: this);

  @override
  String toString() => r'librarySearchProvider';
}

@ProviderFor(backendLibrarySearch)
final backendLibrarySearchProvider = BackendLibrarySearchFamily._();

final class BackendLibrarySearchProvider
    extends $FunctionalProvider<AsyncValue<LibrarySearchResult>, LibrarySearchResult, FutureOr<LibrarySearchResult>>
    with $FutureModifier<LibrarySearchResult>, $FutureProvider<LibrarySearchResult> {
  BackendLibrarySearchProvider._({
    required BackendLibrarySearchFamily super.from,
    required LibrarySearchProviderArgs super.argument,
  }) : super(
         retry: null,
         name: r'backendLibrarySearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$backendLibrarySearchHash();

  @override
  String toString() {
    return r'backendLibrarySearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<LibrarySearchResult> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<LibrarySearchResult> create(Ref ref) {
    final argument = this.argument as LibrarySearchProviderArgs;
    return backendLibrarySearch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BackendLibrarySearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$backendLibrarySearchHash() => r'830793d9c6c9577e39de253794cda46546c169b3';

final class BackendLibrarySearchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<LibrarySearchResult>, LibrarySearchProviderArgs> {
  BackendLibrarySearchFamily._()
    : super(
        retry: null,
        name: r'backendLibrarySearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BackendLibrarySearchProvider call(LibrarySearchProviderArgs args) =>
      BackendLibrarySearchProvider._(argument: args, from: this);

  @override
  String toString() => r'backendLibrarySearchProvider';
}
