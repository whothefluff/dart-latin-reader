// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_frequency_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(frequencyReport)
final frequencyReportProvider = FrequencyReportFamily._();

final class FrequencyReportProvider
    extends
        $FunctionalProvider<
          AsyncValue<FrequencyReport>,
          FrequencyReport,
          FutureOr<FrequencyReport>
        >
    with $FutureModifier<FrequencyReport>, $FutureProvider<FrequencyReport> {
  FrequencyReportProvider._({
    required FrequencyReportFamily super.from,
    required FrequencyFilter super.argument,
  }) : super(
         retry: null,
         name: r'frequencyReportProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$frequencyReportHash();

  @override
  String toString() {
    return r'frequencyReportProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<FrequencyReport> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FrequencyReport> create(Ref ref) {
    final argument = this.argument as FrequencyFilter;
    return frequencyReport(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FrequencyReportProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$frequencyReportHash() => r'1e9aed5f4452f3219d6e2230ed0d451f6aee487f';

final class FrequencyReportFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<FrequencyReport>, FrequencyFilter> {
  FrequencyReportFamily._()
    : super(
        retry: null,
        name: r'frequencyReportProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FrequencyReportProvider call(FrequencyFilter filter) =>
      FrequencyReportProvider._(argument: filter, from: this);

  @override
  String toString() => r'frequencyReportProvider';
}
