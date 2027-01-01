// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author_details_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The details of [author], or `null` without a work of his in the library.

@ProviderFor(authorDetails)
final authorDetailsProvider = AuthorDetailsFamily._();

/// The details of [author], or `null` without a work of his in the library.

final class AuthorDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<AuthorDetails?>,
          AuthorDetails?,
          FutureOr<AuthorDetails?>
        >
    with $FutureModifier<AuthorDetails?>, $FutureProvider<AuthorDetails?> {
  /// The details of [author], or `null` without a work of his in the library.
  AuthorDetailsProvider._({
    required AuthorDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'authorDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$authorDetailsHash();

  @override
  String toString() {
    return r'authorDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AuthorDetails?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AuthorDetails?> create(Ref ref) {
    final argument = this.argument as String;
    return authorDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AuthorDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$authorDetailsHash() => r'abbb386addf1ca2f3db6e3ccff3725715bba4192';

/// The details of [author], or `null` without a work of his in the library.

final class AuthorDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AuthorDetails?>, String> {
  AuthorDetailsFamily._()
    : super(
        retry: null,
        name: r'authorDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The details of [author], or `null` without a work of his in the library.

  AuthorDetailsProvider call(String author) =>
      AuthorDetailsProvider._(argument: author, from: this);

  @override
  String toString() => r'authorDetailsProvider';
}
