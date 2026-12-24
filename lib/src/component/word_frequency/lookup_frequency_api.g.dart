// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lookup_frequency_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Returns the most frequent candidate lemma's count for every lookup of a form in [lookupForms],
/// plus any-candidate text coverage for the works selected by [scope] and [workId].
/// Keyed by plain forms, so the cache isn't split per macronized spelling.

@ProviderFor(lookupFrequencies)
final lookupFrequenciesProvider = LookupFrequenciesFamily._();

/// Returns the most frequent candidate lemma's count for every lookup of a form in [lookupForms],
/// plus any-candidate text coverage for the works selected by [scope] and [workId].
/// Keyed by plain forms, so the cache isn't split per macronized spelling.

final class LookupFrequenciesProvider
    extends
        $FunctionalProvider<
          AsyncValue<LookupFrequencies>,
          LookupFrequencies,
          FutureOr<LookupFrequencies>
        >
    with
        $FutureModifier<LookupFrequencies>,
        $FutureProvider<LookupFrequencies> {
  /// Returns the most frequent candidate lemma's count for every lookup of a form in [lookupForms],
  /// plus any-candidate text coverage for the works selected by [scope] and [workId].
  /// Keyed by plain forms, so the cache isn't split per macronized spelling.
  LookupFrequenciesProvider._({
    required LookupFrequenciesFamily super.from,
    required (String, FrequencyScope, LookupForms) super.argument,
  }) : super(
         retry: null,
         name: r'lookupFrequenciesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$lookupFrequenciesHash();

  @override
  String toString() {
    return r'lookupFrequenciesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<LookupFrequencies> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LookupFrequencies> create(Ref ref) {
    final argument = this.argument as (String, FrequencyScope, LookupForms);
    return lookupFrequencies(ref, argument.$1, argument.$2, argument.$3);
  }

  @override
  bool operator ==(Object other) {
    return other is LookupFrequenciesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$lookupFrequenciesHash() => r'eaa9f8a45627ce2ff4cb50848069950c030e904f';

/// Returns the most frequent candidate lemma's count for every lookup of a form in [lookupForms],
/// plus any-candidate text coverage for the works selected by [scope] and [workId].
/// Keyed by plain forms, so the cache isn't split per macronized spelling.

final class LookupFrequenciesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<LookupFrequencies>,
          (String, FrequencyScope, LookupForms)
        > {
  LookupFrequenciesFamily._()
    : super(
        retry: null,
        name: r'lookupFrequenciesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Returns the most frequent candidate lemma's count for every lookup of a form in [lookupForms],
  /// plus any-candidate text coverage for the works selected by [scope] and [workId].
  /// Keyed by plain forms, so the cache isn't split per macronized spelling.

  LookupFrequenciesProvider call(
    String workId,
    FrequencyScope scope,
    LookupForms lookupForms,
  ) => LookupFrequenciesProvider._(
    argument: (workId, scope, lookupForms),
    from: this,
  );

  @override
  String toString() => r'lookupFrequenciesProvider';
}
