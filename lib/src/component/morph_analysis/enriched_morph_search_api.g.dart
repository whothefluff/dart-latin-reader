// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enriched_morph_search_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(enrichedMorphologicalSearch)
final enrichedMorphologicalSearchProvider =
    EnrichedMorphologicalSearchFamily._();

final class EnrichedMorphologicalSearchProvider
    extends
        $FunctionalProvider<
          AsyncValue<EnrichedResults>,
          EnrichedResults,
          FutureOr<EnrichedResults>
        >
    with $FutureModifier<EnrichedResults>, $FutureProvider<EnrichedResults> {
  EnrichedMorphologicalSearchProvider._({
    required EnrichedMorphologicalSearchFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'enrichedMorphologicalSearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$enrichedMorphologicalSearchHash();

  @override
  String toString() {
    return r'enrichedMorphologicalSearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<EnrichedResults> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<EnrichedResults> create(Ref ref) {
    final argument = this.argument as String;
    return enrichedMorphologicalSearch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EnrichedMorphologicalSearchProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$enrichedMorphologicalSearchHash() =>
    r'6f9166e4510a2b158f0feb2e358f1cbcf1a9e9b7';

final class EnrichedMorphologicalSearchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<EnrichedResults>, String> {
  EnrichedMorphologicalSearchFamily._()
    : super(
        retry: null,
        name: r'enrichedMorphologicalSearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EnrichedMorphologicalSearchProvider call(String form) =>
      EnrichedMorphologicalSearchProvider._(argument: form, from: this);

  @override
  String toString() => r'enrichedMorphologicalSearchProvider';
}
