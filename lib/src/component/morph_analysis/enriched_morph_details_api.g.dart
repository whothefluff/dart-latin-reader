// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enriched_morph_details_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(enrichedMorphologicalAnalyses)
final enrichedMorphologicalAnalysesProvider =
    EnrichedMorphologicalAnalysesFamily._();

final class EnrichedMorphologicalAnalysesProvider
    extends
        $FunctionalProvider<
          AsyncValue<EnrichedAnalyses>,
          EnrichedAnalyses,
          FutureOr<EnrichedAnalyses>
        >
    with $FutureModifier<EnrichedAnalyses>, $FutureProvider<EnrichedAnalyses> {
  EnrichedMorphologicalAnalysesProvider._({
    required EnrichedMorphologicalAnalysesFamily super.from,
    required AnalysisKeys super.argument,
  }) : super(
         retry: null,
         name: r'enrichedMorphologicalAnalysesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$enrichedMorphologicalAnalysesHash();

  @override
  String toString() {
    return r'enrichedMorphologicalAnalysesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<EnrichedAnalyses> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<EnrichedAnalyses> create(Ref ref) {
    final argument = this.argument as AnalysisKeys;
    return enrichedMorphologicalAnalyses(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EnrichedMorphologicalAnalysesProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$enrichedMorphologicalAnalysesHash() =>
    r'79ce684f745408d0d3acfbe996c142d03dc8d670';

final class EnrichedMorphologicalAnalysesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<EnrichedAnalyses>, AnalysisKeys> {
  EnrichedMorphologicalAnalysesFamily._()
    : super(
        retry: null,
        name: r'enrichedMorphologicalAnalysesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EnrichedMorphologicalAnalysesProvider call(AnalysisKeys keys) =>
      EnrichedMorphologicalAnalysesProvider._(argument: keys, from: this);

  @override
  String toString() => r'enrichedMorphologicalAnalysesProvider';
}
