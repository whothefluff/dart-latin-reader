// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author_details_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authorDetails)
final authorDetailsProvider = AuthorDetailsFamily._();

final class AuthorDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<AuthorDetails>,
          AuthorDetails,
          FutureOr<AuthorDetails>
        >
    with $FutureModifier<AuthorDetails>, $FutureProvider<AuthorDetails> {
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
  $FutureProviderElement<AuthorDetails> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AuthorDetails> create(Ref ref) {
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

String _$authorDetailsHash() => r'ed0a7abab156966a32969bead067737c47444aec';

final class AuthorDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AuthorDetails>, String> {
  AuthorDetailsFamily._()
    : super(
        retry: null,
        name: r'authorDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AuthorDetailsProvider call(String author) =>
      AuthorDetailsProvider._(argument: author, from: this);

  @override
  String toString() => r'authorDetailsProvider';
}
