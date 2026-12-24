// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'authors_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authors)
final authorsProvider = AuthorsProvider._();

final class AuthorsProvider
    extends $FunctionalProvider<AsyncValue<Authors>, Authors, FutureOr<Authors>>
    with $FutureModifier<Authors>, $FutureProvider<Authors> {
  AuthorsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authorsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authorsHash();

  @$internal
  @override
  $FutureProviderElement<Authors> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Authors> create(Ref ref) {
    return authors(ref);
  }
}

String _$authorsHash() => r'8f0bf8c97542e4f1267a53cac409735e444dc594';
