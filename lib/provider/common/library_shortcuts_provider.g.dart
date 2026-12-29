// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_shortcuts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LibraryShortcutIds)
final libraryShortcutIdsProvider = LibraryShortcutIdsFamily._();

final class LibraryShortcutIdsProvider extends $StreamNotifierProvider<LibraryShortcutIds, List<String>?> {
  LibraryShortcutIdsProvider._({required LibraryShortcutIdsFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'libraryShortcutIdsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryShortcutIdsHash();

  @override
  String toString() {
    return r'libraryShortcutIdsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  LibraryShortcutIds create() => LibraryShortcutIds();

  @override
  bool operator ==(Object other) {
    return other is LibraryShortcutIdsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$libraryShortcutIdsHash() => r'0e258e64161564a7436b70aeaf7204ce55d7bc4f';

final class LibraryShortcutIdsFamily extends $Family
    with
        $ClassFamilyOverride<
          LibraryShortcutIds,
          AsyncValue<List<String>?>,
          List<String>?,
          Stream<List<String>?>,
          String
        > {
  LibraryShortcutIdsFamily._()
    : super(
        retry: null,
        name: r'libraryShortcutIdsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LibraryShortcutIdsProvider call(String userId) => LibraryShortcutIdsProvider._(argument: userId, from: this);

  @override
  String toString() => r'libraryShortcutIdsProvider';
}

abstract class _$LibraryShortcutIds extends $StreamNotifier<List<String>?> {
  late final _$args = ref.$arg as String;
  String get userId => _$args;

  Stream<List<String>?> build(String userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<String>?>, List<String>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<String>?>, List<String>?>,
              AsyncValue<List<String>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(libraryShortcutPublication)
final libraryShortcutPublicationProvider = LibraryShortcutPublicationProvider._();

final class LibraryShortcutPublicationProvider
    extends $FunctionalProvider<LibraryShortcutUpdate?, LibraryShortcutUpdate?, LibraryShortcutUpdate?>
    with $Provider<LibraryShortcutUpdate?> {
  LibraryShortcutPublicationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryShortcutPublicationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryShortcutPublicationHash();

  @$internal
  @override
  $ProviderElement<LibraryShortcutUpdate?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LibraryShortcutUpdate? create(Ref ref) {
    return libraryShortcutPublication(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LibraryShortcutUpdate? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LibraryShortcutUpdate?>(value));
  }
}

String _$libraryShortcutPublicationHash() => r'54efd7abb661577b5041248ab8288a2b8dcc8df1';
