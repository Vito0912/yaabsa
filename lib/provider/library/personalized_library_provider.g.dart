// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personalized_library_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PersonalizedLibraryNotifier)
final personalizedLibraryProvider = PersonalizedLibraryNotifierFamily._();

final class PersonalizedLibraryNotifierProvider
    extends $AsyncNotifierProvider<PersonalizedLibraryNotifier, PersonalizedLibrary?> {
  PersonalizedLibraryNotifierProvider._({
    required PersonalizedLibraryNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'personalizedLibraryProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$personalizedLibraryNotifierHash();

  @override
  String toString() {
    return r'personalizedLibraryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PersonalizedLibraryNotifier create() => PersonalizedLibraryNotifier();

  @override
  bool operator ==(Object other) {
    return other is PersonalizedLibraryNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$personalizedLibraryNotifierHash() => r'6f3d43a9f59c3fdd22d1938174f7b91c1a5fbfeb';

final class PersonalizedLibraryNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          PersonalizedLibraryNotifier,
          AsyncValue<PersonalizedLibrary?>,
          PersonalizedLibrary?,
          FutureOr<PersonalizedLibrary?>,
          String
        > {
  PersonalizedLibraryNotifierFamily._()
    : super(
        retry: null,
        name: r'personalizedLibraryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  PersonalizedLibraryNotifierProvider call(String libraryId) =>
      PersonalizedLibraryNotifierProvider._(argument: libraryId, from: this);

  @override
  String toString() => r'personalizedLibraryProvider';
}

abstract class _$PersonalizedLibraryNotifier extends $AsyncNotifier<PersonalizedLibrary?> {
  late final _$args = ref.$arg as String;
  String get libraryId => _$args;

  FutureOr<PersonalizedLibrary?> build(String libraryId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<PersonalizedLibrary?>, PersonalizedLibrary?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PersonalizedLibrary?>, PersonalizedLibrary?>,
              AsyncValue<PersonalizedLibrary?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(libraryDownloads)
final libraryDownloadsProvider = LibraryDownloadsFamily._();

final class LibraryDownloadsProvider
    extends
        $FunctionalProvider<AsyncValue<List<InternalDownload>>, List<InternalDownload>, Stream<List<InternalDownload>>>
    with $FutureModifier<List<InternalDownload>>, $StreamProvider<List<InternalDownload>> {
  LibraryDownloadsProvider._({required LibraryDownloadsFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'libraryDownloadsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryDownloadsHash();

  @override
  String toString() {
    return r'libraryDownloadsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<InternalDownload>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<InternalDownload>> create(Ref ref) {
    final argument = this.argument as String;
    return libraryDownloads(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LibraryDownloadsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$libraryDownloadsHash() => r'99fa50c204b5830b23c4247e26422903836bd874';

final class LibraryDownloadsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<InternalDownload>>, String> {
  LibraryDownloadsFamily._()
    : super(
        retry: null,
        name: r'libraryDownloadsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LibraryDownloadsProvider call(String libraryId) => LibraryDownloadsProvider._(argument: libraryId, from: this);

  @override
  String toString() => r'libraryDownloadsProvider';
}

@ProviderFor(upcomingReleases)
final upcomingReleasesProvider = UpcomingReleasesFamily._();

final class UpcomingReleasesProvider
    extends
        $FunctionalProvider<AsyncValue<List<UpcomingRelease>>, List<UpcomingRelease>, FutureOr<List<UpcomingRelease>>>
    with $FutureModifier<List<UpcomingRelease>>, $FutureProvider<List<UpcomingRelease>> {
  UpcomingReleasesProvider._({required UpcomingReleasesFamily super.from, required String? super.argument})
    : super(
        retry: null,
        name: r'upcomingReleasesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$upcomingReleasesHash();

  @override
  String toString() {
    return r'upcomingReleasesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<UpcomingRelease>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<UpcomingRelease>> create(Ref ref) {
    final argument = this.argument as String?;
    return upcomingReleases(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UpcomingReleasesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$upcomingReleasesHash() => r'8e8ed555ade308fae495359553ed3dd4892c199c';

final class UpcomingReleasesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<UpcomingRelease>>, String?> {
  UpcomingReleasesFamily._()
    : super(
        retry: null,
        name: r'upcomingReleasesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UpcomingReleasesProvider call(String? libraryId) => UpcomingReleasesProvider._(argument: libraryId, from: this);

  @override
  String toString() => r'upcomingReleasesProvider';
}

@ProviderFor(UpcomingCalendarFeed)
final upcomingCalendarFeedProvider = UpcomingCalendarFeedProvider._();

final class UpcomingCalendarFeedProvider extends $AsyncNotifierProvider<UpcomingCalendarFeed, CalendarFeedStatus?> {
  UpcomingCalendarFeedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'upcomingCalendarFeedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$upcomingCalendarFeedHash();

  @$internal
  @override
  UpcomingCalendarFeed create() => UpcomingCalendarFeed();
}

String _$upcomingCalendarFeedHash() => r'133c68df751e1138c8ef60deee5707f0a1f45e96';

abstract class _$UpcomingCalendarFeed extends $AsyncNotifier<CalendarFeedStatus?> {
  FutureOr<CalendarFeedStatus?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CalendarFeedStatus?>, CalendarFeedStatus?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CalendarFeedStatus?>, CalendarFeedStatus?>,
              AsyncValue<CalendarFeedStatus?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(navigationShelves)
final navigationShelvesProvider = NavigationShelvesProvider._();

final class NavigationShelvesProvider
    extends $FunctionalProvider<AsyncValue<List<DynamicShelf>>, List<DynamicShelf>, FutureOr<List<DynamicShelf>>>
    with $FutureModifier<List<DynamicShelf>>, $FutureProvider<List<DynamicShelf>> {
  NavigationShelvesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'navigationShelvesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$navigationShelvesHash();

  @$internal
  @override
  $FutureProviderElement<List<DynamicShelf>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<DynamicShelf>> create(Ref ref) {
    return navigationShelves(ref);
  }
}

String _$navigationShelvesHash() => r'259dc21035df38f2902e30b5926f7093bc008b08';
