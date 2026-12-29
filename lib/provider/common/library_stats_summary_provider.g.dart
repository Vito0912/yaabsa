// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_stats_summary_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(libraryStatsSummary)
final libraryStatsSummaryProvider = LibraryStatsSummaryProvider._();

final class LibraryStatsSummaryProvider
    extends $FunctionalProvider<AsyncValue<LibraryStatsSummary?>, LibraryStatsSummary?, FutureOr<LibraryStatsSummary?>>
    with $FutureModifier<LibraryStatsSummary?>, $FutureProvider<LibraryStatsSummary?> {
  LibraryStatsSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryStatsSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryStatsSummaryHash();

  @$internal
  @override
  $FutureProviderElement<LibraryStatsSummary?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<LibraryStatsSummary?> create(Ref ref) {
    return libraryStatsSummary(ref);
  }
}

String _$libraryStatsSummaryHash() => r'861fc2f705ffcd2b56d51689acb66b8b608dbef0';
