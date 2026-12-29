// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_features_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(connectedDevices)
final connectedDevicesProvider = ConnectedDevicesProvider._();

final class ConnectedDevicesProvider
    extends
        $FunctionalProvider<AsyncValue<List<ConnectedDevice>>, List<ConnectedDevice>, FutureOr<List<ConnectedDevice>>>
    with $FutureModifier<List<ConnectedDevice>>, $FutureProvider<List<ConnectedDevice>> {
  ConnectedDevicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectedDevicesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectedDevicesHash();

  @$internal
  @override
  $FutureProviderElement<List<ConnectedDevice>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<ConnectedDevice>> create(Ref ref) {
    return connectedDevices(ref);
  }
}

String _$connectedDevicesHash() => r'ce637de9d76dbe40103611f0554966dda3e4102b';

@ProviderFor(personalApiTokens)
final personalApiTokensProvider = PersonalApiTokensProvider._();

final class PersonalApiTokensProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PersonalApiToken>>,
          List<PersonalApiToken>,
          FutureOr<List<PersonalApiToken>>
        >
    with $FutureModifier<List<PersonalApiToken>>, $FutureProvider<List<PersonalApiToken>> {
  PersonalApiTokensProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'personalApiTokensProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$personalApiTokensHash();

  @$internal
  @override
  $FutureProviderElement<List<PersonalApiToken>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<PersonalApiToken>> create(Ref ref) {
    return personalApiTokens(ref);
  }
}

String _$personalApiTokensHash() => r'efb691c3f6484a09a691a6d8730680d20b8668af';

@ProviderFor(ereaderDeliveryConfigured)
final ereaderDeliveryConfiguredProvider = EreaderDeliveryConfiguredProvider._();

final class EreaderDeliveryConfiguredProvider extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  EreaderDeliveryConfiguredProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'ereaderDeliveryConfiguredProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ereaderDeliveryConfiguredHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return ereaderDeliveryConfigured(ref);
  }
}

String _$ereaderDeliveryConfiguredHash() => r'70106e6859c96ebff78a1e8e9d80720493442520';

@ProviderFor(readerSyncTokens)
final readerSyncTokensProvider = ReaderSyncTokensProvider._();

final class ReaderSyncTokensProvider
    extends
        $FunctionalProvider<
          AsyncValue<ReaderSyncTokensOverview?>,
          ReaderSyncTokensOverview?,
          FutureOr<ReaderSyncTokensOverview?>
        >
    with $FutureModifier<ReaderSyncTokensOverview?>, $FutureProvider<ReaderSyncTokensOverview?> {
  ReaderSyncTokensProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'readerSyncTokensProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$readerSyncTokensHash();

  @$internal
  @override
  $FutureProviderElement<ReaderSyncTokensOverview?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ReaderSyncTokensOverview?> create(Ref ref) {
    return readerSyncTokens(ref);
  }
}

String _$readerSyncTokensHash() => r'14e840bc74bb12e288039ff1ff493431feafa3e6';

@ProviderFor(householdSettings)
final householdSettingsProvider = HouseholdSettingsProvider._();

final class HouseholdSettingsProvider
    extends $FunctionalProvider<AsyncValue<HouseholdSettings?>, HouseholdSettings?, FutureOr<HouseholdSettings?>>
    with $FutureModifier<HouseholdSettings?>, $FutureProvider<HouseholdSettings?> {
  HouseholdSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'householdSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$householdSettingsHash();

  @$internal
  @override
  $FutureProviderElement<HouseholdSettings?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<HouseholdSettings?> create(Ref ref) {
    return householdSettings(ref);
  }
}

String _$householdSettingsHash() => r'b0d5122b26f30e0b6fd6ae61bbd91746b4f2400c';

@ProviderFor(householdListening)
final householdListeningProvider = HouseholdListeningProvider._();

final class HouseholdListeningProvider
    extends
        $FunctionalProvider<
          AsyncValue<HouseholdListeningOverview?>,
          HouseholdListeningOverview?,
          FutureOr<HouseholdListeningOverview?>
        >
    with $FutureModifier<HouseholdListeningOverview?>, $FutureProvider<HouseholdListeningOverview?> {
  HouseholdListeningProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'householdListeningProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$householdListeningHash();

  @$internal
  @override
  $FutureProviderElement<HouseholdListeningOverview?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<HouseholdListeningOverview?> create(Ref ref) {
    return householdListening(ref);
  }
}

String _$householdListeningHash() => r'99443c1293702631cd2fcf7fe1fca596ebf3efe0';

@ProviderFor(householdMembers)
final householdMembersProvider = HouseholdMembersProvider._();

final class HouseholdMembersProvider
    extends
        $FunctionalProvider<
          AsyncValue<HouseholdMembersOverview?>,
          HouseholdMembersOverview?,
          FutureOr<HouseholdMembersOverview?>
        >
    with $FutureModifier<HouseholdMembersOverview?>, $FutureProvider<HouseholdMembersOverview?> {
  HouseholdMembersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'householdMembersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$householdMembersHash();

  @$internal
  @override
  $FutureProviderElement<HouseholdMembersOverview?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<HouseholdMembersOverview?> create(Ref ref) {
    return householdMembers(ref);
  }
}

String _$householdMembersHash() => r'f2686f7009a5e8c16c10524a66788e098239eeb3';

@ProviderFor(householdMemberDevices)
final householdMemberDevicesProvider = HouseholdMemberDevicesFamily._();

final class HouseholdMemberDevicesProvider
    extends
        $FunctionalProvider<AsyncValue<List<ConnectedDevice>>, List<ConnectedDevice>, FutureOr<List<ConnectedDevice>>>
    with $FutureModifier<List<ConnectedDevice>>, $FutureProvider<List<ConnectedDevice>> {
  HouseholdMemberDevicesProvider._({required HouseholdMemberDevicesFamily super.from, required String super.argument})
    : super(
        retry: null,
        name: r'householdMemberDevicesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$householdMemberDevicesHash();

  @override
  String toString() {
    return r'householdMemberDevicesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ConnectedDevice>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<ConnectedDevice>> create(Ref ref) {
    final argument = this.argument as String;
    return householdMemberDevices(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HouseholdMemberDevicesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$householdMemberDevicesHash() => r'57976090ce16ea158027eb00791af86267b9c1e4';

final class HouseholdMemberDevicesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ConnectedDevice>>, String> {
  HouseholdMemberDevicesFamily._()
    : super(
        retry: null,
        name: r'householdMemberDevicesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HouseholdMemberDevicesProvider call(String memberId) =>
      HouseholdMemberDevicesProvider._(argument: memberId, from: this);

  @override
  String toString() => r'householdMemberDevicesProvider';
}

@ProviderFor(householdMemberReaderTokens)
final householdMemberReaderTokensProvider = HouseholdMemberReaderTokensFamily._();

final class HouseholdMemberReaderTokensProvider
    extends
        $FunctionalProvider<AsyncValue<List<ReaderSyncToken>>, List<ReaderSyncToken>, FutureOr<List<ReaderSyncToken>>>
    with $FutureModifier<List<ReaderSyncToken>>, $FutureProvider<List<ReaderSyncToken>> {
  HouseholdMemberReaderTokensProvider._({
    required HouseholdMemberReaderTokensFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'householdMemberReaderTokensProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$householdMemberReaderTokensHash();

  @override
  String toString() {
    return r'householdMemberReaderTokensProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ReaderSyncToken>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<ReaderSyncToken>> create(Ref ref) {
    final argument = this.argument as String;
    return householdMemberReaderTokens(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HouseholdMemberReaderTokensProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$householdMemberReaderTokensHash() => r'e67a28b3e0efde1805fa4b1ac2beaf836cde27cc';

final class HouseholdMemberReaderTokensFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ReaderSyncToken>>, String> {
  HouseholdMemberReaderTokensFamily._()
    : super(
        retry: null,
        name: r'householdMemberReaderTokensProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HouseholdMemberReaderTokensProvider call(String memberId) =>
      HouseholdMemberReaderTokensProvider._(argument: memberId, from: this);

  @override
  String toString() => r'householdMemberReaderTokensProvider';
}
