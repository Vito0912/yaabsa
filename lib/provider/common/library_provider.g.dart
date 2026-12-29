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
    extends $FunctionalProvider<AsyncValue<List<MediaLibrary>>, List<MediaLibrary>, FutureOr<List<MediaLibrary>>>
    with $FutureModifier<List<MediaLibrary>>, $FutureProvider<List<MediaLibrary>> {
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
  $FutureProviderElement<List<MediaLibrary>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<MediaLibrary>> create(Ref ref) {
    return userLibraries(ref);
  }
}

String _$userLibrariesHash() => r'be41df0f2c30e772a2fd7e27c3aabf54bc8f0223';

@ProviderFor(CachedUserLibraries)
final cachedUserLibrariesProvider = CachedUserLibrariesProvider._();

final class CachedUserLibrariesProvider extends $AsyncNotifierProvider<CachedUserLibraries, List<MediaLibrary>?> {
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

String _$cachedUserLibrariesHash() => r'88e17b21406189a78c5f5f612a3f823d97f2b0ea';

abstract class _$CachedUserLibraries extends $AsyncNotifier<List<MediaLibrary>?> {
  FutureOr<List<MediaLibrary>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<MediaLibrary>?>, List<MediaLibrary>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<MediaLibrary>?>, List<MediaLibrary>?>,
              AsyncValue<List<MediaLibrary>?>,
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

String _$selectedLibraryIdHash() => r'732716f4ba47af1b27991cec463b5708b68dccd8';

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

final class SelectedLibraryProvider extends $FunctionalProvider<MediaLibrary?, MediaLibrary?, MediaLibrary?>
    with $Provider<MediaLibrary?> {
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
  $ProviderElement<MediaLibrary?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  MediaLibrary? create(Ref ref) {
    return selectedLibrary(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaLibrary? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<MediaLibrary?>(value));
  }
}

String _$selectedLibraryHash() => r'ce82e5d72afbc98b181bda8da23f5911e0c6c51e';

@ProviderFor(selectedAbsLibrary)
final selectedAbsLibraryProvider = SelectedAbsLibraryProvider._();

final class SelectedAbsLibraryProvider extends $FunctionalProvider<Library?, Library?, Library?>
    with $Provider<Library?> {
  SelectedAbsLibraryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedAbsLibraryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedAbsLibraryHash();

  @$internal
  @override
  $ProviderElement<Library?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  Library? create(Ref ref) {
    return selectedAbsLibrary(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Library? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<Library?>(value));
  }
}

String _$selectedAbsLibraryHash() => r'ae34e832d00a3f277b33094d1e0220c274f67e71';
