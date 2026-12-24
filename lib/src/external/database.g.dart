// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides one db connection for the lifetime of the app

@ProviderFor(db)
final dbProvider = DbProvider._();

/// Provides one db connection for the lifetime of the app

final class DbProvider
    extends $FunctionalProvider<AsyncValue<AppDb>, AppDb, FutureOr<AppDb>>
    with $FutureModifier<AppDb>, $FutureProvider<AppDb> {
  /// Provides one db connection for the lifetime of the app
  DbProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dbProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dbHash();

  @$internal
  @override
  $FutureProviderElement<AppDb> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AppDb> create(Ref ref) {
    return db(ref);
  }
}

String _$dbHash() => r'3ed8595aa5168b2f287991aa7f0431012751a55b';
