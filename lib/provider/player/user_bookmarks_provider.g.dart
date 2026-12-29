// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_bookmarks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserBookmarksNotifier)
final userBookmarksProvider = UserBookmarksNotifierProvider._();

final class UserBookmarksNotifierProvider extends $AsyncNotifierProvider<UserBookmarksNotifier, List<MediaBookmark>> {
  UserBookmarksNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userBookmarksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userBookmarksNotifierHash();

  @$internal
  @override
  UserBookmarksNotifier create() => UserBookmarksNotifier();
}

String _$userBookmarksNotifierHash() => r'6f2fe8efe9b3d2c0234ed99590ea8665c44d7a96';

abstract class _$UserBookmarksNotifier extends $AsyncNotifier<List<MediaBookmark>> {
  FutureOr<List<MediaBookmark>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<MediaBookmark>>, List<MediaBookmark>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<MediaBookmark>>, List<MediaBookmark>>,
              AsyncValue<List<MediaBookmark>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
