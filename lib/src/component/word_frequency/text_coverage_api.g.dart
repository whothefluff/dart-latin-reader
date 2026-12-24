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

String _$textCoverageHash() => r'87c66b330e925617f489fdc6e120c53fd1a4e28c';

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
