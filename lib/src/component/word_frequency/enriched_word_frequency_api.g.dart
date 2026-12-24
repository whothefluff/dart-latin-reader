// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enriched_word_frequency_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(enrichedFrequencyReport)
final enrichedFrequencyReportProvider = EnrichedFrequencyReportFamily._();

final class EnrichedFrequencyReportProvider
    extends
        $FunctionalProvider<
          AsyncValue<EnrichedFrequencyReport>,
          EnrichedFrequencyReport,
          FutureOr<EnrichedFrequencyReport>
        >
    with
        $FutureModifier<EnrichedFrequencyReport>,
        $FutureProvider<EnrichedFrequencyReport> {
  EnrichedFrequencyReportProvider._({
    required EnrichedFrequencyReportFamily super.from,
    required FrequencyFilter super.argument,
  }) : super(
         retry: null,
         name: r'enrichedFrequencyReportProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$enrichedFrequencyReportHash();

  @override
  String toString() {
    return r'enrichedFrequencyReportProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<EnrichedFrequencyReport> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<EnrichedFrequencyReport> create(Ref ref) {
    final argument = this.argument as FrequencyFilter;
    return enrichedFrequencyReport(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EnrichedFrequencyReportProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$enrichedFrequencyReportHash() =>
    r'3acc08e9d4bbc1d72fb881a226b1beb5d686135d';

final class EnrichedFrequencyReportFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<EnrichedFrequencyReport>,
          FrequencyFilter
        > {
  EnrichedFrequencyReportFamily._()
    : super(
        retry: null,
        name: r'enrichedFrequencyReportProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EnrichedFrequencyReportProvider call(FrequencyFilter filter) =>
      EnrichedFrequencyReportProvider._(argument: filter, from: this);

  @override
  String toString() => r'enrichedFrequencyReportProvider';
}
