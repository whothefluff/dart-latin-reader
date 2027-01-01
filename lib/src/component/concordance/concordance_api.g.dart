// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'concordance_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The hits of [query], or `null` while its part has to be picked again.
///
/// [limit] entries starting from [offset], or the last page if the library has none left there.

@ProviderFor(concordanceHits)
final concordanceHitsProvider = ConcordanceHitsFamily._();

/// The hits of [query], or `null` while its part has to be picked again.
///
/// [limit] entries starting from [offset], or the last page if the library has none left there.

final class ConcordanceHitsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ConcordanceHits?>,
          ConcordanceHits?,
          FutureOr<ConcordanceHits?>
        >
    with $FutureModifier<ConcordanceHits?>, $FutureProvider<ConcordanceHits?> {
  /// The hits of [query], or `null` while its part has to be picked again.
  ///
  /// [limit] entries starting from [offset], or the last page if the library has none left there.
  ConcordanceHitsProvider._({
    required ConcordanceHitsFamily super.from,
    required (ConcordanceQuery, int, int) super.argument,
  }) : super(
         retry: null,
         name: r'concordanceHitsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$concordanceHitsHash();

  @override
  String toString() {
    return r'concordanceHitsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<ConcordanceHits?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ConcordanceHits?> create(Ref ref) {
    final argument = this.argument as (ConcordanceQuery, int, int);
    return concordanceHits(ref, argument.$1, argument.$2, argument.$3);
  }

  @override
  bool operator ==(Object other) {
    return other is ConcordanceHitsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$concordanceHitsHash() => r'f9ee2a57a8d058e9991956652c617c7805b08ed0';

/// The hits of [query], or `null` while its part has to be picked again.
///
/// [limit] entries starting from [offset], or the last page if the library has none left there.

final class ConcordanceHitsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<ConcordanceHits?>,
          (ConcordanceQuery, int, int)
        > {
  ConcordanceHitsFamily._()
    : super(
        retry: null,
        name: r'concordanceHitsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The hits of [query], or `null` while its part has to be picked again.
  ///
  /// [limit] entries starting from [offset], or the last page if the library has none left there.

  ConcordanceHitsProvider call(ConcordanceQuery query, int offset, int limit) =>
      ConcordanceHitsProvider._(argument: (query, offset, limit), from: this);

  @override
  String toString() => r'concordanceHitsProvider';
}
