// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'numeral_readings_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Returns each word of [expansion], in its order, with its readings as a number word.
///
/// If [matchMacrons] is true, the readings must also have the word's macrons.

@ProviderFor(numeralReadings)
final numeralReadingsProvider = NumeralReadingsFamily._();

/// Returns each word of [expansion], in its order, with its readings as a number word.
///
/// If [matchMacrons] is true, the readings must also have the word's macrons.

final class NumeralReadingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<NumeralReadings>,
          NumeralReadings,
          FutureOr<NumeralReadings>
        >
    with $FutureModifier<NumeralReadings>, $FutureProvider<NumeralReadings> {
  /// Returns each word of [expansion], in its order, with its readings as a number word.
  ///
  /// If [matchMacrons] is true, the readings must also have the word's macrons.
  NumeralReadingsProvider._({
    required NumeralReadingsFamily super.from,
    required (String, {bool matchMacrons}) super.argument,
  }) : super(
         retry: null,
         name: r'numeralReadingsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$numeralReadingsHash();

  @override
  String toString() {
    return r'numeralReadingsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<NumeralReadings> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NumeralReadings> create(Ref ref) {
    final argument = this.argument as (String, {bool matchMacrons});
    return numeralReadings(
      ref,
      argument.$1,
      matchMacrons: argument.matchMacrons,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is NumeralReadingsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$numeralReadingsHash() => r'29d4abc033e53190f5832e6eb866c1aa038d05bb';

/// Returns each word of [expansion], in its order, with its readings as a number word.
///
/// If [matchMacrons] is true, the readings must also have the word's macrons.

final class NumeralReadingsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<NumeralReadings>,
          (String, {bool matchMacrons})
        > {
  NumeralReadingsFamily._()
    : super(
        retry: null,
        name: r'numeralReadingsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Returns each word of [expansion], in its order, with its readings as a number word.
  ///
  /// If [matchMacrons] is true, the readings must also have the word's macrons.

  NumeralReadingsProvider call(
    String expansion, {
    required bool matchMacrons,
  }) => NumeralReadingsProvider._(
    argument: (expansion, matchMacrons: matchMacrons),
    from: this,
  );

  @override
  String toString() => r'numeralReadingsProvider';
}
