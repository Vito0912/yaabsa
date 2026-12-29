// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folders_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(folderEntries)
final folderEntriesProvider = FolderEntriesFamily._();

final class FolderEntriesProvider
    extends
        $FunctionalProvider<AsyncValue<List<FilesystemEntry>>, List<FilesystemEntry>, FutureOr<List<FilesystemEntry>>>
    with $FutureModifier<List<FilesystemEntry>>, $FutureProvider<List<FilesystemEntry>> {
  FolderEntriesProvider._({
    required FolderEntriesFamily super.from,
    required ({String libraryId, String path}) super.argument,
  }) : super(
         retry: null,
         name: r'folderEntriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$folderEntriesHash();

  @override
  String toString() {
    return r'folderEntriesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<FilesystemEntry>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<FilesystemEntry>> create(Ref ref) {
    final argument = this.argument as ({String libraryId, String path});
    return folderEntries(ref, libraryId: argument.libraryId, path: argument.path);
  }

  @override
  bool operator ==(Object other) {
    return other is FolderEntriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$folderEntriesHash() => r'434bdfb5957b06681b7b23c61ff38969d968c09c';

final class FolderEntriesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<FilesystemEntry>>, ({String libraryId, String path})> {
  FolderEntriesFamily._()
    : super(
        retry: null,
        name: r'folderEntriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FolderEntriesProvider call({required String libraryId, String path = ''}) =>
      FolderEntriesProvider._(argument: (libraryId: libraryId, path: path), from: this);

  @override
  String toString() => r'folderEntriesProvider';
}

@ProviderFor(serverFolders)
final serverFoldersProvider = ServerFoldersProvider._();

final class ServerFoldersProvider
    extends $FunctionalProvider<BackendServerFolderService?, BackendServerFolderService?, BackendServerFolderService?>
    with $Provider<BackendServerFolderService?> {
  ServerFoldersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverFoldersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverFoldersHash();

  @$internal
  @override
  $ProviderElement<BackendServerFolderService?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  BackendServerFolderService? create(Ref ref) {
    return serverFolders(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackendServerFolderService? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<BackendServerFolderService?>(value));
  }
}

String _$serverFoldersHash() => r'd62129a457a8d5635115d06329678c255fc37143';
