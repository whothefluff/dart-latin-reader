// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_coverage_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(textCoverage)
final textCoverageProvider = TextCoverageFamily._();

final class TextCoverageProvider
    extends
        $FunctionalProvider<
          AsyncValue<TextCoverage>,
          TextCoverage,
          FutureOr<TextCoverage>
        >
    with $FutureModifier<TextCoverage>, $FutureProvider<TextCoverage> {
  TextCoverageProvider._({
    required TextCoverageFamily super.from,
    required (WorkIds, CoverageBasis) super.argument,
  }) : super(
         retry: null,
         name: r'textCoverageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$textCoverageHash();

  @override
  String toString() {
    return r'textCoverageProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<TextCoverage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TextCoverage> create(Ref ref) {
    final argument = this.argument as (WorkIds, CoverageBasis);
    return textCoverage(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is TextCoverageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$textCoverageHash() => r'a51fdf1bcb6c7eed084a5ae9c0b9752331d9a7b0';

final class TextCoverageFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<TextCoverage>,
          (WorkIds, CoverageBasis)
        > {
  TextCoverageFamily._()
    : super(
        retry: null,
        name: r'textCoverageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TextCoverageProvider call(WorkIds workIds, CoverageBasis basis) =>
      TextCoverageProvider._(argument: (workIds, basis), from: this);

  @override
  String toString() => r'textCoverageProvider';
}
