// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(activeUserId)
final activeUserIdProvider = ActiveUserIdProvider._();

final class ActiveUserIdProvider extends $FunctionalProvider<AsyncValue<String?>, String?, Stream<String?>>
    with $FutureModifier<String?>, $StreamProvider<String?> {
  ActiveUserIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeUserIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeUserIdHash();

  @$internal
  @override
  $StreamProviderElement<String?> $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<String?> create(Ref ref) {
    return activeUserId(ref);
  }
}

String _$activeUserIdHash() => r'7cd6e0720d9e38814d28806fecf7a9bbc3e2b311';

@ProviderFor(activeUserReauthenticationReason)
final activeUserReauthenticationReasonProvider = ActiveUserReauthenticationReasonProvider._();

final class ActiveUserReauthenticationReasonProvider
    extends $FunctionalProvider<AsyncValue<String?>, String?, Stream<String?>>
    with $FutureModifier<String?>, $StreamProvider<String?> {
  ActiveUserReauthenticationReasonProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeUserReauthenticationReasonProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeUserReauthenticationReasonHash();

  @$internal
  @override
  $StreamProviderElement<String?> $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<String?> create(Ref ref) {
    return activeUserReauthenticationReason(ref);
  }
}

String _$activeUserReauthenticationReasonHash() => r'0fec3fa1bf1903389b02bc8e2e379b82f5bd769d';

@ProviderFor(activeUserAuthSession)
final activeUserAuthSessionProvider = ActiveUserAuthSessionProvider._();

final class ActiveUserAuthSessionProvider
    extends $FunctionalProvider<AuthSessionStatus, AuthSessionStatus, AuthSessionStatus>
    with $Provider<AuthSessionStatus> {
  ActiveUserAuthSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeUserAuthSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeUserAuthSessionHash();

  @$internal
  @override
  $ProviderElement<AuthSessionStatus> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AuthSessionStatus create(Ref ref) {
    return activeUserAuthSession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthSessionStatus value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AuthSessionStatus>(value));
  }
}

String _$activeUserAuthSessionHash() => r'b062f4a109ea6829457652b73c058002e66a6bf8';

@ProviderFor(currentUser)
final currentUserProvider = CurrentUserProvider._();

final class CurrentUserProvider extends $FunctionalProvider<AsyncValue<User?>, User?, Stream<User?>>
    with $FutureModifier<User?>, $StreamProvider<User?> {
  CurrentUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserHash();

  @$internal
  @override
  $StreamProviderElement<User?> $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<User?> create(Ref ref) {
    return currentUser(ref);
  }
}

String _$currentUserHash() => r'f09c85f9d9ff57d4284ddaf5b88f27af0ae9958e';

@ProviderFor(allStoredUsers)
final allStoredUsersProvider = AllStoredUsersProvider._();

final class AllStoredUsersProvider extends $FunctionalProvider<AsyncValue<List<User>>, List<User>, Stream<List<User>>>
    with $FutureModifier<List<User>>, $StreamProvider<List<User>> {
  AllStoredUsersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'allStoredUsersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allStoredUsersHash();

  @$internal
  @override
  $StreamProviderElement<List<User>> $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<List<User>> create(Ref ref) {
    return allStoredUsers(ref);
  }
}

String _$allStoredUsersHash() => r'c35e002c643a1764bfe286132bd2760c8e260b05';

@ProviderFor(storedUserBackendTypes)
final storedUserBackendTypesProvider = StoredUserBackendTypesProvider._();

final class StoredUserBackendTypesProvider
    extends $FunctionalProvider<AsyncValue<Map<String, String>>, Map<String, String>, FutureOr<Map<String, String>>>
    with $FutureModifier<Map<String, String>>, $FutureProvider<Map<String, String>> {
  StoredUserBackendTypesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storedUserBackendTypesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storedUserBackendTypesHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, String>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, String>> create(Ref ref) {
    return storedUserBackendTypes(ref);
  }
}

String _$storedUserBackendTypesHash() => r'5abe82d2cb5d8463dfeddf9c6d392f41cbe817d5';

@ProviderFor(absApi)
final absApiProvider = AbsApiProvider._();

final class AbsApiProvider extends $FunctionalProvider<ABSApi?, ABSApi?, ABSApi?> with $Provider<ABSApi?> {
  AbsApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'absApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$absApiHash();

  @$internal
  @override
  $ProviderElement<ABSApi?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ABSApi? create(Ref ref) {
    return absApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ABSApi? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ABSApi?>(value));
  }
}

String _$absApiHash() => r'3b10504c18c170a293f915d7281a8376a939f196';

@ProviderFor(serverVersion)
final serverVersionProvider = ServerVersionProvider._();

final class ServerVersionProvider extends $FunctionalProvider<String?, String?, String?> with $Provider<String?> {
  ServerVersionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverVersionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverVersionHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return serverVersion(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<String?>(value));
  }
}

String _$serverVersionHash() => r'0873e2a00df334387ca983ec63225485b2c41d51';
