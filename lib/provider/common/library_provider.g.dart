// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(librarySelectionIntent)
final librarySelectionIntentProvider = LibrarySelectionIntentProvider._();

final class LibrarySelectionIntentProvider extends $FunctionalProvider<Object, Object, Object> with $Provider<Object> {
  LibrarySelectionIntentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'librarySelectionIntentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$librarySelectionIntentHash();

  @$internal
  @override
  $ProviderElement<Object> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  Object create(Ref ref) {
    return librarySelectionIntent(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Object value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<Object>(value));
  }
}

String _$librarySelectionIntentHash() => r'8d6989675dbc6d4df2ba95b190a02330ab256428';

@ProviderFor(launcherCatalogUser)
final launcherCatalogUserProvider = LauncherCatalogUserProvider._();

final class LauncherCatalogUserProvider extends $FunctionalProvider<User?, User?, User?> with $Provider<User?> {
  LauncherCatalogUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'launcherCatalogUserProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$launcherCatalogUserHash();

  @$internal
  @override
  $ProviderElement<User?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  User? create(Ref ref) {
    return launcherCatalogUser(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(User? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<User?>(value));
  }
}

String _$launcherCatalogUserHash() => r'f4cfde1eb56c204e66bc94b54c822292a3187946';

@ProviderFor(userLibrariesOrder)
final userLibrariesOrderProvider = UserLibrariesOrderFamily._();

final class UserLibrariesOrderProvider extends $FunctionalProvider<AsyncValue<String?>, String?, Stream<String?>>
    with $FutureModifier<String?>, $StreamProvider<String?> {
  UserLibrariesOrderProvider._({required UserLibrariesOrderFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'userLibrariesOrderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userLibrariesOrderHash();

  @override
  String toString() {
    return r'userLibrariesOrderProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<String?> $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<String?> create(Ref ref) {
    final argument = this.argument as String;
    return userLibrariesOrder(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserLibrariesOrderProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userLibrariesOrderHash() => r'ba6006cf2f08cb7368348291e1e78ad0d0316848';

final class UserLibrariesOrderFamily extends $Family with $FunctionalFamilyOverride<Stream<String?>, String> {
  UserLibrariesOrderFamily._()
    : super(
        retry: null,
        name: r'userLibrariesOrderProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserLibrariesOrderProvider call(String userId) => UserLibrariesOrderProvider._(argument: userId, from: this);

  @override
  String toString() => r'userLibrariesOrderProvider';
}

@ProviderFor(userLibraries)
final userLibrariesProvider = UserLibrariesProvider._();

final class UserLibrariesProvider
    extends $FunctionalProvider<AsyncValue<List<Library>>, List<Library>, FutureOr<List<Library>>>
    with $FutureModifier<List<Library>>, $FutureProvider<List<Library>> {
  UserLibrariesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userLibrariesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userLibrariesHash();

  @$internal
  @override
  $FutureProviderElement<List<Library>> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Library>> create(Ref ref) {
    return userLibraries(ref);
  }
}

String _$userLibrariesHash() => r'354ab3cfe604ef67096831c82c041d934500080e';

@ProviderFor(CachedUserLibraries)
final cachedUserLibrariesProvider = CachedUserLibrariesProvider._();

final class CachedUserLibrariesProvider extends $AsyncNotifierProvider<CachedUserLibraries, List<Library>?> {
  CachedUserLibrariesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cachedUserLibrariesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cachedUserLibrariesHash();

  @$internal
  @override
  CachedUserLibraries create() => CachedUserLibraries();
}

String _$cachedUserLibrariesHash() => r'cd71d09c34d8260ddff045f7912a4430e1c2e9c0';

abstract class _$CachedUserLibraries extends $AsyncNotifier<List<Library>?> {
  FutureOr<List<Library>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Library>?>, List<Library>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Library>?>, List<Library>?>,
              AsyncValue<List<Library>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(SelectedLibraryId)
final selectedLibraryIdProvider = SelectedLibraryIdProvider._();

final class SelectedLibraryIdProvider extends $StreamNotifierProvider<SelectedLibraryId, String?> {
  SelectedLibraryIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedLibraryIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedLibraryIdHash();

  @$internal
  @override
  SelectedLibraryId create() => SelectedLibraryId();
}

String _$selectedLibraryIdHash() => r'9e0dbe9be76c34adae748db2a0c1c414ce82e711';

abstract class _$SelectedLibraryId extends $StreamNotifier<String?> {
  Stream<String?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, String?>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<AsyncValue<String?>, String?>, AsyncValue<String?>, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(selectedLibrary)
final selectedLibraryProvider = SelectedLibraryProvider._();

final class SelectedLibraryProvider extends $FunctionalProvider<Library?, Library?, Library?> with $Provider<Library?> {
  SelectedLibraryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedLibraryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedLibraryHash();

  @$internal
  @override
  $ProviderElement<Library?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  Library? create(Ref ref) {
    return selectedLibrary(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Library? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<Library?>(value));
  }
}

String _$selectedLibraryHash() => r'cb1b15a90cb6aa4c61f4115940dc9a1d49afe5fa';
