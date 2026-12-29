// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(listeningStats)
final listeningStatsProvider = ListeningStatsProvider._();

final class ListeningStatsProvider
    extends $FunctionalProvider<AsyncValue<UserListeningStats>, UserListeningStats, FutureOr<UserListeningStats>>
    with $FutureModifier<UserListeningStats>, $FutureProvider<UserListeningStats> {
  ListeningStatsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listeningStatsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listeningStatsHash();

  @$internal
  @override
  $FutureProviderElement<UserListeningStats> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<UserListeningStats> create(Ref ref) {
    return listeningStats(ref);
  }
}

String _$listeningStatsHash() => r'55c25bd6a32f8ed785c1c45fc7e2e2b038bff690';

@ProviderFor(yearInReviewStats)
final yearInReviewStatsProvider = YearInReviewStatsFamily._();

final class YearInReviewStatsProvider
    extends $FunctionalProvider<AsyncValue<YearInReviewStats?>, YearInReviewStats?, FutureOr<YearInReviewStats?>>
    with $FutureModifier<YearInReviewStats?>, $FutureProvider<YearInReviewStats?> {
  YearInReviewStatsProvider._({required YearInReviewStatsFamily super.from, required int super.argument})
    : super(
        retry: null,
        name: r'yearInReviewStatsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$yearInReviewStatsHash();

  @override
  String toString() {
    return r'yearInReviewStatsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<YearInReviewStats?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<YearInReviewStats?> create(Ref ref) {
    final argument = this.argument as int;
    return yearInReviewStats(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is YearInReviewStatsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$yearInReviewStatsHash() => r'd46513a135b7987f3d3df008e03d6c518990daa8';

final class YearInReviewStatsFamily extends $Family with $FunctionalFamilyOverride<FutureOr<YearInReviewStats?>, int> {
  YearInReviewStatsFamily._()
    : super(
        retry: null,
        name: r'yearInReviewStatsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  YearInReviewStatsProvider call(int year) => YearInReviewStatsProvider._(argument: year, from: this);

  @override
  String toString() => r'yearInReviewStatsProvider';
}

@ProviderFor(listeningActivityStats)
final listeningActivityStatsProvider = ListeningActivityStatsProvider._();

final class ListeningActivityStatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ListeningActivityStats>,
          ListeningActivityStats,
          FutureOr<ListeningActivityStats>
        >
    with $FutureModifier<ListeningActivityStats>, $FutureProvider<ListeningActivityStats> {
  ListeningActivityStatsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listeningActivityStatsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listeningActivityStatsHash();

  @$internal
  @override
  $FutureProviderElement<ListeningActivityStats> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ListeningActivityStats> create(Ref ref) {
    return listeningActivityStats(ref);
  }
}

String _$listeningActivityStatsHash() => r'114f17e1bcc92cae08f75f75eebaaacf4b637122';

@ProviderFor(ListeningGoalNotifier)
final listeningGoalProvider = ListeningGoalNotifierProvider._();

final class ListeningGoalNotifierProvider extends $AsyncNotifierProvider<ListeningGoalNotifier, ListeningGoalStatus?> {
  ListeningGoalNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listeningGoalProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listeningGoalNotifierHash();

  @$internal
  @override
  ListeningGoalNotifier create() => ListeningGoalNotifier();
}

String _$listeningGoalNotifierHash() => r'69d5323ee11bb64f93be9b5d444cc6871e5a456e';

abstract class _$ListeningGoalNotifier extends $AsyncNotifier<ListeningGoalStatus?> {
  FutureOr<ListeningGoalStatus?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ListeningGoalStatus?>, ListeningGoalStatus?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ListeningGoalStatus?>, ListeningGoalStatus?>,
              AsyncValue<ListeningGoalStatus?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(AdvancedListeningAnalytics)
final advancedListeningAnalyticsProvider = AdvancedListeningAnalyticsProvider._();

final class AdvancedListeningAnalyticsProvider
    extends $NotifierProvider<AdvancedListeningAnalytics, AdvancedListeningAnalyticsState> {
  AdvancedListeningAnalyticsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'advancedListeningAnalyticsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$advancedListeningAnalyticsHash();

  @$internal
  @override
  AdvancedListeningAnalytics create() => AdvancedListeningAnalytics();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdvancedListeningAnalyticsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdvancedListeningAnalyticsState>(value),
    );
  }
}

String _$advancedListeningAnalyticsHash() => r'465e5db757bb39e800baecfad1c40b9b364b173f';

abstract class _$AdvancedListeningAnalytics extends $Notifier<AdvancedListeningAnalyticsState> {
  AdvancedListeningAnalyticsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AdvancedListeningAnalyticsState, AdvancedListeningAnalyticsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AdvancedListeningAnalyticsState, AdvancedListeningAnalyticsState>,
              AdvancedListeningAnalyticsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
